target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHAEBUB@@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [56 x i8], align 8
  %v31 = alloca [24 x i8], align 8
  %v32 = alloca [24 x i8], align 8
  store i32 2, ptr %v30, align 4
  %t0 = getelementptr inbounds i8, ptr %v30, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 24, i1 false)
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  store ptr @"??_7I@@6B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store float 0x3FE0000000000000, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 20
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v30, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t5, i8 0, i64 24, i1 false)
  store ptr @"??_7B@@6B@", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 1, ptr %t6, align 4
  store ptr @"??_7I@@6B@", ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t5, i64 16
  store float 0x3FE0000000000000, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 20
  %t9 = zext i1 false to i8
  store i8 %t9, ptr %t8, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 24, i1 false)
  store ptr @"??_7B@@6B@", ptr %v31, align 8
  %t10 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 1, ptr %t10, align 4
  store ptr @"??_7I@@6B@", ptr %v31, align 8
  %t11 = getelementptr inbounds i8, ptr %v31, i64 16
  store float 0x3FE0000000000000, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v31, i64 20
  %t13 = zext i1 false to i8
  store i8 %t13, ptr %t12, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 24, i1 false)
  store ptr @"??_7B@@6B@", ptr %v32, align 8
  %t14 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 1, ptr %t14, align 4
  store ptr @"??_7I@@6B@", ptr %v32, align 8
  %t15 = getelementptr inbounds i8, ptr %v32, i64 16
  store float 0x3FE0000000000000, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v32, i64 20
  %t17 = zext i1 false to i8
  store i8 %t17, ptr %t16, align 1
  %t18 = load i32, ptr %v30, align 4
  %t19 = getelementptr inbounds i8, ptr %v30, i64 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t18, %t21
  %t23 = getelementptr inbounds i8, ptr %v30, i64 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 16
  %t25 = load float, ptr %t24, align 4
  %t26 = sitofp i32 2 to float
  %t27 = fmul float %t25, %t26
  %t28 = fptosi float %t27 to i32
  %t29 = add nsw i32 %t22, %t28
  %t30 = getelementptr inbounds i8, ptr %v30, i64 32
  %t31 = getelementptr inbounds i8, ptr %t30, i64 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t29, %t32
  %t34 = getelementptr inbounds i8, ptr %v31, i64 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t33, %t35
  %t37 = load ptr, ptr %v32, align 8
  %t38 = getelementptr inbounds ptr, ptr %t37, i64 1
  %t39 = load ptr, ptr %t38, align 8
  %t40 = call i32 %t39(ptr %v32)
  %t41 = add nsw i32 %t36, %t40
  %t42 = getelementptr inbounds i8, ptr %v30, i64 8
  %t43 = call i32 @"?use@@YAHAEBUB@@@Z"(ptr %t42)
  %t44 = add nsw i32 %t41, %t43
  %t45 = getelementptr inbounds i8, ptr %v30, i64 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 20
  %t47 = load i8, ptr %t46, align 1
  %t48 = trunc i8 %t47 to i1
  %t49 = zext i1 %t48 to i32
  %t50 = add nsw i32 %t44, %t49
  call void @"??1I@@UEAA@XZ"(ptr %v32)
  call void @"??1I@@UEAA@XZ"(ptr %v31)
  %t51 = getelementptr inbounds i8, ptr %v30, i64 32
  call void @"??1I@@UEAA@XZ"(ptr %t51)
  %t52 = getelementptr inbounds i8, ptr %v30, i64 8
  call void @"??1I@@UEAA@XZ"(ptr %t52)
  ret i32 %t50
}

define linkonce_odr dso_local void @"??1I@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7I@@6B@", ptr %t0, align 8
  %t1 = sub nsw i32 0, 1
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = sitofp i32 %t1 to float
  store float %t4, ptr %t3, align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"??1B@@UEAA@XZ"(ptr %t5)
  ret void
}

$"??1I@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@UEAA@XZ" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z", ptr @"?get@B@@UEBAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7I@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GI@@UEAAPEAXI@Z", ptr @"?get@I@@UEBAHXZ"], comdat, align 8

$"??_7I@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1B@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GI@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1I@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GI@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@B@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@B@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@I@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  ret i32 %t3
}

$"?get@I@@UEBAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

