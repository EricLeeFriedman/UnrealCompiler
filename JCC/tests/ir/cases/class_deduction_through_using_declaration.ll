target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?braced@user@@YAHXZ"() {
L0:
  %v34 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$Box@H@lib@@QEAA@H@Z"(ptr %v34, i32 7)
  %t1 = load i32, ptr %v34, align 4
  ret i32 %t1
}

define dso_local i32 @"?parens@user@@YAHXZ"() {
L0:
  %v36 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0?$Pair@HN@lib@@QEAA@HN@Z"(ptr %v36, i32 3, double 0x4004000000000000)
  %t1 = load i32, ptr %v36, align 4
  %t2 = getelementptr inbounds i8, ptr %v36, i64 8
  %t3 = load double, ptr %t2, align 8
  %t4 = sitofp i32 2 to double
  %t5 = fmul double %t3, %t4
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t1, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?braced@user@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?parens@user@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0?$Box@H@lib@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@lib@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@HN@lib@@QEAA@HN@Z"(ptr %this, i32 %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v26 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  store double %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v26, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Pair@HN@lib@@QEAA@HN@Z" = comdat any

