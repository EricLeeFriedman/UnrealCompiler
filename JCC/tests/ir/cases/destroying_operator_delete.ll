target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

@"?got@@3HA" = dso_local global i32 0, align 4

define dso_local void @"??3Tagged@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %a0, i8 %a1) {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca [1 x i8], align 1
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  store i8 %a1, ptr %v56, align 1
  %t0 = load ptr, ptr %v55, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 -8
  %t3 = select i1 %t1, ptr null, ptr %t2
  store ptr %t3, ptr %v58, align 8
  %t4 = load ptr, ptr %v55, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v58, align 8
  %t7 = load i64, ptr %t6, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t5, %t9
  %t11 = load ptr, ptr %v58, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 12
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t10, %t14
  %t16 = load i32, ptr @"?got@@3HA", align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr @"?got@@3HA", align 4
  %t18 = load ptr, ptr %v58, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t18)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 5, ptr %t0, align 4
  store ptr %t0, ptr %v60, align 8
  %t1 = load ptr, ptr %v60, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??_GA@@UEAAPEAXI@Z"(ptr %t1, i32 1)
  br label %L2
L2:
  store ptr null, ptr %v61, align 8
  %t4 = load ptr, ptr %v61, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = call ptr @"??_GA@@UEAAPEAXI@Z"(ptr %t4, i32 1)
  br label %L4
L4:
  %t7 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 20)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 20, i1 false)
  store i32 1, ptr %t7, align 4
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = call ptr @"??_GBig@@UEAAPEAXI@Z"(ptr %t7, i32 1)
  br label %L6
L6:
  %t10 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  store ptr @"??_7B@@6B@", ptr %t10, align 8
  store ptr @"??_7D@@6B@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 16
  store i32 3, ptr %t11, align 4
  store ptr %t10, ptr %v62, align 8
  %t12 = load ptr, ptr %v62, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store i32 40, ptr %t13, align 4
  %t14 = load ptr, ptr %v62, align 8
  %t15 = icmp ne ptr %t14, null
  br i1 %t15, label %L7, label %L8
L7:
  %t16 = load ptr, ptr %t14, align 8
  %t17 = getelementptr inbounds ptr, ptr %t16, i64 0
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call ptr %t18(ptr %t14, i32 1)
  br label %L8
L8:
  %t20 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t21 = sext i32 1 to i64
  store i64 %t21, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %t20, i64 8
  store i32 5, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 12
  store i32 2, ptr %t23, align 4
  %t24 = icmp ne ptr %t20, null
  br i1 %t24, label %L9, label %L10
L9:
  %t25 = call ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %t20, i32 1)
  br label %L10
L10:
  %t26 = load i32, ptr @"?got@@3HA", align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = load i32, ptr @"?ended@@3HA", align 4
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??_GA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L2:
  call void @"??1A@@QEAA@XZ"(ptr %this)
  ret ptr %this
L1:
  call void @"??3A@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %this, i8 undef)
  ret ptr %this
}

$"??_GA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBig@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L2:
  ret ptr %this
L1:
  call void @"??3Big@@SAXPEAU0@Udestroying_delete_t@std@@_K@Z"(ptr %this, i8 undef, i64 20)
  ret ptr %this
}

$"??_GBig@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L2:
  ret ptr %this
L1:
  %base = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??3Tagged@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %base, i8 undef)
  ret ptr %this
}

$"??_GBoth@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3A@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v22, align 8
  store i8 %a1, ptr %v23, align 1
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?got@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?got@@3HA", align 4
  %t4 = load ptr, ptr %v22, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t4)
  ret void
}

$"??3A@@SAXPEAU0@Udestroying_delete_t@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??3Big@@SAXPEAU0@Udestroying_delete_t@std@@_K@Z"(ptr %a0, i8 %a1, i64 %a2) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca i64, align 8
  store ptr %a0, ptr %v28, align 8
  store i8 %a1, ptr %v29, align 1
  store i64 %a2, ptr %v30, align 8
  %t0 = load i64, ptr %v30, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load i32, ptr @"?got@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?got@@3HA", align 4
  %t4 = load ptr, ptr %v28, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t4)
  ret void
}

$"??3Big@@SAXPEAU0@Udestroying_delete_t@std@@_K@Z" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L2:
  call void @"??1B@@UEAA@XZ"(ptr %this)
  ret ptr %this
L1:
  call void @"??3B@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %this, i8 undef)
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L2:
  call void @"??1D@@UEAA@XZ"(ptr %this)
  ret ptr %this
L1:
  call void @"??3B@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %this, i8 undef)
  ret ptr %this
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1B@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3B@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v36, align 8
  store i8 %a1, ptr %v37, align 1
  %t0 = load ptr, ptr %v36, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr @"?got@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?got@@3HA", align 4
  %t5 = load ptr, ptr %v36, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call ptr %t8(ptr %t5, i32 0)
  %t10 = load ptr, ptr %v36, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t10)
  ret void
}

$"??3B@@SAXPEAU0@Udestroying_delete_t@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7D@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??1B@@UEAA@XZ"(ptr %t3)
  ret void
}

$"??1D@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

