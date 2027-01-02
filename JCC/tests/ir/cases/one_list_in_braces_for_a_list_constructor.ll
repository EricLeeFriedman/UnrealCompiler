target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHUF0@@@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?g@@YAHUF2@@@Z"(ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_0@@YAHXZ"() {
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
  %t2 = call ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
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

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0x3FF8000000000000, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0N@F0@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call i32 @"?f@@YAHUF0@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0US@@@F0@@QEAA@V?$initializer_list@US@@@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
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
  %t1 = call ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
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
  %t2 = call ptr @"??0F2@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_7@@YAHXZ"() {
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
  %t2 = call ptr @"??0F2@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call i32 @"?g@@YAHUF2@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 1, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t0, ptr %m2)
  %t4 = load i32, ptr %t0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v58 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v58, ptr %m2)
  %t3 = load i32, ptr %v58, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v60 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v60, ptr %m2)
  %t3 = load i32, ptr %v60, align 4
  ret i32 %t3
}

define dso_local i32 @"?h@@YAHUR@@@Z"(i32 %a0) {
L0:
  %v73 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  store i32 1, ptr %m3, align 4
  %t0 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m3, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t1, align 8
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??$?0H@R@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %m0, ptr %m4)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [32 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  store double 0x3FF8000000000000, ptr %m3, align 8
  %t0 = getelementptr inbounds i8, ptr %m3, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  store ptr %m3, ptr %m2, align 8
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 16
  store double 0x3FF8000000000000, ptr %m4, align 8
  store ptr %m4, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i64 1, ptr %t3, align 8
  store ptr %m2, ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m1, i64 16, i1 false)
  %t5 = call ptr @"??$?0N@R@@QEAA@V?$initializer_list@V?$initializer_list@N@std@@@std@@@Z"(ptr %m0, ptr %m5)
  %t6 = load i32, ptr %m0, align 4
  %t7 = call i32 @"?h@@YAHUR@@@Z"(i32 %t6)
  ret i32 %t7
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??0R@@QEAA@US@@@Z"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0R@@QEAA@NH@Z"(ptr %m0, double 0x3FF8000000000000, i32 3)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = load i32, ptr %m1, align 4
  %t1 = call ptr @"??0R@@QEAA@US@@@Z"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?q@@YAHAEBUQ@@@Z"(ptr %a0) {
L0:
  %v92 = alloca ptr, align 8
  store ptr %a0, ptr %v92, align 8
  %t0 = load ptr, ptr %v92, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v95 = alloca i32, align 4
  store i32 0, ptr %v95, align 4
  %t0 = load i32, ptr %v95, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v95, align 4
  %t4 = load i32, ptr %v95, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v95, align 4
  %t8 = load i32, ptr %v95, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v95, align 4
  %t12 = load i32, ptr %v95, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v95, align 4
  %t16 = load i32, ptr %v95, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v95, align 4
  %t20 = load i32, ptr %v95, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v95, align 4
  %t24 = load i32, ptr %v95, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v95, align 4
  %t28 = load i32, ptr %v95, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v95, align 4
  %t32 = load i32, ptr %v95, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v95, align 4
  %t36 = load i32, ptr %v95, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v95, align 4
  %t40 = load i32, ptr %v95, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v95, align 4
  %t44 = load i32, ptr %v95, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v95, align 4
  %t48 = load i32, ptr %v95, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_13@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v95, align 4
  %t52 = load i32, ptr %v95, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_14@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v95, align 4
  %t56 = load i32, ptr %v95, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_16@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v95, align 4
  %t60 = load i32, ptr %v95, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_17@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v95, align 4
  %t64 = load i32, ptr %v95, align 4
  %t65 = and i32 %t64, 2147483647
  ret i32 %t65
}

define linkonce_odr dso_local ptr @"??$?0H@F0@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v25, align 8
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

define linkonce_odr dso_local ptr @"??$?0N@F0@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 8, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v25, align 8
  %t7 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0N@F0@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0US@@@F0@@QEAA@V?$initializer_list@US@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v25, align 8
  %t7 = call i64 @"?size@?$initializer_list@US@@@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0US@@@F0@@QEAA@V?$initializer_list@US@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F2@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 100, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0F2@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@R@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 4, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v65, align 8
  %t7 = call i64 @"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0H@R@@QEAA@V?$initializer_list@V?$initializer_list@H@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0N@R@@QEAA@V?$initializer_list@V?$initializer_list@N@std@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 8, %t2
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v65, align 8
  %t7 = call i64 @"?size@?$initializer_list@V?$initializer_list@N@std@@@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0N@R@@QEAA@V?$initializer_list@V?$initializer_list@N@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@US@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@@QEAA@US@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@NH@Z"(ptr %this, double %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca double, align 8
  %v71 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v70, align 8
  store i32 %a1, ptr %v71, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0R@@QEAA@NH@Z" = comdat any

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

define linkonce_odr dso_local i64 @"?size@?$initializer_list@US@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@US@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@V?$initializer_list@N@std@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@V?$initializer_list@N@std@@@std@@QEBA_KXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

