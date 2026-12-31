target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

define weak_odr dso_local dllexport void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr @"?ended@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport void @"??1Widget@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7Widget@@6B@", ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr @"?ended@@3HA", align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t12 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Widget@@UEAA@XZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [32 x i8], align 8
  %v22 = alloca ptr, align 8
  %t0 = call ptr @"??0Widget@@QEAA@XZ"(ptr %v21, i32 1)
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  %t2 = call ptr @"??0Widget@@QEAA@AEBV0@@Z"(ptr %t1, ptr %v21, i32 1)
  store ptr %t1, ptr %v22, align 8
  %t3 = load ptr, ptr %v22, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %t3, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t3, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call ptr %t12(ptr %t9, i32 1)
  br label %L2
L2:
  %t14 = getelementptr i8, ptr %v21, i64 16
  call void @"??1Widget@@UEAA@XZ"(ptr %t14)
  %t15 = getelementptr inbounds i8, ptr %v21, i64 16
  call void @"??1Base@@UEAA@XZ"(ptr %t15)
  %t16 = load i32, ptr @"?ended@@3HA", align 4
  ret i32 %t16
}

define weak_odr dso_local dllexport ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 3, ptr %t0, align 4
  ret ptr %this
}

$"??0Base@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Base@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Base@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  ret ptr %this
}

$"??4Base@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0Widget@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Widget@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 3, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7Widget@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 4, ptr %t7, align 4
  ret ptr %this
}

$"??0Widget@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0Widget@@QEAA@AEBV0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Widget@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t0, i64 8
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  br label %L2
L2:
  %t9 = load ptr, ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %this, i64 %t12
  store ptr @"??_7Widget@@6B@", ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %this, i64 8
  %t15 = getelementptr inbounds i8, ptr %other, i64 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  %t17 = load ptr, ptr %this, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %this, i64 %t20
  store ptr @"??_7Widget@@6B@", ptr %t21, align 8
  ret ptr %this
}

$"??0Widget@@QEAA@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Widget@@QEAAAEAV0@AEBV0@@Z"(ptr %this, ptr %other) comdat {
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
  %t10 = getelementptr inbounds i8, ptr %t4, i64 8
  %t11 = getelementptr inbounds i8, ptr %t9, i64 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  %t13 = getelementptr inbounds i8, ptr %this, i64 8
  %t14 = getelementptr inbounds i8, ptr %other, i64 8
  %t15 = load i32, ptr %t14, align 4
  store i32 %t15, ptr %t13, align 4
  ret ptr %this
}

$"??4Widget@@QEAAAEAV0@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??_DWidget@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr i8, ptr %this, i64 16
  call void @"??1Widget@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Base@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??_DWidget@@QEAAXXZ" = comdat any

@"??_7Base@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [1 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Widget@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [1 x ptr] [ptr @"??_GWidget@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Widget@@6B@" = comdat any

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

define linkonce_odr dso_local ptr @"??_GWidget@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -16
  %t0 = getelementptr i8, ptr %start, i64 16
  call void @"??1Widget@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1Base@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GWidget@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"??_8Widget@@7B@" = comdat any

@"??_8Widget@@7B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

