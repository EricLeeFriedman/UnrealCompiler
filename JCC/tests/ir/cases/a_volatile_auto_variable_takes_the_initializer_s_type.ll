target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?p3@@3U?$Ph@$02@@B" = internal constant [1 x i8] c"\00", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v20 = alloca [1 x i8], align 1
  %v21 = alloca [1 x i8], align 1
  store i32 1, ptr %v17, align 4
  %t0 = load atomic volatile i32, ptr %v17 acquire, align 4
  store i32 %t0, ptr %v18, align 4
  store atomic volatile i32 5, ptr %v18 release, align 4
  %t1 = load atomic volatile i32, ptr %v17 acquire, align 4
  store i32 %t1, ptr %v19, align 4
  %t2 = load atomic volatile i32, ptr %v18 acquire, align 4
  %t3 = load atomic volatile i32, ptr %v19 acquire, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

