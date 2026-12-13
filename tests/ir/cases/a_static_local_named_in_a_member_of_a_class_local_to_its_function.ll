target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?outer@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  %v30 = alloca [24 x i8], align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp sgt i32 %t0, 1
  %t2 = call ptr @"??0W@?1??outer@@YAHH@Z@QEAA@_N@Z"(ptr %v30, i1 zeroext %t1)
  %t3 = load ptr, ptr %v30, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 1
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %v30)
  %t7 = load i32, ptr %v22, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  call void @"??1Base@@UEAA@XZ"(ptr %v30)
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?outer@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?outer@@YAHH@Z"(i32 2)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0W@?1??outer@@YAHH@Z@QEAA@_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  %t5 = zext i1 false to i8
  store i8 %t5, ptr %t4, align 1
  store ptr @"??_7W@?1??outer@@YAHH@Z@6B@", ptr %t1, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i8, ptr %v27, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = zext i1 %t8 to i8
  store i8 %t11, ptr %t10, align 1
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 16
  %t14 = load i8, ptr %t13, align 1
  %t15 = trunc i8 %t14 to i1
  br i1 %t15, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t16 = phi i64 [ 1, %L1 ], [ 0, %L2 ]
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i64, ptr %t18, align 8
  %t20 = or i64 %t19, %t16
  store i64 %t20, ptr %t18, align 8
  %t21 = load i64, ptr @"static.24.0", align 8
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  %t24 = load i64, ptr %t23, align 8
  %t25 = or i64 %t24, %t21
  store i64 %t25, ptr %t23, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  ret ptr %t26
}

$"??0W@?1??outer@@YAHH@Z@QEAA@_N@Z" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7W@?1??outer@@YAHH@Z@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GW@?1??outer@@YAHH@Z@UEAAPEAXI@Z", ptr @"?go@W@?1??outer@@YAHH@Z@UEAAHXZ"], comdat, align 8

$"??_7W@?1??outer@@YAHH@Z@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GW@?1??outer@@YAHH@Z@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GW@?1??outer@@YAHH@Z@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@W@?1??outer@@YAHH@Z@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?go@W@?1??outer@@YAHH@Z@UEAAHXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"static.24.0" = internal global i64 6, align 8

