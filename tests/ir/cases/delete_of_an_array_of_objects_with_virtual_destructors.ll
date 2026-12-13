target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_log@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca [8 x i8], align 8
  store ptr null, ptr %v25, align 8
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 24
  %t2 = add i64 %t1, 8
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  store i64 %t0, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t5 = load i64, ptr %m0, align 8
  %t6 = icmp ult i64 %t5, %t0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = getelementptr inbounds [24 x i8], ptr %t4, i64 %t5
  store ptr @"??_7Base@@6B@", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 0, ptr %t8, align 4
  store ptr @"??_7Comp@@6B@", ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 16
  store i32 5, ptr %t9, align 4
  %t10 = add i64 %t5, 1
  store i64 %t10, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t4, ptr %v25, align 8
  call void @"??1Header@@QEAA@XZ"(ptr %v25)
  %t11 = load i32, ptr @"?g_log@@3HA", align 4
  ret i32 %t11
}

define linkonce_odr dso_local void @"??1Header@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L4, label %L5
L4:
  %t6 = getelementptr inbounds i8, ptr %t4, i64 -8
  %t7 = load i64, ptr %t6, align 8
  store i64 %t7, ptr %m0, align 8
  br label %L6
L6:
  %t8 = load i64, ptr %m0, align 8
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = sub i64 %t8, 1
  store i64 %t10, ptr %m0, align 8
  %t11 = getelementptr inbounds [24 x i8], ptr %t4, i64 %t10
  call void @"??1Comp@@UEAA@XZ"(ptr %t11)
  br label %L6
L8:
  %t12 = mul i64 %t7, 24
  %t13 = add i64 %t12, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t6, i64 %t13)
  br label %L5
L5:
  br label %L3
L3:
  br label %L1
L1:
  %t14 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Header@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Comp@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Comp@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?g_log@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr @"?g_log@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"??1Base@@UEAA@XZ"(ptr %t4)
  ret void
}

$"??1Comp@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?g_log@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?g_log@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Comp@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GComp@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Comp@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GComp@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Comp@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GComp@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

