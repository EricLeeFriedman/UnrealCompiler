target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?all@@YAHAEAUVf@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = load ptr, ptr %v56, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 2
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i64 %t8(ptr %t5)
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 3
  %t12 = add nsw i32 %t4, %t11
  %t13 = load ptr, ptr %v56, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 5
  %t16 = load ptr, ptr %t15, align 8
  %t17 = call zeroext i1 %t16(ptr %t13)
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 5
  %t20 = add nsw i32 %t12, %t19
  %t21 = load ptr, ptr %v56, align 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 6
  %t24 = load ptr, ptr %t23, align 8
  call void %t24(ptr %t21, ptr sret([4 x i8]) align 4 %m0)
  %t25 = load i32, ptr %m0, align 4
  %t26 = mul nsw i32 %t25, 7
  %t27 = add nsw i32 %t20, %t26
  %t28 = load ptr, ptr %v56, align 8
  %t29 = load ptr, ptr %t28, align 8
  %t30 = getelementptr inbounds ptr, ptr %t29, i64 7
  %t31 = load ptr, ptr %t30, align 8
  %t32 = call i16 %t31(ptr %t28)
  %t33 = sext i16 %t32 to i32
  %t34 = mul nsw i32 %t33, 11
  %t35 = add nsw i32 %t27, %t34
  %t36 = load ptr, ptr %v56, align 8
  %t37 = load ptr, ptr %t36, align 8
  %t38 = getelementptr inbounds ptr, ptr %t37, i64 8
  %t39 = load ptr, ptr %t38, align 8
  %t40 = call ptr %t39(ptr %t36)
  %t41 = icmp eq ptr %t40, null
  %t42 = zext i1 %t41 to i32
  %t43 = mul nsw i32 %t42, 13
  %t44 = add nsw i32 %t35, %t43
  %t45 = load ptr, ptr %v56, align 8
  %t46 = load ptr, ptr %t45, align 8
  %t47 = getelementptr inbounds ptr, ptr %t46, i64 4
  %t48 = load ptr, ptr %t47, align 8
  %t49 = call i32 %t48(ptr %t45, i32 1)
  %t50 = mul nsw i32 %t49, 17
  %t51 = add nsw i32 %t44, %t50
  %t52 = load ptr, ptr %v56, align 8
  %t53 = load ptr, ptr %t52, align 8
  %t54 = getelementptr inbounds ptr, ptr %t53, i64 3
  %t55 = load ptr, ptr %t54, align 8
  %t56 = call i32 %t55(ptr %t52, i32 1)
  %t57 = mul nsw i32 %t56, 19
  %t58 = add nsw i32 %t51, %t57
  ret i32 %t58
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca [8 x i8], align 8
  %v65 = alloca [32 x i8], align 8
  %v66 = alloca [8 x i8], align 8
  %v67 = alloca [8 x i8], align 8
  %v68 = alloca [8 x i8], align 8
  store ptr @"??_7Vf@@6B@", ptr %v64, align 8
  %t0 = call ptr @"??0Vg@@QEAA@XZ"(ptr %v65, i32 1)
  store ptr @"??_7Vf@@6B@", ptr %v66, align 8
  store ptr @"??_7Vh@@6B@", ptr %v66, align 8
  store ptr @"??_7?$Two@HF@@6B@", ptr %v67, align 8
  store ptr @"??_7Tw@@6B@", ptr %v67, align 8
  store ptr @"??_7?$Two@JD@@6B@", ptr %v68, align 8
  store ptr @"??_7?$Of@J@@6B@", ptr %v68, align 8
  %t1 = call i32 @"?all@@YAHAEAUVf@@@Z"(ptr %v64)
  %t2 = getelementptr inbounds i8, ptr %v65, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  %t8 = call i32 @"?all@@YAHAEAUVf@@@Z"(ptr %t7)
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t1, %t9
  %t11 = call i32 @"?all@@YAHAEAUVf@@@Z"(ptr %v66)
  %t12 = mul nsw i32 %t11, 11
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$both@HF@@YAHAEBU?$Two@HF@@@Z"(ptr %v67)
  %t15 = mul nsw i32 %t14, 13
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$both@JD@@YAHAEBU?$Two@JD@@@Z"(ptr %v68)
  %t18 = mul nsw i32 %t17, 17
  %t19 = add nsw i32 %t16, %t18
  call void @"??1Vf@@UEAA@XZ"(ptr %v66)
  %t20 = getelementptr inbounds i8, ptr %v65, i64 24
  call void @"??1Vf@@UEAA@XZ"(ptr %t20)
  call void @"??1Vf@@UEAA@XZ"(ptr %v64)
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0Vg@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Vg@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7Vf@@6B@", ptr %t1, align 8
  br label %L2
L2:
  store ptr @"??_7P@@6B@", ptr %this, align 8
  store ptr @"??_7Vg@@6BP@@@", ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  store ptr @"??_7Vg@@6BVf@@@", ptr %t7, align 8
  ret ptr %this
}

$"??0Vg@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@HF@@YAHAEBU?$Two@HF@@@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %v60, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 1
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i16 %t9(ptr %t6)
  %t11 = sext i16 %t10 to i32
  %t12 = add nsw i32 %t5, %t11
  ret i32 %t12
}

$"??$both@HF@@YAHAEBU?$Two@HF@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@JD@@YAHAEBU?$Two@JD@@@Z"(ptr %a0) comdat {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %v60, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 1
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i8 %t9(ptr %t6)
  %t11 = sext i8 %t10 to i32
  %t12 = add nsw i32 %t5, %t11
  ret i32 %t12
}

$"??$both@JD@@YAHAEBU?$Two@JD@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Vf@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Vf@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Vf@@UEAA@XZ" = comdat any

@"??_7Vf@@6B@" = linkonce_odr dso_local unnamed_addr constant [9 x ptr] [ptr @"??_GVf@@UEAAPEAXI@Z", ptr @"??BVf@@UEAAHXZ", ptr @"??BVf@@UEBA_JXZ", ptr @"?f@Vf@@UEAAHJ@Z", ptr @"?f@Vf@@UEAAHH@Z", ptr @"??BVf@@UEBA_NXZ", ptr @"??BVf@@UEBA?AUCl@@XZ", ptr @"??BVf@@UEBAFXZ", ptr @"??BVf@@UEAAPEADXZ"], comdat, align 8

$"??_7Vf@@6B@" = comdat any

@"??_7Vh@@6B@" = linkonce_odr dso_local unnamed_addr constant [9 x ptr] [ptr @"??_GVh@@UEAAPEAXI@Z", ptr @"??BVh@@UEAAHXZ", ptr @"??BVf@@UEBA_JXZ", ptr @"?f@Vf@@UEAAHJ@Z", ptr @"?f@Vf@@UEAAHH@Z", ptr @"??BVf@@UEBA_NXZ", ptr @"??BVf@@UEBA?AUCl@@XZ", ptr @"??BVh@@UEBAFXZ", ptr @"??BVf@@UEAAPEADXZ"], comdat, align 8

$"??_7Vh@@6B@" = comdat any

@"??_7?$Two@HF@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??B?$Two@HF@@UEBAHXZ", ptr @"??B?$Two@HF@@UEBAFXZ"], comdat, align 8

$"??_7?$Two@HF@@6B@" = comdat any

@"??_7Tw@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??B?$Two@HF@@UEBAHXZ", ptr @"??BTw@@UEBAFXZ"], comdat, align 8

$"??_7Tw@@6B@" = comdat any

@"??_7?$Two@JD@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??B?$Two@JD@@UEBAJXZ", ptr @"??B?$Two@JD@@UEBADXZ"], comdat, align 8

$"??_7?$Two@JD@@6B@" = comdat any

@"??_7?$Of@J@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??B?$Of@J@@UEBAJXZ", ptr @"??B?$Two@JD@@UEBADXZ"], comdat, align 8

$"??_7?$Of@J@@6B@" = comdat any

@"??_7P@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?o@P@@UEAAXXZ"], comdat, align 8

$"??_7P@@6B@" = comdat any

@"??_7Vg@@6BP@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?o@P@@UEAAXXZ"], comdat, align 8

$"??_7Vg@@6BP@@@" = comdat any

@"??_7Vg@@6BVf@@@" = linkonce_odr dso_local unnamed_addr constant [9 x ptr] [ptr @"??_GVg@@UEAAPEAXI@Z", ptr @"??BVf@@UEAAHXZ", ptr @"??BVg@@UEBA_JXZ", ptr @"?f@Vf@@UEAAHJ@Z", ptr @"?f@Vf@@UEAAHH@Z", ptr @"??BVg@@UEBA_NXZ", ptr @"??BVg@@UEBA?AUCl@@XZ", ptr @"??BVf@@UEBAFXZ", ptr @"??BVf@@UEAAPEADXZ"], comdat, align 8

$"??_7Vg@@6BVf@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GVf@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Vf@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVf@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GVh@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Vf@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVh@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GVg@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1Vf@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GVg@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"??BVf@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BVf@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??BVf@@UEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 2 to i64
  ret i64 %t0
}

$"??BVf@@UEBA_JXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Vf@@UEAAHJ@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  ret i32 4
}

$"?f@Vf@@UEAAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Vf@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  ret i32 3
}

$"?f@Vf@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BVf@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??BVf@@UEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??BVf@@UEBA?AUCl@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 5, ptr %ret, align 4
  ret void
}

$"??BVf@@UEBA?AUCl@@XZ" = comdat any

define linkonce_odr dso_local i16 @"??BVf@@UEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 6 to i16
  ret i16 %t0
}

$"??BVf@@UEBAFXZ" = comdat any

define linkonce_odr dso_local ptr @"??BVf@@UEAAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BVf@@UEAAPEADXZ" = comdat any

define linkonce_odr dso_local i32 @"??BVh@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 11
}

$"??BVh@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i16 @"??BVh@@UEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 16 to i16
  ret i16 %t0
}

$"??BVh@@UEBAFXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Two@HF@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??B?$Two@HF@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i16 @"??B?$Two@HF@@UEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 2 to i16
  ret i16 %t0
}

$"??B?$Two@HF@@UEBAFXZ" = comdat any

define linkonce_odr dso_local i16 @"??BTw@@UEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 20 to i16
  ret i16 %t0
}

$"??BTw@@UEBAFXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Two@JD@@UEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??B?$Two@JD@@UEBAJXZ" = comdat any

define linkonce_odr dso_local i8 @"??B?$Two@JD@@UEBADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 2 to i8
  ret i8 %t0
}

$"??B?$Two@JD@@UEBADXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$Of@J@@UEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 30
}

$"??B?$Of@J@@UEBAJXZ" = comdat any

define linkonce_odr dso_local void @"?o@P@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?o@P@@UEAAXXZ" = comdat any

define linkonce_odr dso_local i64 @"??BVg@@UEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = sext i32 12 to i64
  ret i64 %t0
}

$"??BVg@@UEBA_JXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BVg@@UEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  ret i1 true
}

$"??BVg@@UEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??BVg@@UEBA?AUCl@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 15, ptr %ret, align 4
  ret void
}

$"??BVg@@UEBA?AUCl@@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8Vg@@7B@" = comdat any

@"??_8Vg@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -16, i32 8], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

