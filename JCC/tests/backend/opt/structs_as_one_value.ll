; expect: 0
; A slot that is loaded or stored as a whole struct, as at the end of a function that returns one, becomes values, one for
; each member. What is between the members, and what other uses overlap them, stays right.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@text = internal constant [4 x i8] c"abc\00"
@words = internal global [2 x i64] [i64 81985529216486895, i64 -81985529216486896], align 16

define i64 @view(ptr %p, i64 %n, i1 %c) noinline {
entry:
  %s = alloca { ptr, i64 }, align 8
  br i1 %c, label %a, label %b
a:
  store ptr %p, ptr %s, align 8
  %l = getelementptr inbounds { ptr, i64 }, ptr %s, i32 0, i32 1
  store i64 %n, ptr %l, align 8
  br label %join
b:
  store ptr @text, ptr %s, align 8
  %m = getelementptr inbounds { ptr, i64 }, ptr %s, i32 0, i32 1
  store i64 3, ptr %m, align 8
  br label %join
join:
  %v = load { ptr, i64 }, ptr %s, align 8
  %x = extractvalue { ptr, i64 } %v, 0
  %y = extractvalue { ptr, i64 } %v, 1
  %z = load i8, ptr %x, align 1
  %w = zext i8 %z to i64
  %r = add i64 %w, %y
  ret i64 %r
}

; Stored as one, read by its members, and one member written over.
define i32 @stored({ i32, i8, i32 } %v, i32 %n) noinline {
  %s = alloca { i32, i8, i32 }, align 4
  store { i32, i8, i32 } %v, ptr %s, align 4
  %q = getelementptr inbounds { i32, i8, i32 }, ptr %s, i32 0, i32 2
  store i32 %n, ptr %q, align 4
  %a = load i32, ptr %s, align 4
  %p = getelementptr inbounds i8, ptr %s, i64 4
  %b = load i8, ptr %p, align 4
  %c = load i32, ptr %q, align 4
  %d = zext i8 %b to i32
  %e = mul i32 %a, 100
  %f = mul i32 %d, 10
  %g = add i32 %e, %f
  %h = add i32 %g, %c
  ret i32 %h
}

; Bytes that come from memory, read as members of other sizes, and as an array.
define i32 @overlapping() noinline {
  %s = alloca [16 x i8], align 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %s, ptr align 16 @words, i64 16, i1 false)
  %v = load { i32, i16, i64 }, ptr %s, align 8
  %a = extractvalue { i32, i16, i64 } %v, 0
  %b = extractvalue { i32, i16, i64 } %v, 1
  %c = extractvalue { i32, i16, i64 } %v, 2
  %w = load [2 x i64], ptr %s, align 8
  %d = extractvalue [2 x i64] %w, 1
  %f1 = icmp ne i32 %a, -1985229329
  %f2 = icmp ne i16 %b, 17767
  %f3 = icmp ne i64 %c, -81985529216486896
  %f4 = icmp ne i64 %d, %c
  %o1 = or i1 %f1, %f2
  %o2 = or i1 %f3, %f4
  %o = or i1 %o1, %o2
  %r = zext i1 %o to i32
  ret i32 %r
}

; Copied between slots, and returned.
define { i32, float } @copied(i32 %i, float %x) noinline {
  %s = alloca { i32, float }, align 8
  %t = alloca { i32, float }, align 8
  %v = insertvalue { i32, float } undef, i32 %i, 0
  %w = insertvalue { i32, float } %v, float %x, 1
  store { i32, float } %w, ptr %s, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t, ptr align 8 %s, i64 8, i1 false)
  %both = load i64, ptr %t, align 8
  %more = add i64 %both, 1
  store i64 %more, ptr %t, align 8
  %r = load { i32, float }, ptr %t, align 4
  ret { i32, float } %r
}

define i64 @zero(i64 %n) noinline {
  %s = alloca { i64, i64 }, align 8
  store { i64, i64 } zeroinitializer, ptr %s, align 8
  %p = getelementptr inbounds i8, ptr %s, i64 8
  store i64 %n, ptr %p, align 8
  %v = load { i64, i64 }, ptr %s, align 8
  %a = extractvalue { i64, i64 } %v, 0
  %b = extractvalue { i64, i64 } %v, 1
  %c = sub i64 %a, %b
  ret i64 %c
}

; (Constants with numbers in them stay in memory.)
define i64 @constants(i64 %n) noinline {
  %s = alloca { i64, i64 }, align 8
  store { i64, i64 } zeroinitializer, ptr %s, align 8
  %p = getelementptr inbounds i8, ptr %s, i64 8
  store i64 %n, ptr %p, align 8
  %v = load { i64, i64 }, ptr %s, align 8
  store { i64, i64 } { i64 4, i64 5 }, ptr %s, align 8
  %u = load i64, ptr %s, align 8
  %a = extractvalue { i64, i64 } %v, 0
  %b = extractvalue { i64, i64 } %v, 1
  %c = add i64 %a, %b
  %d = add i64 %c, %u
  ret i64 %d
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

define i32 @main() {
  %v1 = call i64 @view(ptr getelementptr (i8, ptr @text, i64 1), i64 5, i1 true)
  %v2 = call i64 @view(ptr null, i64 5, i1 false)
  %f1 = icmp ne i64 %v1, 103
  %f2 = icmp ne i64 %v2, 100
  %s1 = insertvalue { i32, i8, i32 } undef, i32 3, 0
  %s2 = insertvalue { i32, i8, i32 } %s1, i8 4, 1
  %s3 = insertvalue { i32, i8, i32 } %s2, i32 99, 2
  %v3 = call i32 @stored({ i32, i8, i32 } %s3, i32 5)
  %f3 = icmp ne i32 %v3, 345
  %v4 = call i32 @overlapping()
  %f4 = icmp ne i32 %v4, 0
  %v5 = call { i32, float } @copied(i32 6, float 2.0)
  %v6 = extractvalue { i32, float } %v5, 0
  %v7 = extractvalue { i32, float } %v5, 1
  %f5 = icmp ne i32 %v6, 7
  %f6 = fcmp une float %v7, 2.0
  %v8 = call i64 @constants(i64 9)
  %v9 = call i64 @zero(i64 9)
  %va = add i64 %v8, %v9
  %f7 = icmp ne i64 %va, 4
  %g1 = select i1 %f1, i32 1, i32 0
  %g2 = select i1 %f2, i32 2, i32 %g1
  %g3 = select i1 %f3, i32 3, i32 %g2
  %g4 = select i1 %f4, i32 4, i32 %g3
  %g5 = select i1 %f5, i32 5, i32 %g4
  %g6 = select i1 %f6, i32 6, i32 %g5
  %g7 = select i1 %f7, i32 7, i32 %g6
  ret i32 %g7
}
