target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca [16 x i8], align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca [32 x i8], align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca ptr, align 8
  store i32 0, ptr %v42, align 4
  store ptr @"??_7Base@@6B@", ptr %v43, align 8
  store ptr @"??_7Mid@@6B@", ptr %v43, align 8
  store ptr @"??_7Leaf@@6B@", ptr %v43, align 8
  store ptr %v43, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call i32 @"?f@Leaf@@UEAAHH@Z"(ptr %t0, i32 1)
  %t2 = icmp eq i32 %t1, 11
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v42, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v42, align 4
  br label %L2
L2:
  store ptr %v43, ptr %v45, align 8
  %t5 = load ptr, ptr %v45, align 8
  %t6 = call i32 @"?g@Base@@UEAAHXZ"(ptr %t5)
  %t7 = icmp eq i32 %t6, 7
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load i32, ptr %v42, align 4
  %t9 = add nsw i32 %t8, 2
  store i32 %t9, ptr %v42, align 4
  br label %L4
L4:
  %t10 = call i32 @"?self@Leaf@@QEAAHXZ"(ptr %v43)
  %t11 = icmp eq i32 %t10, 14
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = load i32, ptr %v42, align 4
  %t13 = add nsw i32 %t12, 4
  store i32 %t13, ptr %v42, align 4
  br label %L6
L6:
  store ptr @"??_7Other@@6B@", ptr %v46, align 8
  %t14 = getelementptr inbounds i8, ptr %v46, i64 16
  store ptr @"??_7Base@@6B@", ptr %t14, align 8
  store ptr @"??_7Two@@6BOther@@@", ptr %v46, align 8
  %t15 = getelementptr inbounds i8, ptr %v46, i64 16
  store ptr @"??_7Two@@6BBase@@@", ptr %t15, align 8
  store ptr %v46, ptr %v47, align 8
  %t16 = load ptr, ptr %v47, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 16
  %t18 = call i32 @"?f@Two@@UEAAHH@Z"(ptr %t17, i32 2)
  %t19 = icmp eq i32 %t18, 22
  br i1 %t19, label %L7, label %L8
L7:
  %t20 = load i32, ptr %v42, align 4
  %t21 = add nsw i32 %t20, 8
  store i32 %t21, ptr %v42, align 4
  br label %L8
L8:
  store ptr null, ptr %v48, align 8
  %t22 = load ptr, ptr %v48, align 8
  %t23 = call i32 @"?touch@Quiet@@UEAAHH@Z"(ptr %t22, i32 5)
  %t24 = icmp eq i32 %t23, 15
  br i1 %t24, label %L9, label %L10
L9:
  %t25 = load i32, ptr %v42, align 4
  %t26 = add nsw i32 %t25, 16
  store i32 %t26, ptr %v42, align 4
  br label %L10
L10:
  store ptr @"??_7Base@@6B@", ptr %v49, align 8
  store ptr @"??_7Mid@@6B@", ptr %v49, align 8
  store ptr @"??_7Inherits@@6B@", ptr %v49, align 8
  store ptr %v49, ptr %v50, align 8
  %t27 = load ptr, ptr %v50, align 8
  %t28 = call i32 @"?f@Mid@@UEAAHH@Z"(ptr %t27, i32 3)
  %t29 = icmp eq i32 %t28, 103
  br i1 %t29, label %L11, label %L12
L11:
  %t30 = load i32, ptr %v42, align 4
  %t31 = add nsw i32 %t30, 32
  store i32 %t31, ptr %v42, align 4
  br label %L12
L12:
  %t32 = load i32, ptr %v42, align 4
  call void @"??1Base@@UEAA@XZ"(ptr %v49)
  %t33 = getelementptr inbounds i8, ptr %v46, i64 16
  call void @"??1Base@@UEAA@XZ"(ptr %t33)
  call void @"??1Base@@UEAA@XZ"(ptr %v43)
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"?f@Leaf@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

$"?f@Leaf@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?g@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?self@Leaf@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?f@Leaf@@UEAAHH@Z"(ptr %t0, i32 4)
  ret i32 %t1
}

$"?self@Leaf@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Two@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 %t0, 20
  ret i32 %t1
}

$"?f@Two@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?touch@Quiet@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?touch@Quiet@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Mid@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = add nsw i32 %t0, 100
  ret i32 %t1
}

$"?f@Mid@@UEAAHH@Z" = comdat any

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

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z", ptr @"?f@Base@@UEAAHH@Z", ptr @"?g@Base@@UEAAHXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Mid@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GMid@@UEAAPEAXI@Z", ptr @"?f@Mid@@UEAAHH@Z", ptr @"?g@Base@@UEAAHXZ"], comdat, align 8

$"??_7Mid@@6B@" = comdat any

@"??_7Leaf@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GLeaf@@UEAAPEAXI@Z", ptr @"?f@Leaf@@UEAAHH@Z", ptr @"?g@Base@@UEAAHXZ"], comdat, align 8

$"??_7Leaf@@6B@" = comdat any

@"??_7Other@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Other@@UEAAHXZ"], comdat, align 8

$"??_7Other@@6B@" = comdat any

@"??_7Two@@6BOther@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Other@@UEAAHXZ"], comdat, align 8

$"??_7Two@@6BOther@@@" = comdat any

define linkonce_odr dso_local ptr @"??_ETwo@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GTwo@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ETwo@@WBA@EAAPEAXI@Z" = comdat any

@"??_7Two@@6BBase@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_ETwo@@WBA@EAAPEAXI@Z", ptr @"?f@Two@@UEAAHH@Z", ptr @"?g@Base@@UEAAHXZ"], comdat, align 8

$"??_7Two@@6BBase@@@" = comdat any

@"??_7Inherits@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GInherits@@UEAAPEAXI@Z", ptr @"?f@Mid@@UEAAHH@Z", ptr @"?g@Base@@UEAAHXZ"], comdat, align 8

$"??_7Inherits@@6B@" = comdat any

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

define linkonce_odr dso_local ptr @"??_GMid@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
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

$"??_GMid@@UEAAPEAXI@Z" = comdat any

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

define linkonce_odr dso_local ptr @"??_GInherits@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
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

$"??_GInherits@@UEAAPEAXI@Z" = comdat any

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

define linkonce_odr dso_local i32 @"?h@Other@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?h@Other@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

