target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3PAHA" = dso_local global [11 x i32] [i32 4, i32 4, i32 4, i32 4, i32 1, i32 1, i32 1, i32 4, i32 4, i32 1, i32 1], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 0, ptr %v42, align 4
  store ptr @"?answers@@3PAHA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?answers@@3PAHA", i64 44
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v43, align 4
  %t6 = load i32, ptr %v42, align 4
  %t7 = mul nsw i32 %t6, 5
  %t8 = load i32, ptr %v43, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v42, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v42, align 4
  ret i32 %t12
}

