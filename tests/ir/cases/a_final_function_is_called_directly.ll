target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@Two@@2HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i32, align 4
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [32 x i8], align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store i32 0, ptr %v36, align 4
  store ptr @"??_7Base@@6B@", ptr %v37, align 8
  store ptr @"??_7Leaf@@6B@", ptr %v37, align 8
  store ptr %v37, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i32 @"?f@Leaf@@UEAAHH@Z"(ptr %t0, i32 1)
  %t2 = icmp eq i32 %t1, 11
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v36, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v36, align 4
  br label %L2
L2:
  store ptr @"??_7Other@@6B@", ptr %v39, align 8
  %t5 = getelementptr inbounds i8, ptr %v39, i64 16
  store ptr @"??_7Base@@6B@", ptr %t5, align 8
  store ptr @"??_7Two@@6BOther@@@", ptr %v39, align 8
  %t6 = getelementptr inbounds i8, ptr %v39, i64 16
  store ptr @"??_7Two@@6BBase@@@", ptr %t6, align 8
  store ptr %v39, ptr %v40, align 8
  %t7 = load ptr, ptr %v40, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = call i32 @"?f@Two@@UEAAHH@Z"(ptr %t8, i32 2)
  %t10 = icmp eq i32 %t9, 22
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load i32, ptr %v36, align 4
  %t12 = add nsw i32 %t11, 2
  store i32 %t12, ptr %v36, align 4
  br label %L4
L4:
  %t13 = load ptr, ptr %v40, align 8
  %t14 = icmp eq ptr %t13, null
  %t15 = getelementptr inbounds i8, ptr %t13, i64 16
  %t16 = select i1 %t14, ptr null, ptr %t15
  store ptr %t16, ptr %v41, align 8
  %t17 = load ptr, ptr %v41, align 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds ptr, ptr %t18, i64 1
  %t20 = load ptr, ptr %t19, align 8
  %t21 = call i32 %t20(ptr %t17, i32 3)
  %t22 = icmp eq i32 %t21, 23
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load i32, ptr %v36, align 4
  %t24 = add nsw i32 %t23, 4
  store i32 %t24, ptr %v36, align 4
  br label %L6
L6:
  store ptr null, ptr %v42, align 8
  %t25 = load ptr, ptr %v42, align 8
  %t26 = call i32 @"?touch@Quiet@@UEAAHH@Z"(ptr %t25, i32 5)
  %t27 = icmp eq i32 %t26, 15
  br i1 %t27, label %L7, label %L8
L7:
  %t28 = load i32, ptr %v36, align 4
  %t29 = add nsw i32 %t28, 8
  store i32 %t29, ptr %v36, align 4
  br label %L8
L8:
  %t30 = load i32, ptr %v36, align 4
  %t31 = getelementptr inbounds i8, ptr %v39, i64 16
  call void @"??1Base@@UEAA@XZ"(ptr %t31)
  call void @"??1Base@@UEAA@XZ"(ptr %v37)
  ret i32 %t30
}

define linkonce_odr dso_local i32 @"?f@Leaf@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

$"?f@Leaf@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Two@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = add nsw i32 %t0, 20
  ret i32 %t1
}

$"?f@Two@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?touch@Quiet@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?touch@Quiet@@UEAAHH@Z" = comdat any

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

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z", ptr @"?f@Base@@UEAAHH@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Leaf@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GLeaf@@UEAAPEAXI@Z", ptr @"?f@Leaf@@UEAAHH@Z"], comdat, align 8

$"??_7Leaf@@6B@" = comdat any

@"??_7Other@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@Other@@UEAAHXZ"], comdat, align 8

$"??_7Other@@6B@" = comdat any

@"??_7Two@@6BOther@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@Other@@UEAAHXZ"], comdat, align 8

$"??_7Two@@6BOther@@@" = comdat any

define linkonce_odr dso_local ptr @"??_ETwo@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GTwo@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ETwo@@WBA@EAAPEAXI@Z" = comdat any

@"??_7Two@@6BBase@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_ETwo@@WBA@EAAPEAXI@Z", ptr @"?f@Two@@UEAAHH@Z"], comdat, align 8

$"??_7Two@@6BBase@@@" = comdat any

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

define linkonce_odr dso_local ptr @"??_GLeaf@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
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

$"??_GLeaf@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GTwo@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Base@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GTwo@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Base@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  ret i32 %t0
}

$"?f@Base@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@Other@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?g@Other@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

