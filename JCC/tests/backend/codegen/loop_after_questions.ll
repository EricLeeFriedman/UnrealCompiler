; A loop is what takes the time when it runs, however many questions come before it: its counter is in a register that calls keep, and
; that is saved for it, not in memory.
; optimized bytes 1: ffc3
target triple = "x86_64-pc-windows-msvc"
@sum = internal global i32 0

define internal void @add(i32 %x) noinline {
  %a = load volatile i32, ptr @sum
  %b = add i32 %a, %x
  store volatile i32 %b, ptr @sum
  ret void
}

define internal i32 @asks(i32 %a, i32 %b, i32 %c, i32 %d, ptr %most) noinline {
entry:
  call void @add(i32 1)
  %a0 = icmp eq i32 %a, 0
  br i1 %a0, label %none, label %second
second:
  call void @add(i32 2)
  %b0 = icmp eq i32 %b, 0
  br i1 %b0, label %none, label %third
third:
  call void @add(i32 3)
  %c0 = icmp eq i32 %c, 0
  br i1 %c0, label %none, label %fourth
fourth:
  call void @add(i32 4)
  %d0 = icmp eq i32 %d, 0
  br i1 %d0, label %none, label %fifth
fifth:
  call void @add(i32 5)
  %n0 = load volatile i32, ptr %most
  %e0 = icmp sgt i32 %n0, 0
  br i1 %e0, label %loop, label %none
loop:
  %i = phi i32 [ 0, %fifth ], [ %j, %loop ]
  call void @add(i32 10)
  %j = add nsw i32 %i, 1
  %n = load volatile i32, ptr %most
  %more = icmp slt i32 %j, %n
  br i1 %more, label %loop, label %none
none:
  ret i32 0
}

define i32 @main() {
  %most = alloca i32
  store i32 3, ptr %most
  %x = call i32 @asks(i32 1, i32 1, i32 1, i32 1, ptr %most)
  %s = load volatile i32, ptr @sum
  %r = sub i32 %s, 45
  ret i32 %r
}
