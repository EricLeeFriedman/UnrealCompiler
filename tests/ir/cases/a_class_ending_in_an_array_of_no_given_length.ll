target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??2@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v11 = alloca i64, align 8
  %v12 = alloca ptr, align 8
  store i64 %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

define dso_local i32 @"?sum@@YAHPEBUHeader@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store i32 0, ptr %v33, align 4
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v34, align 4
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp slt i32 %t0, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v31, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %v34, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load i32, ptr %v33, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v33, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v34, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v34, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v33, align 4
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [32 x i8], align 1
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca [4 x i32], align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v36, i8 0, i64 32, i1 false)
  store ptr @"??_7Payload@@6B@", ptr %v36, align 8
  store ptr @"??_7?$TypedPayload@_J@@6B@", ptr %v36, align 8
  store ptr %v36, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  store i32 %t4, ptr %v38, align 4
  %t5 = load ptr, ptr %v37, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call ptr %t8(ptr %t5, i32 0)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 16, i1 false)
  store i32 3, ptr %v39, align 4
  %t10 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 10, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 20, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v39, i64 12
  store i32 30, ptr %t12, align 4
  store ptr %v39, ptr %v40, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  %t13 = load ptr, ptr %v40, align 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %v41, align 4
  %t15 = load i32, ptr %v38, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = load ptr, ptr %v40, align 8
  %t18 = call i32 @"?sum@@YAHPEBUHeader@@@Z"(ptr %t17)
  %t19 = add nsw i32 %t16, %t18
  %t20 = trunc i64 4 to i32
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v41, align 4
  %t24 = mul nsw i32 %t23, 10000
  %t25 = add nsw i32 %t22, %t24
  %t26 = trunc i64 8 to i32
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

@"??_7Payload@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GPayload@@UEAAPEAXI@Z", ptr @"?Kind@Payload@@UEBAHXZ"], comdat, align 8

$"??_7Payload@@6B@" = comdat any

@"??_7?$TypedPayload@_J@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$TypedPayload@_J@@UEAAPEAXI@Z", ptr @"?Kind@?$TypedPayload@_J@@UEBAHXZ"], comdat, align 8

$"??_7?$TypedPayload@_J@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GPayload@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Payload@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GPayload@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TypedPayload@_J@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Payload@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TypedPayload@_J@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?Kind@Payload@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?Kind@Payload@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Kind@?$TypedPayload@_J@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?Kind@?$TypedPayload@_J@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Payload@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Payload@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Payload@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

