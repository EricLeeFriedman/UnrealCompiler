target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 16
  %m1 = alloca [16 x i8], align 16
  %m2 = alloca [16 x i8], align 16
  %m3 = alloca [16 x i8], align 16
  %m4 = alloca [16 x i8], align 16
  %v102 = alloca [16 x i8], align 16
  %v103 = alloca [16 x i8], align 16
  %v104 = alloca [16 x i8], align 16
  %v105 = alloca <2 x i64>, align 16
  %t0 = sext i32 6 to i64
  %t1 = sext i32 5 to i64
  call void @"?from64@v128@@SA?AT1@_K0@Z"(ptr sret([16 x i8]) align 16 %v102, i64 %t1, i64 %t0)
  %t2 = sext i32 8 to i64
  %t3 = sext i32 7 to i64
  call void @"?from64@v128@@SA?AT1@_K0@Z"(ptr sret([16 x i8]) align 16 %v103, i64 %t3, i64 %t2)
  call void @"?gv_add@@YA?ATv128@@AEBT1@0@Z"(ptr sret([16 x i8]) align 16 %v104, ptr %v102, ptr %v103)
  call void @"?gv_cast@@YA?ATv128@@AEBT1@@Z"(ptr sret([16 x i8]) align 16 %m0, ptr %v104)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v104, ptr align 16 %m0, i64 16, i1 false)
  call void @"?gv_native@@YA?ATv128@@AEBT1@0@Z"(ptr sret([16 x i8]) align 16 %m1, ptr %v104, ptr %v102)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v104, ptr align 16 %m1, i64 16, i1 false)
  %t4 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %v104)
  call void @"?gv_lazy@@YA?ATv128@@T__m128i@@@Z"(ptr sret([16 x i8]) align 16 %m2, <2 x i64> %t4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v104, ptr align 16 %m2, i64 16, i1 false)
  %t5 = sext i32 0 to i64
  %t6 = call ptr @"??A?$masked@_K$01$0A@@v128@@QEAAAEA_K_K@Z"(ptr %v104, i64 %t5)
  %t7 = load i64, ptr %t6, align 8
  %t8 = sext i32 1 to i64
  %t9 = icmp eq i64 %t7, %t8
  call void @"?gv_pick@@YA?ATv128@@AEBT1@_N@Z"(ptr sret([16 x i8]) align 16 %m3, ptr %v104, i1 zeroext %t9)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v104, ptr align 16 %m3, i64 16, i1 false)
  call void @"?gv_shift@@YA?ATv128@@AEBT1@@Z"(ptr sret([16 x i8]) align 16 %m4, ptr %v104)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v104, ptr align 16 %m4, i64 16, i1 false)
  %t10 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %v104)
  store <2 x i64> %t10, ptr %v105, align 1
  %t11 = sext i32 0 to i64
  %t12 = call ptr @"??A?$masked@_K$01$0A@@v128@@QEAAAEA_K_K@Z"(ptr %v104, i64 %t11)
  %t13 = load i64, ptr %t12, align 8
  %t14 = trunc i64 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = sext i32 0 to i64
  %t17 = call ptr @"??A?$masked@_K$01$00@v128@@QEAAAEA_K_K@Z"(ptr %v104, i64 %t16)
  %t18 = load i64, ptr %t17, align 8
  %t19 = trunc i64 %t18 to i32
  %t20 = add nsw i32 %t15, %t19
  %t21 = call zeroext i1 @"?gv_testz@@YA_NAEBTv128@@@Z"(ptr %v102)
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t20, %t22
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %v105, i64 %t25
  %t27 = load i64, ptr %t26, align 8
  %t28 = trunc i64 %t27 to i32
  %t29 = add nsw i32 %t23, %t28
  ret i32 %t29
}

define linkonce_odr dso_local void @"?from64@v128@@SA?AT1@_K0@Z"(ptr sret([16 x i8]) align 16 %ret, i64 %a0, i64 %a1) comdat {
L0:
  %v66 = alloca i64, align 8
  %v67 = alloca i64, align 8
  %v71 = getelementptr inbounds i8, ptr %ret, i64 0
  store i64 %a0, ptr %v66, align 8
  store i64 %a1, ptr %v67, align 8
  %t0 = load i64, ptr %v66, align 8
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"??A?$masked@_K$01$0A@@v128@@QEAAAEA_K_K@Z"(ptr %v71, i64 %t1)
  store i64 %t0, ptr %t2, align 8
  %t3 = load i64, ptr %v67, align 8
  %t4 = sext i32 1 to i64
  %t5 = call ptr @"??A?$masked@_K$01$0A@@v128@@QEAAAEA_K_K@Z"(ptr %v71, i64 %t4)
  store i64 %t3, ptr %t5, align 8
  ret void
}

$"?from64@v128@@SA?AT1@_K0@Z" = comdat any

define linkonce_odr dso_local void @"?gv_add@@YA?ATv128@@AEBT1@0@Z"(ptr sret([16 x i8]) align 16 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  %v83 = alloca ptr, align 8
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  store ptr %a1, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t0)
  %t2 = load ptr, ptr %v83, align 8
  %t3 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t2)
  %t4 = call <2 x i64> @"?add64@@YA?AT__m128i@@T1@0@Z"(<2 x i64> %t3, <2 x i64> %t1)
  store <2 x i64> %t4, ptr %m0, align 1
  %t5 = call ptr @"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?gv_add@@YA?ATv128@@AEBT1@0@Z" = comdat any

define linkonce_odr dso_local void @"?gv_cast@@YA?ATv128@@AEBT1@@Z"(ptr sret([16 x i8]) align 16 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t0)
  %t2 = call <4 x float> @"?cast@@YA?AT__m128@@T__m128i@@@Z"(<2 x i64> %t1)
  %t3 = call <2 x i64> @"?castsi@@YA?AT__m128i@@T__m128@@@Z"(<4 x float> %t2)
  store <2 x i64> %t3, ptr %m0, align 1
  %t4 = call ptr @"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?gv_cast@@YA?ATv128@@AEBT1@@Z" = comdat any

define linkonce_odr dso_local void @"?gv_native@@YA?ATv128@@AEBT1@0@Z"(ptr sret([16 x i8]) align 16 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  %v90 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  store ptr %a1, ptr %v91, align 8
  %t0 = load ptr, ptr %v90, align 8
  %t1 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t0)
  %t2 = load ptr, ptr %v91, align 8
  %t3 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t2)
  %t4 = add <2 x i64> %t1, %t3
  store <2 x i64> %t4, ptr %m0, align 1
  %t5 = call ptr @"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?gv_native@@YA?ATv128@@AEBT1@0@Z" = comdat any

define linkonce_odr dso_local <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call <2 x i64> @"??$bit@T__m128i@@Tv128@@@@YA?AT__m128i@@AEBTv128@@@Z"(ptr %t0)
  ret <2 x i64> %t1
}

$"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ" = comdat any

define linkonce_odr dso_local void @"?gv_lazy@@YA?ATv128@@T__m128i@@@Z"(ptr sret([16 x i8]) align 16 %ret, <2 x i64> %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  %m1 = alloca [16 x i8], align 16
  %m2 = alloca [16 x i8], align 16
  %v93 = alloca <2 x i64>, align 16
  %v95 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v93, align 1
  %t0 = call ptr @"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z"(ptr %m0, ptr %v93)
  %t1 = call ptr @"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z"(ptr %m1, ptr %v93)
  call void @"?gv_add@@YA?ATv128@@AEBT1@0@Z"(ptr sret([16 x i8]) align 16 %m2, ptr %m1, ptr %m0)
  %t2 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %m2)
  store <2 x i64> %t2, ptr %v95, align 1
  %t3 = call ptr @"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z"(ptr %ret, ptr %v95)
  ret void
}

$"?gv_lazy@@YA?ATv128@@T__m128i@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$masked@_K$01$0A@@v128@@QEAAAEA_K_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %v38, align 8
  %t2 = xor i64 %t1, 0
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$masked@_K$01$0A@@v128@@QEAAAEA_K_K@Z" = comdat any

define linkonce_odr dso_local void @"?gv_pick@@YA?ATv128@@AEBT1@_N@Z"(ptr sret([16 x i8]) align 16 %ret, ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v96 = alloca ptr, align 8
  %v97 = alloca i8, align 1
  store ptr %a0, ptr %v96, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v97, align 1
  %t1 = load i8, ptr %v97, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v96, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %ret, ptr align 16 %t3, i64 16, i1 false)
  br label %L3
L2:
  %t4 = load ptr, ptr %v96, align 8
  %t5 = load ptr, ptr %v96, align 8
  call void @"?gv_add@@YA?ATv128@@AEBT1@0@Z"(ptr sret([16 x i8]) align 16 %ret, ptr %t5, ptr %t4)
  br label %L3
L3:
  ret void
}

$"?gv_pick@@YA?ATv128@@AEBT1@_N@Z" = comdat any

define linkonce_odr dso_local void @"?gv_shift@@YA?ATv128@@AEBT1@@Z"(ptr sret([16 x i8]) align 16 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t0)
  %t2 = load ptr, ptr %v99, align 8
  %t3 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t2)
  %t4 = shufflevector <2 x i64> %t1, <2 x i64> %t3, <2 x i32> <i32 1, i32 1>
  store <2 x i64> %t4, ptr %m0, align 1
  %t5 = call ptr @"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?gv_shift@@YA?ATv128@@AEBT1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$masked@_K$01$00@v128@@QEAAAEA_K_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %v38, align 8
  %t2 = xor i64 %t1, 1
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$masked@_K$01$00@v128@@QEAAAEA_K_K@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?gv_testz@@YA_NAEBTv128@@@Z"(ptr %a0) comdat {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t0)
  %t2 = load ptr, ptr %v88, align 8
  %t3 = call <2 x i64> @"??$?BT__m128i@@@v128@@QEBA?AT__m128i@@XZ"(ptr %t2)
  %t4 = call i32 @"?test@@YAHT__m128i@@0@Z"(<2 x i64> %t3, <2 x i64> %t1)
  %t5 = icmp ne i32 %t4, 0
  %t6 = xor i1 %t5, true
  %t7 = xor i1 %t6, true
  ret i1 %t7
}

$"?gv_testz@@YA_NAEBTv128@@@Z" = comdat any

define linkonce_odr dso_local <2 x i64> @"?add64@@YA?AT__m128i@@T1@0@Z"(<2 x i64> %a0, <2 x i64> %a1) comdat {
L0:
  %v72 = alloca <2 x i64>, align 16
  %v73 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v72, align 1
  store <2 x i64> %a1, ptr %v73, align 1
  %t0 = load <2 x i64>, ptr %v72, align 1
  %t1 = load <2 x i64>, ptr %v73, align 1
  %t2 = add <2 x i64> %t0, %t1
  ret <2 x i64> %t2
}

$"?add64@@YA?AT__m128i@@T1@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v58, align 8
  call void @"??$bit@Tv128@@T__m128i@@@@YA?ATv128@@AEBT__m128i@@@Z"(ptr sret([16 x i8]) align 16 %t0, ptr %t1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0T__m128i@@@v128@@QEAA@AEBT__m128i@@@Z" = comdat any

define linkonce_odr dso_local <4 x float> @"?cast@@YA?AT__m128@@T__m128i@@@Z"(<2 x i64> %a0) comdat {
L0:
  %v75 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v75, align 1
  %t0 = load <2 x i64>, ptr %v75, align 1
  %t1 = bitcast <2 x i64> %t0 to <4 x float>
  ret <4 x float> %t1
}

$"?cast@@YA?AT__m128@@T__m128i@@@Z" = comdat any

define linkonce_odr dso_local <2 x i64> @"?castsi@@YA?AT__m128i@@T__m128@@@Z"(<4 x float> %a0) comdat {
L0:
  %v77 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v77, align 1
  %t0 = load <4 x float>, ptr %v77, align 1
  %t1 = bitcast <4 x float> %t0 to <2 x i64>
  ret <2 x i64> %t1
}

$"?castsi@@YA?AT__m128i@@T__m128@@@Z" = comdat any

define linkonce_odr dso_local <2 x i64> @"??$bit@T__m128i@@Tv128@@@@YA?AT__m128i@@AEBTv128@@@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load <2 x i64>, ptr %t0, align 1
  ret <2 x i64> %t1
}

$"??$bit@T__m128i@@Tv128@@@@YA?AT__m128i@@AEBTv128@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?test@@YAHT__m128i@@0@Z"(<2 x i64> %a0, <2 x i64> %a1) comdat {
L0:
  %v79 = alloca <2 x i64>, align 16
  %v80 = alloca <2 x i64>, align 16
  %v82 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v79, align 1
  store <2 x i64> %a1, ptr %v80, align 1
  %t0 = load <2 x i64>, ptr %v79, align 1
  %t1 = load <2 x i64>, ptr %v80, align 1
  %t2 = and <2 x i64> %t0, %t1
  store <2 x i64> %t2, ptr %v82, align 1
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %v82, i64 %t4
  %t6 = load i64, ptr %t5, align 8
  %t7 = sext i32 0 to i64
  %t8 = icmp eq i64 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %v82, i64 %t10
  %t12 = load i64, ptr %t11, align 8
  %t13 = sext i32 0 to i64
  %t14 = icmp eq i64 %t12, %t13
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  %t16 = zext i1 %t15 to i32
  ret i32 %t16
}

$"?test@@YAHT__m128i@@0@Z" = comdat any

define linkonce_odr dso_local void @"??$bit@Tv128@@T__m128i@@@@YA?ATv128@@AEBT__m128i@@@Z"(ptr sret([16 x i8]) align 16 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 16
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m0, ptr align 1 %t0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %ret, ptr align 16 %m0, i64 16, i1 false)
  ret void
}

$"??$bit@Tv128@@T__m128i@@@@YA?ATv128@@AEBT__m128i@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

