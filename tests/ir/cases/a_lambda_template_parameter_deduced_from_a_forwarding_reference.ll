target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  store ptr %a0, ptr %v40, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  store i32 1, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call ptr @"??$fwd@AEAUPay@@@@YAAEAUPay@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??0Pay@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t2)
  %t4 = load ptr, ptr %v37, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = getelementptr inbounds i8, ptr %v41, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v37, align 8
  store i32 %t9, ptr %t10, align 4
  ret void
}

define internal void @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  store ptr %a0, ptr %v40, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  store i32 1, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call ptr @"??$fwd@UPay@@@@YA$$QEAUPay@@AEAU0@@Z"(ptr %t1)
  %t3 = call ptr @"??0Pay@@QEAA@$$QEAU0@@Z"(ptr %t0, ptr %t2)
  %t4 = load ptr, ptr %v37, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = getelementptr inbounds i8, ptr %v41, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v37, align 8
  store i32 %t9, ptr %t10, align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"??$fwd@AEBUPay@@@@YAAEBUPay@@AEBU0@@Z"(ptr %t0)
  %t2 = call ptr @"??0Pay@@QEAA@AEBU0@@Z"(ptr %v45, ptr %t1)
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v45, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v37, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define internal void @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v37, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"??$fwd@UPay@@@@YA$$QEAUPay@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??0Pay@@QEAA@$$QEAU0@@Z"(ptr %v45, ptr %t1)
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v45, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v37, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca [8 x i8], align 8
  %v42 = alloca [8 x i8], align 8
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  store i32 0, ptr %v37, align 4
  store ptr %v37, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v37, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v42, ptr align 8 %m1, i64 8, i1 false)
  %t0 = call ptr @"??0Pay@@QEAA@XZ"(ptr %v46)
  call void @"lambda.2"(ptr %v38, ptr %v46)
  %t1 = call ptr @"??0Pay@@QEAA@XZ"(ptr %m2)
  call void @"lambda.3"(ptr %v38, ptr %m2)
  %t2 = call ptr @"??0Pay@@QEAA@XZ"(ptr %v47)
  call void @"lambda.4"(ptr %v42, ptr %v47)
  call void @"lambda.5"(ptr %v42, ptr %v46)
  %t3 = load i32, ptr %v37, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0Pay@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Pay@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAUPay@@@@YAAEAUPay@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@AEAUPay@@@@YAAEAUPay@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pay@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pay@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@UPay@@@@YA$$QEAUPay@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@UPay@@@@YA$$QEAUPay@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pay@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pay@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEBUPay@@@@YAAEBUPay@@AEBU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$fwd@AEBUPay@@@@YAAEBUPay@@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

