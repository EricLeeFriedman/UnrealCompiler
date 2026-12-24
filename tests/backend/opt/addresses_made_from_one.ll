; The distance between two addresses made from one, and whether they are the same, are known from what was added.
; gone: ptrtoint
; gone: icmp eq ptr
; gone: icmp ne ptr
; gone: call void @wrong
; count 1: ashr
; count 4: shl
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@numbers = internal global [8 x i32] zeroinitializer
@three = internal global i64 3
@zero = internal global i64 0
@failed = internal global i32 0

define internal void @wrong() noinline {
  store volatile i32 1, ptr @failed
  ret void
}

define internal void @same(i64 %a, i64 %b) noinline {
  %c = icmp eq i64 %a, %b
  br i1 %c, label %yes, label %no
no:
  store volatile i32 1, ptr @failed
  ret void
yes:
  ret void
}

define internal void @is(i1 %a, i1 %b) noinline {
  %c = icmp eq i1 %a, %b
  br i1 %c, label %yes, label %no
no:
  store volatile i32 1, ptr @failed
  ret void
yes:
  ret void
}

define dso_local i32 @main() {
entry:
  %list = alloca [5 x i32], align 4
  call void @llvm.memset.p0.i64(ptr %list, i8 0, i64 20, i1 true)
  %three = load volatile i64, ptr @three
  %zero = load volatile i64, ptr @zero
  ; The length of a list written in the code.
  %end = getelementptr inbounds i32, ptr %list, i64 5
  %e = ptrtoint ptr %end to i64
  %b = ptrtoint ptr %list to i64
  %bytes = sub i64 %e, %b
  %count = ashr exact i64 %bytes, 2
  %some = icmp ne i64 %count, 5
  br i1 %some, label %bad, label %known
bad:
  call void @wrong()
  br label %known
known:
  ; A length that is only known when it runs is the number that was added.
  %at = getelementptr inbounds i32, ptr @numbers, i64 %three
  %x = ptrtoint ptr %at to i64
  %y = ptrtoint ptr @numbers to i64
  %d = sub i64 %x, %y
  %n = ashr exact i64 %d, 2
  call void @same(i64 %n, i64 3)
  call void @same(i64 %d, i64 12)
  ; Nothing says that this does not go around: the number is not what comes back.
  %huge = shl i64 %three, 62
  %down = ashr i64 %huge, 62
  call void @same(i64 %down, i64 -1)
  ; The same address by two ways, and others.
  %one = getelementptr inbounds i8, ptr %at, i64 4
  %two = getelementptr inbounds i32, ptr @numbers, i64 1
  %three.more = getelementptr inbounds i32, ptr %two, i64 %three
  %equal = icmp eq ptr %one, %three.more
  call void @is(i1 %equal, i1 true)
  %empty = icmp eq ptr %at, @numbers
  call void @is(i1 %empty, i1 false)
  %none = getelementptr inbounds i32, ptr @numbers, i64 %zero
  %nothing = icmp eq ptr %none, @numbers
  call void @is(i1 %nothing, i1 true)
  %differ = icmp ne ptr %none, %at
  call void @is(i1 %differ, i1 true)
  ; What was added and taken away, and the other way around.
  %plus = add i64 %three, %zero
  %minus = sub i64 %plus, %zero
  call void @same(i64 %minus, i64 3)
  %less = sub i64 %three, %d
  %back = add i64 %less, %d
  call void @same(i64 %back, i64 3)
  %rest = sub i64 %three, %less
  call void @same(i64 %rest, i64 12)
  ; A number times four is zero when the number is, if it was widened; and not if it may go around.
  %cut = trunc i64 %three to i32
  %wide = sext i32 %cut to i64
  %times = shl i64 %wide, 2
  %isnot = icmp eq i64 %times, 0
  call void @is(i1 %isnot, i1 false)
  %top = shl i64 %three, 63
  %lost = shl i64 %top, 1
  %gone = icmp eq i64 %lost, 0
  call void @is(i1 %gone, i1 true)
  %r = load volatile i32, ptr @failed
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1 immarg)
