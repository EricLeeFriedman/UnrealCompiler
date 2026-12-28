target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [24 x i8], align 8
  %v39 = alloca i32, align 4
  %v40 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0R@@QEAA@XZ"(ptr %v38)
  %t1 = getelementptr inbounds i8, ptr %v38, i64 16
  store i32 9, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 20
  store i32 4, ptr %t2, align 4
  call void @"?Reset@R@@QEAAXXZ"(ptr %v38)
  %t3 = getelementptr inbounds i8, ptr %v38, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = getelementptr inbounds i8, ptr %v38, i64 20
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v39, align 4
  %t9 = call ptr @"??0R@@QEAA@XZ"(ptr %v40)
  %t10 = getelementptr inbounds i8, ptr %v40, i64 16
  store i32 7, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v40, i64 20
  store i32 3, ptr %t11, align 4
  call void @"?Take@R@@QEAAXAEBU1@@Z"(ptr %v38, ptr %v40)
  %t12 = load i32, ptr %v39, align 4
  %t13 = getelementptr inbounds i8, ptr %v38, i64 16
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  %t17 = getelementptr inbounds i8, ptr %v38, i64 20
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 20
  %t6 = call ptr @"??0Moved@@QEAA@XZ"(ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0R@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Reset@R@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0R@@QEAA@XZ"(ptr %m0)
  %t2 = load ptr, ptr %m0, align 8
  store ptr %t2, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 16
  %t6 = getelementptr inbounds i8, ptr %m0, i64 16
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %t0, i64 20
  %t9 = getelementptr inbounds i8, ptr %m0, i64 20
  %t10 = call ptr @"??4Moved@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t8, ptr %t9)
  ret void
}

$"?Reset@R@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?Take@R@@QEAAXAEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = load ptr, ptr %t1, align 8
  store ptr %t2, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 16
  %t6 = getelementptr inbounds i8, ptr %t1, i64 16
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %t0, i64 20
  %t9 = getelementptr inbounds i8, ptr %t1, i64 20
  %t10 = call ptr @"??4Moved@@QEAAAEAU0@AEBU0@@Z"(ptr %t8, ptr %t9)
  ret void
}

$"?Take@R@@QEAAXAEBU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Moved@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Moved@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = sub nsw i32 0, 1
  %t5 = load ptr, ptr %v25, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4Moved@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Moved@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Moved@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

