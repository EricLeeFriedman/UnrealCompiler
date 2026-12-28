target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 4
  %v48 = alloca [8 x i8], align 4
  %v49 = alloca [8 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  store i32 0, ptr %v46, align 4
  store i32 5, ptr %v46, align 4
  store i32 0, ptr %v47, align 4
  %t0 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 0, ptr %t0, align 4
  store i32 0, ptr %v48, align 4
  %t1 = getelementptr inbounds i8, ptr %v48, i64 4
  store i32 0, ptr %t1, align 4
  store i32 0, ptr %v49, align 4
  %t2 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 0, ptr %t2, align 4
  call void @"?move@User@@QEAAX$$QEAUAlloc@@@Z"(ptr %v47, ptr %v46)
  call void @"?copy@User@@QEAAXAEBUAlloc@@@Z"(ptr %v48, ptr %v46)
  call void @"?same@User@@QEAAXAEBUHeld@@@Z"(ptr %v49, ptr %v48)
  store i32 0, ptr %v50, align 4
  store i32 0, ptr %v51, align 4
  store i32 7, ptr %v51, align 4
  %t3 = call ptr @"??4?$Pointer@UAlloc@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v50, ptr %v51)
  %t4 = load i32, ptr %v47, align 4
  %t5 = getelementptr inbounds i8, ptr %v47, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 10, %t6
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v48, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 100, %t10
  %t12 = add nsw i32 %t8, %t11
  %t13 = getelementptr inbounds i8, ptr %v49, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 1000, %t14
  %t16 = add nsw i32 %t12, %t15
  %t17 = load i32, ptr %v50, align 4
  %t18 = mul nsw i32 10000, %t17
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local void @"?move@User@@QEAAX$$QEAUAlloc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call ptr @"??0Held@@QEAA@$$QEAUAlloc@@@Z"(ptr %m0, ptr %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"?move@User@@QEAAX$$QEAUAlloc@@@Z" = comdat any

define linkonce_odr dso_local void @"?copy@User@@QEAAXAEBUAlloc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v26, align 8
  %t2 = call ptr @"??0Held@@QEAA@AEBUAlloc@@@Z"(ptr %m0, ptr %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"?copy@User@@QEAAXAEBUAlloc@@@Z" = comdat any

define linkonce_odr dso_local void @"?same@User@@QEAAXAEBUHeld@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v28, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 8, i1 false)
  ret void
}

$"?same@User@@QEAAXAEBUHeld@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Pointer@UAlloc@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = call ptr @"?get@?$Part@UAlloc@@@@QEAAAEAUAlloc@@XZ"(ptr %t1)
  %t3 = call ptr @"??0?$Part@UAlloc@@@@QEAA@$$QEAUAlloc@@@Z"(ptr %m0, ptr %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %m0, i64 4, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4?$Pointer@UAlloc@@@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@$$QEAUAlloc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Held@@QEAA@$$QEAUAlloc@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@AEBUAlloc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Held@@QEAA@AEBUAlloc@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Part@UAlloc@@@@QEAAAEAUAlloc@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@?$Part@UAlloc@@@@QEAAAEAUAlloc@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Part@UAlloc@@@@QEAA@$$QEAUAlloc@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Part@UAlloc@@@@QEAA@$$QEAUAlloc@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

