; expect: 0
; What a call returns stays in rax until the compare-and-exchange right after it stores it, where what was found has rax from
; there on, as it does when numbers made before leave no other. What the exchange expects to find goes in rax too, so the result has to leave it. The same with the address returned.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@place = internal global i32 0, align 4
@more = internal global i32 3, align 4

define internal i32 @larger(i32 %a, i32 %b) noinline {
  %c = icmp slt i32 %a, %b
  %r = select i1 %c, i32 %b, i32 %a
  ret i32 %r
}

define internal ptr @where(i32 %a) noinline {
  ret ptr @place
}

define internal void @keep(ptr %p) noinline {
  ret void
}

define internal void @asks(i1 zeroext %x) noinline {
  ret void
}

define internal i32 @stores_a_result(i32 %v) noinline {
entry:
  %seen = alloca i32, align 4
  store i32 0, ptr %seen, align 4
  call void @keep(ptr %seen)
  %l0 = load volatile i32, ptr @more, align 4
  %l1 = load volatile i32, ptr @more, align 4
  %l2 = load volatile i32, ptr @more, align 4
  %l3 = load volatile i32, ptr @more, align 4
  %l4 = load volatile i32, ptr @more, align 4
  %l5 = load volatile i32, ptr @more, align 4
  %l6 = load volatile i32, ptr @more, align 4
  %m1 = mul i32 %l0, %l1
  %m2 = mul i32 %m1, %l2
  %m3 = mul i32 %m2, %l3
  %m4 = mul i32 %m3, %l4
  %m5 = mul i32 %m4, %l5
  %m6 = mul i32 %m5, %l6
  %q0 = xor i32 %m6, %l0
  %q1 = xor i32 %q0, %l1
  %q2 = xor i32 %q1, %l2
  %q3 = xor i32 %q2, %l3
  %q4 = xor i32 %q3, %l4
  %q5 = xor i32 %q4, %l5
  %q6 = xor i32 %q5, %l6
  store volatile i32 %q6, ptr @more, align 4
  %new = call i32 @larger(i32 5, i32 %v)
  %e = load i32, ptr %seen, align 4
  %x = cmpxchg ptr @place, i32 %e, i32 %new seq_cst seq_cst, align 4
  %found = extractvalue { i32, i1 } %x, 0
  %ok = extractvalue { i32, i1 } %x, 1
  br i1 %ok, label %end, label %failed
failed:
  store i32 %found, ptr %seen, align 4
  br label %end
end:
  call void @asks(i1 zeroext %ok)
  %r = load i32, ptr @place, align 4
  ret i32 %r
}

define internal i32 @stores_where_told(i32 %v) noinline {
entry:
  %seen = alloca i32, align 4
  store i32 0, ptr %seen, align 4
  call void @keep(ptr %seen)
  %l0 = load volatile i32, ptr @more, align 4
  %l1 = load volatile i32, ptr @more, align 4
  %l2 = load volatile i32, ptr @more, align 4
  %l3 = load volatile i32, ptr @more, align 4
  %l4 = load volatile i32, ptr @more, align 4
  %l5 = load volatile i32, ptr @more, align 4
  %l6 = load volatile i32, ptr @more, align 4
  %m1 = mul i32 %l0, %l1
  %m2 = mul i32 %m1, %l2
  %m3 = mul i32 %m2, %l3
  %m4 = mul i32 %m3, %l4
  %m5 = mul i32 %m4, %l5
  %m6 = mul i32 %m5, %l6
  %q0 = xor i32 %m6, %l0
  %q1 = xor i32 %q0, %l1
  %q2 = xor i32 %q1, %l2
  %q3 = xor i32 %q2, %l3
  %q4 = xor i32 %q3, %l4
  %q5 = xor i32 %q4, %l5
  %q6 = xor i32 %q5, %l6
  store volatile i32 %q6, ptr @more, align 4
  %p = call ptr @where(i32 %v)
  %e = load i32, ptr %seen, align 4
  %x = cmpxchg ptr %p, i32 %e, i32 %v seq_cst seq_cst, align 4
  %found = extractvalue { i32, i1 } %x, 0
  %ok = extractvalue { i32, i1 } %x, 1
  br i1 %ok, label %end, label %failed
failed:
  store i32 %found, ptr %seen, align 4
  br label %end
end:
  call void @asks(i1 zeroext %ok)
  %r = load i32, ptr @place, align 4
  ret i32 %r
}

define i32 @main() {
  %a = call i32 @stores_a_result(i32 8192)
  %wrong_a = icmp ne i32 %a, 8192
  store i32 0, ptr @place, align 4
  %b = call i32 @stores_where_told(i32 77)
  %wrong_b = icmp ne i32 %b, 77
  %na = zext i1 %wrong_a to i32
  %nb = select i1 %wrong_b, i32 2, i32 0
  %r = or i32 %na, %nb
  ret i32 %r
}
