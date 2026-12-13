target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 0, ptr %v31, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v32, align 1
  %t1 = call i32 @"??$add@UA@@@@YAHAEAUA@@M@Z"(ptr %v30, float 0x4008000000000000)
  %t2 = call i32 @"??$add@UB@@@@YAHAEAUB@@M@Z"(ptr %v31, float 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v30, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v31, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i8, ptr %v32, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$add@UA@@@@YAHAEAUA@@M@Z"(ptr %a0, float %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca float, align 4
  %v24 = alloca i8, align 1
  store ptr %a0, ptr %v20, align 8
  store float %a1, ptr %v21, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v24, align 1
  %t1 = load ptr, ptr %v20, align 8
  %t2 = load float, ptr %v21, align 4
  call void @"?fetch_add@A@@QEAAXM@Z"(ptr %t1, float %t2)
  ret i32 1
}

$"??$add@UA@@@@YAHAEAUA@@M@Z" = comdat any

define linkonce_odr dso_local i32 @"??$add@UB@@@@YAHAEAUB@@M@Z"(ptr %a0, float %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca float, align 4
  %v24 = alloca i8, align 1
  store ptr %a0, ptr %v20, align 8
  store float %a1, ptr %v21, align 4
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v24, align 1
  %t1 = load ptr, ptr %v20, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  ret i32 2
}

$"??$add@UB@@@@YAHAEAUB@@M@Z" = comdat any

define linkonce_odr dso_local void @"?fetch_add@A@@QEAAXM@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v14, align 4
  %t0 = load float, ptr %v14, align 4
  %t1 = fptosi float %t0 to i32
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?fetch_add@A@@QEAAXM@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

