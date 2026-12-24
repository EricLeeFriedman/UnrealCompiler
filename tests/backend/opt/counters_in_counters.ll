; A counter in a loop of another counter, both of 32 bits and both indices: the inner one has 64 bits when the outer
; one's turn comes, so what is made of its lower half ("i + (j ^ 1)") is not read as if it had been there before.
; What is left is the count both end at, widened before each.
; count 2: = sext i32 %v2 to i64$
target triple = "x86_64-pc-windows-msvc"

@numbers = global [8 x i32] [i32 3, i32 1, i32 4, i32 1, i32 5, i32 9, i32 2, i32 6]

define i32 @mixed(ptr %p, i32 %n) noinline {
entry:
  br label %outer
outer:
  %i = phi i32 [ 0, %entry ], [ %i1, %next ]
  %s = phi i32 [ 0, %entry ], [ %s1, %next ]
  %iw = sext i32 %i to i64
  %ip = getelementptr inbounds i32, ptr %p, i64 %iw
  %x = load i32, ptr %ip
  br label %inner
inner:
  %j = phi i32 [ 0, %outer ], [ %j1, %inner ]
  %t = phi i32 [ %s, %outer ], [ %s1, %inner ]
  %jw = sext i32 %j to i64
  %jp = getelementptr inbounds i32, ptr %p, i64 %jw
  %y = load i32, ptr %jp
  %other = xor i32 %j, 1
  %k = add nsw i32 %i, %other
  %xy = mul i32 %x, %y
  %xyk = add i32 %xy, %k
  %t3 = mul i32 %t, 3
  %s1 = add i32 %t3, %xyk
  %j1 = add nsw i32 %j, 1
  %more = icmp slt i32 %j1, %n
  br i1 %more, label %inner, label %next
next:
  %i1 = add nsw i32 %i, 1
  %again = icmp slt i32 %i1, %n
  br i1 %again, label %outer, label %end
end:
  ret i32 %s1
}
define i32 @main() {
  %a = call i32 @mixed(ptr @numbers, i32 3)
  %b = icmp ne i32 %a, 84873
  %r = zext i1 %b to i32
  ret i32 %r
}
