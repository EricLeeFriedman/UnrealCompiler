target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?r1@n1@@3HB" = dso_local constant i32 4, align 4

@"?r2@n1@@3HB" = dso_local constant i32 4, align 4

@"?r3@n1@@3HB" = dso_local constant i32 4, align 4

@"?r4@n1@@3HB" = dso_local constant i32 4, align 4

@"?r5@n1@@3HB" = dso_local constant i32 4, align 4

@"?r6@n1@@3HB" = dso_local constant i32 4, align 4

@"?r7@n1@@3HB" = dso_local constant i32 4, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Y@n1@@QEAA@H@Z"(ptr %m0, i32 3)
  call void @"??$h@UY@n1@@@n1@@YA?AUX@0@$$QEAUY@0@@Z"(ptr sret([4 x i8]) align 4 %m1, ptr %m0)
  %t1 = load i32, ptr %m1, align 4
  store i32 %t1, ptr @"?r8@n1@@3HB", align 4
  ret void
}

@"?r8@n1@@3HB" = dso_local global [4 x i8] zeroinitializer, align 4

@"?r9@n1@@3HB" = dso_local constant i32 4, align 4

@"?s1@n1@@3HB" = dso_local constant i32 4, align 4

@"?cy@n1@@3UY@1@B" = internal constant [4 x i8] c"\05\00\00\00", align 4

@"?s2@n1@@3HB" = dso_local constant i32 45, align 4

@"?s3@n1@@3HB" = dso_local constant i32 4, align 4

@"?s4@n1@@3HB" = dso_local constant i32 5, align 4

@"?s5@n1@@3HB" = dso_local constant i32 4, align 4

@"?s6@n1@@3HB" = dso_local constant i32 4, align 4

@"?s7@n1@@3HB" = dso_local constant i32 4, align 4

@"?s8@n1@@3HB" = dso_local constant i32 4, align 4

@"?s9@n1@@3HB" = dso_local constant i32 5, align 4

@"?t1@n1@@3HB" = dso_local constant i32 4, align 4

@"?t2@n1@@3HB" = dso_local constant i32 4, align 4

@"?t3@n1@@3HB" = dso_local constant i32 3, align 4

@"?t4@n1@@3HB" = dso_local constant i32 43443, align 4

@"?t5@n1@@3HB" = dso_local constant i32 343, align 4

@"?t6@n1@@3HB" = dso_local constant i32 34, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?asg@n1@@YAHXZ"()
  store i32 %t0, ptr @"?t7@n1@@3HB", align 4
  ret void
}

@"?t7@n1@@3HB" = dso_local global [4 x i8] zeroinitializer, align 4

@"?t8@n1@@3HB" = dso_local constant i32 4, align 4

@"?t9@n1@@3HB" = dso_local constant i32 6, align 4

@"?r1@n2@@3HB" = dso_local constant i32 21, align 4

@"?r2@n2@@3HB" = dso_local constant i32 4, align 4

@"?r3@n2@@3HB" = dso_local constant i32 4, align 4

@"?r4@n2@@3HB" = dso_local constant i32 23, align 4

@"?r5@n2@@3HB" = dso_local constant i32 46, align 4

@"?r6@n2@@3HB" = dso_local constant i32 4, align 4

@"?r7@n2@@3HB" = dso_local constant i32 23, align 4

@"?r8@n2@@3HB" = dso_local constant i32 8, align 4

@"?r9@n2@@3HB" = dso_local constant i32 4, align 4

@"?s1@n2@@3HB" = dso_local constant i32 22, align 4

@"?s2@n2@@3HB" = dso_local constant i32 21, align 4

@"?s3@n2@@3HB" = dso_local constant i32 214, align 4

@"?s4@n2@@3HB" = dso_local constant i32 28, align 4

@"?s5@n2@@3HB" = dso_local constant i32 5, align 4

@"?s6@n2@@3HB" = dso_local constant i32 4, align 4

@"?r1@n3@@3HB" = dso_local constant i32 210228, align 4

@"?r2@n3@@3HB" = dso_local constant i32 210228, align 4

@"?r3@n3@@3HB" = dso_local constant i32 4, align 4

@"?r4@n3@@3HB" = dso_local constant i32 5, align 4

@"?r5@n3@@3HB" = dso_local constant i32 28, align 4

@"?r6@n3@@3HB" = dso_local constant i32 5, align 4

@"?r7@n3@@3HB" = dso_local constant i32 21, align 4

@"?r8@n3@@3HB" = dso_local constant i32 11694943, align 4

@"?r9@n3@@3HB" = dso_local constant i32 104679, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"?b1@n3@@YAHXZ"()
  store i32 %t0, ptr @"?s1@n3@@3HB", align 4
  ret void
}

@"?s1@n3@@3HB" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?rc@n3@@YA?AUX@1@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 0)
  %t0 = load i32, ptr %m0, align 4
  store i32 %t0, ptr @"?s2@n3@@3HB", align 4
  ret void
}

@"?s2@n3@@3HB" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?rc@n3@@YA?AUX@1@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  %t0 = load i32, ptr %m0, align 4
  store i32 %t0, ptr @"?s3@n3@@3HB", align 4
  ret void
}

@"?s3@n3@@3HB" = dso_local global [4 x i8] zeroinitializer, align 4

@"?s4@n3@@3HB" = dso_local constant i32 605, align 4

@"?s5@n3@@3HB" = dso_local constant i32 10107, align 4

@"?r1@n4@@3HB" = dso_local constant i32 2, align 4

@"?r2@n4@@3HB" = dso_local constant i32 2, align 4

@"?r3@n4@@3HB" = dso_local constant i32 3, align 4

@"?r4@n4@@3HB" = dso_local constant i32 2, align 4

@"?r5@n4@@3HB" = dso_local constant i32 2012212, align 4

define dso_local i32 @"?total1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v172 = alloca [27 x i32], align 4
  %v173 = alloca i32, align 4
  %v174 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v172, i8 0, i64 108, i1 false)
  %t0 = load i32, ptr @"?r1@n1@@3HB", align 4
  store i32 %t0, ptr %v172, align 4
  %t1 = getelementptr inbounds i8, ptr %v172, i64 4
  %t2 = load i32, ptr @"?r2@n1@@3HB", align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v172, i64 8
  %t4 = load i32, ptr @"?r3@n1@@3HB", align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v172, i64 12
  %t6 = load i32, ptr @"?r4@n1@@3HB", align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v172, i64 16
  %t8 = load i32, ptr @"?r5@n1@@3HB", align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v172, i64 20
  %t10 = load i32, ptr @"?r6@n1@@3HB", align 4
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v172, i64 24
  %t12 = load i32, ptr @"?r7@n1@@3HB", align 4
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v172, i64 28
  %t14 = load i32, ptr @"?r8@n1@@3HB", align 4
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v172, i64 32
  %t16 = load i32, ptr @"?r9@n1@@3HB", align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v172, i64 36
  %t18 = load i32, ptr @"?s1@n1@@3HB", align 4
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v172, i64 40
  %t20 = load i32, ptr @"?s2@n1@@3HB", align 4
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v172, i64 44
  %t22 = load i32, ptr @"?s3@n1@@3HB", align 4
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v172, i64 48
  %t24 = load i32, ptr @"?s4@n1@@3HB", align 4
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v172, i64 52
  %t26 = load i32, ptr @"?s5@n1@@3HB", align 4
  store i32 %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v172, i64 56
  %t28 = load i32, ptr @"?s6@n1@@3HB", align 4
  store i32 %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %v172, i64 60
  %t30 = load i32, ptr @"?s7@n1@@3HB", align 4
  store i32 %t30, ptr %t29, align 4
  %t31 = getelementptr inbounds i8, ptr %v172, i64 64
  %t32 = load i32, ptr @"?s8@n1@@3HB", align 4
  store i32 %t32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %v172, i64 68
  %t34 = load i32, ptr @"?s9@n1@@3HB", align 4
  store i32 %t34, ptr %t33, align 4
  %t35 = getelementptr inbounds i8, ptr %v172, i64 72
  %t36 = load i32, ptr @"?t1@n1@@3HB", align 4
  store i32 %t36, ptr %t35, align 4
  %t37 = getelementptr inbounds i8, ptr %v172, i64 76
  %t38 = load i32, ptr @"?t2@n1@@3HB", align 4
  store i32 %t38, ptr %t37, align 4
  %t39 = getelementptr inbounds i8, ptr %v172, i64 80
  %t40 = load i32, ptr @"?t3@n1@@3HB", align 4
  store i32 %t40, ptr %t39, align 4
  %t41 = getelementptr inbounds i8, ptr %v172, i64 84
  %t42 = load i32, ptr @"?t4@n1@@3HB", align 4
  store i32 %t42, ptr %t41, align 4
  %t43 = getelementptr inbounds i8, ptr %v172, i64 88
  %t44 = load i32, ptr @"?t5@n1@@3HB", align 4
  store i32 %t44, ptr %t43, align 4
  %t45 = getelementptr inbounds i8, ptr %v172, i64 92
  %t46 = load i32, ptr @"?t6@n1@@3HB", align 4
  store i32 %t46, ptr %t45, align 4
  %t47 = getelementptr inbounds i8, ptr %v172, i64 96
  %t48 = load i32, ptr @"?t7@n1@@3HB", align 4
  store i32 %t48, ptr %t47, align 4
  %t49 = getelementptr inbounds i8, ptr %v172, i64 100
  %t50 = load i32, ptr @"?t8@n1@@3HB", align 4
  store i32 %t50, ptr %t49, align 4
  %t51 = getelementptr inbounds i8, ptr %v172, i64 104
  %t52 = load i32, ptr @"?t9@n1@@3HB", align 4
  store i32 %t52, ptr %t51, align 4
  store i32 0, ptr %v173, align 4
  store ptr %v172, ptr %m0, align 8
  %t53 = getelementptr inbounds i8, ptr %v172, i64 108
  store ptr %t53, ptr %m1, align 8
  br label %L1
L1:
  %t54 = load ptr, ptr %m0, align 8
  %t55 = load ptr, ptr %m1, align 8
  %t56 = icmp ne ptr %t54, %t55
  br i1 %t56, label %L2, label %L4
L2:
  %t57 = load ptr, ptr %m0, align 8
  %t58 = load i32, ptr %t57, align 4
  store i32 %t58, ptr %v174, align 4
  %t59 = load i32, ptr %v173, align 4
  %t60 = mul i32 %t59, 31
  %t61 = load i32, ptr %v174, align 4
  %t62 = add i32 %t60, %t61
  store i32 %t62, ptr %v173, align 4
  br label %L3
L3:
  %t63 = load ptr, ptr %m0, align 8
  %t64 = getelementptr inbounds i8, ptr %t63, i64 4
  store ptr %t64, ptr %m0, align 8
  br label %L1
L4:
  %t65 = load i32, ptr %v173, align 4
  ret i32 %t65
}

define dso_local i32 @"?d1@n2@@YAHUX@1@@Z"(i32 %a0) {
L0:
  %v258 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v258, align 4
  %t0 = load i32, ptr %v258, align 4
  ret i32 %t0
}

define dso_local i32 @"?total2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v264 = alloca [15 x i32], align 4
  %v265 = alloca i32, align 4
  %v266 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v264, i8 0, i64 60, i1 false)
  %t0 = load i32, ptr @"?r1@n2@@3HB", align 4
  store i32 %t0, ptr %v264, align 4
  %t1 = getelementptr inbounds i8, ptr %v264, i64 4
  %t2 = load i32, ptr @"?r2@n2@@3HB", align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v264, i64 8
  %t4 = load i32, ptr @"?r3@n2@@3HB", align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v264, i64 12
  %t6 = load i32, ptr @"?r4@n2@@3HB", align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v264, i64 16
  %t8 = load i32, ptr @"?r5@n2@@3HB", align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v264, i64 20
  %t10 = load i32, ptr @"?r6@n2@@3HB", align 4
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v264, i64 24
  %t12 = load i32, ptr @"?r7@n2@@3HB", align 4
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v264, i64 28
  %t14 = load i32, ptr @"?r8@n2@@3HB", align 4
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v264, i64 32
  %t16 = load i32, ptr @"?r9@n2@@3HB", align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v264, i64 36
  %t18 = load i32, ptr @"?s1@n2@@3HB", align 4
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v264, i64 40
  %t20 = load i32, ptr @"?s2@n2@@3HB", align 4
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v264, i64 44
  %t22 = load i32, ptr @"?s3@n2@@3HB", align 4
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v264, i64 48
  %t24 = load i32, ptr @"?s4@n2@@3HB", align 4
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v264, i64 52
  %t26 = load i32, ptr @"?s5@n2@@3HB", align 4
  store i32 %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v264, i64 56
  %t28 = load i32, ptr @"?s6@n2@@3HB", align 4
  store i32 %t28, ptr %t27, align 4
  store i32 0, ptr %v265, align 4
  store ptr %v264, ptr %m0, align 8
  %t29 = getelementptr inbounds i8, ptr %v264, i64 60
  store ptr %t29, ptr %m1, align 8
  br label %L1
L1:
  %t30 = load ptr, ptr %m0, align 8
  %t31 = load ptr, ptr %m1, align 8
  %t32 = icmp ne ptr %t30, %t31
  br i1 %t32, label %L2, label %L4
L2:
  %t33 = load ptr, ptr %m0, align 8
  %t34 = load i32, ptr %t33, align 4
  store i32 %t34, ptr %v266, align 4
  %t35 = load i32, ptr %v265, align 4
  %t36 = mul i32 %t35, 31
  %t37 = load i32, ptr %v266, align 4
  %t38 = add i32 %t36, %t37
  store i32 %t38, ptr %v265, align 4
  br label %L3
L3:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 4
  store ptr %t40, ptr %m0, align 8
  br label %L1
L4:
  %t41 = load i32, ptr %v265, align 4
  ret i32 %t41
}

define dso_local i32 @"?total3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v373 = alloca [14 x i32], align 4
  %v374 = alloca i32, align 4
  %v375 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v373, i8 0, i64 56, i1 false)
  %t0 = load i32, ptr @"?r1@n3@@3HB", align 4
  store i32 %t0, ptr %v373, align 4
  %t1 = getelementptr inbounds i8, ptr %v373, i64 4
  %t2 = load i32, ptr @"?r2@n3@@3HB", align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v373, i64 8
  %t4 = load i32, ptr @"?r3@n3@@3HB", align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v373, i64 12
  %t6 = load i32, ptr @"?r4@n3@@3HB", align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v373, i64 16
  %t8 = load i32, ptr @"?r5@n3@@3HB", align 4
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v373, i64 20
  %t10 = load i32, ptr @"?r6@n3@@3HB", align 4
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v373, i64 24
  %t12 = load i32, ptr @"?r7@n3@@3HB", align 4
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v373, i64 28
  %t14 = load i32, ptr @"?r8@n3@@3HB", align 4
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v373, i64 32
  %t16 = load i32, ptr @"?r9@n3@@3HB", align 4
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v373, i64 36
  %t18 = load i32, ptr @"?s1@n3@@3HB", align 4
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v373, i64 40
  %t20 = load i32, ptr @"?s2@n3@@3HB", align 4
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v373, i64 44
  %t22 = load i32, ptr @"?s3@n3@@3HB", align 4
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v373, i64 48
  %t24 = load i32, ptr @"?s4@n3@@3HB", align 4
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v373, i64 52
  %t26 = load i32, ptr @"?s5@n3@@3HB", align 4
  store i32 %t26, ptr %t25, align 4
  store i32 0, ptr %v374, align 4
  store ptr %v373, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %v373, i64 56
  store ptr %t27, ptr %m1, align 8
  br label %L1
L1:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = load ptr, ptr %m1, align 8
  %t30 = icmp ne ptr %t28, %t29
  br i1 %t30, label %L2, label %L4
L2:
  %t31 = load ptr, ptr %m0, align 8
  %t32 = load i32, ptr %t31, align 4
  store i32 %t32, ptr %v375, align 4
  %t33 = load i32, ptr %v374, align 4
  %t34 = mul i32 %t33, 31
  %t35 = load i32, ptr %v375, align 4
  %t36 = add i32 %t34, %t35
  store i32 %t36, ptr %v374, align 4
  br label %L3
L3:
  %t37 = load ptr, ptr %m0, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 4
  store ptr %t38, ptr %m0, align 8
  br label %L1
L4:
  %t39 = load i32, ptr %v374, align 4
  ret i32 %t39
}

define dso_local i32 @"?total4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v437 = alloca [5 x i32], align 4
  %v438 = alloca i32, align 4
  %v439 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v437, i8 0, i64 20, i1 false)
  %t0 = load i32, ptr @"?r1@n4@@3HB", align 4
  store i32 %t0, ptr %v437, align 4
  %t1 = getelementptr inbounds i8, ptr %v437, i64 4
  %t2 = load i32, ptr @"?r2@n4@@3HB", align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v437, i64 8
  %t4 = load i32, ptr @"?r3@n4@@3HB", align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v437, i64 12
  %t6 = load i32, ptr @"?r4@n4@@3HB", align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v437, i64 16
  %t8 = load i32, ptr @"?r5@n4@@3HB", align 4
  store i32 %t8, ptr %t7, align 4
  store i32 0, ptr %v438, align 4
  store ptr %v437, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %v437, i64 20
  store ptr %t9, ptr %m1, align 8
  br label %L1
L1:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = load ptr, ptr %m1, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %v439, align 4
  %t15 = load i32, ptr %v438, align 4
  %t16 = mul i32 %t15, 31
  %t17 = load i32, ptr %v439, align 4
  %t18 = add i32 %t16, %t17
  store i32 %t18, ptr %v438, align 4
  br label %L3
L3:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  store ptr %t20, ptr %m0, align 8
  br label %L1
L4:
  %t21 = load i32, ptr %v438, align 4
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?total1@@YAHXZ"()
  %t1 = mul i32 %t0, 7
  %t2 = call i32 @"?total2@@YAHXZ"()
  %t3 = mul i32 %t2, 7
  %t4 = add i32 %t1, %t3
  %t5 = call i32 @"?total3@@YAHXZ"()
  %t6 = mul i32 %t5, 7
  %t7 = add i32 %t4, %t6
  %t8 = call i32 @"?total4@@YAHXZ"()
  %t9 = add i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0Y@n1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Y@n1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$h@UY@n1@@@n1@@YA?AUX@0@$$QEAUY@0@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  %t1 = call ptr @"??$fw@UY@n1@@@n1@@YA$$QEAUY@0@AEAU10@@Z"(ptr %t0)
  %t2 = call ptr @"??0X@n1@@QEAA@$$QEAUY@1@@Z"(ptr %ret, ptr %t1)
  ret void
}

$"??$h@UY@n1@@@n1@@YA?AUX@0@$$QEAUY@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?asg@n1@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v161 = alloca [4 x i8], align 4
  %v162 = alloca [4 x i8], align 4
  %v163 = alloca i32, align 4
  %t0 = call ptr @"??0X@n1@@QEAA@H@Z"(ptr %v161, i32 1)
  %t1 = call ptr @"??0Y@n1@@QEAA@H@Z"(ptr %v162, i32 3)
  %t2 = call ptr @"??0Y@n1@@QEAA@H@Z"(ptr %m1, i32 3)
  %t3 = call ptr @"??0X@n1@@QEAA@$$QEAUY@1@@Z"(ptr %m0, ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v161, ptr align 4 %m0, i64 4, i1 false)
  %t4 = load i32, ptr %v161, align 4
  store i32 %t4, ptr %v163, align 4
  %t5 = call ptr @"??0X@n1@@QEAA@AEBUY@1@@Z"(ptr %m2, ptr %v162)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v161, ptr align 4 %m2, i64 4, i1 false)
  %t6 = load i32, ptr %v163, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v161, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"?asg@n1@@YAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v347 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v347, align 4
  %t0 = load i32, ptr %v347, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?b1@n3@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v344 = alloca [4 x i8], align 4
  %v345 = alloca [4 x i8], align 4
  %v346 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v344, i8 0, i64 4, i1 false)
  store i32 3, ptr %v344, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v345, i8 0, i64 4, i1 false)
  store i32 3, ptr %v345, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v346, ptr align 1 %m0, i64 1, i1 false)
  call void @"??BCv@n3@@QEGAA?AUX@1@XZ"(ptr %v344, ptr sret([4 x i8]) align 4 %m1)
  %t0 = load i32, ptr %m1, align 4
  %t1 = call i32 @"?f@n3@@YAHUX@1@@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 10000
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 3, ptr %m3, align 4
  call void @"??BCv@n3@@QEHAA?AUX@1@XZ"(ptr %m3, ptr sret([4 x i8]) align 4 %m2)
  %t3 = load i32, ptr %m2, align 4
  %t4 = call i32 @"?f@n3@@YAHUX@1@@Z"(i32 %t3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  call void @"??BCv@n3@@QEGBA?AUX@1@XZ"(ptr %v345, ptr sret([4 x i8]) align 4 %m4)
  %t7 = load i32, ptr %m4, align 4
  %t8 = call i32 @"?f@n3@@YAHUX@1@@Z"(i32 %t7)
  %t9 = add nsw i32 %t6, %t8
  call void @"??BCv@n3@@QEGAA?AUX@1@XZ"(ptr %v344, ptr sret([4 x i8]) align 4 %m5)
  %t10 = load i32, ptr %m5, align 4
  %t11 = call i32 @"lambda.0"(ptr %v346, i32 %t10)
  %t12 = mul nsw i32 %t11, 7
  %t13 = add nsw i32 %t9, %t12
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 3, ptr %m7, align 4
  call void @"??BCv@n3@@QEHAA?AUX@1@XZ"(ptr %m7, ptr sret([4 x i8]) align 4 %m6)
  %t14 = load i32, ptr %m6, align 4
  %t15 = call i32 @"lambda.0"(ptr %v346, i32 %t14)
  %t16 = mul nsw i32 %t15, 5
  %t17 = add nsw i32 %t13, %t16
  call void @"??BCv@n3@@QEGBA?AUX@1@XZ"(ptr %v345, ptr sret([4 x i8]) align 4 %m8)
  %t18 = load i32, ptr %m8, align 4
  %t19 = call i32 @"lambda.0"(ptr %v346, i32 %t18)
  %t20 = mul nsw i32 %t19, 3
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

$"?b1@n3@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"?rc@n3@@YA?AUX@1@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v349 = alloca i32, align 4
  %v351 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v349, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v351, i8 0, i64 4, i1 false)
  store i32 3, ptr %v351, align 4
  %t0 = load i32, ptr %v349, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  call void @"??BCv@n3@@QEHAA?AUX@1@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 %ret)
  ret void
L2:
  call void @"??BCv@n3@@QEHAA?AUX@1@XZ"(ptr %v351, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

$"?rc@n3@@YA?AUX@1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fw@UY@n1@@@n1@@YA$$QEAUY@0@AEAU10@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  ret ptr %t0
}

$"??$fw@UY@n1@@@n1@@YA$$QEAUY@0@AEAU10@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@n1@@QEAA@$$QEAUY@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0X@n1@@QEAA@$$QEAUY@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@n1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0X@n1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@n1@@QEAA@AEBUY@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0X@n1@@QEAA@AEBUY@1@@Z" = comdat any

define linkonce_odr dso_local void @"??BCv@n3@@QEGAA?AUX@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0X@n3@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

$"??BCv@n3@@QEGAA?AUX@1@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@n3@@YAHUX@1@@Z"(i32 %a0) comdat {
L0:
  %v300 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v300, align 4
  %t0 = load i32, ptr %v300, align 4
  ret i32 %t0
}

$"?f@n3@@YAHUX@1@@Z" = comdat any

define linkonce_odr dso_local void @"??BCv@n3@@QEHAA?AUX@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0X@n3@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??BCv@n3@@QEHAA?AUX@1@XZ" = comdat any

define linkonce_odr dso_local void @"??BCv@n3@@QEGBA?AUX@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  %t3 = call ptr @"??0X@n3@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??BCv@n3@@QEGBA?AUX@1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0X@n3@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v285 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v285, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v285, align 4
  %t3 = add nsw i32 %t2, 20
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0X@n3@@QEAA@H@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

