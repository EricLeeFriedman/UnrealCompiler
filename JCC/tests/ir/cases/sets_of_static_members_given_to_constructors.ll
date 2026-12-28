target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  ret i32 1
}

define dso_local i32 @"?f@@YAHN@Z"(double %a0) {
L0:
  %v13 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca i32, align 4
  %t0 = call ptr @"??0User@@QEAA@XZ"(ptr %v60)
  %t1 = load i32, ptr %v60, align 4
  call void @"?returned@User@@QEAA?AUA@@XZ"(ptr %v60, ptr sret([4 x i8]) align 4 %m0)
  %t2 = load i32, ptr %m0, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  call void @"?cast@User@@QEAA?AUA@@XZ"(ptr %v60, ptr sret([4 x i8]) align 4 %m1)
  %t5 = load i32, ptr %m1, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  call void @"?named@?$Holder@H@@QEAA?AUA@@XZ"(ptr %v61, ptr sret([4 x i8]) align 4 %m2)
  %t8 = load i32, ptr %m2, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  call void @"?cast@?$Holder@H@@QEAA?AUA@@XZ"(ptr %v61, ptr sret([4 x i8]) align 4 %m3)
  %t11 = load i32, ptr %m3, align 4
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v62, align 4
  %t14 = load i32, ptr %v62, align 4
  %t15 = call ptr @"??0A@@QEAA@P6AHN@Z@Z"(ptr %m4, ptr @"?f@@YAHN@Z")
  %t16 = load i32, ptr %m4, align 4
  %t17 = mul nsw i32 %t16, 100000
  %t18 = add nsw i32 %t14, %t17
  %t19 = call ptr @"??0E@@QEAA@P6AHH@Z@Z"(ptr %m5, ptr @"?f@@YAHH@Z")
  %t20 = load i32, ptr %m5, align 4
  %t21 = mul nsw i32 %t20, 1000000
  %t22 = add nsw i32 %t18, %t21
  %t23 = call ptr @"??0E@@QEAA@P6AHH@Z@Z"(ptr %m6, ptr @"??$t@H@@YAHH@Z")
  %t24 = load i32, ptr %m6, align 4
  %t25 = mul nsw i32 %t24, 10000000
  %t26 = add nsw i32 %t22, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0User@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0A@@QEAA@P6AHH@ZH@Z"(ptr %t1, ptr @"?s@Base@@SAHH@Z", i32 2)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0User@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?returned@User@@QEAA?AUA@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0A@@QEAA@P6AHN@Z@Z"(ptr %ret, ptr @"?s@Base@@SAHN@Z")
  ret void
}

$"?returned@User@@QEAA?AUA@@XZ" = comdat any

define linkonce_odr dso_local void @"?cast@User@@QEAA?AUA@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0A@@QEAA@P6AHN@Z@Z"(ptr %ret, ptr @"?s@Base@@SAHN@Z")
  ret void
}

$"?cast@User@@QEAA?AUA@@XZ" = comdat any

define linkonce_odr dso_local void @"?named@?$Holder@H@@QEAA?AUA@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0A@@QEAA@P6AHN@Z@Z"(ptr %v58, ptr @"?s@?$Holder@H@@SAHN@Z")
  ret void
}

$"?named@?$Holder@H@@QEAA?AUA@@XZ" = comdat any

define linkonce_odr dso_local void @"?cast@?$Holder@H@@QEAA?AUA@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0A@@QEAA@P6AHN@Z@Z"(ptr %ret, ptr @"?s@?$Holder@H@@SAHN@Z")
  ret void
}

$"?cast@?$Holder@H@@QEAA?AUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@P6AHN@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  %t3 = sitofp i32 0 to double
  %t4 = call i32 %t2(double %t3)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@@QEAA@P6AHN@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = call i32 %t2(i32 0)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0E@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$t@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@Base@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  ret i32 3
}

$"?s@Base@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@P6AHH@ZH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = call i32 %t2(i32 0)
  %t4 = load i32, ptr %v27, align 4
  %t5 = mul nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0A@@QEAA@P6AHH@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@Base@@SAHN@Z"(double %a0) comdat {
L0:
  %v39 = alloca double, align 8
  store double %a0, ptr %v39, align 8
  ret i32 4
}

$"?s@Base@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@?$Holder@H@@SAHN@Z"(double %a0) comdat {
L0:
  %v54 = alloca double, align 8
  store double %a0, ptr %v54, align 8
  ret i32 6
}

$"?s@?$Holder@H@@SAHN@Z" = comdat any

