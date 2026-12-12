target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca [16 x i8], align 4
  %v69 = alloca [2 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  store float 0x4004000000000000, ptr %v68, align 4
  %t0 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store float 0x4008000000000000, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v69, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v69, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v69, i8 0, i64 2, i1 false)
  %t3 = zext i1 true to i8
  store i8 %t3, ptr %v69, align 1
  %t4 = getelementptr inbounds i8, ptr %v69, i64 1
  %t5 = zext i1 false to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = call float @"??$First@UFloatChannel@@@?A0x7FC3D3CA@@YAMAEBUFloatChannel@@@Z"(ptr %v68)
  %t7 = sitofp i32 2 to float
  %t8 = fmul float %t6, %t7
  %t9 = fptosi float %t8 to i32
  %t10 = call zeroext i1 @"??$First@UBoolChannel@@@?A0x7FC3D3CA@@YA_NAEBUBoolChannel@@@Z"(ptr %v69)
  br i1 %t10, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t11 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local float @"??$First@UFloatChannel@@@?A0x7FC3D3CA@@YAMAEBUFloatChannel@@@Z"(ptr %a0) comdat {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call ptr @"?GetValues@FloatChannel@@QEBAAEBU?$Values@UFloatValue@@@@XZ"(ptr %t0)
  %t2 = call zeroext i1 @"?IsEmpty@?$Values@UFloatValue@@@@QEBA_NXZ"(ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  %t3 = load ptr, ptr %v64, align 8
  %t4 = call ptr @"?GetValues@FloatChannel@@QEBAAEBU?$Values@UFloatValue@@@@XZ"(ptr %t3)
  %t5 = call ptr @"??A?$Values@UFloatValue@@@@QEBAAEBUFloatValue@@H@Z"(ptr %t4, i32 0)
  %t6 = call float @"??$Unwrap@UFloatValue@@@?A0x7FC3D3CA@@YAMAEBUFloatValue@@@Z"(ptr %t5)
  br label %L3
L3:
  %t7 = phi float [ 0.0, %L1 ], [ %t6, %L2 ]
  ret float %t7
}

$"??$First@UFloatChannel@@@?A0x7FC3D3CA@@YAMAEBUFloatChannel@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$First@UBoolChannel@@@?A0x7FC3D3CA@@YA_NAEBUBoolChannel@@@Z"(ptr %a0) comdat {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call ptr @"?GetValues@BoolChannel@@QEBAAEBU?$Values@_N@@XZ"(ptr %t0)
  %t2 = call zeroext i1 @"?IsEmpty@?$Values@_N@@QEBA_NXZ"(ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  %t3 = load ptr, ptr %v64, align 8
  %t4 = call ptr @"?GetValues@BoolChannel@@QEBAAEBU?$Values@_N@@XZ"(ptr %t3)
  %t5 = call ptr @"??A?$Values@_N@@QEBAAEB_NH@Z"(ptr %t4, i32 0)
  %t6 = load i8, ptr %t5, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = call zeroext i1 @"??$Unwrap@_N@?A0x7FC3D3CA@@YA_N_N@Z"(i1 zeroext %t7)
  br label %L3
L3:
  %t9 = phi i1 [ false, %L1 ], [ %t8, %L2 ]
  ret i1 %t9
}

$"??$First@UBoolChannel@@@?A0x7FC3D3CA@@YA_NAEBUBoolChannel@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?GetValues@FloatChannel@@QEBAAEBU?$Values@UFloatValue@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?GetValues@FloatChannel@@QEBAAEBU?$Values@UFloatValue@@@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsEmpty@?$Values@UFloatValue@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?IsEmpty@?$Values@UFloatValue@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??A?$Values@UFloatValue@@@@QEBAAEBUFloatValue@@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v40, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$Values@UFloatValue@@@@QEBAAEBUFloatValue@@H@Z" = comdat any

define linkonce_odr dso_local float @"??$Unwrap@UFloatValue@@@?A0x7FC3D3CA@@YAMAEBUFloatValue@@@Z"(ptr %a0) comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

$"??$Unwrap@UFloatValue@@@?A0x7FC3D3CA@@YAMAEBUFloatValue@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?GetValues@BoolChannel@@QEBAAEBU?$Values@_N@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?GetValues@BoolChannel@@QEBAAEBU?$Values@_N@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsEmpty@?$Values@_N@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"?IsEmpty@?$Values@_N@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??A?$Values@_N@@QEBAAEB_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v40, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??A?$Values@_N@@QEBAAEB_NH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Unwrap@_N@?A0x7FC3D3CA@@YA_N_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v53 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v53, align 1
  %t1 = load i8, ptr %v53, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

$"??$Unwrap@_N@?A0x7FC3D3CA@@YA_N_N@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

