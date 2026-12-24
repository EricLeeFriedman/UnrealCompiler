; A pointer is one thing or null, by where the program came from. The test of it after that was answered before.
; count 2: icmp
; gone: phi ptr
target triple = "x86_64-pc-windows-msvc"
@one = global i32 7
@some = global [2 x ptr] [ptr @one, ptr null]
@held = global i32 1
define i32 @use(ptr %from) noinline {
entry:
  %p = load ptr, ptr %from
  %is = icmp eq ptr %p, null
  br i1 %is, label %join, label %there
there:
  %h = load volatile i32, ptr @held
  %free = icmp eq i32 %h, 0
  br i1 %free, label %gone, label %join
gone:
  store volatile i32 5, ptr @held
  br label %join
join:
  %q = phi ptr [ %p, %entry ], [ null, %gone ], [ %p, %there ]
  %has = icmp ne ptr %q, null
  br i1 %has, label %read, label %none
read:
  %v = load i32, ptr %q
  ret i32 %v
none:
  ret i32 3
}
define i32 @main() {
  %a = call i32 @use(ptr @some)
  %second = getelementptr i8, ptr @some, i64 8
  %b = call i32 @use(ptr %second)
  store volatile i32 0, ptr @held
  %c = call i32 @use(ptr @some)
  %a1 = mul i32 %a, 100
  %b1 = mul i32 %b, 10
  %s = add i32 %a1, %b1
  %s1 = add i32 %s, %c
  %r = sub i32 %s1, 733
  ret i32 %r
}
