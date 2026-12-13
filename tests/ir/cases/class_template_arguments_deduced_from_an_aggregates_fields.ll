target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [24 x i8], align 8
  %v43 = alloca [12 x i8], align 4
  store i32 4, ptr %v39, align 4
  %t0 = call i32 @"??$Zip@AEAH$$V@@YA?A_PAEAH@Z"(ptr %v39)
  store i32 %t0, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  %t1 = call ptr @"??0?$Tup@H@@QEAA@H@Z"(ptr %v41, i32 3)
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 24, i1 false)
  store i32 2, ptr %v42, align 4
  %t2 = getelementptr inbounds i8, ptr %v42, i64 8
  store double 0x3FF8000000000000, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v42, i64 16
  store i32 9, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  store i8 97, ptr %v43, align 1
  %t4 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 7, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v43, i64 8
  store i32 9, ptr %t5, align 4
  %t6 = call i32 @"?get@?$RT@U?$Tup@AEAH@@@@QEBAHXZ"(ptr %v40)
  %t7 = call i32 @"?get@?$RT@U?$Tup@H@@@@QEBAHXZ"(ptr %v41)
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v42, align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = getelementptr inbounds i8, ptr %v42, i64 8
  %t12 = load double, ptr %t11, align 8
  %t13 = sitofp i32 2 to double
  %t14 = fmul double %t12, %t13
  %t15 = fptosi double %t14 to i32
  %t16 = add nsw i32 %t10, %t15
  %t17 = getelementptr inbounds i8, ptr %v42, i64 16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i8, ptr %v43, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = add nsw i32 %t19, %t21
  %t23 = getelementptr inbounds i8, ptr %v43, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"??$Zip@AEAH$$V@@YA?A_PAEAH@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0?$Tup@AEAH@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$Zip@AEAH$$V@@YA?A_PAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Tup@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$RT@U?$Tup@AEAH@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$RT@U?$Tup@AEAH@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$RT@U?$Tup@H@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$RT@U?$Tup@H@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Tup@AEAH@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Tup@AEAH@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

