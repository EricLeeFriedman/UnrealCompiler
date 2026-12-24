target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?call@@YAHAEAUBase@@@Z"(ptr %a0) noinline {
L0:
  %m0 = alloca [3 x i8], align 1
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 3, i1 false)
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0, i32 1, ptr %m0)
  %t5 = load ptr, ptr %v66, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 1
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5, i32 1)
  %t10 = add nsw i32 %t4, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca [8 x i8], align 8
  store ptr @"??_7Base@@6B@", ptr %v69, align 8
  store ptr @"??_7Over@@6B@", ptr %v69, align 8
  %t0 = call i32 @"?call@@YAHAEAUBase@@@Z"(ptr %v69)
  ret i32 %t0
}

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@Base@@UEAAHHUA@@@Z", ptr @"?g@Base@@UEAAHH@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Over@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@Over@@UEAAHHUA@@@Z", ptr @"?g@Over@@UEAAHH@Z"], comdat, align 8

$"??_7Over@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@Base@@UEAAHHUA@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  store ptr %a1, ptr %v55, align 8
  ret i32 1
}

$"?f@Base@@UEAAHHUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@Base@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  ret i32 2
}

$"?g@Base@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Over@@UEAAHHUA@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca i32, align 4
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v61, align 4
  store ptr %a1, ptr %v62, align 8
  ret i32 10
}

$"?f@Over@@UEAAHHUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@Over@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v64, align 4
  ret i32 20
}

$"?g@Over@@UEAAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

