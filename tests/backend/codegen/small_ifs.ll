; Small ifs that only pick numbers, which the optimizer makes into selects: with one side or two, one number or two, a
; test made of two, answers that are true or false themselves, two ifs that go on to one block, and a side whose sum may only overflow when it is not
; wanted. What reads memory, divides or calls stays behind its branch.
target triple = "x86_64-pc-windows-msvc"

@cells = global [4 x i32] [i32 10, i32 20, i32 30, i32 40]

define i32 @upper(i32 %c) noinline {
entry:
  %a = icmp uge i32 %c, 97
  br i1 %a, label %next, label %join
next:
  %b = icmp ule i32 %c, 122
  br i1 %b, label %lower, label %join
lower:
  %u = sub nuw nsw i32 %c, 32
  br label %join
join:
  %r = phi i32 [ %c, %entry ], [ %c, %next ], [ %u, %lower ]
  ret i32 %r
}

define i64 @two(i64 %x, i64 %y) noinline {
entry:
  %c = icmp slt i64 %x, %y
  br i1 %c, label %less, label %more
less:
  %a = add nsw i64 %x, 1
  br label %join
more:
  %b = xor i64 %y, 5
  br label %join
join:
  %p = phi i64 [ %a, %less ], [ %x, %more ]
  %q = phi i64 [ %y, %less ], [ %b, %more ]
  %m = mul i64 %p, 1000
  %r = add i64 %m, %q
  ret i64 %r
}

define i1 @both(i32 %x, i32 %y) noinline {
entry:
  %a = icmp sgt i32 %x, 3
  br i1 %a, label %second, label %join
second:
  %b = icmp slt i32 %y, 9
  br label %join
join:
  %r = phi i1 [ false, %entry ], [ %b, %second ]
  ret i1 %r
}

define i1 @either(i32 %x, i32 %y) noinline {
entry:
  %a = icmp sgt i32 %x, 3
  br i1 %a, label %join, label %second
second:
  %b = icmp slt i32 %y, 9
  br label %join
join:
  %r = phi i1 [ true, %entry ], [ %b, %second ]
  ret i1 %r
}

define i1 @unless(i32 %x, i32 %y) noinline {
entry:
  %a = icmp sgt i32 %x, 3
  br i1 %a, label %join, label %second
second:
  %b = icmp slt i32 %y, 9
  br label %join
join:
  %r = phi i1 [ false, %entry ], [ %b, %second ]
  ret i1 %r
}

define i32 @capped(i32 %x) noinline {
entry:
  %c = icmp eq i32 %x, 2147483647
  br i1 %c, label %join, label %add
add:
  %a = add nsw i32 %x, 1
  %big = icmp sgt i32 %a, %x
  %n = zext i1 %big to i32
  br label %join
join:
  %r = phi i32 [ 7, %entry ], [ %n, %add ]
  ret i32 %r
}

define i32 @read(ptr %p) noinline {
entry:
  %c = icmp eq ptr %p, null
  br i1 %c, label %join, label %load
load:
  %v = load i32, ptr %p
  br label %join
join:
  %r = phi i32 [ -1, %entry ], [ %v, %load ]
  ret i32 %r
}

define i32 @divide(i32 %x, i32 %y) noinline {
entry:
  %c = icmp eq i32 %y, 0
  br i1 %c, label %join, label %div
div:
  %v = udiv i32 %x, %y
  br label %join
join:
  %r = phi i32 [ -1, %entry ], [ %v, %div ]
  ret i32 %r
}

; A loop whose body is an if in an if: how many of the cells are more than one number, and which was the last.
define i64 @walk(i32 %than) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i2, %next ]
  %n = phi i32 [ 0, %entry ], [ %n3, %next ]
  %last = phi ptr [ null, %entry ], [ %last2, %next ]
  %p = getelementptr i32, ptr @cells, i64 %i
  %v = load i32, ptr %p
  %c = icmp ugt i32 %v, %than
  br i1 %c, label %count, label %next
count:
  %n2 = add i32 %n, 1
  %q = getelementptr i8, ptr %p, i64 4
  br label %next
next:
  %n3 = phi i32 [ %n, %loop ], [ %n2, %count ]
  %last2 = phi ptr [ %last, %loop ], [ %q, %count ]
  %i2 = add i64 %i, 1
  %more = icmp ult i64 %i2, 4
  br i1 %more, label %loop, label %out
out:
  %a = ptrtoint ptr %last2 to i64
  %b = ptrtoint ptr @cells to i64
  %d = sub i64 %a, %b
  %none = icmp eq ptr %last2, null
  %e = select i1 %none, i64 0, i64 %d
  %w = zext i32 %n3 to i64
  %h = mul i64 %w, 100
  %r = add i64 %h, %e
  ret i64 %r
}

define i32 @check(i64 %is, i64 %should, i32 %bad, i32 %number) noinline {
  %c = icmp eq i64 %is, %should
  %first = icmp eq i32 %bad, 0
  %new = select i1 %first, i32 %number, i32 %bad
  %r = select i1 %c, i32 %bad, i32 %new
  ret i32 %r
}

; Two that go on to the same block.
define i32 @meeting(i32 %a, i32 %b) noinline {
entry:
  %w = icmp sgt i32 %a, 10
  br i1 %w, label %left, label %right
left:
  call void @seen(i32 1)
  %l = icmp eq i32 %b, 1
  br i1 %l, label %left.1, label %join
left.1:
  %x = shl i32 %a, 2
  br label %join
right:
  call void @seen(i32 2)
  %m = icmp eq i32 %b, 1
  br i1 %m, label %right.1, label %join
right.1:
  %y = add i32 %a, 7
  br label %join
join:
  %r = phi i32 [ 1, %left ], [ %x, %left.1 ], [ 3, %right ], [ %y, %right.1 ]
  %s = phi i32 [ %a, %left ], [ %a, %left.1 ], [ %b, %right ], [ %b, %right.1 ]
  %t = mul i32 %r, 100
  %u = add i32 %t, %s
  ret i32 %u
}

@last = global i32 0

define void @seen(i32 %n) noinline {
  store volatile i32 %n, ptr @last
  ret void
}

define i32 @main() {
  %r1 = call i32 @upper(i32 96)
  %w1 = zext i32 %r1 to i64
  %b1 = call i32 @check(i64 %w1, i64 96, i32 0, i32 1)
  %r2 = call i32 @upper(i32 97)
  %w2 = zext i32 %r2 to i64
  %b2 = call i32 @check(i64 %w2, i64 65, i32 %b1, i32 2)
  %r3 = call i32 @upper(i32 110)
  %w3 = zext i32 %r3 to i64
  %b3 = call i32 @check(i64 %w3, i64 78, i32 %b2, i32 3)
  %r4 = call i32 @upper(i32 122)
  %w4 = zext i32 %r4 to i64
  %b4 = call i32 @check(i64 %w4, i64 90, i32 %b3, i32 4)
  %r5 = call i32 @upper(i32 123)
  %w5 = zext i32 %r5 to i64
  %b5 = call i32 @check(i64 %w5, i64 123, i32 %b4, i32 5)
  %r6 = call i32 @upper(i32 0)
  %w6 = zext i32 %r6 to i64
  %b6 = call i32 @check(i64 %w6, i64 0, i32 %b5, i32 6)
  %r7 = call i32 @upper(i32 -2147483643)
  %w7 = zext i32 %r7 to i64
  %b7 = call i32 @check(i64 %w7, i64 2147483653, i32 %b6, i32 7)
  %r8 = call i64 @two(i64 1, i64 2)
  %b8 = call i32 @check(i64 %r8, i64 2002, i32 %b7, i32 8)
  %r9 = call i64 @two(i64 2, i64 1)
  %b9 = call i32 @check(i64 %r9, i64 2004, i32 %b8, i32 9)
  %r10 = call i64 @two(i64 -3, i64 -3)
  %b10 = call i32 @check(i64 %r10, i64 -3008, i32 %b9, i32 10)
  %r11 = call i64 @two(i64 -9, i64 4)
  %b11 = call i32 @check(i64 %r11, i64 -7996, i32 %b10, i32 11)
  %r12 = call i1 @both(i32 3, i32 8)
  %w12 = zext i1 %r12 to i64
  %b12 = call i32 @check(i64 %w12, i64 0, i32 %b11, i32 12)
  %r13 = call i1 @both(i32 3, i32 9)
  %w13 = zext i1 %r13 to i64
  %b13 = call i32 @check(i64 %w13, i64 0, i32 %b12, i32 13)
  %r14 = call i1 @both(i32 4, i32 8)
  %w14 = zext i1 %r14 to i64
  %b14 = call i32 @check(i64 %w14, i64 1, i32 %b13, i32 14)
  %r15 = call i1 @both(i32 4, i32 9)
  %w15 = zext i1 %r15 to i64
  %b15 = call i32 @check(i64 %w15, i64 0, i32 %b14, i32 15)
  %r16 = call i1 @either(i32 3, i32 8)
  %w16 = zext i1 %r16 to i64
  %b16 = call i32 @check(i64 %w16, i64 1, i32 %b15, i32 16)
  %r17 = call i1 @either(i32 3, i32 9)
  %w17 = zext i1 %r17 to i64
  %b17 = call i32 @check(i64 %w17, i64 0, i32 %b16, i32 17)
  %r18 = call i1 @either(i32 4, i32 8)
  %w18 = zext i1 %r18 to i64
  %b18 = call i32 @check(i64 %w18, i64 1, i32 %b17, i32 18)
  %r19 = call i1 @either(i32 4, i32 9)
  %w19 = zext i1 %r19 to i64
  %b19 = call i32 @check(i64 %w19, i64 1, i32 %b18, i32 19)
  %r20 = call i1 @unless(i32 3, i32 8)
  %w20 = zext i1 %r20 to i64
  %b20 = call i32 @check(i64 %w20, i64 1, i32 %b19, i32 20)
  %r21 = call i1 @unless(i32 3, i32 9)
  %w21 = zext i1 %r21 to i64
  %b21 = call i32 @check(i64 %w21, i64 0, i32 %b20, i32 21)
  %r22 = call i1 @unless(i32 4, i32 8)
  %w22 = zext i1 %r22 to i64
  %b22 = call i32 @check(i64 %w22, i64 0, i32 %b21, i32 22)
  %r23 = call i1 @unless(i32 4, i32 9)
  %w23 = zext i1 %r23 to i64
  %b23 = call i32 @check(i64 %w23, i64 0, i32 %b22, i32 23)
  %r24 = call i32 @capped(i32 2147483647)
  %w24 = zext i32 %r24 to i64
  %b24 = call i32 @check(i64 %w24, i64 7, i32 %b23, i32 24)
  %r25 = call i32 @capped(i32 2147483646)
  %w25 = zext i32 %r25 to i64
  %b25 = call i32 @check(i64 %w25, i64 1, i32 %b24, i32 25)
  %r26 = call i32 @capped(i32 -5)
  %w26 = zext i32 %r26 to i64
  %b26 = call i32 @check(i64 %w26, i64 1, i32 %b25, i32 26)
  %r27 = call i32 @read(ptr null)
  %w27 = zext i32 %r27 to i64
  %b27 = call i32 @check(i64 %w27, i64 4294967295, i32 %b26, i32 27)
  %r28 = call i32 @read(ptr getelementptr (i8, ptr @cells, i64 8))
  %w28 = zext i32 %r28 to i64
  %b28 = call i32 @check(i64 %w28, i64 30, i32 %b27, i32 28)
  %r29 = call i32 @divide(i32 90, i32 0)
  %w29 = zext i32 %r29 to i64
  %b29 = call i32 @check(i64 %w29, i64 4294967295, i32 %b28, i32 29)
  %r30 = call i32 @divide(i32 90, i32 7)
  %w30 = zext i32 %r30 to i64
  %b30 = call i32 @check(i64 %w30, i64 12, i32 %b29, i32 30)
  %r31 = call i64 @walk(i32 5)
  %b31 = call i32 @check(i64 %r31, i64 416, i32 %b30, i32 31)
  %r32 = call i64 @walk(i32 25)
  %b32 = call i32 @check(i64 %r32, i64 216, i32 %b31, i32 32)
  %r33 = call i64 @walk(i32 40)
  %b33 = call i32 @check(i64 %r33, i64 0, i32 %b32, i32 33)
  %r34 = call i32 @meeting(i32 12, i32 1)
  %w34 = zext i32 %r34 to i64
  %b34 = call i32 @check(i64 %w34, i64 4812, i32 %b33, i32 34)
  %r35 = call i32 @meeting(i32 12, i32 2)
  %w35 = zext i32 %r35 to i64
  %b35 = call i32 @check(i64 %w35, i64 112, i32 %b34, i32 35)
  %r36 = call i32 @meeting(i32 5, i32 1)
  %w36 = zext i32 %r36 to i64
  %b36 = call i32 @check(i64 %w36, i64 1201, i32 %b35, i32 36)
  %r37 = call i32 @meeting(i32 5, i32 2)
  %w37 = zext i32 %r37 to i64
  %b37 = call i32 @check(i64 %w37, i64 302, i32 %b36, i32 37)
  ret i32 %b37
}
