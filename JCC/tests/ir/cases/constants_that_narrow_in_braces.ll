target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?plain@@3US@@B" = internal constant [8 x i8] c"\03\00\00\00\01\00\00\00", align 4

@"?known@@3US@@B" = internal constant [8 x i8] c"\03\00\00\00\01\00\00\00", align 4

@"?of_class@@3UD@@B" = internal constant [1 x i8] c"\00", align 1

@"?wide@@3OA" = dso_local global double 0x4000000000000000, align 8

define dso_local i32 @"?take@@YAHUAny@@@Z"(i32 %a0) {
L0:
  %v75 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  ret i32 %t0
}

define dso_local i32 @"?take_one@@YAHUOne@@@Z"(i32 %a0) {
L0:
  %v77 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  ret i32 %t0
}

define dso_local i32 @"?take_open@@YAHUOpen@@@Z"(i32 %a0) {
L0:
  %v79 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v87 = alloca i32, align 4
  %t0 = call i32 @"??$members@D@@YAHXZ"()
  %t1 = call i32 @"??$members@I@@YAHXZ"()
  %t2 = mul nsw i32 3, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$members@H@@YAHXZ"()
  %t5 = mul nsw i32 5, %t4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v87, align 4
  %t7 = load i32, ptr %v87, align 4
  %t8 = mul nsw i32 %t7, 7
  %t9 = call i32 @"??$locals@D@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$locals@I@@YAHXZ"()
  %t12 = mul nsw i32 3, %t11
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$locals@_J@@YAHXZ"()
  %t15 = mul nsw i32 5, %t14
  %t16 = add nsw i32 %t13, %t15
  store i32 %t16, ptr %v87, align 4
  %t17 = load i32, ptr %v87, align 4
  %t18 = mul nsw i32 %t17, 7
  %t19 = call i32 @"??$floats@M@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"??$floats@N@@YAHXZ"()
  %t22 = mul nsw i32 3, %t21
  %t23 = add nsw i32 %t20, %t22
  %t24 = call i32 @"??$floats@O@@YAHXZ"()
  %t25 = mul nsw i32 5, %t24
  %t26 = add nsw i32 %t23, %t25
  store i32 %t26, ptr %v87, align 4
  %t27 = load i32, ptr %v87, align 4
  %t28 = call i32 @"??$lists@H@@YAHXZ"()
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"??$members@D@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$members@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$members@I@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$members@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$members@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$members@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$locals@D@@YAHXZ"() comdat {
L0:
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [2 x i32], align 4
  %v45 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  store i32 3, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  %t1 = trunc i32 1 to i8
  %t2 = load i8, ptr %t0, align 1
  %t3 = and i8 %t2, -16
  %t4 = and i8 %t1, 15
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %t0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 @.const.0, i64 8, i1 false)
  store i32 3, ptr %v42, align 4
  store i32 3, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  store i32 1, ptr %v44, align 4
  %t7 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 2, ptr %t7, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  store i32 1, ptr %v45, align 4
  %t8 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 false to i32
  %t12 = add nsw i32 %t11, %t10
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 8
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 16
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 32
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 %t25, 64
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

$"??$locals@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$locals@I@@YAHXZ"() comdat {
L0:
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [2 x i32], align 4
  %v45 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  store i32 3, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  %t1 = trunc i32 1 to i8
  %t2 = load i8, ptr %t0, align 1
  %t3 = and i8 %t2, -16
  %t4 = and i8 %t1, 15
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %t0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 @.const.2, i64 8, i1 false)
  store i32 3, ptr %v42, align 4
  store i32 3, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  store i32 1, ptr %v44, align 4
  %t7 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 2, ptr %t7, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  store i32 1, ptr %v45, align 4
  %t8 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 false to i32
  %t12 = add nsw i32 %t11, %t10
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 8
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 16
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 32
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 %t25, 64
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

$"??$locals@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$locals@_J@@YAHXZ"() comdat {
L0:
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [2 x i32], align 4
  %v45 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  store i32 3, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  %t1 = trunc i32 1 to i8
  %t2 = load i8, ptr %t0, align 1
  %t3 = and i8 %t2, -16
  %t4 = and i8 %t1, 15
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %t0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 @.const.4, i64 8, i1 false)
  store i32 3, ptr %v42, align 4
  store i32 3, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  store i32 1, ptr %v44, align 4
  %t7 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 2, ptr %t7, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  store i32 1, ptr %v45, align 4
  %t8 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i1 true to i32
  %t12 = add nsw i32 %t11, %t10
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 8
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 16
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 32
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 %t25, 64
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

$"??$locals@_J@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$floats@M@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$floats@M@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$floats@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$floats@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$floats@O@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$floats@O@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$lists@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %v84 = alloca i32, align 4
  %v85 = alloca i32, align 4
  store i32 1, ptr %v84, align 4
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v85, align 4
  %t13 = load i32, ptr %v84, align 4
  store i32 %t13, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t14 = getelementptr inbounds i8, ptr %m1, i64 8
  %t15 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t15, ptr %t14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t16 = call ptr @"??$?0H@Open@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t17 = load i32, ptr %m0, align 4
  %t18 = call i32 @"?take_open@@YAHUOpen@@@Z"(i32 %t17)
  %t19 = mul nsw i32 100, %t18
  %t20 = load i32, ptr %v85, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v85, align 4
  %t22 = load i32, ptr %v85, align 4
  %t23 = load i32, ptr %v84, align 4
  %t24 = call ptr @"??0Any@@QEAA@H@Z"(ptr %m4, i32 %t23)
  %t25 = load i32, ptr %m4, align 4
  %t26 = call i32 @"?take@@YAHUAny@@@Z"(i32 %t25)
  %t27 = mul nsw i32 1000, %t26
  %t28 = add nsw i32 %t22, %t27
  %t29 = load i32, ptr %v84, align 4
  store i32 %t29, ptr %m7, align 4
  store ptr %m7, ptr %m6, align 8
  %t30 = getelementptr inbounds i8, ptr %m6, i64 8
  %t31 = getelementptr inbounds i8, ptr %m7, i64 4
  store ptr %t31, ptr %t30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t32 = call ptr @"??$?0H@Any@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m5, ptr %m8)
  %t33 = load i32, ptr %m5, align 4
  %t34 = mul nsw i32 10000, %t33
  %t35 = add nsw i32 %t28, %t34
  ret i32 %t35
}

$"??$lists@H@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@Open@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@Open@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Any@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@Any@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@Any@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

@.const.0 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\01\00\00\00", align 4

$"?g@?1???$locals@D@@YAHXZ@4US@@B" = comdat any

@"?g@?1???$locals@D@@YAHXZ@4US@@B" = linkonce_odr dso_local constant [8 x i8] c"\03\00\00\00\01\00\00\00", comdat, align 4

@.const.2 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\01\00\00\00", align 4

$"?g@?1???$locals@I@@YAHXZ@4US@@B" = comdat any

@"?g@?1???$locals@I@@YAHXZ@4US@@B" = linkonce_odr dso_local constant [8 x i8] c"\03\00\00\00\01\00\00\00", comdat, align 4

@.const.4 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\01\00\00\00", align 4

$"?g@?1???$locals@_J@@YAHXZ@4US@@B" = comdat any

@"?g@?1???$locals@_J@@YAHXZ@4US@@B" = linkonce_odr dso_local constant [8 x i8] c"\03\00\00\00\01\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

