target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?make@@YA?AUD@@XZ"(ptr sret([48 x i8]) align 8 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 48, i1 false)
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %ret, i32 1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [48 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %m2 = alloca [48 x i8], align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store i32 0, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 48, i1 false)
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %m0, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %v28, align 8
  %t7 = load ptr, ptr %v28, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v28, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds ptr, ptr %t11, i64 1
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call i32 %t13(ptr %t10)
  %t15 = add nsw i32 %t9, %t14
  %t16 = load i32, ptr @"?ended@@3HA", align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t15, %t17
  store i32 %t18, ptr %v27, align 4
  %t19 = getelementptr inbounds i8, ptr %m0, i64 32
  call void @"??1D@@UEAA@XZ"(ptr %t19)
  %t20 = getelementptr inbounds i8, ptr %m0, i64 32
  call void @"??1B@@UEAA@XZ"(ptr %t20)
  call void @"?make@@YA?AUD@@XZ"(ptr sret([48 x i8]) align 8 %m1)
  %t21 = getelementptr inbounds i8, ptr %m1, i64 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %t21, i64 %t25
  store ptr %t26, ptr %v29, align 8
  %t27 = load i32, ptr %v27, align 4
  %t28 = mul nsw i32 %t27, 1000
  %t29 = load ptr, ptr %v29, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t28, %t31
  %t33 = load ptr, ptr %v29, align 8
  %t34 = load ptr, ptr %t33, align 8
  %t35 = getelementptr inbounds ptr, ptr %t34, i64 1
  %t36 = load ptr, ptr %t35, align 8
  %t37 = call i32 %t36(ptr %t33)
  %t38 = add nsw i32 %t32, %t37
  %t39 = load i32, ptr @"?ended@@3HA", align 4
  %t40 = mul nsw i32 %t39, 100
  %t41 = add nsw i32 %t38, %t40
  store i32 %t41, ptr %v27, align 4
  %t42 = getelementptr inbounds i8, ptr %m1, i64 32
  call void @"??1D@@UEAA@XZ"(ptr %t42)
  %t43 = getelementptr inbounds i8, ptr %m1, i64 32
  call void @"??1B@@UEAA@XZ"(ptr %t43)
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 48, i1 false)
  %t44 = call ptr @"??0D@@QEAA@XZ"(ptr %m2, i32 1)
  %t45 = getelementptr inbounds i8, ptr %m2, i64 8
  %t46 = load ptr, ptr %t45, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  %t48 = load i32, ptr %t47, align 4
  %t49 = sext i32 %t48 to i64
  %t50 = getelementptr inbounds i8, ptr %t45, i64 %t49
  store ptr %t50, ptr %v30, align 8
  %t51 = load i32, ptr %v27, align 4
  %t52 = mul nsw i32 %t51, 10
  %t53 = load ptr, ptr %v30, align 8
  %t54 = getelementptr inbounds i8, ptr %t53, i64 8
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t52, %t55
  store i32 %t56, ptr %v27, align 4
  %t57 = getelementptr inbounds i8, ptr %m2, i64 32
  call void @"??1D@@UEAA@XZ"(ptr %t57)
  %t58 = getelementptr inbounds i8, ptr %m2, i64 32
  call void @"??1B@@UEAA@XZ"(ptr %t58)
  %t59 = load i32, ptr %v27, align 4
  %t60 = load i32, ptr @"?ended@@3HA", align 4
  %t61 = mul nsw i32 %t60, 1000000
  %t62 = add nsw i32 %t59, %t61
  ret i32 %t62
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8D@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 32
  store ptr @"??_7B@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  br label %L2
L2:
  store i32 9, ptr %this, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  store ptr @"??_7D@@6B@", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %this, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = add nsw i64 8, %t13
  %t15 = sub i64 %t14, 32
  %t16 = trunc i64 %t15 to i32
  %t17 = getelementptr inbounds i8, ptr %this, i64 %t14
  %t18 = getelementptr i8, ptr %t17, i64 -4
  store i32 %t16, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 2, ptr %t19, align 4
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -32
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr @"??_7D@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = add nsw i64 8, %t11
  %t13 = sub i64 %t12, 32
  %t14 = trunc i64 %t13 to i32
  %t15 = getelementptr inbounds i8, ptr %t0, i64 %t12
  %t16 = getelementptr i8, ptr %t15, i64 -4
  store i32 %t14, ptr %t16, align 4
  %t17 = load i32, ptr @"?ended@@3HA", align 4
  %t18 = add nsw i32 %t17, 10
  store i32 %t18, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t19 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@UEAA@XZ" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z", ptr @"?who@B@@UEBAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GD@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?who@D@@$4PPPPPPPM@A@EBAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?who@D@@UEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?who@D@@$4PPPPPPPM@A@EBAHXZ" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z", ptr @"?who@D@@$4PPPPPPPM@A@EBAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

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

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -32
  %t0 = getelementptr inbounds i8, ptr %start, i64 32
  call void @"??1D@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 32
  call void @"??1B@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 48)
  br label %L2
L2:
  ret ptr %start
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?who@B@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

$"?who@B@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?who@D@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -32
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 20
}

$"?who@D@@UEBAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8D@@7B@" = comdat any

@"??_8D@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 24], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

