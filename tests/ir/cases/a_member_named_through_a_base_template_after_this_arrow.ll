target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [16 x i8], align 8
  store ptr @"??_7?$List@PEAUItem@@@@6B@", ptr %v32, align 8
  store ptr @"??_7?$TreeV@PEAUItem@@@@6B@", ptr %v32, align 8
  store ptr @"??_7?$Sk@PEAUItem@@@@6B@", ptr %v32, align 8
  %t0 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 4, ptr %t0, align 4
  %t1 = call i32 @"?Count@?$Sk@PEAUItem@@@@QEAAHXZ"(ptr %v32)
  call void @"??1?$List@PEAUItem@@@@UEAA@XZ"(ptr %v32)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?Count@?$Sk@PEAUItem@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?GetItems@?$List@PEAUItem@@@@UEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t1, %t7
  ret i32 %t8
}

$"?Count@?$Sk@PEAUItem@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1?$List@PEAUItem@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$List@PEAUItem@@@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$List@PEAUItem@@@@UEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?GetItems@?$List@PEAUItem@@@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?GetItems@?$List@PEAUItem@@@@UEBAHXZ" = comdat any

@"??_7?$List@PEAUItem@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?GetItems@?$List@PEAUItem@@@@UEBAHXZ", ptr @"??_G?$List@PEAUItem@@@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$List@PEAUItem@@@@6B@" = comdat any

@"??_7?$TreeV@PEAUItem@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?GetItems@?$TreeV@PEAUItem@@@@UEBAHXZ", ptr @"??_G?$TreeV@PEAUItem@@@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$TreeV@PEAUItem@@@@6B@" = comdat any

@"??_7?$Sk@PEAUItem@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?GetItems@?$TreeV@PEAUItem@@@@UEBAHXZ", ptr @"??_G?$Sk@PEAUItem@@@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$Sk@PEAUItem@@@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$List@PEAUItem@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$List@PEAUItem@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$List@PEAUItem@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TreeV@PEAUItem@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$List@PEAUItem@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TreeV@PEAUItem@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Sk@PEAUItem@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$List@PEAUItem@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Sk@PEAUItem@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?GetItems@?$TreeV@PEAUItem@@@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"?GetItems@?$TreeV@PEAUItem@@@@UEBAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

