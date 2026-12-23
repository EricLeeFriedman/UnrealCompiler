target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [1 x i8], align 1
  %v55 = alloca [1 x i8], align 1
  %v56 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?m@T@N@@QEBAHQEBHP6AXH@Z@Z"(ptr %v53, ptr null, ptr null)
  %t1 = call i32 @"?f@?$W@US@@@N@@QEAAHPEAUS@@@Z"(ptr %v54, ptr null)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f@?$W@U?$W@H@N@@@N@@QEAAHPEAU?$W@H@2@@Z"(ptr %v55, ptr null)
  %t4 = add nsw i32 %t2, %t3
  store float 0x3FF0000000000000, ptr %m0, align 4
  %t5 = call i32 @"?anon@?A0x74C3D617@@YAH$$QEAM@Z"(ptr %m0)
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v56, align 4
  %t7 = call ptr @"??YT@N@@QEAAAEAU01@AEBU01@@Z"(ptr %v53, ptr %v53)
  %t8 = load i32, ptr %v56, align 4
  %t9 = load i32, ptr %v53, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i8, ptr %m1, align 1
  %t12 = call i32 @"??$type@US@@@@YAHUS@@@Z"(i8 %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$type@W4F@@@@YAHW4F@@@Z"(i32 0)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$type@_K@@YAH_K@Z"(i64 1)
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i8, ptr %m2, align 1
  %t19 = call i32 @"??$type@U?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@@YAHU?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@Z"(i8 %t18)
  %t20 = add nsw i32 %t17, %t19
  %t21 = call i32 @"??$values@$0?0$0A@$0HI@@@YAHXZ"()
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"??$pack@$$V@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  %t25 = load i8, ptr %m3, align 1
  %t26 = call i32 @"??$pack@HUS@@N@@YAHHUS@@N@Z"(i32 1, i8 %t25, double 0x4000000000000000)
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

define linkonce_odr dso_local i32 @"?m@T@N@@QEBAHQEBHP6AXH@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  store ptr %a1, ptr %v20, align 8
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 67, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"?m@T@N@@QEBAHQEBHP6AXH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$W@US@@@N@@QEAAHPEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 42, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"?f@?$W@US@@@N@@QEAAHPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$W@U?$W@H@N@@@N@@QEAAHPEAU?$W@H@2@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 59, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"?f@?$W@U?$W@H@N@@@N@@QEAAHPEAU?$W@H@2@@Z" = comdat any

define internal i32 @"?anon@?A0x74C3D617@@YAH$$QEAM@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 59, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??YT@N@@QEAAAEAU01@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 29, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = zext i1 %t1 to i32
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??YT@N@@QEAAAEAU01@AEBU01@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$type@US@@@@YAHUS@@@Z"(i8 %a0) comdat {
L0:
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v35, align 1
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 37, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$type@US@@@@YAHUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$type@W4F@@@@YAHW4F@@@Z"(i32 %a0) comdat {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 33, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$type@W4F@@@@YAHW4F@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$type@_K@@YAH_K@Z"(i64 %a0) comdat {
L0:
  %v35 = alloca i64, align 8
  store i64 %a0, ptr %v35, align 8
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 53, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$type@_K@@YAH_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$type@U?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@@YAHU?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@Z"(i8 %a0) comdat {
L0:
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v35, align 1
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 249, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$type@U?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@@YAHU?$Box@U?$Box@US@@U?$W@US@@@N@@@@U?$W@U?$Box@US@@U?$W@US@@@N@@@@@N@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$values@$0?0$0A@$0HI@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 56, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$values@$0?0$0A@$0HI@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pack@$$V@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 25, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$pack@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pack@HUS@@N@@YAHHUS@@N@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %v58 = alloca i32, align 4
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca double, align 8
  store i32 %a0, ptr %v58, align 4
  store i8 %a1, ptr %v59, align 1
  store double %a2, ptr %v60, align 8
  %t0 = sext i32 1 to i64
  %t1 = icmp ugt i64 59, %t0
  %t2 = zext i1 %t1 to i32
  ret i32 %t2
}

$"??$pack@HUS@@N@@YAHHUS@@N@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

