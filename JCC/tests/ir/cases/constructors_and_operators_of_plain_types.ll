target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?b@@3_NA" = dso_local global i8 0, align 1

@"?p@@3PEBHEB" = dso_local global ptr null, align 8

@"?bits@@3UBits@@A" = dso_local global [8 x i8] c"\05\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?made@@YAHN@Z"(double %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v28 = alloca double, align 8
  store double %a0, ptr %v28, align 8
  %t0 = load double, ptr %v28, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = call ptr @"??0Made@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = load double, ptr %v28, align 8
  %t5 = fptosi double %t4 to i32
  %t6 = call ptr @"??0Made@@QEAA@H@Z"(ptr %m1, i32 %t5)
  %t7 = load i32, ptr %m1, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t3, %t8
  %t10 = load double, ptr %v28, align 8
  %t11 = call ptr @"??0Made@@QEAA@N@Z"(ptr %m2, double %t10)
  %t12 = load i32, ptr %m2, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret i32 1
}

define dso_local i32 @"?two@@YAHD@Z"(i8 %a0) {
L0:
  %v43 = alloca i8, align 1
  store i8 %a0, ptr %v43, align 1
  ret i32 2
}

define dso_local i32 @"?listed@@YAHUListed@@@Z"(i32 %a0) {
L0:
  %v123 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v123, align 4
  %t0 = load i32, ptr %v123, align 4
  ret i32 %t0
}

define dso_local i32 @"?any@@YAHUAny@@@Z"(i32 %a0) {
L0:
  %v134 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v134, align 4
  %t0 = load i32, ptr %v134, align 4
  ret i32 %t0
}

define dso_local i32 @"?second@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v141 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v141, align 1
  ret i32 1
}

define dso_local i32 @"?second@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v143 = alloca ptr, align 8
  store ptr %a0, ptr %v143, align 8
  ret i32 2
}

define dso_local i32 @"?braced@@YAHU?$initializer_list@H@std@@@Z"(ptr %a0) {
L0:
  %v160 = alloca ptr, align 8
  store ptr %a0, ptr %v160, align 8
  ret i32 1
}

define dso_local i32 @"?braced@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v162 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v162, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [16 x i8], align 8
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [16 x i8], align 8
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [1 x i8], align 1
  %m20 = alloca [1 x i8], align 1
  %m21 = alloca [1 x i8], align 1
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [1 x i8], align 1
  %m24 = alloca [4 x i8], align 4
  %v196 = alloca i32, align 4
  %v197 = alloca [1 x i8], align 1
  %v198 = alloca i32, align 4
  store i32 1, ptr %v196, align 4
  %t0 = call i32 @"?made@@YAHN@Z"(double 0x4004000000000000)
  %t1 = mul nsw i32 3, 1000
  %t2 = add nsw i32 %t0, %t1
  %t3 = mul nsw i32 0, 10000
  %t4 = add nsw i32 %t2, %t3
  %t5 = mul nsw i32 3, 100000
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 0, 1000000
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v198, align 4
  %t9 = load i32, ptr %v198, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = zext i1 false to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 2
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 8
  %t21 = add nsw i32 %t18, %t20
  store i32 %t21, ptr %v198, align 4
  %t22 = load i32, ptr %v198, align 4
  %t23 = mul nsw i32 %t22, 7
  %t24 = call i32 @"??$assigned@UAssigned@@@@YAHXZ"()
  %t25 = add nsw i32 %t23, %t24
  %t26 = call i32 @"??$assigned@UWidths@@@@YAHXZ"()
  %t27 = mul nsw i32 %t26, 100
  %t28 = add nsw i32 %t25, %t27
  store i32 %t28, ptr %v198, align 4
  %t29 = load i32, ptr %v198, align 4
  %t30 = mul nsw i32 %t29, 7
  %t31 = load i32, ptr %v196, align 4
  store i32 %t31, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t32 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t33 = call ptr @"??$?0I@Listed@@QEAA@U?$initializer_list@I@std@@@Z"(ptr %m0, ptr %m3)
  %t34 = load i32, ptr %m0, align 4
  %t35 = add nsw i32 %t30, %t34
  %t36 = load i32, ptr %v196, align 4
  store i32 %t36, ptr %m6, align 4
  %t37 = getelementptr inbounds i8, ptr %m6, i64 4
  %t38 = load i32, ptr %v196, align 4
  store i32 %t38, ptr %t37, align 4
  store ptr %m6, ptr %m5, align 8
  %t39 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 2, ptr %t39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t40 = call ptr @"??$?0I@Listed@@QEAA@U?$initializer_list@I@std@@@Z"(ptr %m4, ptr %m7)
  %t41 = load i32, ptr %m4, align 4
  %t42 = call i32 @"?listed@@YAHUListed@@@Z"(i32 %t41)
  %t43 = mul nsw i32 %t42, 10
  %t44 = add nsw i32 %t35, %t43
  %t45 = load i24, ptr @"?bits@@3UBits@@A", align 1
  %t46 = trunc i24 %t45 to i20
  %t47 = zext i20 %t46 to i32
  %t48 = sext i32 %t47 to i64
  store i64 %t48, ptr %m10, align 8
  store ptr %m10, ptr %m9, align 8
  %t49 = getelementptr inbounds i8, ptr %m9, i64 8
  store i64 1, ptr %t49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t50 = call ptr @"??$?0_K@Listed@@QEAA@U?$initializer_list@_K@std@@@Z"(ptr %m8, ptr %m11)
  %t51 = load i32, ptr %m8, align 4
  %t52 = mul nsw i32 %t51, 100
  %t53 = add nsw i32 %t44, %t52
  store i64 1, ptr %m14, align 8
  store ptr %m14, ptr %m13, align 8
  %t54 = getelementptr inbounds i8, ptr %m13, i64 8
  store i64 1, ptr %t54, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m13, i64 16, i1 false)
  %t55 = call ptr @"??0Listed@@QEAA@U?$initializer_list@_J@std@@@Z"(ptr %m12, ptr %m15)
  %t56 = load i32, ptr %m12, align 4
  %t57 = call i32 @"?listed@@YAHUListed@@@Z"(i32 %t56)
  %t58 = mul nsw i32 %t57, 1000
  %t59 = add nsw i32 %t53, %t58
  %t60 = call ptr @"??0Takes@@QEAA@P6AHH@Z@Z"(ptr %m16, ptr @"?two@@YAHH@Z")
  %t61 = load i32, ptr %m16, align 4
  %t62 = mul nsw i32 %t61, 10000
  %t63 = add nsw i32 %t59, %t62
  store i32 %t63, ptr %v198, align 4
  %t64 = load i32, ptr %v198, align 4
  %t65 = mul nsw i32 %t64, 7
  %t66 = call i32 @"??$?BH@ToAny@@QEBAHXZ"(ptr %m19)
  store i32 %t66, ptr %m18, align 4
  store ptr %m18, ptr %m17, align 8
  %t67 = getelementptr inbounds i8, ptr %m17, i64 8
  store i64 1, ptr %t67, align 8
  %t68 = call i32 @"?braced@@YAHU?$initializer_list@H@std@@@Z"(ptr %m17)
  %t69 = add nsw i32 %t65, %t68
  %t70 = load i8, ptr %m20, align 1
  %t71 = call i32 @"??$crossed@UCrossed@@@@YAHUToMid@@@Z"(i8 %t70)
  %t72 = mul nsw i32 %t71, 10
  %t73 = add nsw i32 %t69, %t72
  %t74 = load i8, ptr %m21, align 1
  %t75 = call i32 @"??$crossed@UStraight@@@@YAHUToMid@@@Z"(i8 %t74)
  %t76 = mul nsw i32 %t75, 100
  %t77 = add nsw i32 %t73, %t76
  store i32 %t77, ptr %v198, align 4
  %t78 = load i32, ptr %v198, align 4
  %t79 = mul nsw i32 %t78, 7
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m23, ptr align 1 %v197, i64 1, i1 false)
  %t80 = load i8, ptr %m23, align 1
  %t81 = call ptr (ptr, i32, ...) @"??$?0H@Any@@QEAA@HZZ"(ptr %m22, i32 1, i8 %t80)
  %t82 = load i32, ptr %m22, align 4
  %t83 = call i32 @"?any@@YAHUAny@@@Z"(i32 %t82)
  %t84 = add nsw i32 %t79, %t83
  %t85 = call ptr (ptr, i32, ...) @"??$?0H@Any@@QEAA@HZZ"(ptr %m24, i32 1, i32 2)
  %t86 = load i32, ptr %m24, align 4
  %t87 = call i32 @"?any@@YAHUAny@@@Z"(i32 %t86)
  %t88 = mul nsw i32 %t87, 10
  %t89 = add nsw i32 %t84, %t88
  %t90 = call zeroext i1 @"??BToSmall@@QEBA?AW4Small@@XZ"(ptr %v197)
  %t91 = call i32 @"?second@@YAH_N@Z"(i1 zeroext %t90)
  %t92 = mul nsw i32 %t91, 100
  %t93 = add nsw i32 %t89, %t92
  %t94 = zext i1 false to i32
  %t95 = mul nsw i32 %t94, 1000
  %t96 = add nsw i32 %t93, %t95
  %t97 = zext i1 true to i32
  %t98 = mul nsw i32 %t97, 2000
  %t99 = add nsw i32 %t96, %t98
  ret i32 %t99
}

define linkonce_odr dso_local ptr @"??0Made@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Made@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Made@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UAssigned@@@@YAHXZ"() comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  %v111 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??4Assigned@@QEAAAEAU0@PEQNone@@H@Z"(ptr %v110, i32 -1)
  %t1 = load i32, ptr %v110, align 4
  store i32 %t1, ptr %v111, align 4
  %t2 = load i32, ptr %v111, align 4
  %t3 = load i32, ptr %v110, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$assigned@UAssigned@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UWidths@@@@YAHXZ"() comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  %v111 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v110, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??4Widths@@QEAAAEAU0@H@Z"(ptr %v110, i32 0)
  %t1 = load i32, ptr %v110, align 4
  store i32 %t1, ptr %v111, align 4
  %t2 = load i24, ptr @"?bits@@3UBits@@A", align 1
  %t3 = trunc i24 %t2 to i20
  %t4 = zext i20 %t3 to i32
  %t5 = call ptr @"??4Widths@@QEAAAEAU0@H@Z"(ptr %v110, i32 %t4)
  %t6 = load i32, ptr %v111, align 4
  %t7 = load i32, ptr %v110, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$assigned@UWidths@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0I@Listed@@QEAA@U?$initializer_list@I@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v116, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 4 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0I@Listed@@QEAA@U?$initializer_list@I@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0_K@Listed@@QEAA@U?$initializer_list@_K@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v116, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0_K@Listed@@QEAA@U?$initializer_list@_K@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Listed@@QEAA@U?$initializer_list@_J@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v119 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v119, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Listed@@QEAA@U?$initializer_list@_J@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Takes@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Takes@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@ToAny@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??$?BH@ToAny@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$crossed@UCrossed@@@@YAHUToMid@@@Z"(i8 %a0) comdat {
L0:
  %v192 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v192, align 1
  ret i32 3
}

$"??$crossed@UCrossed@@@@YAHUToMid@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$crossed@UStraight@@@@YAHUToMid@@@Z"(i8 %a0) comdat {
L0:
  %v192 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v192, align 1
  %t0 = call ptr @"??BToMid@@QEBAPEAUMid@@XZ"(ptr %v192)
  %t1 = sitofp i32 1 to double
  %t2 = call i32 @"?f@Straight@@SAHOPEAUMid@@@Z"(double %t1, ptr %t0)
  ret i32 %t2
}

$"??$crossed@UStraight@@@@YAHUToMid@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@Any@@QEAA@HZZ"(ptr %this, i32 %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v129 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v129, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@Any@@QEAA@HZZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BToSmall@@QEBA?AW4Small@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??BToSmall@@QEBA?AW4Small@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4Assigned@@QEAAAEAU0@PEQNone@@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v96, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??4Assigned@@QEAAAEAU0@PEQNone@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Widths@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v103, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??4Widths@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BToMid@@QEBAPEAUMid@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BToMid@@QEBAPEAUMid@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@Straight@@SAHOPEAUMid@@@Z"(double %a0, ptr %a1) comdat {
L0:
  %v188 = alloca double, align 8
  %v189 = alloca ptr, align 8
  store double %a0, ptr %v188, align 8
  store ptr %a1, ptr %v189, align 8
  ret i32 2
}

$"?f@Straight@@SAHOPEAUMid@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

