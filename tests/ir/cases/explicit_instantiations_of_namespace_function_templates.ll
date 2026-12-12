target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?NamedHit@@3UHit@@B" = dso_local constant [4 x i8] c"\04\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [3 x double], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 24, i1 false)
  store double 0x3FF0000000000000, ptr %v46, align 8
  %t0 = getelementptr inbounds i8, ptr %v46, i64 8
  store double 0x4000000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v46, i64 16
  store double 0x4008000000000000, ptr %t1, align 8
  %t2 = call double @"??$Global@N@Algo@@YANPEBNH@Z"(ptr %v46, i32 3)
  %t3 = fptosi double %t2 to i32
  %t4 = call i32 @"??$Global@HN@Algo@@YAHPEBN@Z"(ptr %v46)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call float @"??$Plane@M@Poly@@YAMMM@Z"(float 0x4000000000000000, float 0x4008000000000000)
  %t8 = fptosi float %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define weak_odr dso_local dllexport double @"??$Global@N@Algo@@YANPEBNH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v27 = alloca double, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v27, align 8
  store i32 0, ptr %v28, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v28, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load i32, ptr %v28, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = load double, ptr %v27, align 8
  %t11 = fadd double %t10, %t9
  store double %t11, ptr %v27, align 8
  br label %L3
L3:
  %t12 = load i32, ptr %v28, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v28, align 4
  br label %L1
L4:
  %t14 = load double, ptr %v27, align 8
  ret double %t14
}

$"??$Global@N@Algo@@YANPEBNH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Global@HN@Algo@@YAHPEBN@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = fptosi double %t4 to i32
  %t6 = mul nsw i32 %t5, 2
  ret i32 %t6
}

$"??$Global@HN@Algo@@YAHPEBN@Z" = comdat any

define weak_odr dso_local float @"??$Plane@M@Poly@@YAMMM@Z"(float %a0, float %a1) comdat {
L0:
  %v39 = alloca float, align 4
  %v40 = alloca float, align 4
  store float %a0, ptr %v39, align 4
  store float %a1, ptr %v40, align 4
  %t0 = load float, ptr %v39, align 4
  %t1 = load float, ptr %v40, align 4
  %t2 = fmul float %t0, %t1
  ret float %t2
}

$"??$Plane@M@Poly@@YAMMM@Z" = comdat any

define weak_odr dso_local i32 @"??$Dir@_W@Names@@YAHPEB_W@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 2 to i32
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ %t2, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

$"??$Dir@_W@Names@@YAHPEB_W@Z" = comdat any

define weak_odr dso_local dllexport i32 @"??$Dir@D@Names@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 1 to i32
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ %t2, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

$"??$Dir@D@Names@@YAHPEBD@Z" = comdat any

define weak_odr dso_local i32 @"??$Convert@UHit@@@@YAHHPEAUHit@@AEAU?$List@UHit@@@@@Z"(i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v81 = alloca i32, align 4
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store i32 %a0, ptr %v81, align 4
  store ptr %a1, ptr %v82, align 8
  store ptr %a2, ptr %v83, align 8
  %t0 = load i32, ptr %v81, align 4
  %t1 = load ptr, ptr %v83, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t0, ptr %t2, align 4
  %t3 = load i32, ptr %v81, align 4
  %t4 = load ptr, ptr %v82, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$Convert@UHit@@@@YAHHPEAUHit@@AEAU?$List@UHit@@@@@Z" = comdat any

define weak_odr dso_local i32 @"??$Convert@UHit@@@@YAHHPEAUHit@@AEAU0@@Z"(i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v87 = alloca i32, align 4
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store i32 %a0, ptr %v87, align 4
  store ptr %a1, ptr %v88, align 8
  store ptr %a2, ptr %v89, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v89, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load i32, ptr %v87, align 4
  ret i32 %t3
}

$"??$Convert@UHit@@@@YAHHPEAUHit@@AEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

