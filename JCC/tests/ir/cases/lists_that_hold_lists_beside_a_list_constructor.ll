target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHUF0@@@Z"(i32 %a0) {
L0:
  %v46 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  ret i32 %t0
}

define dso_local i32 @"?k@@YAHUF7@@@Z"(i32 %a0) {
L0:
  %v48 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  ret i32 %t0
}

define dso_local i32 @"?k@@YAHZZ"(...) {
L0:
  ret i32 9
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 0, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@F7@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@F7@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0F7@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??$?0H@F7@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@F7@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = call ptr @"??0F7@@QEAA@AEBJI@Z"(ptr %m0, ptr %m1, i32 2)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@F7@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store i64 0, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 0, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0_J@F0@@QEAA@V?$initializer_list@_J@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 0, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0.0, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  store double 0.0, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0F0@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0x3FF8000000000000, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  %t1 = sitofp i32 2 to double
  store double %t1, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??0F0@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0.0, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  store double 0x3FF8000000000000, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0F0@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"?f@@YAHUF0@@@Z"(i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [3 x i8], align 1
  %m3 = alloca [16 x i8], align 8
  store i8 0, ptr %m2, align 1
  %t0 = getelementptr inbounds i8, ptr %m2, i64 1
  store i8 97, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %m2, i64 2
  store i8 0, ptr %t1, align 1
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??$?0D@F0@@QEAA@V?$initializer_list@D@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = load i32, ptr %m0, align 4
  %t5 = call i32 @"?f@@YAHUF0@@@Z"(i32 %t4)
  ret i32 %t5
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0x3FF8000000000000, ptr %m2, align 8
  store ptr %m2, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??0F0@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"?f@@YAHUF0@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_18@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0.0, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  %t1 = fpext float 0x3FF8000000000000 to double
  store double %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 16
  %t3 = sitofp i64 2 to double
  store double %t3, ptr %t2, align 8
  store ptr %m2, ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 3, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t5 = call ptr @"??0F0@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t6 = load i32, ptr %m0, align 4
  ret i32 %t6
}

define dso_local i32 @"?c_19@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 2
  %m3 = alloca [16 x i8], align 8
  %v68 = alloca i16, align 2
  %t0 = trunc i32 1 to i16
  store i16 %t0, ptr %v68, align 2
  %t1 = load i16, ptr %v68, align 2
  store i16 %t1, ptr %m2, align 2
  %t2 = getelementptr inbounds i8, ptr %m2, i64 2
  %t3 = load i16, ptr %v68, align 2
  store i16 %t3, ptr %t2, align 2
  store ptr %m2, ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t5 = call ptr @"??$?0F@F0@@QEAA@V?$initializer_list@F@std@@@Z"(ptr %m0, ptr %m3)
  %t6 = load i32, ptr %m0, align 4
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v70 = alloca i32, align 4
  store i32 0, ptr %v70, align 4
  %t0 = load i32, ptr %v70, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v70, align 4
  %t4 = load i32, ptr %v70, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v70, align 4
  %t8 = load i32, ptr %v70, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v70, align 4
  %t12 = load i32, ptr %v70, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v70, align 4
  %t16 = load i32, ptr %v70, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v70, align 4
  %t20 = load i32, ptr %v70, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v70, align 4
  %t24 = load i32, ptr %v70, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v70, align 4
  %t28 = load i32, ptr %v70, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_10@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v70, align 4
  %t32 = load i32, ptr %v70, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_11@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v70, align 4
  %t36 = load i32, ptr %v70, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_12@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v70, align 4
  %t40 = load i32, ptr %v70, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_13@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v70, align 4
  %t44 = load i32, ptr %v70, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_14@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v70, align 4
  %t48 = load i32, ptr %v70, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_15@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v70, align 4
  %t52 = load i32, ptr %v70, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_16@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v70, align 4
  %t56 = load i32, ptr %v70, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_17@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v70, align 4
  %t60 = load i32, ptr %v70, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_18@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v70, align 4
  %t64 = load i32, ptr %v70, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_19@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v70, align 4
  %t68 = load i32, ptr %v70, align 4
  %t69 = and i32 %t68, 2147483647
  ret i32 %t69
}

define linkonce_odr dso_local ptr @"??$?0H@F7@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 30, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0H@F7@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F7@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F7@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F7@@QEAA@AEBJI@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0F7@@QEAA@AEBJI@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0_J@F0@@QEAA@V?$initializer_list@_J@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 8, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v38, align 8
  %t7 = call i64 @"?size@?$initializer_list@_J@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0_J@F0@@QEAA@V?$initializer_list@_J@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v38, align 8
  %t7 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F0@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 200, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0F0@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0D@F0@@QEAA@V?$initializer_list@D@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 1, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v38, align 8
  %t7 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0D@F0@@QEAA@V?$initializer_list@D@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0F@F0@@QEAA@V?$initializer_list@F@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 2, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v38, align 8
  %t7 = call i64 @"?size@?$initializer_list@F@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0F@F0@@QEAA@V?$initializer_list@F@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@_J@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@_J@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@N@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@D@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@F@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@F@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

