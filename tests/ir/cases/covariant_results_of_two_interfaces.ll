target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [32 x i8], align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr @"??_7IA@@6B@", ptr %v33, align 8
  %t0 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr @"??_7IB@@6B@", ptr %t0, align 8
  store ptr @"??_7Both@@6BIA@@@", ptr %v33, align 8
  %t1 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr @"??_7Both@@6BIB@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v33, i64 16
  store i32 42, ptr %t2, align 4
  store ptr @"??_7More@@6BIA@@@", ptr %v33, align 8
  %t3 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr @"??_7More@@6BIB@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v33, i64 24
  store i32 3, ptr %t4, align 4
  store ptr %v33, ptr %v34, align 8
  %t5 = icmp eq ptr %v33, null
  %t6 = getelementptr inbounds i8, ptr %v33, i64 8
  %t7 = select i1 %t5, ptr null, ptr %t6
  store ptr %t7, ptr %v35, align 8
  store ptr %v33, ptr %v36, align 8
  %t8 = load ptr, ptr %v34, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds ptr, ptr %t9, i64 0
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call ptr %t11(ptr %t8)
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds ptr, ptr %t13, i64 1
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call i32 %t15(ptr %t12)
  %t17 = load ptr, ptr %v35, align 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds ptr, ptr %t18, i64 0
  %t20 = load ptr, ptr %t19, align 8
  %t21 = call ptr %t20(ptr %t17)
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 1
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(ptr %t21)
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t16, %t26
  %t28 = load ptr, ptr %v35, align 8
  %t29 = load ptr, ptr %t28, align 8
  %t30 = getelementptr inbounds ptr, ptr %t29, i64 0
  %t31 = load ptr, ptr %t30, align 8
  %t32 = call ptr %t31(ptr %t28)
  %t33 = load ptr, ptr %v35, align 8
  %t34 = icmp eq ptr %t32, %t33
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 %t35, 10000
  %t37 = add nsw i32 %t27, %t36
  %t38 = load ptr, ptr %v36, align 8
  %t39 = getelementptr inbounds i8, ptr %t38, i64 8
  %t40 = load ptr, ptr %t39, align 8
  %t41 = getelementptr inbounds ptr, ptr %t40, i64 3
  %t42 = load ptr, ptr %t41, align 8
  %t43 = call ptr %t42(ptr %t39)
  %t44 = icmp eq ptr %t43, %v33
  %t45 = zext i1 %t44 to i32
  %t46 = mul nsw i32 %t45, 100000
  %t47 = add nsw i32 %t37, %t46
  store i32 %t47, ptr %v37, align 4
  %t48 = load ptr, ptr %v36, align 8
  %t49 = getelementptr inbounds i8, ptr %t48, i64 8
  %t50 = load ptr, ptr %t49, align 8
  %t51 = getelementptr inbounds ptr, ptr %t50, i64 3
  %t52 = load ptr, ptr %t51, align 8
  %t53 = call ptr %t52(ptr %t49)
  %t54 = getelementptr inbounds i8, ptr %t53, i64 24
  %t55 = load i32, ptr %t54, align 4
  %t56 = mul nsw i32 %t55, 1000000
  %t57 = load i32, ptr %v37, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v37, align 4
  %t59 = load i32, ptr %v37, align 4
  %t60 = getelementptr inbounds i8, ptr %v33, i64 8
  call void @"??1IB@@UEAA@XZ"(ptr %t60)
  call void @"??1IA@@UEAA@XZ"(ptr %v33)
  ret i32 %t59
}

define linkonce_odr dso_local void @"??1IB@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7IB@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1IB@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1IA@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7IA@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1IA@@UEAA@XZ" = comdat any

@"??_7IA@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"_purecall", ptr @"?Tag@IA@@UEAAHXZ", ptr @"??_GIA@@UEAAPEAXI@Z"], comdat, align 8

$"??_7IA@@6B@" = comdat any

@"??_7IB@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"_purecall", ptr @"?Tag2@IB@@UEAAHXZ", ptr @"??_GIB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7IB@@6B@" = comdat any

@"??_7Both@@6BIA@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?Self@Both@@UEAAPEAU1@XZ", ptr @"?Tag@Both@@UEAAHXZ", ptr @"??_GBoth@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Both@@6BIA@@@" = comdat any

define linkonce_odr dso_local ptr @"?Self2@Both@@QEAAPEAUIB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Self2@Both@@UEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r7 = getelementptr inbounds i8, ptr %t1, i64 8
  ret ptr %r7
L2:
  ret ptr null
}

$"?Self2@Both@@QEAAPEAUIB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_EBoth@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EBoth@@W7EAAPEAXI@Z" = comdat any

@"??_7Both@@6BIB@@@" = linkonce_odr dso_local unnamed_addr constant [4 x ptr] [ptr @"?Self2@Both@@QEAAPEAUIB@@XZ", ptr @"?Tag2@Both@@UEAAHXZ", ptr @"??_EBoth@@W7EAAPEAXI@Z", ptr @"?Self2@Both@@UEAAPEAU1@XZ"], comdat, align 8

$"??_7Both@@6BIB@@@" = comdat any

@"??_7More@@6BIA@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?Self@Both@@UEAAPEAU1@XZ", ptr @"?Tag@Both@@UEAAHXZ", ptr @"??_GMore@@UEAAPEAXI@Z"], comdat, align 8

$"??_7More@@6BIA@@@" = comdat any

define linkonce_odr dso_local ptr @"?Self2@More@@QEAAPEAUIB@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Self2@More@@UEAAPEAU1@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r7 = getelementptr inbounds i8, ptr %t1, i64 8
  ret ptr %r7
L2:
  ret ptr null
}

$"?Self2@More@@QEAAPEAUIB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_EMore@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_GMore@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EMore@@W7EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"?Self2@More@@QEAAPEAUBoth@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 0
  %t1 = call ptr @"?Self2@More@@UEAAPEAU1@XZ"(ptr %t0)
  ret ptr %t1
}

$"?Self2@More@@QEAAPEAUBoth@@XZ" = comdat any

@"??_7More@@6BIB@@@" = linkonce_odr dso_local unnamed_addr constant [5 x ptr] [ptr @"?Self2@More@@QEAAPEAUIB@@XZ", ptr @"?Tag2@Both@@UEAAHXZ", ptr @"??_EMore@@W7EAAPEAXI@Z", ptr @"?Self2@More@@QEAAPEAUBoth@@XZ", ptr @"?Self2@More@@UEAAPEAU1@XZ"], comdat, align 8

$"??_7More@@6BIB@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GIA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1IA@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GIA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GIB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1IB@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GIB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBoth@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1IB@@UEAA@XZ"(ptr %t0)
  call void @"??1IA@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBoth@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GMore@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1IB@@UEAA@XZ"(ptr %t0)
  call void @"??1IA@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GMore@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?Tag@IA@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?Tag@IA@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Tag2@IB@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?Tag2@IB@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Self@Both@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Self@Both@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Tag@Both@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Tag@Both@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Self2@Both@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Self2@Both@@UEAAPEAU1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Tag2@Both@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"?Tag2@Both@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Self2@More@@UEAAPEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -8
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?Self2@More@@UEAAPEAU1@XZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

