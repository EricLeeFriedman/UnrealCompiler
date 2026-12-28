target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?call_e@@YAHPEAUE@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  %v35 = alloca [24 x i8], align 8
  %v36 = alloca [24 x i8], align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store i32 0, ptr %v34, align 4
  store ptr @"??_7I@@6B@", ptr %v35, align 8
  %t0 = getelementptr inbounds i8, ptr %v35, i64 8
  store ptr @"??_7T@@6B@", ptr %t0, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  store ptr @"??_7E@@6BI@@@", ptr %v35, align 8
  %t1 = getelementptr inbounds i8, ptr %v35, i64 8
  store ptr @"??_7E@@6BB@@@", ptr %t1, align 8
  store ptr @"??_7F@@6BI@@@", ptr %v35, align 8
  %t2 = getelementptr inbounds i8, ptr %v35, i64 8
  store ptr @"??_7F@@6BB@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v35, i64 16
  store ptr %v34, ptr %t3, align 8
  store ptr @"??_7I@@6B@", ptr %v36, align 8
  %t4 = getelementptr inbounds i8, ptr %v36, i64 8
  store ptr @"??_7T@@6B@", ptr %t4, align 8
  store ptr @"??_7B@@6B@", ptr %t4, align 8
  store ptr @"??_7E@@6BI@@@", ptr %v36, align 8
  %t5 = getelementptr inbounds i8, ptr %v36, i64 8
  store ptr @"??_7E@@6BB@@@", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %v36, i64 16
  store ptr %v34, ptr %t6, align 8
  %t7 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  store ptr @"??_7I@@6B@", ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store ptr @"??_7T@@6B@", ptr %t8, align 8
  store ptr @"??_7B@@6B@", ptr %t8, align 8
  store ptr @"??_7E@@6BI@@@", ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  store ptr @"??_7E@@6BB@@@", ptr %t9, align 8
  store ptr @"??_7F@@6BI@@@", ptr %t7, align 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 8
  store ptr @"??_7F@@6BB@@@", ptr %t10, align 8
  store ptr %t7, ptr %v37, align 8
  %t11 = load ptr, ptr %v37, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 16
  store ptr %v34, ptr %t12, align 8
  %t13 = load ptr, ptr %v37, align 8
  %t14 = icmp eq ptr %t13, null
  %t15 = getelementptr inbounds i8, ptr %t13, i64 8
  %t16 = select i1 %t14, ptr null, ptr %t15
  store ptr %t16, ptr %v38, align 8
  %t17 = load ptr, ptr %v38, align 8
  %t18 = icmp ne ptr %t17, null
  br i1 %t18, label %L1, label %L2
L1:
  %t19 = load ptr, ptr %t17, align 8
  %t20 = getelementptr inbounds ptr, ptr %t19, i64 0
  %t21 = load ptr, ptr %t20, align 8
  %t22 = call ptr %t21(ptr %t17, i32 1)
  br label %L2
L2:
  %t23 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  store ptr @"??_7I@@6B@", ptr %t23, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  store ptr @"??_7T@@6B@", ptr %t24, align 8
  store ptr @"??_7B@@6B@", ptr %t24, align 8
  store ptr @"??_7E@@6BI@@@", ptr %t23, align 8
  %t25 = getelementptr inbounds i8, ptr %t23, i64 8
  store ptr @"??_7E@@6BB@@@", ptr %t25, align 8
  store ptr @"??_7F@@6BI@@@", ptr %t23, align 8
  %t26 = getelementptr inbounds i8, ptr %t23, i64 8
  store ptr @"??_7F@@6BB@@@", ptr %t26, align 8
  store ptr %t23, ptr %v39, align 8
  %t27 = load ptr, ptr %v39, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 16
  store ptr %v34, ptr %t28, align 8
  %t29 = load ptr, ptr %v39, align 8
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L3, label %L4
L3:
  %t31 = getelementptr inbounds i8, ptr %t29, i64 8
  %t32 = load ptr, ptr %t31, align 8
  %t33 = getelementptr inbounds ptr, ptr %t32, i64 0
  %t34 = load ptr, ptr %t33, align 8
  %t35 = call ptr %t34(ptr %t31, i32 1)
  br label %L4
L4:
  %t36 = call i32 @"?call_e@@YAHPEAUE@@@Z"(ptr %v35)
  %t37 = mul nsw i32 %t36, 100
  %t38 = call i32 @"?call_e@@YAHPEAUE@@@Z"(ptr %v36)
  %t39 = add nsw i32 %t37, %t38
  %t40 = load ptr, ptr %v35, align 8
  %t41 = getelementptr inbounds ptr, ptr %t40, i64 0
  %t42 = load ptr, ptr %t41, align 8
  %t43 = call i32 %t42(ptr %v35)
  %t44 = mul nsw i32 %t43, 1000
  %t45 = add nsw i32 %t39, %t44
  %t46 = load i32, ptr %v34, align 4
  %t47 = mul nsw i32 %t46, 10000
  %t48 = add nsw i32 %t45, %t47
  call void @"??1E@@UEAA@XZ"(ptr %v36)
  call void @"??1F@@UEAA@XZ"(ptr %v35)
  ret i32 %t48
}

define linkonce_odr dso_local void @"??1E@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7E@@6BI@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7E@@6BB@@@", ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  call void @"??1B@@UEAA@XZ"(ptr %t8)
  ret void
}

$"??1E@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1F@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7F@@6BI@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_7F@@6BB@@@", ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 10
  store i32 %t6, ptr %t4, align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  call void @"??1E@@UEAA@XZ"(ptr %t7)
  ret void
}

$"??1F@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??1T@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??1B@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1T@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7T@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@UEAA@XZ" = comdat any

@"??_7I@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?a@I@@UEAAHXZ"], comdat, align 8

$"??_7I@@6B@" = comdat any

@"??_7T@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GT@@UEAAPEAXI@Z", ptr @"?t@T@@UEAAHXZ"], comdat, align 8

$"??_7T@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z", ptr @"?t@T@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7E@@6BI@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?a@I@@UEAAHXZ", ptr @"?e@E@@UEAAHXZ"], comdat, align 8

$"??_7E@@6BI@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EE@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_GE@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EE@@W7EAAPEAXI@Z" = comdat any

@"??_7E@@6BB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_EE@@W7EAAPEAXI@Z", ptr @"?t@T@@UEAAHXZ"], comdat, align 8

$"??_7E@@6BB@@@" = comdat any

@"??_7F@@6BI@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?a@I@@UEAAHXZ", ptr @"?e@F@@UEAAHXZ"], comdat, align 8

$"??_7F@@6BI@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EF@@W7EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -8
  %t1 = tail call ptr @"??_GF@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EF@@W7EAAPEAXI@Z" = comdat any

@"??_7F@@6BB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_EF@@W7EAAPEAXI@Z", ptr @"?t@T@@UEAAHXZ"], comdat, align 8

$"??_7F@@6BB@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GT@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1T@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GT@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1B@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GE@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1E@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GE@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GF@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1F@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GF@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?a@I@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?a@I@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?t@T@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?t@T@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?e@E@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 30
}

$"?e@E@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?e@F@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 40
}

$"?e@F@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

