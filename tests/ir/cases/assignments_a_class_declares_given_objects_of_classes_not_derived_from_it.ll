target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [32 x i8], align 8
  %v31 = alloca [20 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 12, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v30, i64 %t1
  store i32 4, ptr %t2, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v30, i64 %t4
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v30, i64 8
  store i32 6, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 20, i1 false)
  call void @"?init@Sample@@QEAAXAEBUSrc@@@Z"(ptr %v31, ptr %v30)
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v31, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v31, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t10, %t15
  %t17 = getelementptr inbounds i8, ptr %v31, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t16, %t19
  call void @"??1Planes@@QEAA@XZ"(ptr %v31)
  ret i32 %t20
}

define linkonce_odr dso_local void @"?init@Sample@@QEAAXAEBUSrc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??4Planes@@QEAAAEAU0@AEBUDesc@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?init@Sample@@QEAAXAEBUSrc@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Planes@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store i32 0, ptr %t4, align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Planes@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Planes@@QEAAAEAU0@AEBUDesc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 12, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??4Planes@@QEAAAEAU0@AEBUDesc@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

