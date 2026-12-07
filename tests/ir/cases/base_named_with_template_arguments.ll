target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v82 = alloca [12 x i8], align 4
  %v83 = alloca [32 x i8], align 8
  %v84 = alloca [32 x i8], align 8
  %v85 = alloca [16 x i8], align 4
  %v86 = alloca [16 x i8], align 8
  store i32 3, ptr %v82, align 4
  %t0 = getelementptr inbounds i8, ptr %v82, i64 8
  store i32 4, ptr %t0, align 4
  %t1 = call ptr @"??0TIterator@?$Sparse@HUAl@@@@QEAA@AEAV1@@Z"(ptr %v83, ptr %v82)
  %t2 = getelementptr inbounds i8, ptr %v83, i64 8
  %t3 = call ptr @"??0TIterator@?$Sparse@HUAl@@@@QEAA@AEAV1@AEBV?$BitIt@H@@@Z"(ptr %v84, ptr %v82, ptr %t2)
  %t4 = call ptr @"??0Both@@QEAA@H@Z"(ptr %v85, i32 5)
  %t5 = sext i32 40 to i64
  %t6 = call ptr @"??0?$Wrapped@_J@@QEAA@_J@Z"(ptr %v86, i64 %t5)
  %t7 = getelementptr inbounds i8, ptr %v83, i64 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 20
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v83, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr %v84, i64 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 20
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t13, %t17
  %t19 = load i32, ptr %v85, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t18, %t20
  %t22 = getelementptr inbounds i8, ptr %v85, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t21, %t24
  %t26 = getelementptr inbounds i8, ptr %v85, i64 12
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i64, ptr %v86, align 8
  %t30 = trunc i64 %t29 to i32
  %t31 = add nsw i32 %t28, %t30
  %t32 = getelementptr inbounds i8, ptr %v86, i64 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??0TIterator@?$Sparse@HUAl@@@@QEAA@AEAV1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load ptr, ptr %v57, align 8
  %t3 = call ptr @"??0?$BitIt@H@@QEAA@AEBU?$Bits@H@@@Z"(ptr %m0, ptr %t2)
  %t4 = call ptr @"??0?$TBase@$0A@@?$Sparse@HUAl@@@@QEAA@AEAV1@AEBV?$BitIt@H@@@Z"(ptr %t0, ptr %t1, ptr %m0)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0TIterator@?$Sparse@HUAl@@@@QEAA@AEAV1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0TIterator@?$Sparse@HUAl@@@@QEAA@AEAV1@AEBV?$BitIt@H@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = load ptr, ptr %v60, align 8
  %t3 = call ptr @"??0?$TBase@$0A@@?$Sparse@HUAl@@@@QEAA@AEAV1@AEBV?$BitIt@H@@@Z"(ptr %t0, ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0TIterator@?$Sparse@HUAl@@@@QEAA@AEAV1@AEBV?$BitIt@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v73, align 4
  %t2 = call ptr @"??0?$Holder@H@@QEAA@HH@Z"(ptr %t0, i32 %t1, i32 7)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = load i32, ptr %v73, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = call ptr @"??0Rel@@QEAA@H@Z"(ptr %t3, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Both@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Wrapped@_J@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %v79, align 8
  %t2 = call ptr @"??0?$Holder@_J@@QEAA@_JH@Z"(ptr %t0, i64 %t1, i32 9)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Wrapped@_J@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$BitIt@H@@QEAA@AEBU?$Bits@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Rel@@QEAA@H@Z"(ptr %t0, i32 0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %v27, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 16
  %t6 = xor i32 0, -1
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t2, i64 20
  store i32 0, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L1, label %L2
L1:
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 20
  store i32 1, ptr %t14, align 4
  br label %L2
L2:
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0?$BitIt@H@@QEAA@AEBU?$Bits@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TBase@$0A@@?$Sparse@HUAl@@@@QEAA@AEAV1@AEBV?$BitIt@H@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v50, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t3, ptr align 8 %t4, i64 24, i1 false)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TBase@$0A@@?$Sparse@HUAl@@@@QEAA@AEAV1@AEBV?$BitIt@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v68, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v69, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Holder@H@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Rel@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Rel@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@_J@@QEAA@_JH@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i64, align 8
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v68, align 8
  store i32 %a1, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v68, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v69, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Holder@_J@@QEAA@_JH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

