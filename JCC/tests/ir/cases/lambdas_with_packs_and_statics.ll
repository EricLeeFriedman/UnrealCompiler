target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n0@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n1@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n2@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n3@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n4@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v80 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %v83 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v80, align 8
  store i32 0, ptr %v82, align 4
  store i32 2, ptr %v83, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v83, align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr %v83, align 4
  %t2 = icmp slt i32 %t0, 0
  br i1 %t2, label %L4, label %L5
L4:
  br label %L3
L5:
  %t3 = load ptr, ptr %v80, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v82, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v82, align 4
  br label %L2
L2:
  %t7 = load i32, ptr %v82, align 4
  %t8 = icmp slt i32 %t7, 3
  br i1 %t8, label %L1, label %L3
L3:
  %t9 = load i32, ptr %v82, align 4
  ret i32 %t9
}

define dso_local i32 @"?f@n5@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v78 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v80, align 4
  %t2 = load atomic i32, ptr @"static.81.0.guard" unordered, align 4
  %t3 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t2, %t4
  br i1 %t5, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.81.0.guard")
  %t6 = load atomic i32, ptr @"static.81.0.guard" unordered, align 4
  %t7 = icmp eq i32 %t6, -1
  br i1 %t7, label %L2, label %L3
L2:
  %v81 = getelementptr inbounds i8, ptr @"static.81.0", i64 0
  store ptr %v80, ptr %m0, align 8
  %t8 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t8, ptr %v81, align 4
  call void @_Init_thread_footer(ptr @"static.81.0.guard")
  br label %L3
L3:
  %t9 = load i32, ptr @"static.81.0", align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr @"static.81.0", align 4
  ret i32 %t9
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n5@@YAHH@Z"(i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v86 = alloca ptr, align 8
  %v89 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v86, align 8
  store i32 0, ptr %v89, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp slt i32 %t1, 0
  br i1 %t2, label %L4, label %L5
L4:
  br label %L3
L5:
  %t3 = load ptr, ptr %v86, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v89, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v89, align 4
  br label %L2
L2:
  %t7 = load i32, ptr %v89, align 4
  %t8 = icmp slt i32 %t7, 3
  br i1 %t8, label %L1, label %L3
L3:
  %t9 = load i32, ptr %v89, align 4
  ret i32 %t9
}

define dso_local i32 @"?f@n6@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load atomic i32, ptr @"static.88.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.88.1.guard")
  %t4 = load atomic i32, ptr @"static.88.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v88 = getelementptr inbounds i8, ptr @"static.88.1", i64 0
  store ptr %v86, ptr %m0, align 8
  %t6 = call i32 @"lambda.1"(ptr %m0)
  store i32 %t6, ptr %v88, align 4
  call void @_Init_thread_footer(ptr @"static.88.1.guard")
  br label %L3
L3:
  %t7 = load i32, ptr @"static.88.1", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"static.88.1", align 4
  ret i32 %t7
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n6@@YAHH@Z"(i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v92 = alloca ptr, align 8
  %v95 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v92, align 8
  store i32 0, ptr %v95, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v95, align 4
  %t1 = icmp sgt i32 %t0, 90
  br i1 %t1, label %L4, label %L5
L4:
  br label %L3
L5:
  %t2 = load ptr, ptr %v92, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v95, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v95, align 4
  br label %L2
L2:
  %t6 = load i32, ptr %v95, align 4
  %t7 = icmp slt i32 %t6, 3
  br i1 %t7, label %L1, label %L3
L3:
  %t8 = load i32, ptr %v95, align 4
  ret i32 %t8
}

define dso_local i32 @"?f@n7@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
  %t0 = load atomic i32, ptr @"static.94.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.94.2.guard")
  %t4 = load atomic i32, ptr @"static.94.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v94 = getelementptr inbounds i8, ptr @"static.94.2", i64 0
  store ptr %v92, ptr %m0, align 8
  %t6 = call i32 @"lambda.2"(ptr %m0)
  store i32 %t6, ptr %v94, align 4
  call void @_Init_thread_footer(ptr @"static.94.2.guard")
  br label %L3
L3:
  %t7 = load i32, ptr @"static.94.2", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"static.94.2", align 4
  ret i32 %t7
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n7@@YAHH@Z"(i32 2)
  ret i32 %t0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n8@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n9@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n10@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n11@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n12@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %v172 = alloca i32, align 4
  %t0 = call i32 @"??$g@HH@n13@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  store i32 %t0, ptr %v172, align 4
  %t1 = call i32 @"??$g@HH@n13@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v172, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %v184 = alloca i32, align 4
  store i32 10, ptr %v184, align 4
  %t0 = call i32 @"??$g@HH@n14@@YAHHHH@Z"(i32 2, i32 4, i32 0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v184, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v186 = alloca i32, align 4
  store i32 7, ptr %v186, align 4
  %t0 = load i32, ptr %v186, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v186, align 4
  %t4 = load i32, ptr %v186, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v186, align 4
  %t8 = load i32, ptr %v186, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v186, align 4
  %t12 = load i32, ptr %v186, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v186, align 4
  %t16 = load i32, ptr %v186, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v186, align 4
  %t20 = load i32, ptr %v186, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v186, align 4
  %t24 = load i32, ptr %v186, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v186, align 4
  %t28 = load i32, ptr %v186, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v186, align 4
  %t32 = load i32, ptr %v186, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v186, align 4
  %t36 = load i32, ptr %v186, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v186, align 4
  %t40 = load i32, ptr %v186, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v186, align 4
  %t44 = load i32, ptr %v186, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v186, align 4
  %t48 = load i32, ptr %v186, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v186, align 4
  %t52 = load i32, ptr %v186, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v186, align 4
  %t56 = load i32, ptr %v186, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v186, align 4
  %t60 = load i32, ptr %v186, align 4
  ret i32 %t60
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v21, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v21, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v188 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v21, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  store i32 0, ptr %v23, align 4
  %t0 = load ptr, ptr %v189, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"lambda.5"(ptr %m0)
  %t4 = load ptr, ptr %v188, align 8
  store ptr %t4, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = load ptr, ptr %v21, align 8
  store ptr %t6, ptr %t5, align 8
  %t7 = call i32 @"lambda.6"(ptr %m1)
  %t8 = call i32 @"??$sum@HH@n0@@YAHHH@Z"(i32 %t7, i32 %t3)
  %t9 = load i32, ptr %v23, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v23, align 4
  %t11 = load i32, ptr %v23, align 4
  ret i32 %t11
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v188 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v21, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v22 = getelementptr inbounds i8, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA", i64 0
  %t6 = load ptr, ptr %v188, align 8
  store ptr %t6, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  %t8 = load ptr, ptr %v21, align 8
  store ptr %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 16
  %t10 = load ptr, ptr %v189, align 8
  store ptr %t10, ptr %t9, align 8
  %t11 = call i32 @"lambda.4"(ptr %m0)
  store i32 %t11, ptr %v22, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA")
  br label %L3
L3:
  %t12 = load i32, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$f@HH@n0@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v17 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v21, align 4
  store ptr %v188, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v21, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v189, ptr %t3, align 8
  %t4 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t4
}

$"??$f@HH@n0@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v35, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v35, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v188 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v35, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  store i32 0, ptr %v37, align 4
  %t0 = load ptr, ptr %v189, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"lambda.8"(ptr %m0)
  %t4 = load ptr, ptr %v188, align 8
  store ptr %t4, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = load ptr, ptr %v35, align 8
  store ptr %t6, ptr %t5, align 8
  %t7 = call i32 @"lambda.9"(ptr %m1)
  %t8 = call i32 @"??$sum@HH@n1@@YAHHH@Z"(i32 %t7, i32 %t3)
  %t9 = load i32, ptr %v37, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v37, align 4
  %t11 = load i32, ptr %v37, align 4
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$f@HH@n1@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v31 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v35, align 4
  %t2 = load atomic i32, ptr @"?$TSS0@?1???$f@HH@n1@@YAHHHH@Z@4HA" unordered, align 4
  %t3 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t2, %t4
  br i1 %t5, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$f@HH@n1@@YAHHHH@Z@4HA")
  %t6 = load atomic i32, ptr @"?$TSS0@?1???$f@HH@n1@@YAHHHH@Z@4HA" unordered, align 4
  %t7 = icmp eq i32 %t6, -1
  br i1 %t7, label %L2, label %L3
L2:
  %v36 = getelementptr inbounds i8, ptr @"?x25@?1???$f@HH@n1@@YAHHHH@Z@4HA", i64 0
  store ptr %v188, ptr %m0, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v35, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v189, ptr %t9, align 8
  %t10 = call i32 @"lambda.7"(ptr %m0)
  store i32 %t10, ptr %v36, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$f@HH@n1@@YAHHHH@Z@4HA")
  br label %L3
L3:
  %t11 = load i32, ptr @"?x25@?1???$f@HH@n1@@YAHHHH@Z@4HA", align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr @"?x25@?1???$f@HH@n1@@YAHHHH@Z@4HA", align 4
  ret i32 %t11
}

$"??$f@HH@n1@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v49, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v49, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v188 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v49, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v50 = getelementptr inbounds i8, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA", i64 0
  %t6 = load ptr, ptr %v189, align 8
  store ptr %t6, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  %t8 = load ptr, ptr %v49, align 8
  store ptr %t8, ptr %t7, align 8
  %t9 = call i32 @"lambda.11"(ptr %m0)
  %t10 = load ptr, ptr %v188, align 8
  store ptr %t10, ptr %m1, align 8
  %t11 = getelementptr inbounds i8, ptr %m1, i64 8
  %t12 = load ptr, ptr %v49, align 8
  store ptr %t12, ptr %t11, align 8
  %t13 = call i32 @"lambda.12"(ptr %m1)
  %t14 = call i32 @"??$sum@HH@n2@@YAHHH@Z"(i32 %t13, i32 %t9)
  store i32 %t14, ptr %v50, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA")
  br label %L3
L3:
  %t15 = load i32, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$f@HH@n2@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v45 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v49, align 4
  store ptr %v188, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v49, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v189, ptr %t3, align 8
  %t4 = call i32 @"lambda.10"(ptr %m0)
  ret i32 %t4
}

$"??$f@HH@n2@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v62, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v62, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v188 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v62, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  store i32 0, ptr %v64, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v189, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v62, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"lambda.15"(ptr %m0)
  %t4 = load ptr, ptr %v188, align 8
  store ptr %t4, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = load ptr, ptr %v62, align 8
  store ptr %t6, ptr %t5, align 8
  %t7 = call i32 @"lambda.16"(ptr %m1)
  %t8 = call i32 @"??$sum@HH@n3@@YAHHH@Z"(i32 %t7, i32 %t3)
  %t9 = load i32, ptr %v64, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v64, align 4
  br label %L2
L2:
  %t11 = load i32, ptr %v64, align 4
  %t12 = icmp slt i32 %t11, 3
  br i1 %t12, label %L1, label %L3
L3:
  %t13 = load i32, ptr %v64, align 4
  ret i32 %t13
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v188 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v62, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v63 = getelementptr inbounds i8, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA", i64 0
  %t6 = load ptr, ptr %v188, align 8
  store ptr %t6, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  %t8 = load ptr, ptr %v62, align 8
  store ptr %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 16
  %t10 = load ptr, ptr %v189, align 8
  store ptr %t10, ptr %t9, align 8
  %t11 = call i32 @"lambda.14"(ptr %m0)
  store i32 %t11, ptr %v63, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA")
  br label %L3
L3:
  %t12 = load i32, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$f@HH@n3@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v58 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v62, align 4
  store ptr %v188, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v62, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v189, ptr %t3, align 8
  %t4 = call i32 @"lambda.13"(ptr %m0)
  ret i32 %t4
}

$"??$f@HH@n3@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %v72 = alloca ptr, align 8
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v72, align 8
  store i32 0, ptr %v74, align 4
  store i32 2, ptr %v75, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v75, align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr %v75, align 4
  %t2 = icmp slt i32 %t0, 0
  br i1 %t2, label %L4, label %L5
L4:
  br label %L3
L5:
  %t3 = load ptr, ptr %v72, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v74, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v74, align 4
  br label %L2
L2:
  %t7 = load i32, ptr %v74, align 4
  %t8 = icmp slt i32 %t7, 3
  br i1 %t8, label %L1, label %L3
L3:
  %t9 = load i32, ptr %v74, align 4
  ret i32 %t9
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v72 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v72, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v73 = getelementptr inbounds i8, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA", i64 0
  %t6 = load ptr, ptr %v72, align 8
  store ptr %t6, ptr %m0, align 8
  %t7 = call i32 @"lambda.18"(ptr %m0)
  store i32 %t7, ptr %v73, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA")
  br label %L3
L3:
  %t8 = load i32, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$f@HH@n4@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v68 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v72, align 4
  store ptr %v72, ptr %m0, align 8
  %t2 = call i32 @"lambda.17"(ptr %m0)
  ret i32 %t2
}

$"??$f@HH@n4@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.21"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v107, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v107, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v107, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v107, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.20"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v188 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %v109 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v107, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  store i32 0, ptr %v109, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v109, align 4
  %t1 = icmp sgt i32 %t0, 90
  br i1 %t1, label %L4, label %L5
L4:
  br label %L3
L5:
  %t2 = load ptr, ptr %v189, align 8
  store ptr %t2, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load ptr, ptr %v107, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = call i32 @"lambda.21"(ptr %m0)
  %t6 = load ptr, ptr %v188, align 8
  store ptr %t6, ptr %m1, align 8
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  %t8 = load ptr, ptr %v107, align 8
  store ptr %t8, ptr %t7, align 8
  %t9 = call i32 @"lambda.22"(ptr %m1)
  %t10 = call i32 @"??$sum@HH@n8@@YAHHH@Z"(i32 %t9, i32 %t5)
  %t11 = load i32, ptr %v109, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v109, align 4
  br label %L2
L2:
  %t13 = load i32, ptr %v109, align 4
  %t14 = icmp slt i32 %t13, 3
  br i1 %t14, label %L1, label %L3
L3:
  %t15 = load i32, ptr %v109, align 4
  ret i32 %t15
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v188 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v107, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v108 = getelementptr inbounds i8, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA", i64 0
  %t6 = load ptr, ptr %v188, align 8
  store ptr %t6, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  %t8 = load ptr, ptr %v107, align 8
  store ptr %t8, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 16
  %t10 = load ptr, ptr %v189, align 8
  store ptr %t10, ptr %t9, align 8
  %t11 = call i32 @"lambda.20"(ptr %m0)
  store i32 %t11, ptr %v108, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA")
  br label %L3
L3:
  %t12 = load i32, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr @"?x25@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA", align 4
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$f@HH@n8@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v103 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v107 = alloca i32, align 4
  store i32 %a0, ptr %v103, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load i32, ptr %v103, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v107, align 4
  store ptr %v188, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v107, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v189, ptr %t3, align 8
  %t4 = call i32 @"lambda.19"(ptr %m0)
  ret i32 %t4
}

$"??$f@HH@n8@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.24"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v121, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v121, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v121, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v121, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v188 = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %v123 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v121, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v189, align 8
  store i32 0, ptr %v123, align 4
  %t0 = load ptr, ptr %v189, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v121, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"lambda.24"(ptr %m0)
  %t4 = load ptr, ptr %v188, align 8
  store ptr %t4, ptr %m1, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = load ptr, ptr %v121, align 8
  store ptr %t6, ptr %t5, align 8
  %t7 = call i32 @"lambda.25"(ptr %m1)
  %t8 = call i32 @"??$sum@HH@n9@@YAHHH@Z"(i32 %t7, i32 %t3)
  %t9 = load i32, ptr %v123, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v123, align 4
  %t11 = load i32, ptr %v123, align 4
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$f@HH@n9@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v117 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v117, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load i32, ptr %v117, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v121, align 4
  store ptr %v188, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v121, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v189, ptr %t3, align 8
  %t4 = call i32 @"lambda.23"(ptr %m0)
  store i32 %t4, ptr %v122, align 4
  %t5 = load i32, ptr %v122, align 4
  ret i32 %t5
}

$"??$f@HH@n9@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.27"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.28"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.26"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v188 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v189, align 8
  %t0 = load ptr, ptr %v189, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.27"(ptr %m0)
  %t2 = load ptr, ptr %v188, align 8
  store ptr %t2, ptr %m1, align 8
  %t3 = call i32 @"lambda.28"(ptr %m1)
  %t4 = call i32 @"??$sum@HH@n10@@YAHHH@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$f@HH@n10@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v131 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v131, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$f@HH@n10@@YAHHHH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$f@HH@n10@@YAHHHH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$f@HH@n10@@YAHHHH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v135 = getelementptr inbounds i8, ptr @"?x25@?1???$f@HH@n10@@YAHHHH@Z@4HA", i64 0
  store ptr %v188, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v189, ptr %t6, align 8
  %t7 = call i32 @"lambda.26"(ptr %m0)
  store i32 %t7, ptr %v135, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$f@HH@n10@@YAHHHH@Z@4HA")
  br label %L3
L3:
  %t8 = load i32, ptr @"?x25@?1???$f@HH@n10@@YAHHHH@Z@4HA", align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr @"?x25@?1???$f@HH@n10@@YAHHHH@Z@4HA", align 4
  ret i32 %t8
}

$"??$f@HH@n10@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.29"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v189, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v188, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"??$sum@HH@n11@@YAHHH@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$f@HH@n11@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v143 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v143, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$f@HH@n11@@YAHHHH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$f@HH@n11@@YAHHHH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$f@HH@n11@@YAHHHH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v147 = getelementptr inbounds i8, ptr @"?x25@?1???$f@HH@n11@@YAHHHH@Z@4HA", i64 0
  store ptr %v188, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v189, ptr %t6, align 8
  %t7 = call i32 @"lambda.29"(ptr %m0)
  store i32 %t7, ptr %v147, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$f@HH@n11@@YAHHHH@Z@4HA")
  br label %L3
L3:
  %t8 = load i32, ptr @"?x25@?1???$f@HH@n11@@YAHHHH@Z@4HA", align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr @"?x25@?1???$f@HH@n11@@YAHHHH@Z@4HA", align 4
  ret i32 %t8
}

$"??$f@HH@n11@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.31"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.30"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v188 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v189, align 8
  %t0 = load ptr, ptr %v188, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.31"(ptr %m0)
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v189, align 8
  store ptr %t3, ptr %m1, align 8
  %t4 = call i32 @"lambda.32"(ptr %m1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$f@HH@n12@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v155 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v155, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$f@HH@n12@@YAHHHH@Z@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$f@HH@n12@@YAHHHH@Z@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$f@HH@n12@@YAHHHH@Z@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v159 = getelementptr inbounds i8, ptr @"?x25@?1???$f@HH@n12@@YAHHHH@Z@4HA", i64 0
  store ptr %v188, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v189, ptr %t6, align 8
  %t7 = call i32 @"lambda.30"(ptr %m0)
  store i32 %t7, ptr %v159, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$f@HH@n12@@YAHHHH@Z@4HA")
  br label %L3
L3:
  %t8 = load i32, ptr @"?x25@?1???$f@HH@n12@@YAHHHH@Z@4HA", align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr @"?x25@?1???$f@HH@n12@@YAHHHH@Z@4HA", align 4
  ret i32 %t8
}

$"??$f@HH@n12@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.34"(ptr %closure) {
L0:
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v189, align 8
  %t0 = load ptr, ptr %v189, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.35"(ptr %closure) {
L0:
  %v188 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %t0 = load ptr, ptr %v188, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.33"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v188 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v189, align 8
  %t0 = load ptr, ptr %v189, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.34"(ptr %m0)
  %t2 = load ptr, ptr %v188, align 8
  store ptr %t2, ptr %m1, align 8
  %t3 = call i32 @"lambda.35"(ptr %m1)
  %t4 = call i32 @"??$sum@HH@n13@@YAHHH@Z"(i32 %t3, i32 %t1)
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$g@HH@n13@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v167 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v167, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  store ptr %v188, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v189, ptr %t0, align 8
  %t1 = call i32 @"lambda.33"(ptr %m0)
  ret i32 %t1
}

$"??$g@HH@n13@@YAHHHH@Z" = comdat any

define internal i32 @"lambda.37"(ptr %closure) {
L0:
  ret i32 3
}

define internal i32 @"lambda.38"(ptr %closure) {
L0:
  ret i32 3
}

define internal i32 @"lambda.36"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v188 = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v188, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v189, align 8
  %t0 = call i32 @"lambda.37"(ptr %m0)
  %t1 = load ptr, ptr %v189, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"lambda.38"(ptr %m1)
  %t5 = load ptr, ptr %v188, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$sum@HH@n14@@YAHHH@Z"(i32 %t7, i32 %t3)
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$g@HH@n14@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v179 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v179, align 4
  store i32 %a1, ptr %v188, align 4
  store i32 %a2, ptr %v189, align 4
  store ptr %v188, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v189, ptr %t0, align 8
  %t1 = call i32 @"lambda.36"(ptr %m0)
  ret i32 %t1
}

$"??$g@HH@n14@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n0@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n0@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n1@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n1@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n2@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n2@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n3@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n3@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n8@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n8@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n9@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n9@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n10@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n10@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n11@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n11@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n13@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n13@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@n14@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  store i32 %a0, ptr %v188, align 4
  store i32 %a1, ptr %v189, align 4
  %t0 = load i32, ptr %v188, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v189, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$sum@HH@n14@@YAHHH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.81.0" = internal global i32 0, align 4

@"static.81.0.guard" = internal global i32 0, align 4

@"static.88.1" = internal global i32 0, align 4

@"static.88.1.guard" = internal global i32 0, align 4

@"static.94.2" = internal global i32 0, align 4

@"static.94.2.guard" = internal global i32 0, align 4

$"?x25@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?x25@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n0@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?x25@?1???$f@HH@n1@@YAHHHH@Z@4HA" = comdat any

@"?x25@?1???$f@HH@n1@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???$f@HH@n1@@YAHHHH@Z@4HA" = comdat any

@"?$TSS0@?1???$f@HH@n1@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?x25@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?x25@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n2@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?x25@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?x25@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n3@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?x25@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?x25@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n4@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?x25@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?x25@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?1???$f@HH@n8@@YAHHHH@Z@QEBA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?x25@?1???$f@HH@n10@@YAHHHH@Z@4HA" = comdat any

@"?x25@?1???$f@HH@n10@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???$f@HH@n10@@YAHHHH@Z@4HA" = comdat any

@"?$TSS0@?1???$f@HH@n10@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?x25@?1???$f@HH@n11@@YAHHHH@Z@4HA" = comdat any

@"?x25@?1???$f@HH@n11@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???$f@HH@n11@@YAHHHH@Z@4HA" = comdat any

@"?$TSS0@?1???$f@HH@n11@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?x25@?1???$f@HH@n12@@YAHHHH@Z@4HA" = comdat any

@"?x25@?1???$f@HH@n12@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???$f@HH@n12@@YAHHHH@Z@4HA" = comdat any

@"?$TSS0@?1???$f@HH@n12@@YAHHHH@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

