target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"??1B@@UEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [8 x i8], align 8
  %v24 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr @"??_7B@@6B@", ptr %v23, align 8
  store ptr @"??_7D@@6B@", ptr %v23, align 8
  store ptr @"??_7B@@6B@", ptr %v24, align 8
  store ptr @"??_7C@@6B@", ptr %v24, align 8
  store ptr %v23, ptr %v25, align 8
  store ptr %v24, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load ptr, ptr %v26, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 1
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(ptr %t6)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t5, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = add nsw i32 %t15, %t16
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t17, %t18
  call void @"??1B@@UEAA@XZ"(ptr %v24)
  call void @"??1D@@UEAA@XZ"(ptr %v23)
  ret i32 %t19
}

define linkonce_odr dso_local void @"??1D@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1B@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??1D@@UEAA@XZ" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"?f@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z", ptr @"?f@D@@UEAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

@"??_7C@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GC@@UEAAPEAXI@Z", ptr @"?f@B@@UEAAHXZ"], comdat, align 8

$"??_7C@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1D@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1B@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GC@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@B@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@D@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@D@@UEAAHXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

