import std.algorithm : endsWith, filter, map, sort;
import std.array : array;
import std.file : SpanMode, exists, dirEntries, isFile, thisExePath;
import std.getopt : GetOptException, config, defaultGetoptPrinter, getopt;
import std.path : baseName, buildPath, dirName, stripExtension;
import std.process : Redirect, environment, pipeProcess, spawnProcess, wait;
import std.stdio : stderr, writeln;
import std.string : chomp, indexOfAny;

enum usage = "Usage: cheat [-l | [-e] topic]";

bool validTopic(string name)
{
    return name.length && name[0] != '.' && name[0] != '-' &&
        !name.endsWith(".md") &&
        name.indexOfAny("/\r\n") < 0;
}

auto topics()
{
    return dirEntries(".", "*.md", SpanMode.shallow)
        .filter!(file => file.isFile)
        .map!(file => file.name.baseName.stripExtension)
        .filter!validTopic
        .array
        .sort;
}

int run(string[] args)
{
    import std.file : chdir;

    bool edit, list;
    auto options = getopt(args, config.caseSensitive,
        "edit|e", "Edit or create a sheet.", &edit,
        "list|l", "List available topics.", &list);
    if (options.helpWanted)
    {
        defaultGetoptPrinter(usage, options.options);
        return 0;
    }

    args = args[1 .. $];
    if (args.length > 1 || (edit && !args.length) || (list && args.length))
    {
        stderr.writeln(usage);
        return 2;
    }

    chdir(buildPath(thisExePath.dirName.dirName, "cheat"));
    if (list)
    {
        foreach (name; topics())
            writeln(name);
        return 0;
    }

    if (!args.length)
    {
        auto picker = pipeProcess(["fzf", "--preview",
            "bat --color=always --paging=never -- {}.md"], Redirect.stdin | Redirect.stdout);
        foreach (name; topics())
            picker.stdin.writeln(name);
        picker.stdin.close();
        args = [picker.stdout.readln().chomp];
        auto status = wait(picker.pid);
        if (status != 0)
            return status;
    }

    if (!validTopic(args[0]))
    {
        stderr.writeln(usage);
        return 2;
    }

    auto file = args[0] ~ ".md";
    if (!edit && (!exists(file) || !isFile(file)))
    {
        stderr.writeln("No sheet for ", args[0], ". Create it with cheat -e ", args[0]);
        return 1;
    }
    auto program = edit ? environment.get("CHEAT_EDITOR", environment.get("EDITOR", "vim"))
                        : environment.get("CHEAT_PAGER", "bat");
    return wait(spawnProcess([program, file]));
}

int main(string[] argv)
{
    try
        return run(argv);
    catch (GetOptException e)
    {
        stderr.writeln("cheat: ", e.msg);
        stderr.writeln(usage);
        return 2;
    }
    catch (Exception e)
    {
        stderr.writeln("cheat: ", e.msg);
        return 1;
    }
}
