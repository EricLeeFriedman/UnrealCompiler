# Checking a debugger by hand

`tests/backend/debugger_test.py` checks cdb and Visual Studio's debugger in CI on small programs. These are the checks for
what it does not reach: a whole Unreal editor, and a debugger's own window. Do them with an editor whose modules our
backend compiled, and do any check that fails again with clang-cl's objects of the same module: what fails there too is not
ours.

## Before starting

- Unreal's natvis file, `Engine/Extras/VisualStudioDebugging/Unreal.natvis`, is in the debugger: a project file made by
  Unreal has it, and Rider reads it from the solution.
- Visual Studio: *Tools > Options > Debugging > Output Window > Natvis diagnostic messages* is "Warning". A view that names
  something the debug information lacks is reported in the Output window.
- The PDB is the one linked with the module. Visual Studio's Modules window shows it as loaded.

## In Visual Studio and in Rider

| | Do | It should |
|---|---|---|
| 1 | Set a breakpoint in a module's `StartupModule` before starting | bind when the module loads, and stop on that line |
| 2 | Step over, into and out of calls, in a Debug-optimized (`/Od`) and a Development file | stop on the lines in order; into an inlined function too |
| 3 | Look at the call stack | show names, files, lines and inlined functions, across modules MSVC or clang-cl compiled |
| 4 | Look at `this` and the locals in an actor's `BeginPlay` | have values; one that was optimized out says so, and none is wrong |
| 5 | Expand an `FString`, `FName` and `FText` | show the text |
| 6 | Expand a `TArray<int32>`, a `TArray<FString>` and a `TArray` with a `TInlineAllocator` | show `Num=` and the elements |
| 7 | Expand a `TMap<FName, int32>` and a `TSet` with elements removed | show the elements there are |
| 8 | Expand a `TSharedPtr`, `TWeakPtr`, `TUniquePtr`, `TObjectPtr` and `TWeakObjectPtr` | show the object, or that it is null |
| 9 | Expand a `UObject*` | show its name and class |
| 10 | Expand a `TOptional`, `TVariant` and `TFunction` | show the value |
| 11 | Expand an enum class and a `TEnumAsByte` | show the enumerator's name |
| 12 | Watch a global, a static member and a `constexpr` member of a class | show the value |
| 13 | Evaluate an expression with a member function call | give the result |
| 14 | Set a conditional breakpoint and a data breakpoint | stop only when they should |
| 15 | Cause an ensure and an access violation | stop at the line, with the stack |
| 16 | Go to a function from the call stack and from a disassembly window | open the right file and line |
| 17 | Stop in a lambda that captures `this`, a value and a reference | show its parameters and captures, and members of the class by name; the call stack names the function around it |
| 18 | Put `UE_DISABLE_OPTIMIZATION` in a Development file | give every variable a value, a loop's index too, and step line by line |

Unreal's own test, `System.Core.Containers.Natvis` in `ContainersTest.cpp`, makes containers of every kind and is meant to
be stopped in: do 6, 7 and 8 there.

## Known, and the same with clang-cl's objects

- Visual Studio puts a breakpoint on a line of an inlined function at the start of the function it is inlined in.
- In optimized code, stepping into a call that was inlined can pass over it.
- A member function whose every call was inlined is not in the program, so an expression cannot call it (`Str.Len()`).
- In optimized code the condition of a breakpoint can read the wrong register in Visual Studio (seen in 2026, 18.13), with MSVC's
  programs too: for a number of 32 bits or less in `EBX` (it reads `EDX`), `R12D` or `R13D`, and for a `float` or `double` in
  any register. The variables window and the watch window are right, and so is Rider's debugger. A condition on the whole register works
  (`@rbx == 7`). In code that is not optimized ours keeps such variables elsewhere, so conditions work there.
- Expressions typed while an inlined function's frame is selected are evaluated in the function around it.

## Ours only

- In optimized code a variable that became a constant which changes, such as the index of a loop that was unrolled, is
  "optimized away", so a condition on it does not work. (clang-cl's objects show one value, a wrong one, all the time.) Turn optimization
  off for the file with `UE_DISABLE_OPTIMIZATION`.
