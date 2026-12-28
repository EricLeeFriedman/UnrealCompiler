; "Hash = Table[(Hash ^ *Text++) & 255] ^ Hash >> 8" and what else a loop over the characters of a string has.
; The step of the pointer comes after its last use, so that there is one register for both.
; want: %v\d+ = load i16, ptr (%v\d+), align 2\n(.*\n)*?\s*%v\d+ = getelementptr inbounds i8, ptr \1, i64 2
; gone: = getelementptr inbounds i8, ptr (%v\d+), i64 2\n\s*%v\d+ = load i16, ptr \1,
; One address of the tables is there for all that are read in the loop (and one for the loop that fills them).
; count 2: freeze ptr @tables
; gone: getelementptr inbounds i8, ptr @tables
; A number that has no sign to move in needs no mask after it is shifted.
; gone: ashr
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@tables = global [3 x [256 x i32]] zeroinitializer, align 16
@text = constant [6 x i16] [i16 97, i16 578, i16 -3, i16 122, i16 48, i16 0], align 2

define i32 @hash(ptr %text) noinline {
entry:
  %first = load i16, ptr %text, align 2
  %none = icmp eq i16 %first, 0
  br i1 %none, label %done, label %loop
loop:
  %p = phi ptr [ %text, %entry ], [ %next, %loop ]
  %h = phi i32 [ -1, %entry ], [ %h4, %loop ]
  %next = getelementptr inbounds i8, ptr %p, i64 2
  %c = load i16, ptr %p, align 2
  %w = zext i16 %c to i32
  %x = xor i32 %h, %w
  %i1 = and i32 %x, 255
  %i1w = zext i32 %i1 to i64
  %a1 = getelementptr [256 x i32], ptr getelementptr inbounds (i8, ptr @tables, i64 1024), i64 0, i64 %i1w
  %t1 = load i32, ptr %a1, align 4
  %high = ashr i32 %w, 8
  %i2 = and i32 %high, 65535
  %i2w = zext i32 %i2 to i64
  %a2 = getelementptr [256 x i32], ptr getelementptr inbounds (i8, ptr @tables, i64 2048), i64 0, i64 %i2w
  %t2 = load i32, ptr %a2, align 4
  %s = lshr i32 %h, 24
  %i3w = zext i32 %s to i64
  %a3 = getelementptr [256 x i32], ptr @tables, i64 0, i64 %i3w
  %t3 = load i32, ptr %a3, align 4
  %h2 = xor i32 %t1, %t2
  %h3 = xor i32 %h2, %t3
  %h4 = add i32 %h3, %w
  %c2 = load i16, ptr %next, align 2
  %more = icmp ne i16 %c2, 0
  br i1 %more, label %loop, label %done
done:
  %r = phi i32 [ 0, %entry ], [ %h4, %loop ]
  ret i32 %r
}

define void @fill() noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %j, %loop ]
  %n = trunc i64 %i to i32
  %m = mul i32 %n, -1640531527
  %at = getelementptr i32, ptr @tables, i64 %i
  store i32 %m, ptr %at, align 4
  %j = add i64 %i, 1
  %more = icmp ult i64 %j, 768
  br i1 %more, label %loop, label %done
done:
  ret void
}

define i32 @main() {
  call void @fill()
  %h = call i32 @hash(ptr @text)
  %d = icmp ne i32 %h, 1084998172
  %r = zext i1 %d to i32
  ret i32 %r
}
