target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?Check@H@@YA_NAEBH_N1PEAH@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, ptr %a3) {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca i8, align 1
  %v20 = alloca i8, align 1
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v19, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v20, align 1
  store ptr %a3, ptr %v21, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i8, ptr %v19, align 1
  %t6 = trunc i8 %t5 to i1
  %t7 = xor i1 %t6, true
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load i8, ptr %v20, align 1
  %t10 = trunc i8 %t9 to i1
  br label %L4
L4:
  %t11 = phi i1 [ false, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = load ptr, ptr %v21, align 8
  %t13 = icmp eq ptr %t12, null
  br label %L6
L6:
  %t14 = phi i1 [ false, %L4 ], [ %t13, %L5 ]
  ret i1 %t14
}

define dso_local i32 @"?Scale@S@@SAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  store i32 2, ptr %v32, align 4
  %t0 = call zeroext i1 @"?Check@H@@YA_NAEBH_N1PEAH@Z"(ptr %v32, i1 zeroext false, i1 zeroext true, ptr null)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = call i32 @"?Scale@S@@SAHHH@Z"(i32 5, i32 3)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

