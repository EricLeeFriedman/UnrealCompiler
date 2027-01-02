; The address of a local variable that a loop works out and only its next round uses, through a phi: others can read and write the variable by it.
target triple = "x86_64-pc-windows-msvc"
@start = global [4 x i32] [i32 9, i32 8, i32 7, i32 6]
@other = global i32 100

; What is read by the phi is what the round before stored.
define i32 @read(i32 %rounds, i32 %x) noinline {
entry:
  %a = alloca [4 x i32], align 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %a, ptr align 16 @start, i64 16, i1 false)
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %p = phi ptr [ @other, %entry ], [ %q, %loop ]
  %sum = phi i32 [ 0, %entry ], [ %more, %loop ]
  %q = getelementptr i8, ptr %a, i64 4
  %old = load i32, ptr %q
  %new = mul i32 %old, %x
  store i32 %new, ptr %q
  %seen = load i32, ptr %p
  %by = mul i32 %sum, 3
  %more = add i32 %by, %seen
  %next = add i32 %i, 1
  %go = icmp slt i32 %next, %rounds
  br i1 %go, label %loop, label %done
done:
  ret i32 %more
}

; What is written by the phi is there where the variable is read.
define i32 @write(i32 %rounds) noinline {
entry:
  %a = alloca [2 x i32], align 4
  %second = getelementptr i8, ptr %a, i64 4
  store i32 1, ptr %a
  store i32 2, ptr %second
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %rest ]
  %p = phi ptr [ @other, %entry ], [ %q, %rest ]
  %sum = phi i32 [ 0, %entry ], [ %more, %rest ]
  %q = getelementptr i8, ptr %a, i64 4
  %before = load i32, ptr %q
  store i32 %i, ptr %p
  %odd = and i32 %i, 1
  %is = icmp eq i32 %odd, 0
  br i1 %is, label %rest, label %twice
twice:
  store i32 77, ptr %p
  br label %rest
rest:
  %after = load i32, ptr %q
  %by = mul i32 %sum, 5
  %one = add i32 %by, %before
  %more = add i32 %one, %after
  %next = add i32 %i, 1
  %go = icmp slt i32 %next, %rounds
  br i1 %go, label %loop, label %done
done:
  ret i32 %more
}

; Stores that only the phi's load reads are not for nothing. The two variables are given to each other's phi.
define i32 @only_by_phi(i32 %rounds) noinline {
entry:
  %a = alloca i64, align 8
  %b = alloca i64, align 8
  store i64 0, ptr %a
  store i64 0, ptr %b
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %next, %loop ]
  %p = phi ptr [ @other, %entry ], [ %q, %loop ]
  %r = phi ptr [ @other, %entry ], [ %s, %loop ]
  %sum = phi i32 [ 0, %entry ], [ %more, %loop ]
  %q = getelementptr i8, ptr %a, i64 4
  %s = getelementptr i8, ptr %b, i64 4
  %three = mul i32 %i, 3
  store i32 %three, ptr %q
  store i32 %i, ptr %s
  %x = load i32, ptr %p
  %y = load i32, ptr %r
  %z = shl i32 %y, 4
  %by = mul i32 %sum, 7
  %one = add i32 %by, %x
  %more = add i32 %one, %z
  %next = add i32 %i, 1
  %go = icmp slt i32 %next, %rounds
  br i1 %go, label %loop, label %done
done:
  ret i32 %more
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

define i32 @main() {
  %a = call i32 @read(i32 4, i32 3)
  %b = call i32 @write(i32 5)
  store i32 100, ptr @other
  %c = call i32 @only_by_phi(i32 4)
  %wrong.a = icmp ne i32 %a, 4644
  %wrong.b = icmp ne i32 %b, 14826
  %wrong.c = icmp ne i32 %c, 584354
  %1 = select i1 %wrong.a, i32 1, i32 0
  %2 = select i1 %wrong.b, i32 2, i32 0
  %3 = select i1 %wrong.c, i32 4, i32 0
  %4 = or i32 %1, %2
  %5 = or i32 %3, %4
  ret i32 %5
}
