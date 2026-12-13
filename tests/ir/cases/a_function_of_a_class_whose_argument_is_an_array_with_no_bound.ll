target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?f1@@YAPEBDPEBUData@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @"?Get@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAPEADXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?f2@@YAPEB_WPEBUData@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"?Get@?$UP@$$BY0A@_WU?$Del@$$BY0A@_W@@@@QEBAPEA_WXZ"(ptr %t1)
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca [3 x i8], align 1
  %v59 = alloca [3 x i16], align 2
  %v60 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v58, i8 0, i64 3, i1 false)
  store i8 97, ptr %v58, align 1
  %t0 = getelementptr inbounds i8, ptr %v58, i64 1
  store i8 98, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %v58, i64 2
  %t2 = trunc i32 0 to i8
  store i8 %t2, ptr %t1, align 1
  call void @llvm.memset.p0.i64(ptr align 2 %v59, i8 0, i64 6, i1 false)
  store i16 120, ptr %v59, align 2
  %t3 = getelementptr inbounds i8, ptr %v59, i64 2
  store i16 121, ptr %t3, align 2
  %t4 = getelementptr inbounds i8, ptr %v59, i64 4
  %t5 = trunc i32 0 to i16
  store i16 %t5, ptr %t4, align 2
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %v60, align 8
  %t6 = getelementptr inbounds i8, ptr %v60, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t6, i8 0, i64 8, i1 false)
  store ptr %v59, ptr %t6, align 8
  %t7 = call ptr @"?f1@@YAPEBDPEBUData@@@Z"(ptr %v60)
  %t8 = sext i32 0 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = call ptr @"?f2@@YAPEB_WPEBUData@@@Z"(ptr %v60)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 2
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i16, ptr %t14, align 2
  %t16 = sext i8 %t10 to i32
  %t17 = zext i16 %t15 to i32
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"?Second@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAHXZ"(ptr %v60)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?pick@@YA?AW4E@@HH@Z"(i32 1, i32 1)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"?pick2@@YAHHH@Z"(i32 1, i32 2)
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?pick2@@YAHHH@Z"(i32 1, i32 2)
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"?pick3@@YAHHHH@Z"(i32 1, i32 0, i32 1)
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"?Get@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAPEADXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$UP@$$BY0A@_WU?$Del@$$BY0A@_W@@@@QEBAPEA_WXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$UP@$$BY0A@_WU?$Del@$$BY0A@_W@@@@QEBAPEA_WXZ" = comdat any

define linkonce_odr dso_local i32 @"?Second@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 @"??R?$Del@$$BY0A@D@@QEBAHPEAD@Z"(ptr %m0, ptr %t1)
  ret i32 %t2
}

$"?Second@?$UP@$$BY0A@DU?$Del@$$BY0A@D@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?pick@@YA?AW4E@@HH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 12
  %t3 = getelementptr inbounds i8, ptr @"?t@?1??pick@@YA?AW4E@@HH@Z@4QAY02$$CBW42@A", i64 %t2
  %t4 = load i32, ptr %v45, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

$"?pick@@YA?AW4E@@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"?pick2@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  store i32 %a1, ptr %v49, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 12
  %t3 = getelementptr inbounds i8, ptr @"?t@?1??pick2@@YAHHH@Z@4PAY02HA", i64 %t2
  %t4 = load i32, ptr %v49, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  ret i32 %t8
}

$"?pick2@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?pick3@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  store i32 %a1, ptr %v53, align 4
  store i32 %a2, ptr %v54, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr @"?t@?1??pick3@@YAHHHH@Z@4QAY111$$CBHA", i64 %t2
  %t4 = load i32, ptr %v53, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %v54, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  ret i32 %t12
}

$"?pick3@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$Del@$$BY0A@D@@QEBAHPEAD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

$"??R?$Del@$$BY0A@D@@QEBAHPEAD@Z" = comdat any

$"?t@?1??pick@@YA?AW4E@@HH@Z@4QAY02$$CBW42@A" = comdat any

@"?t@?1??pick@@YA?AW4E@@HH@Z@4QAY02$$CBW42@A" = linkonce_odr dso_local constant [24 x i8] c"\00\00\00\00\01\00\00\00\00\00\00\00\01\00\00\00\01\00\00\00\00\00\00\00", comdat, align 4

$"?t@?1??pick2@@YAHHH@Z@4PAY02HA" = comdat any

@"?t@?1??pick2@@YAHHH@Z@4PAY02HA" = linkonce_odr dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", comdat, align 4

$"?t@?1??pick3@@YAHHHH@Z@4QAY111$$CBHA" = comdat any

@"?t@?1??pick3@@YAHHHH@Z@4QAY111$$CBHA" = linkonce_odr dso_local global [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

