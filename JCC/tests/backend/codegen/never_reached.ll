; A short loop that is written out, with a phi that is given a number by a block no way leads to.
target triple = "x86_64-pc-windows-msvc"

define i32 @main() {
entry:
  %i = alloca i32
  %sum = alloca i32
  store i32 0, ptr %i
  store i32 -10, ptr %sum
  br label %test
test:
  %n = load i32, ptr %i
  %c = icmp slt i32 %n, 5
  br i1 %c, label %body, label %out
body:
  %odd = and i32 %n, 1
  %o = icmp ne i32 %odd, 0
  br i1 %o, label %join, label %even
even:
  br label %join
never:
  %x = load i32, ptr %sum
  %y = add i32 %x, 100
  br label %join
join:
  %p = phi i32 [ 1, %body ], [ 2, %even ], [ %y, %never ]
  %s = load i32, ptr %sum
  %s2 = add i32 %s, %p
  %s3 = add i32 %s2, %odd
  store i32 %s3, ptr %sum
  br label %next
next:
  %m = load i32, ptr %i
  %m2 = add i32 %m, 1
  store i32 %m2, ptr %i
  br label %test
out:
  %r = load i32, ptr %sum
  ret i32 %r
}
