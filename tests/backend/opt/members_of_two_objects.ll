; An object is copied to another unless they are the same one, and so is each of its members: the first answer is that of
; the others.
; count 1: icmp
target triple = "x86_64-pc-windows-msvc"
%Part = type { i64, i64 }
%All = type { %Part, %Part, %Part }
@one = global %All { %Part { i64 1, i64 2 }, %Part { i64 3, i64 4 }, %Part { i64 5, i64 6 } }
@two = global %All zeroinitializer
@count = global i32 0
define internal void @assign_part(ptr %to, ptr %from) {
  %same = icmp eq ptr %to, %from
  br i1 %same, label %end, label %go
go:
  %n = load volatile i32, ptr @count
  %n1 = add i32 %n, 1
  store volatile i32 %n1, ptr @count
  %x = load volatile i64, ptr %from
  store volatile i64 %x, ptr %to
  br label %end
end:
  ret void
}
define internal i32 @assign(ptr %to, ptr %from) noinline {
  %same = icmp eq ptr %to, %from
  br i1 %same, label %end, label %go
go:
  call void @assign_part(ptr %to, ptr %from)
  %a = getelementptr inbounds %All, ptr %to, i32 0, i32 1
  %b = getelementptr inbounds %All, ptr %from, i32 0, i32 1
  call void @assign_part(ptr %a, ptr %b)
  %c = getelementptr inbounds %All, ptr %to, i32 0, i32 2
  %d = getelementptr inbounds %All, ptr %from, i32 0, i32 2
  call void @assign_part(ptr %c, ptr %d)
  br label %end
end:
  ret i32 0
}
define i32 @main() {
  %z = call i32 @assign(ptr @one, ptr @one)
  %y = call i32 @assign(ptr @two, ptr @one)
  %n = load volatile i32, ptr @count
  %p = getelementptr inbounds %All, ptr @two, i32 0, i32 2
  %x = load volatile i64, ptr %p
  %w = trunc i64 %x to i32
  %s = add i32 %n, %w
  %r = sub i32 %s, 8
  ret i32 %r
}
