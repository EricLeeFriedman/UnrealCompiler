target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [16 x i8], align 8
  %v26 = alloca [1 x i8], align 1
  store ptr @"??_7B@@6B@", ptr %v25, align 8
  store ptr @"??_7D@@6B@", ptr %v25, align 8
  call void @"?Clear@D@@QEAAXXZ"(ptr %v25)
  call void @"?Reset@E@@QEAAXXZ"(ptr %v26)
  %t0 = load i32, ptr @"?g@@3HA", align 4
  call void @"??1E@@QEAA@XZ"(ptr %v26)
  call void @"??1D@@UEAA@XZ"(ptr %v25)
  ret i32 %t0
}

define linkonce_odr dso_local void @"?Clear@D@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??1B@@UEAA@XZ"(ptr %t0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr null, ptr %t2, align 8
  ret void
}

$"?Clear@D@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?Reset@E@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??1E@@QEAA@XZ"(ptr %t0)
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1E@@QEAA@XZ"(ptr %t1)
  ret void
}

$"?Reset@E@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??1E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?g@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?g@@3HA", align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr @"?g@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??1B@@UEAA@XZ"(ptr %t3)
  ret void
}

$"??1D@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?g@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?g@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@UEAA@XZ" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1B@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1D@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

