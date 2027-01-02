target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?unused@@3UD@@B" = comdat any

@"?unused@@3UD@@B" = weak_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?e1@@3UE@@B" = comdat any

@"?e1@@3UE@@B" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"c2" = comdat any

@"c2" = weak_odr dso_local global i32 0, comdat, align 4

$"?n@@3HA" = comdat any

@"?n@@3HA" = weak_odr dso_local global i32 0, comdat, align 4

$"guid" = comdat any

@"guid" = weak_odr dso_local constant [8 x i8] c"\05\00\00\00\06\00\00\00", comdat, align 4

$"late" = comdat any

@"late" = weak_odr dso_local constant [8 x i8] c"\07\00\00\00\08\00\00\00", comdat, align 4

define weak_odr dso_local dllexport i32 @"?f@S@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@S@@UEAAHXZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca ptr, align 8
  store ptr @"??_7I@@6B@", ptr %v29, align 8
  store ptr @"??_7S@@6B@", ptr %v29, align 8
  store ptr %v29, ptr %v30, align 8
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?n@@3HA", align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  %t7 = load i32, ptr @"?e1@@3UE@@B", align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr @"c2", align 4
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr @"?n@@3HA", align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"?read@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define dso_local i32 @"?read@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"guid", i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"late", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define weak_odr dso_local dllexport ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7I@@6B@", ptr %this, align 8
  store ptr @"??_7S@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0S@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 8, i1 false)
  store ptr @"??_7S@@6B@", ptr %this, align 8
  store ptr @"??_7S@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 8, i1 false)
  store ptr @"??_7S@@6B@", ptr %this, align 8
  store ptr @"??_7S@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0S@@QEAA@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4S@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 8, i1 false)
  store ptr %t0, ptr %this, align 8
  ret ptr %this
}

$"??4S@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4S@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %this, ptr align 8 %other, i64 8, i1 false)
  store ptr %t0, ptr %this, align 8
  ret ptr %this
}

$"??4S@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1S@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??1S@@UEAA@XZ" = comdat any

@"??_7I@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_GI@@UEAAPEAXI@Z"], comdat, align 8

$"??_7I@@6B@" = comdat any

@"??_7S@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x ptr] [ptr @"?f@S@@UEAAHXZ", ptr @"??_GS@@UEAAPEAXI@Z"], comdat, align 8

$"??_7S@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GI@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GI@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS@@UEAAPEAXI@Z" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

