target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v63 = alloca [9 x [16 x i8]], align 8
  %v64 = alloca [5 x i32], align 4
  %v65 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v63, i8 0, i64 144, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 20, i1 false)
  store i32 1, ptr %v64, align 4
  %t0 = getelementptr inbounds i8, ptr %v64, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v64, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v64, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v64, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = call ptr @"??$moved@HHH@@YAPEAUPair@@PEAU0@HHH@Z"(ptr %v63, i32 1, i32 2, i32 3)
  %t5 = ptrtoint ptr %t4 to i64
  %t6 = ptrtoint ptr %v63 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 16
  %t9 = trunc i64 %t8 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = call ptr @"??$moved_right@HH@@YAPEAUPair@@PEAU0@HH@Z"(ptr %v63, i32 1, i32 2)
  %t12 = ptrtoint ptr %t11 to i64
  %t13 = ptrtoint ptr %v63 to i64
  %t14 = sub i64 %t12, %t13
  %t15 = sdiv exact i64 %t14, 16
  %t16 = trunc i64 %t15 to i32
  %t17 = add nsw i32 %t10, %t16
  store i32 %t17, ptr %v65, align 4
  %t18 = load i32, ptr %v65, align 4
  %t19 = mul nsw i32 %t18, 31
  %t20 = sext i32 2 to i64
  %t21 = mul i64 %t20, 16
  %t22 = getelementptr inbounds i8, ptr %v63, i64 %t21
  %t23 = sext i32 5 to i64
  %t24 = mul i64 %t23, 16
  %t25 = getelementptr inbounds i8, ptr %v63, i64 %t24
  %t26 = call i64 @"??$apart@PEAUPair@@PEAU1@@@YA_JPEAUPair@@0@Z"(ptr %t25, ptr %t22)
  %t27 = trunc i64 %t26 to i32
  %t28 = add nsw i32 %t19, %t27
  %t29 = call i32 @"??$in_array@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t30 = add nsw i32 %t28, %t29
  store i32 %t30, ptr %v65, align 4
  %t31 = load i32, ptr %v65, align 4
  %t32 = mul nsw i32 %t31, 31
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store i32 2, ptr %m0, align 4
  %t33 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v64, ptr %t33, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store i32 1, ptr %m1, align 4
  %t34 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v64, ptr %t34, align 8
  %t35 = call i32 @"??$by_objects@UBoth@@U1@@@YAHPEBHUBoth@@1@Z"(ptr %v64, ptr %m1, ptr %m0)
  %t36 = add nsw i32 %t32, %t35
  store i32 %t36, ptr %v65, align 4
  %t37 = load i32, ptr %v65, align 4
  %t38 = mul nsw i32 %t37, 31
  %t39 = call i32 @"??$numbers@W4Plain@@W41@D@@YAHW4Plain@@0D@Z"(i32 1, i32 2, i8 97)
  %t40 = add nsw i32 %t38, %t39
  %t41 = call i32 @"??$numbers@_NW4Plain@@@@YAH_NW4Plain@@@Z"(i1 zeroext true, i32 2)
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %v65, align 4
  %t43 = load i32, ptr %v65, align 4
  %t44 = mul nsw i32 %t43, 31
  %t45 = call zeroext i1 @"??$equal@W4Plain@@W41@_N@@YA_NW4Plain@@0_N@Z"(i32 1, i32 1, i1 zeroext true)
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t44, %t46
  %t48 = call zeroext i1 @"??$equal@W4Scoped@@W41@@@YA_NW4Scoped@@0@Z"(i8 3, i8 3)
  %t49 = zext i1 %t48 to i32
  %t50 = mul nsw i32 %t49, 2
  %t51 = add nsw i32 %t47, %t50
  %t52 = sext i32 1 to i64
  %t53 = mul i64 %t52, 16
  %t54 = getelementptr inbounds i8, ptr %v63, i64 %t53
  %t55 = sext i32 0 to i64
  %t56 = mul i64 %t55, 16
  %t57 = getelementptr inbounds i8, ptr %v63, i64 %t56
  %t58 = call zeroext i1 @"??$equal@PEAUPair@@PEAU1@@@YA_NPEAUPair@@0@Z"(ptr %t57, ptr %t54)
  %t59 = zext i1 %t58 to i32
  %t60 = mul nsw i32 %t59, 4
  %t61 = add nsw i32 %t51, %t60
  store i32 %t61, ptr %v65, align 4
  %t62 = load i32, ptr %v65, align 4
  %t63 = mul nsw i32 %t62, 31
  %t64 = call zeroext i1 @"??$less@W4Plain@@W41@N@@YA_NW4Plain@@0N@Z"(i32 1, i32 2, double 0x4004000000000000)
  %t65 = zext i1 %t64 to i32
  %t66 = add nsw i32 %t63, %t65
  %t67 = sext i32 1 to i64
  %t68 = mul i64 %t67, 16
  %t69 = getelementptr inbounds i8, ptr %v63, i64 %t68
  %t70 = sext i32 0 to i64
  %t71 = mul i64 %t70, 16
  %t72 = getelementptr inbounds i8, ptr %v63, i64 %t71
  %t73 = call zeroext i1 @"??$less@PEAUPair@@PEAU1@@@YA_NPEAUPair@@0@Z"(ptr %t72, ptr %t69)
  %t74 = zext i1 %t73 to i32
  %t75 = mul nsw i32 %t74, 2
  %t76 = add nsw i32 %t66, %t75
  ret i32 %t76
}

define linkonce_odr dso_local ptr @"??$moved@HHH@@YAPEAUPair@@PEAU0@HHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  store ptr %a0, ptr %v27, align 8
  store i32 %a1, ptr %v67, align 4
  store i32 %a2, ptr %v68, align 4
  store i32 %a3, ptr %v69, align 4
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %v67, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %v68, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load i32, ptr %v69, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 16
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  ret ptr %t12
}

$"??$moved@HHH@@YAPEAUPair@@PEAU0@HHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$moved_right@HH@@YAPEAUPair@@PEAU0@HH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v67, align 4
  store i32 %a2, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = load ptr, ptr %v32, align 8
  %t2 = sext i32 %t0 to i64
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %v67, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  ret ptr %t8
}

$"??$moved_right@HH@@YAPEAUPair@@PEAU0@HH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$apart@PEAUPair@@PEAU1@@@YA_JPEAUPair@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load ptr, ptr %v68, align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = sdiv exact i64 %t4, 16
  ret i64 %t5
}

$"??$apart@PEAUPair@@PEAU1@@@YA_JPEAUPair@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_array@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v44 = alloca [9 x i32], align 4
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v68, align 4
  store i32 %a2, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 36, i1 false)
  store i32 1, ptr %v44, align 4
  %t0 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v44, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v44, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v44, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v44, i64 20
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v44, i64 24
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v44, i64 28
  store i32 8, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v44, i64 32
  store i32 9, ptr %t7, align 4
  %t8 = load i32, ptr %v67, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v44, i64 %t10
  %t12 = load i32, ptr %v68, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  %t16 = load i32, ptr %v69, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t15, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  ret i32 %t20
}

$"??$in_array@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_objects@UBoth@@U1@@@YAHPEBHUBoth@@1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v46 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  store ptr %a1, ptr %v67, align 8
  store ptr %a2, ptr %v68, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load ptr, ptr %v46, align 8
  %t2 = call i32 @"??BBoth@@QEBAHXZ"(ptr %t0)
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = load ptr, ptr %v68, align 8
  %t7 = call i32 @"??BBoth@@QEBAHXZ"(ptr %t6)
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  ret i32 %t11
}

$"??$by_objects@UBoth@@U1@@@YAHPEBHUBoth@@1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$numbers@W4Plain@@W41@D@@YAHW4Plain@@0D@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i8, align 1
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v68, align 4
  store i8 %a2, ptr %v69, align 1
  %t0 = load i32, ptr %v68, align 4
  %t1 = load i8, ptr %v69, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v67, align 4
  %t5 = add nsw i32 %t4, %t3
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v68, align 4
  %t8 = load i8, ptr %v69, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = or i32 %t7, %t9
  %t11 = load i32, ptr %v67, align 4
  %t12 = or i32 %t11, %t10
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t6, %t13
  %t15 = load i32, ptr %v67, align 4
  %t16 = load i32, ptr %v68, align 4
  %t17 = mul nsw i32 %t15, %t16
  %t18 = load i8, ptr %v69, align 1
  %t19 = sext i8 %t18 to i32
  %t20 = mul nsw i32 %t17, %t19
  %t21 = add nsw i32 %t14, %t20
  ret i32 %t21
}

$"??$numbers@W4Plain@@W41@D@@YAHW4Plain@@0D@Z" = comdat any

define linkonce_odr dso_local i32 @"??$numbers@_NW4Plain@@@@YAH_NW4Plain@@@Z"(i1 zeroext %a0, i32 %a1) comdat {
L0:
  %v67 = alloca i8, align 1
  %v68 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v67, align 1
  store i32 %a1, ptr %v68, align 4
  %t1 = load i8, ptr %v67, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = load i32, ptr %v68, align 4
  %t4 = zext i1 %t2 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i8, ptr %v67, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = load i32, ptr %v68, align 4
  %t10 = zext i1 %t8 to i32
  %t11 = or i32 %t10, %t9
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t6, %t12
  %t14 = load i8, ptr %v67, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = load i32, ptr %v68, align 4
  %t17 = zext i1 %t15 to i32
  %t18 = mul nsw i32 %t17, %t16
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

$"??$numbers@_NW4Plain@@@@YAH_NW4Plain@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$equal@W4Plain@@W41@_N@@YA_NW4Plain@@0_N@Z"(i32 %a0, i32 %a1, i1 zeroext %a2) comdat {
L0:
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i8, align 1
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v68, align 4
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v69, align 1
  %t1 = load i32, ptr %v68, align 4
  %t2 = load i8, ptr %v69, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = zext i1 %t3 to i32
  %t5 = icmp eq i32 %t1, %t4
  %t6 = load i32, ptr %v67, align 4
  %t7 = zext i1 %t5 to i32
  %t8 = icmp eq i32 %t6, %t7
  ret i1 %t8
}

$"??$equal@W4Plain@@W41@_N@@YA_NW4Plain@@0_N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$equal@W4Scoped@@W41@@@YA_NW4Scoped@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v67 = alloca i8, align 1
  %v68 = alloca i8, align 1
  store i8 %a0, ptr %v67, align 1
  store i8 %a1, ptr %v68, align 1
  %t0 = load i8, ptr %v67, align 1
  %t1 = load i8, ptr %v68, align 1
  %t2 = sext i8 %t0 to i32
  %t3 = sext i8 %t1 to i32
  %t4 = icmp eq i32 %t2, %t3
  ret i1 %t4
}

$"??$equal@W4Scoped@@W41@@@YA_NW4Scoped@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$equal@PEAUPair@@PEAU1@@@YA_NPEAUPair@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load ptr, ptr %v68, align 8
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

$"??$equal@PEAUPair@@PEAU1@@@YA_NPEAUPair@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$less@W4Plain@@W41@N@@YA_NW4Plain@@0N@Z"(i32 %a0, i32 %a1, double %a2) comdat {
L0:
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca double, align 8
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v68, align 4
  store double %a2, ptr %v69, align 8
  %t0 = load i32, ptr %v67, align 4
  %t1 = load i32, ptr %v68, align 4
  %t2 = icmp slt i32 %t0, %t1
  %t3 = load double, ptr %v69, align 8
  %t4 = uitofp i1 %t2 to double
  %t5 = fcmp olt double %t4, %t3
  ret i1 %t5
}

$"??$less@W4Plain@@W41@N@@YA_NW4Plain@@0N@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$less@PEAUPair@@PEAU1@@@YA_NPEAUPair@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load ptr, ptr %v68, align 8
  %t2 = icmp ult ptr %t0, %t1
  ret i1 %t2
}

$"??$less@PEAUPair@@PEAU1@@@YA_NPEAUPair@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??BBoth@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BBoth@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

