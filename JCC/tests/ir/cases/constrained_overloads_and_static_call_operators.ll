target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca i32, align 4
  %v75 = alloca [4 x i32], align 4
  %v76 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 4, i1 false)
  store i32 10, ptr %v73, align 4
  %t0 = call ptr @"??F?$counter@H@@QEGAAAEAU0@XZ"(ptr %v73)
  %t1 = load i32, ptr %v73, align 4
  store i32 %t1, ptr %v74, align 4
  %t2 = call i32 @"??$via_using@H@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = load i32, ptr %v74, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v74, align 4
  %t6 = load i32, ptr %v74, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v74, align 4
  %t8 = load i32, ptr %v74, align 4
  %t9 = add nsw i32 %t8, 2000
  store i32 %t9, ptr %v74, align 4
  %t10 = call i32 @"??$common@Ufirst@@Usecond@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = load i32, ptr %v74, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v74, align 4
  %t14 = call i32 @"??$common@Ufirst@@U1@@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 100000
  %t16 = load i32, ptr %v74, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v74, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 16, i1 false)
  store ptr %v75, ptr %v76, align 8
  %t18 = call i32 @"??$?RD@advance@@SAHAEAPEAHD@Z"(ptr %v76, i8 99)
  %t19 = mul nsw i32 %t18, 1000000
  %t20 = load i32, ptr %v74, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v74, align 4
  %t22 = load i32, ptr %v74, align 4
  %t23 = load ptr, ptr %v76, align 8
  %t24 = ptrtoint ptr %t23 to i64
  %t25 = ptrtoint ptr %v75 to i64
  %t26 = sub i64 %t24, %t25
  %t27 = sdiv exact i64 %t26, 4
  %t28 = trunc i64 %t27 to i32
  %t29 = add nsw i32 %t22, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??F?$counter@H@@QEGAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??F?$counter@H@@QEGAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$via_using@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"?use@lib@@YAHUtag@1@@Z"(i32 %t0)
  ret i32 %t1
}

$"??$via_using@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$common@Ufirst@@Usecond@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$common@Ufirst@@Usecond@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$common@Ufirst@@U1@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$common@Ufirst@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?RD@advance@@SAHAEAPEAHD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca i8, align 1
  store ptr %a0, ptr %v68, align 8
  store i8 %a1, ptr %v69, align 1
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call i32 @"??Radvance@@SAHAEAPEAH_J@Z"(ptr %t0, i64 2)
  %t2 = add nsw i32 %t1, 10
  ret i32 %t2
}

$"??$?RD@advance@@SAHAEAPEAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"?use@lib@@YAHUtag@1@@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  ret i32 %t0
}

$"?use@lib@@YAHUtag@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??Radvance@@SAHAEAPEAH_J@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v64 = alloca ptr, align 8
  %v65 = alloca i64, align 8
  store ptr %a0, ptr %v64, align 8
  store i64 %a1, ptr %v65, align 8
  %t0 = load i64, ptr %v65, align 8
  %t1 = load ptr, ptr %v64, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = mul i64 %t0, 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  store ptr %t4, ptr %t1, align 8
  ret i32 1
}

$"??Radvance@@SAHAEAPEAH_J@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

