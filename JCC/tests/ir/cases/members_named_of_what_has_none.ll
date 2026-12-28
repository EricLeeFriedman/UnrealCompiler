target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?connect@@YAHPEAUS@@UCalled@@@Z"(ptr %a0, i8 %a1) {
L0:
  %v131 = alloca ptr, align 8
  %v132 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v131, align 8
  store i8 %a1, ptr %v132, align 1
  %t0 = load ptr, ptr %v131, align 8
  %t1 = call i32 @"?call@?$Pointer@P8S@@EAA_NXZ@@SAHP8S@@EAA_NXZPEAU2@@Z"(ptr @"?c@S@@QEAA_NXZ", ptr %t0)
  %t2 = call i32 @"?call@?$Object@UCalled@@@@SAHAEAUCalled@@PEAX@Z"(ptr %v132, ptr null)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v135 = alloca [1 x i8], align 1
  %v136 = alloca i32, align 4
  %v137 = alloca [10 x i32], align 4
  %v138 = alloca i32, align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?connect@@YAHPEAUS@@UCalled@@@Z"(ptr %v135, i8 %t0)
  store i32 %t1, ptr %v136, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v137, i8 0, i64 40, i1 false)
  store i32 0, ptr %v137, align 4
  %t2 = getelementptr inbounds i8, ptr %v137, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v137, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v137, i64 12
  store i32 0, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v137, i64 16
  store i32 0, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v137, i64 20
  store i32 0, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v137, i64 24
  store i32 8, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v137, i64 28
  store i32 1, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v137, i64 32
  store i32 2, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v137, i64 36
  store i32 2, ptr %t10, align 4
  store ptr %v137, ptr %m1, align 8
  %t11 = getelementptr inbounds i8, ptr %v137, i64 40
  store ptr %t11, ptr %m2, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m1, align 8
  %t13 = load ptr, ptr %m2, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m1, align 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %v138, align 4
  %t17 = load i32, ptr %v136, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = load i32, ptr %v138, align 4
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v136, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %m1, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  store ptr %t22, ptr %m1, align 8
  br label %L1
L4:
  %t23 = load i32, ptr %v136, align 4
  ret i32 %t23
}

define linkonce_odr dso_local zeroext i1 @"?c@S@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"?c@S@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?call@?$Pointer@P8S@@EAA_NXZ@@SAHP8S@@EAA_NXZPEAU2@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v104 = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  store ptr %a0, ptr %v104, align 8
  store ptr %a1, ptr %v105, align 8
  %t0 = load ptr, ptr %v105, align 8
  %t1 = load ptr, ptr %v104, align 8
  %t2 = call zeroext i1 %t1(ptr %t0)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 2, %L1 ], [ 3, %L2 ]
  ret i32 %t3
}

$"?call@?$Pointer@P8S@@EAA_NXZ@@SAHP8S@@EAA_NXZPEAU2@@Z" = comdat any

define linkonce_odr dso_local i32 @"?call@?$Object@UCalled@@@@SAHAEAUCalled@@PEAX@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v111 = alloca ptr, align 8
  %v112 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  store ptr %a1, ptr %v112, align 8
  %t0 = load ptr, ptr %v111, align 8
  call void @"??RCalled@@QEAAXXZ"(ptr %t0)
  ret i32 4
}

$"?call@?$Object@UCalled@@@@SAHAEAUCalled@@PEAX@Z" = comdat any

define linkonce_odr dso_local void @"??RCalled@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??RCalled@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

