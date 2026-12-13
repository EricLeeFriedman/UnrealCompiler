target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 4, i1 false)
  store i32 1, ptr %v37, align 4
  %t1 = call i32 @"??$Add@UAF@@@@YAHAEAUAF@@M@Z"(ptr %v36, float 0x4000000000000000)
  %t2 = call i32 @"??$Add@UAI@@@@YAHAEAUAI@@M@Z"(ptr %v37, float 0x4008000000000000)
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load float, ptr %v36, align 4
  %t6 = fptosi float %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = load i32, ptr %v37, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$direct@UAF@@@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"??$direct@UAI@@@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 3
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$Add@UAF@@@@YAHAEAUAF@@M@Z"(ptr %a0, float %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca float, align 4
  %v25 = alloca i8, align 1
  store ptr %a0, ptr %v21, align 8
  store float %a1, ptr %v22, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v25, align 1
  %t1 = load ptr, ptr %v21, align 8
  %t2 = load float, ptr %v22, align 4
  %t3 = call float @"?fetch_add@AF@@QEAAMM@Z"(ptr %t1, float %t2)
  ret i32 1
}

$"??$Add@UAF@@@@YAHAEAUAF@@M@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Add@UAI@@@@YAHAEAUAI@@M@Z"(ptr %a0, float %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca float, align 4
  %v25 = alloca i8, align 1
  store ptr %a0, ptr %v21, align 8
  store float %a1, ptr %v22, align 4
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v25, align 1
  %t1 = load float, ptr %v22, align 4
  %t2 = fptosi float %t1 to i32
  %t3 = load ptr, ptr %v21, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret i32 2
}

$"??$Add@UAI@@@@YAHAEAUAI@@M@Z" = comdat any

define linkonce_odr dso_local i32 @"??$direct@UAF@@@@YAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  ret i32 %t0
}

$"??$direct@UAF@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$direct@UAI@@@@YAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 10, %L1 ], [ 20, %L2 ]
  ret i32 %t0
}

$"??$direct@UAI@@@@YAHXZ" = comdat any

define linkonce_odr dso_local float @"?fetch_add@AF@@QEAAMM@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca float, align 4
  %v16 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  store float %t1, ptr %v16, align 4
  %t2 = load float, ptr %v14, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load float, ptr %t3, align 4
  %t5 = fadd float %t4, %t2
  store float %t5, ptr %t3, align 4
  %t6 = load float, ptr %v16, align 4
  ret float %t6
}

$"?fetch_add@AF@@QEAAMM@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

