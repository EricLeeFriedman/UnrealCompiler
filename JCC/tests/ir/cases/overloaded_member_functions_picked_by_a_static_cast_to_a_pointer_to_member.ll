target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Twice@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?Twice@@YAHJ@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 1, ptr %v32, align 4
  store ptr @"?Change@Domain@@QEAA_NHAEBH@Z", ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store i32 4, ptr %m0, align 4
  %t1 = call zeroext i1 %t0(ptr %v32, i32 3, ptr %m0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v32, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ %t2, %L1 ], [ 0, %L2 ]
  store i32 %t3, ptr %v36, align 4
  %t4 = trunc i32 2 to i16
  %t5 = call zeroext i1 @"??$Apply@P8Domain@@EAA_NHF@ZHF@@YA_NAEAUDomain@@P80@EAA_NHF@ZHF@Z"(ptr %v32, ptr @"?Change@Domain@@QEAA_NHF@Z", i32 10, i16 %t4)
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  %t6 = load i32, ptr %v32, align 4
  br label %L6
L6:
  %t7 = phi i32 [ 100, %L4 ], [ %t6, %L5 ]
  %t8 = load i32, ptr %v36, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v36, align 4
  store ptr @"?Twice@@YAHJ@Z", ptr %v40, align 8
  %t10 = load i32, ptr %v36, align 4
  %t11 = load ptr, ptr %v40, align 8
  %t12 = call i32 %t11(i32 5)
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?Twice@@YAHH@Z"(i32 1)
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local zeroext i1 @"?Change@Domain@@QEAA_NHAEBH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  store ptr %a1, ptr %v15, align 8
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %v15, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  ret i1 true
}

$"?Change@Domain@@QEAA_NHAEBH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Change@Domain@@QEAA_NHF@Z"(ptr %this, i32 %a0, i16 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  store i16 %a1, ptr %v18, align 2
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i16, ptr %v18, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = sub nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  ret i1 false
}

$"?Change@Domain@@QEAA_NHF@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Apply@P8Domain@@EAA_NHF@ZHF@@YA_NAEAUDomain@@P80@EAA_NHF@ZHF@Z"(ptr %a0, ptr %a1, i32 %a2, i16 %a3) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i16, align 2
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  store i32 %a2, ptr %v44, align 4
  store i16 %a3, ptr %v45, align 2
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i16, ptr %v45, align 2
  %t3 = load i32, ptr %v44, align 4
  %t4 = call zeroext i1 %t1(ptr %t0, i32 %t3, i16 %t2)
  ret i1 %t4
}

$"??$Apply@P8Domain@@EAA_NHF@ZHF@@YA_NAEAUDomain@@P80@EAA_NHF@ZHF@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

