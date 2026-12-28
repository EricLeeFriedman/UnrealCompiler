target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  %v32 = alloca [8 x i8], align 8
  %v37 = alloca i32, align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca [64 x i8], align 1
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store float 0x3FF0000000000000, ptr %v29, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v32, align 8
  %t1 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 3, ptr %t1, align 4
  store i32 4, ptr %v32, align 4
  store i32 5, ptr %v37, align 4
  %t2 = call ptr @"??$As@PEBH@@YAPEBHPEBX@Z"(ptr %v37)
  store ptr %t2, ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v39, i8 0, i64 64, i1 false)
  %t3 = sext i32 16 to i64
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr %v39, i64 %t4
  %t6 = call ptr @"??$AlignTop@PEBD@@YAPEBDPEBX_K@Z"(ptr %t5, i64 %t3)
  store ptr %t6, ptr %v40, align 8
  %t7 = load ptr, ptr %v40, align 8
  %t8 = icmp ugt ptr %t7, %v39
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load ptr, ptr %v40, align 8
  %t10 = ptrtoint ptr %t9 to i64
  %t11 = sext i32 15 to i64
  %t12 = and i64 %t10, %t11
  %t13 = sext i32 0 to i64
  %t14 = icmp eq i64 %t12, %t13
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  br i1 %t15, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t16 = phi i32 [ 1, %L3 ], [ 0, %L4 ]
  store i32 %t16, ptr %v41, align 4
  %t17 = load i32, ptr %v29, align 4
  %t18 = icmp eq i32 %t17, 1065353216
  br i1 %t18, label %L6, label %L7
L6:
  br label %L8
L7:
  br label %L8
L8:
  %t19 = phi i32 [ 1, %L6 ], [ 0, %L7 ]
  %t20 = load ptr, ptr %v38, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t19, %t22
  %t24 = load i32, ptr %v41, align 4
  %t25 = mul nsw i32 %t24, 100
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i64, ptr %v32, align 8
  %t28 = sext i32 32 to i64
  %t29 = ashr i64 %t27, %t28
  %t30 = trunc i64 %t29 to i32
  %t31 = mul nsw i32 %t30, 1000
  %t32 = add nsw i32 %t26, %t31
  %t33 = load i64, ptr %v32, align 8
  %t34 = sext i32 255 to i64
  %t35 = and i64 %t33, %t34
  %t36 = trunc i64 %t35 to i32
  %t37 = mul nsw i32 %t36, 10000
  %t38 = add nsw i32 %t32, %t37
  ret i32 %t38
}

define linkonce_odr dso_local ptr @"??$As@PEBH@@YAPEBHPEBX@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v16 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  store ptr %t0, ptr %v16, align 8
  %t1 = load ptr, ptr %v16, align 8
  ret ptr %t1
}

$"??$As@PEBH@@YAPEBHPEBX@Z" = comdat any

define linkonce_odr dso_local ptr @"??$AlignTop@PEBD@@YAPEBDPEBX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i64, align 8
  %v24 = alloca [8 x i8], align 8
  %v27 = alloca i64, align 8
  store ptr %a0, ptr %v20, align 8
  store i64 %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v20, align 8
  store ptr %t0, ptr %v24, align 8
  %t1 = load i64, ptr %v21, align 8
  %t2 = zext i32 1 to i64
  %t3 = sub i64 %t1, %t2
  store i64 %t3, ptr %v27, align 8
  %t4 = load i64, ptr %v27, align 8
  %t5 = load i64, ptr %v24, align 8
  %t6 = add i64 %t5, %t4
  store i64 %t6, ptr %v24, align 8
  %t7 = load i64, ptr %v27, align 8
  %t8 = xor i64 %t7, -1
  %t9 = load i64, ptr %v24, align 8
  %t10 = and i64 %t9, %t8
  store i64 %t10, ptr %v24, align 8
  %t11 = load ptr, ptr %v24, align 8
  %t12 = call ptr @"??$As@PEBD@@YAPEBDPEBX@Z"(ptr %t11)
  ret ptr %t12
}

$"??$AlignTop@PEBD@@YAPEBDPEBX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??$As@PEBD@@YAPEBDPEBX@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v16 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  store ptr %t0, ptr %v16, align 8
  %t1 = load ptr, ptr %v16, align 8
  ret ptr %t1
}

$"??$As@PEBD@@YAPEBDPEBX@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

