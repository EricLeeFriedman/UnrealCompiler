target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [32 x i8], align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr @"??_7UObj@@6B@", ptr %v31, align 8
  %t0 = getelementptr inbounds i8, ptr %v31, i64 16
  store ptr @"??_7IA@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v31, i64 24
  store ptr @"??_7IB@@6B@", ptr %t1, align 8
  store ptr @"??_7T@@6BUObj@@@", ptr %v31, align 8
  %t2 = getelementptr inbounds i8, ptr %v31, i64 16
  store ptr @"??_7T@@6BIA@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v31, i64 24
  store ptr @"??_7T@@6BIB@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 7, ptr %t4, align 4
  %t5 = icmp eq ptr %v31, null
  %t6 = getelementptr inbounds i8, ptr %v31, i64 16
  %t7 = select i1 %t5, ptr null, ptr %t6
  store ptr %t7, ptr %v32, align 8
  %t8 = icmp eq ptr %v31, null
  %t9 = getelementptr inbounds i8, ptr %v31, i64 24
  %t10 = select i1 %t8, ptr null, ptr %t9
  store ptr %t10, ptr %v33, align 8
  %t11 = load ptr, ptr %v32, align 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds ptr, ptr %t12, i64 0
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call ptr %t14(ptr %t11)
  %t16 = icmp eq ptr %t15, %v31
  %t17 = load ptr, ptr %v33, align 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds ptr, ptr %t18, i64 0
  %t20 = load ptr, ptr %t19, align 8
  %t21 = call ptr %t20(ptr %t17)
  %t22 = icmp eq ptr %t21, %v31
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 10
  %t25 = zext i1 %t16 to i32
  %t26 = add nsw i32 %t25, %t24
  %t27 = load ptr, ptr %v33, align 8
  %t28 = load ptr, ptr %t27, align 8
  %t29 = getelementptr inbounds ptr, ptr %t28, i64 1
  %t30 = load ptr, ptr %t29, align 8
  %t31 = call i32 %t30(ptr %t27, i32 3)
  %t32 = mul nsw i32 %t31, 100
  %t33 = add nsw i32 %t26, %t32
  %t34 = load ptr, ptr %v32, align 8
  %t35 = load ptr, ptr %t34, align 8
  %t36 = getelementptr inbounds ptr, ptr %t35, i64 1
  %t37 = load ptr, ptr %t36, align 8
  %t38 = call i32 %t37(ptr %t34)
  %t39 = mul nsw i32 %t38, 10000
  %t40 = add nsw i32 %t33, %t39
  %t41 = getelementptr inbounds i8, ptr %v31, i64 24
  %t42 = getelementptr inbounds i8, ptr %v31, i64 16
  call void @"??1UObj@@UEAA@XZ"(ptr %v31)
  ret i32 %t40
}

define linkonce_odr dso_local void @"??1UObj@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7UObj@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1UObj@@UEAA@XZ" = comdat any

@"??_7UObj@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GUObj@@UEAAPEAXI@Z", ptr @"?kind@UObj@@UEAAHXZ"], comdat, align 8

$"??_7UObj@@6B@" = comdat any

@"??_7IA@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"?a@IA@@UEAAHXZ"], comdat, align 8

$"??_7IA@@6B@" = comdat any

@"??_7IB@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"?b@IB@@UEAAHH@Z"], comdat, align 8

$"??_7IB@@6B@" = comdat any

@"??_7T@@6BUObj@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GT@@UEAAPEAXI@Z", ptr @"?kind@UObj@@UEAAHXZ"], comdat, align 8

$"??_7T@@6BUObj@@@" = comdat any

@"??_7T@@6BIA@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?_get@T@@UEBAPEAUUObj@@XZ", ptr @"?a@IA@@UEAAHXZ"], comdat, align 8

$"??_7T@@6BIA@@@" = comdat any

define linkonce_odr dso_local ptr @"?_get@T@@W7EBAPEAUUObj@@XZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"?_get@T@@UEBAPEAUUObj@@XZ"(ptr %t0)
  ret ptr %t1
}

$"?_get@T@@W7EBAPEAUUObj@@XZ" = comdat any

@"??_7T@@6BIB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?_get@T@@W7EBAPEAUUObj@@XZ", ptr @"?b@T@@UEAAHH@Z"], comdat, align 8

$"??_7T@@6BIB@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GUObj@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1UObj@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GUObj@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GT@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1UObj@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GT@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?kind@UObj@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?kind@UObj@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?a@IA@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

$"?a@IA@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?b@IB@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  ret i32 %t0
}

$"?b@IB@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?_get@T@@UEBAPEAUUObj@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?_get@T@@UEBAPEAUUObj@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?b@T@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?b@T@@UEAAHH@Z" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

