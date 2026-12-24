; Members compared one after another: the ways that say no share the block that says so, and a branch on what each of two ways
; compared last is made on both of them.
; want: @same.*\nb0:\n.*load(?:.*\n)*?.*br i1 %v\d+, label %b\d+, label %b(\d+)\n(?:.*\n)*?.*br i1 %v\d+, label %b\d+, label %b\1\n(?:.*\n)*?.*br i1 %v\d+, label %b\d+, label %b\1\n(?:.*\n)*?b\1:.*\n  br label
; want: @either.*\n(?:.+\n)*?.*icmp sgt .*\n  br i1(?:.*\n)*?.*fcmp olt.*\n  br i1
target triple = "x86_64-pc-windows-msvc"
@a = internal global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 4
@b = internal global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 4
@c = internal global [4 x i32] [i32 1, i32 2, i32 3, i32 5], align 4
define internal void @note(ptr %p) noinline {
  %v = load volatile i32, ptr %p
  %w = add i32 %v, 1
  store volatile i32 %w, ptr %p
  ret void
}
define internal i32 @same(ptr %p, ptr %q) noinline {
  %p0 = load i32, ptr %p
  %q0 = load i32, ptr %q
  %c0 = icmp eq i32 %p0, %q0
  br i1 %c0, label %one, label %end
one:
  %pp1 = getelementptr i8, ptr %p, i64 4
  %pq1 = getelementptr i8, ptr %q, i64 4
  %p1 = load volatile i32, ptr %pp1
  %q1 = load volatile i32, ptr %pq1
  %c1 = icmp eq i32 %p1, %q1
  br i1 %c1, label %two, label %end
two:
  %pp2 = getelementptr i8, ptr %p, i64 12
  %pq2 = getelementptr i8, ptr %q, i64 12
  %p2 = load volatile i32, ptr %pp2
  %q2 = load volatile i32, ptr %pq2
  %c2 = icmp eq i32 %p2, %q2
  br i1 %c2, label %three, label %end
three:
  call void @note(ptr %p)
  br label %end
end:
  %r = phi i32 [ 7, %0 ], [ 7, %one ], [ 7, %two ], [ 1, %three ]
  ret i32 %r
}
define internal i32 @either(ptr %p, i32 %n, float %f) noinline {
  %z = icmp eq i32 %n, 0
  br i1 %z, label %one, label %two
one:
  call void @note(ptr %p)
  %x = load volatile i32, ptr %p
  %c = icmp sgt i32 %x, 3
  br label %join
two:
  %d = fcmp olt float %f, 2.0
  br label %join
join:
  %t = phi i1 [ %c, %one ], [ %d, %two ]
  br i1 %t, label %yes, label %no
yes:
  call void @note(ptr %p)
  %y = add i32 %n, 100
  ret i32 %y
no:
  %w = sub i32 50, %n
  ret i32 %w
}
define i32 @main() {
  %k = alloca i32
  store i32 1, ptr %k
  %r0 = call i32 @same(ptr @a, ptr @c)
  %r1 = call i32 @same(ptr @b, ptr @b)
  %r2 = call i32 @same(ptr @b, ptr @a)
  %e0 = call i32 @either(ptr %k, i32 0, float 1.0)
  %e1 = call i32 @either(ptr %k, i32 0, float 1.0)
  %e2 = call i32 @either(ptr %k, i32 0, float 1.0)
  %e3 = call i32 @either(ptr %k, i32 5, float 1.0)
  %e4 = call i32 @either(ptr %k, i32 6, float 3.0)
  %s0 = mul i32 %r0, 10
  %s1 = add i32 %s0, %r1
  %s2 = mul i32 %s1, 10
  %s3 = add i32 %s2, %r2
  ; 7, 1 (which makes b start with 2), 7
  %x0 = xor i32 %s3, 717
  ; it is 2 then: 50, 3: 50, 4: yes, 100, 105, 44
  %x1 = xor i32 %e0, 50
  %x2 = xor i32 %e1, 50
  %x3 = xor i32 %e2, 100
  %x4 = xor i32 %e3, 105
  %x5 = xor i32 %e4, 44
  %o1 = or i32 %x0, %x1
  %o2 = or i32 %o1, %x2
  %o3 = or i32 %o2, %x3
  %o4 = or i32 %o3, %x4
  %o5 = or i32 %o4, %x5
  ret i32 %o5
}
