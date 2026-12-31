target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?end@@YAXPEAUQuiet@@@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  call void @"??1Quiet@@UEAA@XZ"(ptr %t0)
  ret void
}

define dso_local void @"?end@@YAXPEAULast@@@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  call void @"??1Last@@UEAA@XZ"(ptr %t0)
  ret void
}

define dso_local void @"?end@@YAXPEAU?$Of@UEmpty@@@@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  call void @"??1?$Of@UEmpty@@@@UEAA@XZ"(ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca [56 x i8], align 8
  %v79 = alloca [1 x ptr], align 8
  store ptr @"??_7Base@@6B@", ptr %v77, align 8
  store ptr @"??_7Loud@@6B@", ptr %v77, align 8
  %t0 = getelementptr inbounds i8, ptr %v77, i64 8
  %t1 = getelementptr inbounds i8, ptr %v77, i64 9
  %t2 = getelementptr inbounds i8, ptr %v77, i64 10
  %t3 = getelementptr inbounds i8, ptr %v77, i64 16
  %t4 = getelementptr inbounds i8, ptr %v77, i64 24
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  %t6 = getelementptr inbounds i8, ptr %t4, i64 2
  store ptr @"??_7Louder@@6B@", ptr %v77, align 8
  %t7 = getelementptr inbounds i8, ptr %v77, i64 32
  %t8 = getelementptr inbounds i8, ptr %v77, i64 33
  %t9 = getelementptr inbounds i8, ptr %v77, i64 40
  %t10 = getelementptr inbounds i8, ptr %v77, i64 48
  %t11 = getelementptr inbounds i8, ptr %v77, i64 48
  store ptr %v77, ptr %t11, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %v77, i64 40
  store ptr %t12, ptr %t13, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %v77, i64 16
  store ptr %t14, ptr %t15, align 8
  call void @"??1Louder@@UEAA@XZ"(ptr %v77)
  call void @llvm.memset.p0.i64(ptr align 8 %v79, i8 0, i64 8, i1 false)
  store ptr @"?end@@YAXPEAUQuiet@@@Z", ptr %v79, align 8
  %t16 = load i32, ptr @"?seen@@3HA", align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %v79, i64 %t19
  %t21 = load ptr, ptr %t20, align 8
  %t22 = icmp ne ptr %t21, null
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t17, %t23
  ret i32 %t24
}

define linkonce_odr dso_local void @"??1Quiet@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 12
  %t1 = getelementptr inbounds i8, ptr %t0, i64 2
  call void @"??1Empty@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 1
  call void @"??1Empty@@QEAA@XZ"(ptr %t2)
  call void @"??1Empty@@QEAA@XZ"(ptr %t0)
  %t3 = getelementptr inbounds i8, ptr %this, i64 11
  call void @"??1Empty@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr %this, i64 10
  call void @"??1Empty@@QEAA@XZ"(ptr %t4)
  %t5 = getelementptr inbounds i8, ptr %this, i64 9
  call void @"??1Empty@@QEAA@XZ"(ptr %t5)
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Empty@@QEAA@XZ"(ptr %t6)
  ret void
}

$"??1Quiet@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Last@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  call void @"??1Part@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t2)
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Part@@QEAA@XZ"(ptr %t3)
  ret void
}

$"??1Last@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Of@UEmpty@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 11
  call void @"??1Empty@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 10
  call void @"??1Empty@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %this, i64 9
  call void @"??1Empty@@QEAA@XZ"(ptr %t2)
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Empty@@QEAA@XZ"(ptr %t3)
  ret void
}

$"??1?$Of@UEmpty@@@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Louder@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Louder@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 48
  call void @"??1Part@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  call void @"??1Part@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %this, i64 33
  call void @"??1Empty@@QEAA@XZ"(ptr %t2)
  %t3 = getelementptr inbounds i8, ptr %this, i64 32
  call void @"??1Empty@@QEAA@XZ"(ptr %t3)
  call void @"??1Loud@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1Louder@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Loud@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Loud@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  %t1 = getelementptr inbounds i8, ptr %t0, i64 2
  call void @"??1Empty@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 1
  call void @"??1Empty@@QEAA@XZ"(ptr %t2)
  call void @"??1Empty@@QEAA@XZ"(ptr %t0)
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr %this, i64 10
  call void @"??1Empty@@QEAA@XZ"(ptr %t4)
  %t5 = getelementptr inbounds i8, ptr %this, i64 9
  call void @"??1Empty@@QEAA@XZ"(ptr %t5)
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Empty@@QEAA@XZ"(ptr %t6)
  ret void
}

$"??1Loud@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Empty@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Empty@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 1
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %t3)
  %t8 = add nsw i32 %t1, %t7
  store i32 %t8, ptr @"?seen@@3HA", align 4
  br label %L1
L1:
  %t9 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Part@@QEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z", ptr @"?f@Base@@UEAAHXZ", ptr @"?missing@Base@@UEAAHXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Loud@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GLoud@@UEAAPEAXI@Z", ptr @"?f@Loud@@UEAAHXZ", ptr @"?missing@Base@@UEAAHXZ"], comdat, align 8

$"??_7Loud@@6B@" = comdat any

@"??_7Louder@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GLouder@@UEAAPEAXI@Z", ptr @"?f@Louder@@UEAAHXZ", ptr @"?missing@Base@@UEAAHXZ"], comdat, align 8

$"??_7Louder@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GLoud@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Loud@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GLoud@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GLouder@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Louder@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 56)
  br label %L2
L2:
  ret ptr %this
}

$"??_GLouder@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?missing@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?missing@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Loud@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@Loud@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Louder@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?f@Louder@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

