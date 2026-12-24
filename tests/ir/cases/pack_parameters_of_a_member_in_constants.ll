target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?either@@YAAEBUNever@@_NAEBU1@1@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v55 = alloca i8, align 1
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v55, align 1
  store ptr %a1, ptr %v56, align 8
  store ptr %a2, ptr %v57, align 8
  %t1 = load i8, ptr %v55, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v56, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v57, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  ret ptr %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store i32 0, ptr %v60, align 4
  store i32 0, ptr %v61, align 4
  store ptr %v60, ptr %v62, align 8
  store ptr %v61, ptr %v63, align 8
  %t0 = mul nsw i32 100, 8
  %t1 = add nsw i32 38, %t0
  %t2 = trunc i64 32 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"?get@?$Chain@$0A@@@SAHU?$Token@$0A@@@@Z"(i8 %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i8, ptr %m1, align 1
  %t8 = call i32 @"?get@?$Chain@$06@@SAHU?$Token@$06@@@Z"(i8 %t7)
  %t9 = mul nsw i32 1000, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v63, align 8
  %t12 = load ptr, ptr %v62, align 8
  %t13 = call ptr @"?either@@YAAEBUNever@@_NAEBU1@1@Z"(i1 zeroext true, ptr %t12, ptr %t11)
  %t14 = load ptr, ptr %v62, align 8
  %t15 = icmp eq ptr %t13, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 100000, %t16
  %t18 = add nsw i32 %t10, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"?get@?$Chain@$0A@@@SAHU?$Token@$0A@@@@Z"(i8 %a0) comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v52, align 1
  ret i32 100
}

$"?get@?$Chain@$0A@@@SAHU?$Token@$0A@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Chain@$06@@SAHU?$Token@$06@@@Z"(i8 %a0) comdat {
L0:
  %v48 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v48, align 1
  ret i32 7
}

$"?get@?$Chain@$06@@SAHU?$Token@$06@@@Z" = comdat any

