target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 0, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 0, ptr %v42, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 2, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 0, ptr %v44, align 4
  call void @"??$append@HHH@@YAXAEAUBuilder@@HHH@Z"(ptr %v44, i32 1, i32 2, i32 3)
  %t0 = call zeroext i1 @"??$all_empty@UIt@@U1@@@YA_NAEBUIt@@0@Z"(ptr %v41, ptr %v42)
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 %t1, 1
  %t3 = call zeroext i1 @"??$all_empty@UIt@@U1@@@YA_NAEBUIt@@0@Z"(ptr %v41, ptr %v43)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t2, %t5
  %t7 = call zeroext i1 @"??$all_empty@$$V@@YA_NXZ"()
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t6, %t9
  %t11 = call zeroext i1 @"??$any_full@UIt@@U1@@@YA_NAEBUIt@@0@Z"(ptr %v41, ptr %v43)
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 8
  %t14 = add nsw i32 %t10, %t13
  %t15 = call zeroext i1 @"??$any_full@UIt@@U1@@@YA_NAEBUIt@@0@Z"(ptr %v41, ptr %v42)
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 16
  %t18 = add nsw i32 %t14, %t17
  %t19 = call zeroext i1 @"??$any_full@$$V@@YA_NXZ"()
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 32
  %t22 = add nsw i32 %t18, %t21
  %t23 = call zeroext i1 @"??$all_init@UIt@@@@YA_N_NAEBUIt@@@Z"(i1 zeroext true, ptr %v43)
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 64
  %t26 = add nsw i32 %t22, %t25
  %t27 = call zeroext i1 @"??$all_init@UIt@@@@YA_N_NAEBUIt@@@Z"(i1 zeroext false, ptr %v43)
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 128
  %t30 = add nsw i32 %t26, %t29
  %t31 = load i32, ptr %v44, align 4
  %t32 = mul nsw i32 %t31, 1000
  %t33 = add nsw i32 %t30, %t32
  ret i32 %t33
}

define internal ptr @"lambda.0"(ptr %closure) {
L0:
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v35, align 8
  ret ptr %t3
}

define linkonce_odr dso_local void @"??$append@HHH@@YAXAEAUBuilder@@HHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v35 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v39 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v46, align 4
  store i32 %a2, ptr %v47, align 4
  store i32 %a3, ptr %v48, align 4
  %t0 = load ptr, ptr %v35, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call ptr @"lambda.0"(ptr %v39)
  %t2 = load i32, ptr %v46, align 4
  %t3 = call ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %t1, i32 %t2)
  %t4 = call ptr @"lambda.0"(ptr %v39)
  %t5 = load i32, ptr %v47, align 4
  %t6 = call ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %t4, i32 %t5)
  %t7 = call ptr @"lambda.0"(ptr %v39)
  %t8 = load i32, ptr %v48, align 4
  %t9 = call ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %t7, i32 %t8)
  ret void
}

$"??$append@HHH@@YAXAEAUBuilder@@HHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$all_empty@UIt@@U1@@@YA_NAEBUIt@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call zeroext i1 @"??7It@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L2, label %L1
L2:
  %t2 = load ptr, ptr %v47, align 8
  %t3 = call zeroext i1 @"??7It@@QEBA_NXZ"(ptr %t2)
  br label %L1
L1:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L2 ]
  ret i1 %t4
}

$"??$all_empty@UIt@@U1@@@YA_NAEBUIt@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$all_empty@$$V@@YA_NXZ"() comdat {
L0:
  ret i1 true
}

$"??$all_empty@$$V@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$any_full@UIt@@U1@@@YA_NAEBUIt@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L2:
  %t2 = load ptr, ptr %v47, align 8
  %t3 = call zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %t2)
  br label %L1
L1:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L2 ]
  ret i1 %t4
}

$"??$any_full@UIt@@U1@@@YA_NAEBUIt@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$any_full@$$V@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"??$any_full@$$V@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$all_init@UIt@@@@YA_N_NAEBUIt@@@Z"(i1 zeroext %a0, ptr %a1) comdat {
L0:
  %v30 = alloca i8, align 1
  %v46 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v30, align 1
  store ptr %a1, ptr %v46, align 8
  %t1 = load i8, ptr %v30, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = load ptr, ptr %v46, align 8
  %t4 = call zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %t3)
  br label %L1
L1:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L2 ]
  ret i1 %t5
}

$"??$all_init@UIt@@@@YA_N_NAEBUIt@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Builder@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v19, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??6Builder@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??7It@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"??7It@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BIt@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BIt@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

