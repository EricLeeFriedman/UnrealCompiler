target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?code_of@@YAHAEBUError@@@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store ptr @"??_7Error@@6B@", ptr %m0, align 8
  store ptr @"??_7Bad@@6B@", ptr %m0, align 8
  %t0 = call i32 @"?code_of@@YAHAEBUError@@@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store ptr @"??_7Error@@6B@", ptr %m1, align 8
  %t1 = call i32 @"?code_of@@YAHAEBUError@@@Z"(ptr %m1)
  %t2 = add nsw i32 %t0, %t1
  call void @"??1Error@@UEAA@XZ"(ptr %m1)
  call void @"??1Error@@UEAA@XZ"(ptr %m0)
  ret i32 %t2
}

define linkonce_odr dso_local void @"??1Error@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Error@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Error@@UEAA@XZ" = comdat any

@"??_7Error@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GError@@UEAAPEAXI@Z", ptr @"?code@Error@@UEBAHXZ"], comdat, align 8

$"??_7Error@@6B@" = comdat any

@"??_7Bad@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBad@@UEAAPEAXI@Z", ptr @"?code@Bad@@UEBAHXZ"], comdat, align 8

$"??_7Bad@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GError@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Error@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GError@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBad@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Error@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBad@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?code@Error@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?code@Error@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?code@Bad@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 9, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?code@Bad@@UEBAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

