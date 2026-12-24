; What only some ways need is computed there, not before the branch: arithmetic, a load that nothing between can have changed,
; and an address next to another one. Not in a loop.
; want: @sum.*\nb0:\n.*icmp eq ptr .*\n.*br i1
; want: @kept.*\nb0:\n(?:.*\n)*?.*load i32(?:.*\n)*?.*call void @write
; want: @turns(?:.*\n)*?.*mul i32(?:.*\n)*?.*phi
; want: @size.*\nb0:\n.*load ptr(?:.*\n)*?b1:\n(?:.*\n)*?.*getelementptr .*i64 8\n.*call i32 @grow
target triple = "x86_64-pc-windows-msvc"
@list = internal global { ptr, i32, i32 } { ptr null, i32 0, i32 7 }, align 8
define internal void @write(ptr %p) noinline {
  store volatile i32 5, ptr %p
  ret void
}
define internal i32 @sum(ptr %p, i32 %a) noinline {
  %x = mul i32 %a, 5
  %y = add i32 %x, 3
  %none = icmp eq ptr %p, null
  br i1 %none, label %end, label %some
some:
  %v = load i32, ptr %p
  %r = add i32 %v, %y
  ret i32 %r
end:
  ret i32 0
}
define internal i32 @kept(ptr %p, i32 %a) noinline {
  %v = load i32, ptr %p
  call void @write(ptr %p)
  %none = icmp eq i32 %a, 0
  br i1 %none, label %end, label %some
some:
  ret i32 %v
end:
  ret i32 0
}
define internal i32 @turns(i32 %a, i32 %n) noinline {
  %x = mul i32 %a, %a
  %any = icmp sgt i32 %n, 0
  br i1 %any, label %loop, label %end
loop:
  %i = phi i32 [ 0, %0 ], [ %next, %loop ]
  %s = phi i32 [ 0, %0 ], [ %t, %loop ]
  %u = xor i32 %x, %i
  %t = add i32 %s, %u
  %next = add i32 %i, 1
  %go = icmp slt i32 %next, %n
  br i1 %go, label %loop, label %end
end:
  %r = phi i32 [ 0, %0 ], [ %t, %loop ]
  ret i32 %r
}
define internal i32 @grow(ptr %n) noinline {
  store volatile i32 9, ptr %n
  %r = load volatile i32, ptr %n
  ret i32 %r
}
define internal i32 @size(ptr %l) noinline {
  %n = getelementptr i8, ptr %l, i64 8
  %d = load ptr, ptr %l
  %none = icmp eq ptr %d, null
  br i1 %none, label %grows, label %end
grows:
  %g = call i32 @grow(ptr %n)
  %cap = getelementptr i8, ptr %l, i64 12
  %c = load i32, ptr %cap
  %s = add i32 %g, %c
  ret i32 %s
end:
  %v = load i32, ptr %n
  ret i32 %v
}
define i32 @main() {
  %p = alloca i32
  store i32 4, ptr %p
  %a = call i32 @sum(ptr %p, i32 2)
  %b = call i32 @sum(ptr null, i32 2)
  %c = call i32 @kept(ptr %p, i32 1)
  %d = call i32 @turns(i32 3, i32 5)
  %e = call i32 @size(ptr @list)
  %a1 = sub i32 %a, 17
  %c1 = sub i32 %c, 4
  %d1 = sub i32 %d, 51
  %e1 = sub i32 %e, 16
  %r1 = or i32 %a1, %b
  %r2 = or i32 %r1, %c1
  %r3 = or i32 %r2, %d1
  %r4 = or i32 %r3, %e1
  ret i32 %r4
}
