; What a loop does when a check in it fails, a call and a breakpoint, is after the function: the loop goes past it without a jump that
; is taken. It comes back to where it was.
; bytes 1: 413bf57f
target triple = "x86_64-pc-windows-msvc"

@t = global [8 x i32] [i32 5, i32 9, i32 2, i32 7, i32 11, i32 3, i32 8, i32 1]
@failed = global i32 0

declare void @llvm.debugtrap()

define i1 @report(i32 %v) noinline {
  %n = load i32, ptr @failed
  %m = add i32 %n, %v
  store i32 %m, ptr @failed
  ret i1 false
}

define i32 @sum(ptr %p, i32 %n, i32 %most) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %more, %last ]
  %sum = phi i32 [ 0, %entry ], [ %next, %last ]
  %w = zext i32 %i to i64
  %at = getelementptr i32, ptr %p, i64 %w
  %v = load volatile i32, ptr %at
  %is = icmp sle i32 %v, %most
  br i1 %is, label %good, label %bad
bad:
  %stop = call i1 @report(i32 %v)
  br i1 %stop, label %trap, label %good
trap:
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  call void @llvm.debugtrap()
  br label %good
good:
  %known = phi i32 [ 1, %head ], [ 100, %bad ], [ 1000, %trap ]
  %odd = and i32 %v, 1
  %x = icmp eq i32 %odd, 0
  br i1 %x, label %last, label %add
add:
  %y = mul i32 %v, %known
  store volatile i32 %y, ptr %at
  br label %last
last:
  %z = phi i32 [ 0, %good ], [ %y, %add ]
  %next = add i32 %sum, %z
  %more = add i32 %i, 1
  %go = icmp ult i32 %more, %n
  br i1 %go, label %head, label %out
out:
  ret i32 %next
}

define i32 @main() {
  %a = call i32 @sum(ptr @t, i32 8, i32 8)
  %f = load i32, ptr @failed
  %a1 = sub i32 %a, 2016
  %f1 = sub i32 %f, 20
  %n = or i32 %a1, %f1
  %c = icmp ne i32 %n, 0
  %r = zext i1 %c to i32
  ret i32 %r
}
