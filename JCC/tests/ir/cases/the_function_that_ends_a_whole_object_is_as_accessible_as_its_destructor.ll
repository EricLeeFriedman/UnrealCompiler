target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport void @"??1Open@@UEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Open@@6B@", ptr %t5, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local dllexport void @"??1Guarded@@MEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Guarded@@6B@", ptr %t5, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local dllexport void @"??1Closed@@EEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Closed@@6B@", ptr %t5, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local void @"??1D@@UEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = add i64 16, 16
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define weak_odr dso_local dllexport ptr @"??0Open@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Open@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t1 = load ptr, ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %this, i64 %t4
  store ptr @"??_7Open@@6B@", ptr %t5, align 8
  ret ptr %this
}

$"??0Open@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0Open@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Open@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7Open@@6B@", ptr %t10, align 8
  %t11 = load ptr, ptr %this, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %this, i64 %t14
  store ptr @"??_7Open@@6B@", ptr %t15, align 8
  ret ptr %this
}

$"??0Open@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Open@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %this, i64 %t3
  %t5 = load ptr, ptr %other, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %other, i64 %t8
  ret ptr %this
}

$"??4Open@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??_DOpen@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr i8, ptr %this, i64 8
  call void @"??1Open@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1D@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??_DOpen@@QEAAXXZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0Guarded@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Guarded@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t1 = load ptr, ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %this, i64 %t4
  store ptr @"??_7Guarded@@6B@", ptr %t5, align 8
  ret ptr %this
}

$"??0Guarded@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0Guarded@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Guarded@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7Guarded@@6B@", ptr %t10, align 8
  %t11 = load ptr, ptr %this, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %this, i64 %t14
  store ptr @"??_7Guarded@@6B@", ptr %t15, align 8
  ret ptr %this
}

$"??0Guarded@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Guarded@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %this, i64 %t3
  %t5 = load ptr, ptr %other, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %other, i64 %t8
  ret ptr %this
}

$"??4Guarded@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??_DGuarded@@IEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr i8, ptr %this, i64 8
  call void @"??1Guarded@@MEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1D@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??_DGuarded@@IEAAXXZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0Closed@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Closed@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t1 = load ptr, ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %this, i64 %t4
  store ptr @"??_7Closed@@6B@", ptr %t5, align 8
  ret ptr %this
}

$"??0Closed@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0Closed@@QEAA@AEBV0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Closed@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7Closed@@6B@", ptr %t10, align 8
  %t11 = load ptr, ptr %this, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %this, i64 %t14
  store ptr @"??_7Closed@@6B@", ptr %t15, align 8
  ret ptr %this
}

$"??0Closed@@QEAA@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Closed@@QEAAAEAV0@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %this, i64 %t3
  %t5 = load ptr, ptr %other, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %other, i64 %t8
  ret ptr %this
}

$"??4Closed@@QEAAAEAV0@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??_DClosed@@AEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr i8, ptr %this, i64 8
  call void @"??1Closed@@EEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1D@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??_DClosed@@AEAAXXZ" = comdat any

@"??_7Open@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [1 x ptr] [ptr @"??_GOpen@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Open@@6B@" = comdat any

@"??_7Guarded@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [1 x ptr] [ptr @"??_GGuarded@@MEAAPEAXI@Z"], comdat, align 8

$"??_7Guarded@@6B@" = comdat any

@"??_7Closed@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [1 x ptr] [ptr @"??_GClosed@@EEAAPEAXI@Z"], comdat, align 8

$"??_7Closed@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GOpen@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -8
  %t0 = getelementptr i8, ptr %start, i64 8
  call void @"??1Open@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1D@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 16)
  br label %L2
L2:
  ret ptr %start
}

$"??_GOpen@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GGuarded@@MEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -8
  %t0 = getelementptr i8, ptr %start, i64 8
  call void @"??1Guarded@@MEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1D@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 16)
  br label %L2
L2:
  ret ptr %start
}

$"??_GGuarded@@MEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GClosed@@EEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -8
  %t0 = getelementptr i8, ptr %start, i64 8
  call void @"??1Closed@@EEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 8
  call void @"??1D@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 16)
  br label %L2
L2:
  ret ptr %start
}

$"??_GClosed@@EEAAPEAXI@Z" = comdat any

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

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8Open@@7B@" = comdat any

@"??_8Open@@7B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8Guarded@@7B@" = comdat any

@"??_8Guarded@@7B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

$"??_8Closed@@7B@" = comdat any

@"??_8Closed@@7B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x i32] [i32 0, i32 8], comdat, align 4

