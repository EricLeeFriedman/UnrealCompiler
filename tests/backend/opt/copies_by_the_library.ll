; The C library's memcpy, memmove and memset of a small known size, once it is known: no call, what overlaps is right, and the
; result is still where it was copied to. A round compares with the same done byte by byte. The exit status is the size that failed.
; gone: call ptr @mem(cpy|move|set)\(ptr %(at|to|p), ptr
; count 1: call ptr @memcpy
; want: load i32, ptr %v1, align 1
target triple = "x86_64-pc-windows-msvc"
@a = internal global [96 x i8] zeroinitializer
@b = internal global [96 x i8] zeroinitializer
declare ptr @memcpy(ptr, ptr, i64)
declare ptr @memmove(ptr, ptr, i64)
declare ptr @memset(ptr, i32, i64)

define internal void @fill(ptr %to) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %n, %loop ]
  %x = mul i64 %i, 37
  %c = trunc i64 %x to i8
  %p = getelementptr i8, ptr %to, i64 %i
  store volatile i8 %c, ptr %p
  %n = add i64 %i, 1
  %e = icmp eq i64 %n, 96
  br i1 %e, label %done, label %loop
done:
  ret void
}
; What memmove does, last byte first when it goes up.
define internal void @move(ptr %to, ptr %from, i64 %size) noinline {
entry:
  %up = icmp ugt ptr %to, %from
  %none = icmp eq i64 %size, 0
  br i1 %none, label %done, label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %n, %loop ]
  %last = sub i64 %size, 1
  %back = sub i64 %last, %i
  %k = select i1 %up, i64 %back, i64 %i
  %f = getelementptr i8, ptr %from, i64 %k
  %t = getelementptr i8, ptr %to, i64 %k
  %x = load volatile i8, ptr %f
  store volatile i8 %x, ptr %t
  %n = add i64 %i, 1
  %e = icmp eq i64 %n, %size
  br i1 %e, label %done, label %loop
done:
  ret void
}
define internal void @set(ptr %to, i8 %x, i64 %size) noinline {
entry:
  %none = icmp eq i64 %size, 0
  br i1 %none, label %done, label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %n, %loop ]
  %t = getelementptr i8, ptr %to, i64 %i
  store volatile i8 %x, ptr %t
  %n = add i64 %i, 1
  %e = icmp eq i64 %n, %size
  br i1 %e, label %done, label %loop
done:
  ret void
}
define internal i1 @same() noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %n, %next ]
  %p = getelementptr i8, ptr @a, i64 %i
  %q = getelementptr i8, ptr @b, i64 %i
  %x = load volatile i8, ptr %p
  %y = load volatile i8, ptr %q
  %c = icmp eq i8 %x, %y
  br i1 %c, label %next, label %no
next:
  %n = add i64 %i, 1
  %e = icmp eq i64 %n, 96
  br i1 %e, label %yes, label %loop
yes:
  ret i1 true
no:
  ret i1 false
}
define internal ptr @copy(ptr %to, ptr %from, i64 %size) alwaysinline {
  %r = call ptr @memcpy(ptr %to, ptr %from, i64 %size)
  ret ptr %r
}
; The four bytes are read as a number.
define internal i32 @number(ptr %p) noinline {
  %v = alloca i32
  %r = call ptr @copy(ptr %v, ptr %p, i64 4)
  %x = load i32, ptr %r
  ret i32 %x
}
; A size that is not known is for the library.
define internal ptr @any(ptr %to, ptr %from, i64 %size) noinline {
  %r = call ptr @memcpy(ptr %to, ptr %from, i64 %size)
  %q = getelementptr i8, ptr %r, i64 1
  ret ptr %q
}
define internal i1 @round0(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 0)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 0)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 0)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 0)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 0)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 0)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 0)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 0)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 0)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 0)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round1(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 1)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 1)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 1)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 1)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 0)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 1)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 1)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 1)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 1)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 0)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round2(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 2)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 2)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 2)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 2)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 1)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 2)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 2)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 2)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 2)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 1)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round3(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 3)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 3)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 3)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 3)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 1)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 3)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 3)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 3)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 3)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 1)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round5(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 5)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 5)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 5)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 5)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 2)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 5)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 5)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 5)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 5)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 2)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round8(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 8)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 8)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 8)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 8)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 4)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 8)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 8)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 8)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 8)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 4)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round11(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 11)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 11)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 11)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 11)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 5)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 11)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 11)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 11)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 11)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 5)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round16(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 16)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 16)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 16)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 16)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 8)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 16)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 16)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 16)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 16)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 8)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round17(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 17)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 17)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 17)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 17)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 8)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 17)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 17)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 17)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 17)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 8)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round29(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 29)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 29)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 29)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 29)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 14)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 29)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 29)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 29)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 29)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 14)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define internal i1 @round32(ptr %at) noinline {
  call void @fill(ptr @a)
  call void @fill(ptr @b)
  %up = getelementptr i8, ptr %at, i64 3
  %down = getelementptr i8, ptr %at, i64 -5
  %far = getelementptr i8, ptr %at, i64 40
  %r1 = call ptr @memmove(ptr %up, ptr %at, i64 32)
  %r2 = call ptr @memmove(ptr %down, ptr %at, i64 32)
  %r3 = call ptr @copy(ptr %far, ptr %at, i64 32)
  %r4 = call ptr @memset(ptr %at, i32 346, i64 32)
  %r5 = call ptr @memset(ptr %r3, i32 0, i64 16)
  call void @move(ptr getelementptr (i8, ptr @b, i64 11), ptr getelementptr (i8, ptr @b, i64 8), i64 32)
  call void @move(ptr getelementptr (i8, ptr @b, i64 3), ptr getelementptr (i8, ptr @b, i64 8), i64 32)
  call void @move(ptr getelementptr (i8, ptr @b, i64 48), ptr getelementptr (i8, ptr @b, i64 8), i64 32)
  call void @set(ptr getelementptr (i8, ptr @b, i64 8), i8 90, i64 32)
  call void @set(ptr getelementptr (i8, ptr @b, i64 48), i8 0, i64 16)
  %s = call i1 @same()
  %c1 = icmp eq ptr %r1, %up
  %c2 = icmp eq ptr %r4, %at
  %c3 = and i1 %c1, %c2
  %c4 = and i1 %s, %c3
  ret i1 %c4
}
define i32 @main() {
  %c0 = call i1 @round0(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c0, label %ok0, label %bad0
bad0:
  ret i32 100
ok0:
  %c1 = call i1 @round1(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c1, label %ok1, label %bad1
bad1:
  ret i32 101
ok1:
  %c2 = call i1 @round2(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c2, label %ok2, label %bad2
bad2:
  ret i32 102
ok2:
  %c3 = call i1 @round3(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c3, label %ok3, label %bad3
bad3:
  ret i32 103
ok3:
  %c5 = call i1 @round5(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c5, label %ok5, label %bad5
bad5:
  ret i32 105
ok5:
  %c8 = call i1 @round8(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c8, label %ok8, label %bad8
bad8:
  ret i32 108
ok8:
  %c11 = call i1 @round11(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c11, label %ok11, label %bad11
bad11:
  ret i32 111
ok11:
  %c16 = call i1 @round16(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c16, label %ok16, label %bad16
bad16:
  ret i32 116
ok16:
  %c17 = call i1 @round17(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c17, label %ok17, label %bad17
bad17:
  ret i32 117
ok17:
  %c29 = call i1 @round29(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c29, label %ok29, label %bad29
bad29:
  ret i32 129
ok29:
  %c32 = call i1 @round32(ptr getelementptr (i8, ptr @a, i64 8))
  br i1 %c32, label %ok32, label %bad32
bad32:
  ret i32 132
ok32:
  call void @fill(ptr @a)
  %x = call i32 @number(ptr @a)
  %y = call ptr @any(ptr @b, ptr @a, i64 96)
  %s = call i1 @same()
  %w = icmp eq i32 %x, 1867130112
  %z = icmp eq ptr %y, getelementptr (i8, ptr @b, i64 1)
  %w1 = and i1 %w, %z
  %w2 = and i1 %w1, %s
  %e = select i1 %w2, i32 0, i32 1
  ret i32 %e
}
