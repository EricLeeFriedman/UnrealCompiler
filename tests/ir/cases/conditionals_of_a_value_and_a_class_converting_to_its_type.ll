target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAH_NAEBUW@@@Z"(i1 zeroext %a0, ptr %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v32 = alloca i8, align 1
  %v33 = alloca ptr, align 8
  %v35 = alloca <4 x float>, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v32, align 1
  store ptr %a1, ptr %v33, align 8
  %t1 = load i8, ptr %v32, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v33, align 8
  %t4 = call <4 x float> @"?get@W@@QEBA?AT__m128@@XZ"(ptr %t3)
  br label %L3
L2:
  %t5 = call i8 @"?ident@@YA?AUIdent@@XZ"()
  store i8 %t5, ptr %m0, align 1
  %t6 = call <4 x float> @"??BIdent@@QEBA?AT__m128@@XZ"(ptr %m0)
  br label %L3
L3:
  %t7 = phi <4 x float> [ %t4, %L1 ], [ %t6, %L2 ]
  store <4 x float> %t7, ptr %v35, align 1
  %t8 = sext i32 3 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v35, i64 %t9
  %t11 = load float, ptr %t10, align 4
  %t12 = fptosi float %t11 to i32
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v35, i64 %t14
  %t16 = load float, ptr %t15, align 4
  %t17 = fptosi float %t16 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t12, %t18
  ret i32 %t19
}

define dso_local i32 @"?count@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) {
L0:
  %v36 = alloca i8, align 1
  %v37 = alloca i32, align 4
  %v39 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v36, align 1
  store i32 %a1, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %v37, align 4
  %t2 = mul nsw i32 %t1, 2
  store i32 %t2, ptr %v39, align 4
  %t3 = load i8, ptr %v36, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v37, align 4
  br label %L3
L2:
  %t6 = call i32 @"??BCount@@QEBAHXZ"(ptr %v39)
  br label %L3
L3:
  %t7 = phi i32 [ %t5, %L1 ], [ %t6, %L2 ]
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v41, i8 0, i64 1, i1 false)
  %t0 = call i32 @"?pick@@YAH_NAEBUW@@@Z"(i1 zeroext true, ptr %v41)
  %t1 = call i32 @"?pick@@YAH_NAEBUW@@@Z"(i1 zeroext false, ptr %v41)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?count@@YAH_NH@Z"(i1 zeroext true, i32 3)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?count@@YAH_NH@Z"(i1 zeroext false, i32 4)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local <4 x float> @"?get@W@@QEBA?AT__m128@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca <4 x float>, align 1
  store ptr %this, ptr %this.addr, align 8
  store <4 x float> zeroinitializer, ptr %v27, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v27, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v27, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 3 to float
  %t4 = getelementptr inbounds i8, ptr %v27, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 4 to float
  %t6 = getelementptr inbounds i8, ptr %v27, i64 12
  store float %t5, ptr %t6, align 4
  %t7 = load <4 x float>, ptr %v27, align 1
  ret <4 x float> %t7
}

$"?get@W@@QEBA?AT__m128@@XZ" = comdat any

define linkonce_odr dso_local i8 @"?ident@@YA?AUIdent@@XZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"?ident@@YA?AUIdent@@XZ" = comdat any

define linkonce_odr dso_local <4 x float> @"??BIdent@@QEBA?AT__m128@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca <4 x float>, align 1
  store ptr %this, ptr %this.addr, align 8
  store <4 x float> zeroinitializer, ptr %v21, align 1
  %t0 = sitofp i32 0 to float
  store float %t0, ptr %v21, align 4
  %t1 = sitofp i32 0 to float
  %t2 = getelementptr inbounds i8, ptr %v21, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 0 to float
  %t4 = getelementptr inbounds i8, ptr %v21, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 1 to float
  %t6 = getelementptr inbounds i8, ptr %v21, i64 12
  store float %t5, ptr %t6, align 4
  %t7 = load <4 x float>, ptr %v21, align 1
  ret <4 x float> %t7
}

$"??BIdent@@QEBA?AT__m128@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BCount@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BCount@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

