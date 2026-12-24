; What a call is passed is made in its register also in a block where a variable has that register after the call.
; bytes 0: 488bc8
target triple = "x86_64-pc-windows-msvc"
%array = type { ptr, i32, i32 }
@freed = global i32 0
@seen = global i32 0
define void @destroy(ptr %p, i32 %n) noinline {
  %is_null = icmp eq ptr %p, null
  %add = select i1 %is_null, i32 100, i32 %n
  %was = load i32, ptr @seen
  %is = add i32 %was, %add
  store i32 %is, ptr @seen
  ret void
}
define void @give_back(ptr %p) noinline {
  %was = load i32, ptr @freed
  %n = load i32, ptr %p
  %by = mul i32 %was, 10
  %is = add i32 %by, %n
  store i32 %is, ptr @freed
  ret void
}
define void @empty(ptr %a) noinline {
  %n1 = getelementptr %array, ptr %a, i64 0, i32 1
  %m1 = load i32, ptr %n1
  %p1 = load ptr, ptr %a
  call void @destroy(ptr %p1, i32 %m1)
  %q1 = load ptr, ptr %a
  %c1 = icmp ne ptr %q1, null
  br i1 %c1, label %free1, label %next
free1:
  call void @give_back(ptr %q1)
  br label %next
next:
  %a2 = getelementptr %array, ptr %a, i64 1
  %n2 = getelementptr %array, ptr %a, i64 1, i32 1
  %m2 = load i32, ptr %n2
  %p2 = load ptr, ptr %a2
  call void @destroy(ptr %p2, i32 %m2)
  %q2 = load ptr, ptr %a2
  %c2 = icmp ne ptr %q2, null
  br i1 %c2, label %free2, label %done
free2:
  call void @give_back(ptr %q2)
  br label %done
done:
  ret void
}
define i32 @main() {
  %x = alloca [2 x %array], align 8
  %i = alloca i32, align 4
  store i32 7, ptr %i
  store ptr %i, ptr %x
  %n1 = getelementptr %array, ptr %x, i64 0, i32 1
  store i32 3, ptr %n1
  %x2 = getelementptr %array, ptr %x, i64 1
  store ptr null, ptr %x2
  %n2 = getelementptr %array, ptr %x, i64 1, i32 1
  store i32 5, ptr %n2
  call void @empty(ptr %x)
  store ptr %i, ptr %x2
  call void @empty(ptr %x)
  %f = load i32, ptr @freed
  %s = load i32, ptr @seen
  %d1 = xor i32 %f, 777
  %d2 = xor i32 %s, 111
  %d = or i32 %d1, %d2
  %c = icmp ne i32 %d, 0
  %r = zext i1 %c to i32
  ret i32 %r
}
