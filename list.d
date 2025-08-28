import std.stdio;
import std.conv;
import std.string;
import std.exception;

double evaluate(string expr) {
    import std.algorithm;
    import std.array;

    return mixin(expr);
}

void main(string[] args) {
    if (args.length < 2) {
        writeln("Usage: ./dcalc \"5 + 3 * (2 - 1)\"");
        return;
    }
    string expression = args[1];
    try {
        auto result = evaluate(expression);
        writeln("Result: ", result);
    } catch (Exception e) {
        writeln("Error evaluating expression: ", e.msg);
    }
}
