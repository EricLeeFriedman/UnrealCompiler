; A loop over an array whose access checks the index against the same count the loop's own test has just read. The loop calls
; something that may change the count, so the count is read in each round, but once, and the check is never made.
; gone: call void @failed
; count 3: icmp
; count 2: load i32, ptr
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

%array = type { ptr, i32, i32 }
@data = global [4 x i32] [i32 5, i32 7, i32 11, i32 13]
@some = global %array { ptr @data, i32 4, i32 4 }

declare void @llvm.trap()
define void @failed(i32 %index) noinline noreturn {
  call void @llvm.trap()
  unreachable
}

define linkonce_odr ptr @element(ptr %this, i32 %index) {
  %count = getelementptr inbounds %array, ptr %this, i32 0, i32 1
  %n = load i32, ptr %count, align 4
  %low = icmp sge i32 %index, 0
  br i1 %low, label %high, label %bad
high:
  %less = icmp slt i32 %index, %n
  br i1 %less, label %good, label %bad
bad:
  call void @failed(i32 %index)
  unreachable
good:
  %first = load ptr, ptr %this, align 8
  %at = sext i32 %index to i64
  %p = getelementptr inbounds i32, ptr %first, i64 %at
  ret ptr %p
}

define void @look() noinline {
  store i32 4, ptr getelementptr inbounds (%array, ptr @some, i32 0, i32 1)
  ret void
}

define i32 @find(ptr %a, i32 %what) noinline {
entry:
  %i = alloca i32, align 4
  store i32 0, ptr %i, align 4
  br label %head
head:
  %k = load i32, ptr %i, align 4
  %count = getelementptr inbounds %array, ptr %a, i32 0, i32 1
  %n = load i32, ptr %count, align 4
  %go = icmp slt i32 %k, %n
  br i1 %go, label %body, label %none
body:
  %k2 = load i32, ptr %i, align 4
  %p = call ptr @element(ptr %a, i32 %k2)
  %v = load volatile i32, ptr %p, align 4
  %is = icmp eq i32 %v, %what
  br i1 %is, label %found, label %next
next:
  call void @look()
  %k3 = load i32, ptr %i, align 4
  %more = add nsw i32 %k3, 1
  store i32 %more, ptr %i, align 4
  br label %head
found:
  %k4 = load i32, ptr %i, align 4
  ret i32 %k4
none:
  ret i32 -1
}

define i32 @main() {
  %a = call i32 @find(ptr @some, i32 11)
  %b = call i32 @find(ptr @some, i32 12)
  %c = mul i32 %a, 10
  %d = add i32 %c, %b
  %e = sub i32 %d, 19
  ret i32 %e
}
