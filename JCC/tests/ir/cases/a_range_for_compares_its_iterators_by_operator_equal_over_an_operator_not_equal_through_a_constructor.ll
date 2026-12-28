target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"??9@YA_NAEBUName@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  store ptr %a1, ptr %v20, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t1, %t3
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v35 = alloca [12 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  %t0 = call ptr @"??0Name@@QEAA@XZ"(ptr %v35)
  %t1 = getelementptr inbounds i8, ptr %v35, i64 4
  %t2 = call ptr @"??0Name@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v35, i64 8
  %t4 = call ptr @"??0Name@@QEAA@XZ"(ptr %t3)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v35, i64 %t6
  store i32 4, ptr %t7, align 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v35, i64 %t9
  store i32 5, ptr %t10, align 4
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v35, i64 %t12
  store i32 6, ptr %t13, align 4
  store i32 0, ptr %v36, align 4
  call void @"?begin@Names@@QEBA?AUIter@@XZ"(ptr %v35, ptr sret([8 x i8]) align 8 %m0)
  call void @"?end@Names@@QEBA?AUIter@@XZ"(ptr %v35, ptr sret([8 x i8]) align 8 %m1)
  br label %L1
L1:
  %t14 = call zeroext i1 @"??8Iter@@QEBA_NAEBU0@@Z"(ptr %m0, ptr %m1)
  %t15 = xor i1 %t14, true
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = call ptr @"??DIter@@QEBAAEBUName@@XZ"(ptr %m0)
  store ptr %t16, ptr %v37, align 8
  %t17 = load ptr, ptr %v37, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = load i32, ptr %v36, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v36, align 4
  br label %L3
L3:
  %t21 = call ptr @"??EIter@@QEAAAEAU0@XZ"(ptr %m0)
  br label %L1
L4:
  %t22 = load i32, ptr %v36, align 4
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Name@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@Names@@QEBA?AUIter@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"?begin@Names@@QEBA?AUIter@@XZ" = comdat any

define linkonce_odr dso_local void @"?end@Names@@QEBA?AUIter@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %ret, align 8
  ret void
}

$"?end@Names@@QEBA?AUIter@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Iter@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  ret i1 %t4
}

$"??8Iter@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??DIter@@QEBAAEBUName@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??DIter@@QEBAAEBUName@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??EIter@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = mul i64 1, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??EIter@@QEAAAEAU0@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

