target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

define dso_local i32 @"?order@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v48 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = load i32, ptr %v46, align 4
  %t2 = icmp slt i32 %t0, %t1
  %t3 = icmp sgt i32 %t0, %t1
  %t4 = zext i1 %t2 to i8
  %t5 = zext i1 %t3 to i8
  %t6 = sub i8 %t5, %t4
  store i8 %t6, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v48, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v48, i64 1, i1 false)
  %t7 = load i8, ptr %m1, align 1
  %t8 = call zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %t7, i32 0)
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v48, i64 1, i1 false)
  %t9 = load i8, ptr %m2, align 1
  %t10 = call zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %t9, i32 0)
  br i1 %t10, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t11 = phi i32 [ 3, %L4 ], [ 2, %L5 ]
  br label %L3
L3:
  %t12 = phi i32 [ 1, %L1 ], [ %t11, %L6 ]
  ret i32 %t12
}

define dso_local i32 @"?ptrs@@YAHPEBH0@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v52 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load ptr, ptr %v50, align 8
  %t2 = icmp ult ptr %t0, %t1
  %t3 = icmp ugt ptr %t0, %t1
  %t4 = zext i1 %t2 to i8
  %t5 = zext i1 %t3 to i8
  %t6 = sub i8 %t5, %t4
  store i8 %t6, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m0, i64 1, i1 false)
  %t7 = load i8, ptr %v52, align 1
  %t8 = sext i8 %t7 to i32
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v54 = alloca [16 x i8], align 8
  %v55 = alloca [16 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  %v57 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v54, i8 0, i64 16, i1 false)
  store i32 5, ptr %v54, align 4
  %t0 = getelementptr inbounds i8, ptr %v54, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 8, i1 false)
  %t1 = sext i32 10 to i64
  store i64 %t1, ptr %t0, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 16, i1 false)
  store i32 7, ptr %v55, align 4
  %t2 = getelementptr inbounds i8, ptr %v55, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 8, i1 false)
  %t3 = sext i32 10 to i64
  store i64 %t3, ptr %t2, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 16, i1 false)
  store i32 1, ptr %v56, align 4
  %t4 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 8, i1 false)
  %t5 = sext i32 20 to i64
  store i64 %t5, ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 8, i1 false)
  store i32 0, ptr %v57, align 4
  %t6 = getelementptr inbounds i8, ptr %v57, i64 4
  store i32 0, ptr %t6, align 4
  %t7 = call i32 @"?order@@YAHHH@Z"(i32 1, i32 2)
  %t8 = call i32 @"?order@@YAHHH@Z"(i32 2, i32 2)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?order@@YAHHH@Z"(i32 3, i32 2)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUCode@@0@Z"(ptr %v54, ptr %v55)
  store i8 %t14, ptr %m0, align 1
  %t15 = load i8, ptr %m0, align 1
  %t16 = call zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %t15, i32 0)
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t13, %t18
  %t20 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUCode@@0@Z"(ptr %v55, ptr %v54)
  store i8 %t20, ptr %m1, align 1
  %t21 = load i8, ptr %m1, align 1
  %t22 = call zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %t21, i32 0)
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 2000
  %t25 = add nsw i32 %t19, %t24
  %t26 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUCode@@0@Z"(ptr %v56, ptr %v54)
  store i8 %t26, ptr %m2, align 1
  %t27 = load i8, ptr %m2, align 1
  %t28 = call zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %t27, i32 0)
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 4000
  %t31 = add nsw i32 %t25, %t30
  %t32 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUCode@@0@Z"(ptr %v54, ptr %v54)
  store i8 %t32, ptr %m3, align 1
  %t33 = load i8, ptr %m3, align 1
  %t34 = call zeroext i1 @"??8std@@YA_NUstrong_ordering@0@H@Z"(i8 %t33, i32 0)
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 %t35, 8000
  %t37 = add nsw i32 %t31, %t36
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %v57, i64 %t39
  %t41 = sext i32 1 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %v57, i64 %t42
  %t44 = call i32 @"?ptrs@@YAHPEBH0@Z"(ptr %t40, ptr %t43)
  %t45 = add nsw i32 %t44, 2
  %t46 = mul nsw i32 %t45, 10000
  %t47 = add nsw i32 %t37, %t46
  %t48 = sub nsw i32 0, 1
  %t49 = call i32 @"?order@@YAHHH@Z"(i32 %t48, i32 1)
  %t50 = call i32 @"?order@@YAHHH@Z"(i32 1, i32 7)
  %t51 = add nsw i32 %t49, %t50
  %t52 = mul nsw i32 %t51, 100000
  %t53 = add nsw i32 %t47, %t52
  ret i32 %t53
}

define linkonce_odr dso_local zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v22 = alloca [1 x i8], align 1
  %v23 = alloca i32, align 4
  store i8 %a0, ptr %v22, align 1
  store i32 %a1, ptr %v23, align 4
  %t0 = load i8, ptr %v22, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp slt i32 %t1, 0
  ret i1 %t2
}

$"??Mstd@@YA_NUstrong_ordering@0@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  store i8 %a0, ptr %v25, align 1
  store i32 %a1, ptr %v26, align 4
  %t0 = load i8, ptr %v25, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp sgt i32 %t1, 0
  ret i1 %t2
}

$"??Ostd@@YA_NUstrong_ordering@0@H@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA?AUstrong_ordering@std@@AEBUCode@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v44 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @"??__MCat@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %v44, ptr %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v44, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call zeroext i1 @"??8std@@YA_NUstrong_ordering@0@H@Z"(i8 %t4, i32 0)
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v44, i64 1, i1 false)
  %t7 = load i8, ptr %m1, align 1
  ret i8 %t7
L2:
  %t8 = load ptr, ptr %v41, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v42, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp slt i32 %t9, %t11
  %t13 = icmp sgt i32 %t9, %t11
  %t14 = zext i1 %t12 to i8
  %t15 = zext i1 %t13 to i8
  %t16 = sub i8 %t15, %t14
  store i8 %t16, ptr %m3, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t17 = load i8, ptr %m2, align 1
  ret i8 %t17
}

$"??__M@YA?AUstrong_ordering@std@@AEBUCode@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8std@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v19 = alloca [1 x i8], align 1
  %v20 = alloca i32, align 4
  store i8 %a0, ptr %v19, align 1
  store i32 %a1, ptr %v20, align 4
  %t0 = load i8, ptr %v19, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"??8std@@YA_NUstrong_ordering@0@H@Z" = comdat any

define linkonce_odr dso_local void @"??__MCat@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = icmp ult i64 %t1, %t3
  %t5 = icmp ugt i64 %t1, %t3
  %t6 = zext i1 %t4 to i8
  %t7 = zext i1 %t5 to i8
  %t8 = sub i8 %t7, %t6
  store i8 %t8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??__MCat@@QEBA?AUstrong_ordering@std@@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

