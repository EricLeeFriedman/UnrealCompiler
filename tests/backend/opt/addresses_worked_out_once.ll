; The address of a variable that is indexed is one value for a loop, and for one block; the same variable without an
; index is still named where it is used, a call ends what a block remembers, and a constant distance is added again.
; count 3: = freeze ptr @table$
; count 1: = freeze ptr @other$
; want: getelementptr i8, ptr %v\d+, i64 8
target triple = "x86_64-pc-windows-msvc"

@table = global [8 x i32] [i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8]
@other = global [8 x i32] [i32 10, i32 20, i32 30, i32 40, i32 50, i32 60, i32 70, i32 80]
@calls = global i32 0

define void @called() noinline {
  %n = load i32, ptr @calls
  %n1 = add i32 %n, 1
  store i32 %n1, ptr @calls
  ret void
}
; Two loops, one in the other, with uses on both ways through the inner one.
define i32 @loops(i64 %n) noinline {
entry:
  br label %outer
outer:
  %i = phi i64 [ 0, %entry ], [ %i1, %next ]
  %s = phi i32 [ 0, %entry ], [ %t1, %next ]
  %p = getelementptr i32, ptr @table, i64 %i
  %x = load i32, ptr %p
  br label %inner
inner:
  %k = phi i64 [ 0, %outer ], [ %k1, %join ]
  %t = phi i32 [ %s, %outer ], [ %t1, %join ]
  %odd = and i64 %k, 1
  %is = icmp eq i64 %odd, 0
  br i1 %is, label %yes, label %no
yes:
  %q = getelementptr [8 x i32], ptr @other, i64 0, i64 %k
  %y = load volatile i32, ptr %q
  br label %join
no:
  %w = getelementptr [8 x i32], ptr getelementptr (i8, ptr @table, i64 8), i64 0, i64 %i
  %z = load volatile i32, ptr %w
  call void @called()
  br label %join
join:
  %v = phi i32 [ %y, %yes ], [ %z, %no ]
  %v1 = mul i32 %v, %x
  %t1 = add i32 %t, %v1
  %k1 = add i64 %k, 1
  %more = icmp ult i64 %k1, 4
  br i1 %more, label %inner, label %next
next:
  %i1 = add i64 %i, 1
  %again = icmp ult i64 %i1, %n
  br i1 %again, label %outer, label %end
end:
  ret i32 %t1
}
define i32 @block(i64 %a, i64 %b, i64 %c, i64 %d) noinline {
  %p = getelementptr i32, ptr @table, i64 %a
  %x = load i32, ptr %p
  %q = getelementptr i32, ptr @table, i64 %b
  %y = load i32, ptr %q
  call void @called()
  %r = getelementptr i32, ptr @table, i64 %c
  %z = load volatile i32, ptr %r
  %s = getelementptr i32, ptr getelementptr (i8, ptr @table, i64 4), i64 %d
  %w = load volatile i32, ptr %s
  %f = load volatile i32, ptr getelementptr (i8, ptr @table, i64 28)
  %xy = mul i32 %x, %y
  %zw = mul i32 %z, %w
  %m = add i32 %xy, %zw
  %n = add i32 %m, %f
  ret i32 %n
}
define i32 @once(i64 %a) noinline {
  %p = getelementptr i32, ptr @other, i64 %a
  %x = load i32, ptr %p
  ret i32 %x
}
define i32 @main() {
  %a = call i32 @loops(i64 3)
  %b = call i32 @block(i64 2, i64 4, i64 1, i64 6)
  %c = call i32 @once(i64 5)
  %n = load i32, ptr @calls
  %x = icmp ne i32 %a, 292
  %y = icmp ne i32 %b, 39
  %z = icmp ne i32 %c, 60
  %w = icmp ne i32 %n, 7
  %o = or i1 %x, %y
  %o1 = or i1 %o, %z
  %o2 = or i1 %o1, %w
  %r = zext i1 %o2 to i32
  ret i32 %r
}
