; What is stored on one way of a question and again after it is stored once, when nothing reads it between. An array that grows says how
; many it has, and then one more.
; count 7: ^  store i32
target triple = "x86_64-pc-windows-msvc"
@count = global i32 4
@other = global i32 0

define i32 @grow(ptr %p) noinline {
  %v = load volatile i32, ptr %p
  %r = add i32 %v, 10
  ret i32 %r
}

; Two stores: the one of @other is not that one, and the first of @count goes.
define i32 @one_more(ptr %p, i32 %most) noinline {
entry:
  %n = load i32, ptr %p
  %c = icmp eq i32 %n, %most
  br i1 %c, label %full, label %join
full:
  %g = call i32 @grow(ptr %p)
  store i32 %g, ptr %p
  br label %join
join:
  %x = phi i32 [ %n, %entry ], [ %g, %full ]
  %y = add nsw i32 %x, 1
  store i32 %y, ptr @other
  store i32 %y, ptr %p
  ret i32 %x
}

; Three: one is read first.
define i32 @is_read(ptr %p, ptr %q, i32 %most) noinline {
entry:
  %n = load i32, ptr %p
  %c = icmp eq i32 %n, %most
  br i1 %c, label %full, label %join
full:
  %g = call i32 @grow(ptr %p)
  store i32 %g, ptr %p
  br label %join
join:
  %x = load i32, ptr %q
  %y = add nsw i32 %x, 1
  store i32 %y, ptr %p
  ret i32 %x
}

; Each time round stores to the next place, whose address is made where the loop starts.
define void @each(ptr %p, i32 %n) noinline {
entry:
  br label %head
head:
  %i = phi i32 [ 0, %entry ], [ %j, %body ]
  %k = load volatile i32, ptr @other
  %w = sext i32 %k to i64
  %q = getelementptr inbounds i32, ptr %p, i64 %w
  store i32 %i, ptr %q
  %c = icmp slt i32 %i, %n
  br i1 %c, label %body, label %done
body:
  call i32 @grow(ptr %p)
  %j = add nsw i32 %i, 1
  %k1 = add i32 %k, 1
  store volatile i32 %k1, ptr @other
  store i32 77, ptr %q
  br label %head
done:
  ret void
}

define i32 @main() {
  %room = alloca [4 x i32]
  %a = call i32 @one_more(ptr @count, i32 4)      ; 14, and 15 in both
  %b = load i32, ptr @count
  %c = load i32, ptr @other
  %d = call i32 @is_read(ptr @count, ptr @count, i32 15)  ; 25, and 26
  %e = load i32, ptr @count
  store volatile i32 0, ptr @other
  call void @each(ptr %room, i32 2)
  %f = load i32, ptr %room
  %g1 = getelementptr i32, ptr %room, i64 1
  %g = load i32, ptr %g1
  %h1 = getelementptr i32, ptr %room, i64 2
  %h = load i32, ptr %h1
  %s1 = add i32 %a, %b
  %s2 = add i32 %c, %d
  %s3 = add i32 %e, %f
  %s4 = add i32 %g, %h
  %s5 = add i32 %s1, %s2
  %s6 = add i32 %s3, %s4
  %s = add i32 %s5, %s6
  %r = sub i32 %s, 251                             ; 14 + 15 + 15 + 25 + 26 + 77 + 77 + 2
  ret i32 %r
}
