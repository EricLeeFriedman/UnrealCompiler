target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gone@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v116 = alloca [1 x i8], align 1
  %v117 = alloca [1 x i8], align 1
  %v118 = alloca [1 x i8], align 1
  %v119 = alloca i32, align 4
  %v120 = alloca [4 x i8], align 4
  %v121 = alloca [4 x i8], align 4
  %t0 = call i32 @"?f@?$R@HH@@QEAAHXZ"(ptr %v116)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?f@?$R@_JPEAH@@QEAAHXZ"(ptr %v117)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?f@?$R@HPEAH@@QEAAHXZ"(ptr %v118)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?s@?$R@HPEAH@@2HA", align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$g@N@?$R@HPEAH@@QEAAHN@Z"(ptr %v118, double 0x3FF0000000000000)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v119, align 4
  %t13 = call ptr @"??0?$H@PEAH@@QEAA@XZ"(ptr %v120)
  %t14 = call ptr @"??0?$H@PEAN@@QEAA@XZ"(ptr %v121)
  %t15 = call i32 @"?f@?$H@PEAH@@QEAAHXZ"(ptr %v120)
  %t16 = call i32 @"?f@?$H@PEAN@@QEAAHXZ"(ptr %v121)
  %t17 = mul nsw i32 %t16, 3
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??B?$H@PEAH@@QEAAHXZ"(ptr %v120)
  %t20 = mul nsw i32 %t19, 5
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"??B?$H@PEAN@@QEAAHXZ"(ptr %v121)
  %t23 = mul nsw i32 %t22, 7
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"?g@?$H@PEAH@@QEAAHXZ"(ptr %v120)
  %t26 = mul nsw i32 %t25, 11
  %t27 = add nsw i32 %t24, %t26
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t28 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 6, ptr %t28, align 4
  %t29 = getelementptr inbounds i8, ptr %m0, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t27, %t30
  %t32 = load i32, ptr %v119, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v119, align 4
  call void @"??1?$H@PEAN@@QEAA@XZ"(ptr %v121)
  call void @"??1?$H@PEAH@@QEAA@XZ"(ptr %v120)
  %t34 = load i32, ptr %v119, align 4
  %t35 = load i32, ptr @"?gone@@3HA", align 4
  %t36 = mul nsw i32 %t35, 1000000
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"?f@?$R@HH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@?$R@HH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$R@_JPEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@?$R@_JPEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$R@HPEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@?$R@HPEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@N@?$R@HPEAH@@QEAAHN@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v52, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$g@N@?$R@HPEAH@@QEAAHN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@PEAH@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$H@PEAH@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$H@PEAN@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$H@PEAN@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$H@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

$"?f@?$H@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$H@PEAN@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 5
  ret i32 %t2
}

$"?f@?$H@PEAN@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$H@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"??B?$H@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$H@PEAN@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??B?$H@PEAN@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$H@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v113 = alloca [4 x i8], align 4
  %v114 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 4, ptr %v113, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v114, i8 0, i64 4, i1 false)
  store i32 6, ptr %v114, align 4
  %t0 = load i32, ptr %v113, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v114, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?g@?$H@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1?$H@PEAN@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$H@PEAN@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$H@PEAH@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$H@PEAH@@QEAA@XZ" = comdat any

$"?s@?$R@HPEAH@@2HA" = comdat any

@"?s@?$R@HPEAH@@2HA" = linkonce_odr dso_local global [4 x i8] c"\07\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

