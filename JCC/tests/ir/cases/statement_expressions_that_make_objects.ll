target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n4@@3IA" = internal global i32 0, align 4

@"?said@n5@@3IA" = internal global i32 0, align 4

@"?said@n6@@3IA" = internal global i32 0, align 4

@"?said@n7@@3IA" = internal global i32 0, align 4

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v36 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v41, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0L@n0@@QEAA@H@Z"(ptr %v42, i32 %t1)
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??1L@n0@@QEAA@XZ"(ptr %v42)
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v36, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v38, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 4
  %t3 = load ptr, ptr %v36, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v37, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v41, align 4
  %t8 = load ptr, ptr %v36, align 8
  store ptr %t8, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v41, ptr %t9, align 8
  %t10 = call i32 @"lambda.1"(ptr %m0)
  store i32 %t10, ptr %t2, align 4
  store ptr %v38, ptr %v39, align 8
  %t11 = getelementptr inbounds i8, ptr %v38, i64 4
  store ptr %t11, ptr %v40, align 8
  %t12 = load ptr, ptr %v40, align 8
  %t13 = load i32, ptr %t12, align 4
  ret i32 %t13
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 5, ptr %v36, align 4
  store i32 3, ptr %v37, align 4
  store ptr %v36, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v37, ptr %t0, align 8
  %t1 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  %v65 = alloca [8 x i8], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store i32 5, ptr %v64, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v64, align 4
  store i32 %t0, ptr %v65, align 4
  %t1 = getelementptr inbounds i8, ptr %v65, i64 4
  %t2 = load i32, ptr %v64, align 4
  store i32 %t2, ptr %v68, align 4
  %t3 = load i32, ptr %v68, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  store ptr %v65, ptr %v66, align 8
  %t5 = getelementptr inbounds i8, ptr %v65, i64 4
  store ptr %t5, ptr %v67, align 8
  %t6 = load ptr, ptr %v67, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %v84 = alloca i32, align 4
  %v85 = alloca [8 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca [8 x i8], align 4
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  %v90 = alloca i32, align 4
  store i32 5, ptr %v84, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v85, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v84, align 4
  store i32 %t0, ptr %v85, align 4
  %t1 = getelementptr inbounds i8, ptr %v85, i64 4
  %t2 = load i32, ptr %v84, align 4
  store i32 %t2, ptr %v86, align 4
  %t3 = load i32, ptr %v86, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v87, i8 0, i64 8, i1 false)
  %t5 = load i32, ptr %v84, align 4
  store i32 %t5, ptr %v87, align 4
  %t6 = getelementptr inbounds i8, ptr %v87, i64 4
  %t7 = load i32, ptr %v84, align 4
  store i32 %t7, ptr %v90, align 4
  %t8 = load i32, ptr %v90, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t6, align 4
  store ptr %v87, ptr %v88, align 8
  %t10 = getelementptr inbounds i8, ptr %v87, i64 4
  store ptr %t10, ptr %v89, align 8
  %t11 = getelementptr inbounds i8, ptr %v85, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %v89, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v100 = alloca i32, align 4
  %v101 = alloca [4 x i8], align 4
  %v102 = alloca i32, align 4
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca i32, align 4
  store i32 5, ptr %v100, align 4
  %t0 = load i32, ptr %v100, align 4
  store i32 %t0, ptr %v102, align 4
  %t1 = load i32, ptr %v102, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0?$Box@H@n3@@QEAA@H@Z"(ptr %v101, i32 %t2)
  %t4 = load i32, ptr %v100, align 4
  store i32 %t4, ptr %v104, align 4
  %t5 = load i32, ptr %v104, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = call ptr @"??0?$Box@H@n3@@QEAA@H@Z"(ptr %v103, i32 %t6)
  %t8 = load i32, ptr %v101, align 4
  %t9 = load i32, ptr %v103, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define dso_local i32 @"?f@n4@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %v123 = alloca i32, align 4
  %v125 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v123, align 4
  %t0 = load i32, ptr %v123, align 4
  %t1 = icmp sgt i32 %t0, 4
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0L@n4@@QEAA@H@Z"(ptr %v125, i32 4)
  %t3 = call ptr @"??0L@n4@@QEAA@H@Z"(ptr %m0, i32 7)
  store i8 1, ptr %m1, align 1
  call void @"??1L@n4@@QEAA@XZ"(ptr %v125)
  store i8 1, ptr %m2, align 1
  %t4 = call i32 @"?get@L@n4@@QEBAHXZ"(ptr %m0)
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 3, %L2 ]
  %t6 = load i8, ptr %m2, align 1
  %t7 = icmp ne i8 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  call void @"??1L@n4@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m2, align 1
  br label %L5
L5:
  ret i32 %t5
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n4@@YAHH@Z"(i32 5)
  %t1 = call i32 @"?f@n4@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?f@n5@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %v145 = alloca i32, align 4
  %v147 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v145, align 4
  %t0 = load i32, ptr %v145, align 4
  %t1 = icmp sgt i32 %t0, 4
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0L@n5@@QEAA@H@Z"(ptr %v147, i32 4)
  %t3 = call ptr @"??0L@n5@@QEAA@H@Z"(ptr %m0, i32 7)
  store i8 1, ptr %m1, align 1
  call void @"??1L@n5@@QEAA@XZ"(ptr %v147)
  store i8 1, ptr %m2, align 1
  %t4 = call i32 @"?get@L@n5@@QEBAHXZ"(ptr %m0)
  %t5 = icmp ne i32 %t4, 0
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t7 = phi i32 [ 1, %L3 ], [ 3, %L4 ]
  %t8 = load i8, ptr %m2, align 1
  %t9 = icmp ne i8 %t8, 0
  br i1 %t9, label %L6, label %L7
L6:
  call void @"??1L@n5@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m2, align 1
  br label %L7
L7:
  ret i32 %t7
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n5@@YAHH@Z"(i32 5)
  %t1 = call i32 @"?f@n5@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?g@n6@@YAHAEBUL@1@@Z"(ptr %a0) {
L0:
  %v167 = alloca ptr, align 8
  store ptr %a0, ptr %v167, align 8
  %t0 = load ptr, ptr %v167, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@n6@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %v169 = alloca i32, align 4
  %v171 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v169, align 4
  %t0 = load i32, ptr %v169, align 4
  %t1 = icmp sgt i32 %t0, 4
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0L@n6@@QEAA@H@Z"(ptr %v171, i32 4)
  %t3 = call ptr @"??0L@n6@@QEAA@H@Z"(ptr %m0, i32 7)
  store i8 1, ptr %m1, align 1
  call void @"??1L@n6@@QEAA@XZ"(ptr %v171)
  store i8 1, ptr %m2, align 1
  %t4 = call i32 @"?g@n6@@YAHAEBUL@1@@Z"(ptr %m0)
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 3, %L2 ]
  %t6 = load i8, ptr %m2, align 1
  %t7 = icmp ne i8 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  call void @"??1L@n6@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m2, align 1
  br label %L5
L5:
  ret i32 %t5
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n6@@YAHH@Z"(i32 5)
  %t1 = call i32 @"?f@n6@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?f@n7@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %v191 = alloca i32, align 4
  %v193 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v191, align 4
  %t0 = load i32, ptr %v191, align 4
  %t1 = icmp sgt i32 %t0, 4
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0L@n7@@QEAA@H@Z"(ptr %v193, i32 4)
  %t3 = load i32, ptr %v191, align 4
  %t4 = icmp sgt i32 %t3, 6
  br i1 %t4, label %L4, label %L5
L4:
  %t5 = call ptr @"??0L@n7@@QEAA@H@Z"(ptr %m0, i32 7)
  br label %L6
L5:
  %t6 = call ptr @"??0L@n7@@QEAA@H@Z"(ptr %m0, i32 8)
  br label %L6
L6:
  store i8 1, ptr %m1, align 1
  call void @"??1L@n7@@QEAA@XZ"(ptr %v193)
  store i8 1, ptr %m2, align 1
  %t7 = call i32 @"?get@L@n7@@QEBAHXZ"(ptr %m0)
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ %t7, %L6 ], [ 3, %L2 ]
  %t9 = load i8, ptr %m2, align 1
  %t10 = icmp ne i8 %t9, 0
  br i1 %t10, label %L7, label %L8
L7:
  call void @"??1L@n7@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m2, align 1
  br label %L8
L8:
  ret i32 %t8
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n7@@YAHH@Z"(i32 5)
  %t1 = call i32 @"?f@n7@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?f@n7@@YAHH@Z"(i32 9)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v196 = alloca i32, align 4
  store i32 7, ptr %v196, align 4
  %t0 = load i32, ptr %v196, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v196, align 4
  %t4 = load i32, ptr %v196, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v196, align 4
  %t8 = load i32, ptr %v196, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v196, align 4
  %t12 = load i32, ptr %v196, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v196, align 4
  %t16 = load i32, ptr %v196, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v196, align 4
  %t20 = load i32, ptr %v196, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n4@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v196, align 4
  %t24 = load i32, ptr %v196, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n5@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v196, align 4
  %t28 = load i32, ptr %v196, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?said@n5@@3IA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v196, align 4
  %t32 = load i32, ptr %v196, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n6@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v196, align 4
  %t36 = load i32, ptr %v196, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?said@n6@@3IA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v196, align 4
  %t40 = load i32, ptr %v196, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n7@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v196, align 4
  %t44 = load i32, ptr %v196, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?said@n7@@3IA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v196, align 4
  %t48 = load i32, ptr %v196, align 4
  ret i32 %t48
}

define linkonce_odr dso_local ptr @"??0L@n0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0L@n0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@H@n3@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v97 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v97, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v97, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@n3@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@n4@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v117 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v117, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v117, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"??$printf@H@n4@@YAHPEBDH@Z"(ptr @.str.0, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0L@n4@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@n4@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$printf@H@n4@@YAHPEBDH@Z"(ptr @.str.1, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@n4@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@n4@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@L@n4@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@n5@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v139 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v139, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v139, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr @.str.0, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0L@n5@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@n5@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr @.str.1, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@n5@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@n5@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@L@n5@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@n6@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v161 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v161, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v161, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.0, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0L@n6@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@n6@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.1, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@n6@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@n7@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v185 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v185, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v185, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 @"??$printf@H@n7@@YAHPEBDH@Z"(ptr @.str.0, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0L@n7@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@n7@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$printf@H@n7@@YAHPEBDH@Z"(ptr @.str.1, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@n7@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@n7@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@L@n7@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n4@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v110 = alloca ptr, align 8
  %v198 = alloca i32, align 4
  store ptr %a0, ptr %v110, align 8
  store i32 %a1, ptr %v198, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v110, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v110, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v110, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v198, align 4
  call void @"?say@n4@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n4@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v132 = alloca ptr, align 8
  %v198 = alloca i32, align 4
  store ptr %a0, ptr %v132, align 8
  store i32 %a1, ptr %v198, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v132, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v132, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v132, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v198, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n5@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v154 = alloca ptr, align 8
  %v198 = alloca i32, align 4
  store ptr %a0, ptr %v154, align 8
  store i32 %a1, ptr %v198, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v154, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v154, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v154, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v198, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n6@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n7@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v178 = alloca ptr, align 8
  %v198 = alloca i32, align 4
  store ptr %a0, ptr %v178, align 8
  store i32 %a1, ptr %v198, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v178, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v178, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v178, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v198, align 4
  call void @"?say@n7@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n7@@YAHPEBDH@Z" = comdat any

define internal void @"?say@n4@@YAXH@Z"(i32 %a0) {
L0:
  %v107 = alloca i32, align 4
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr @"?said@n4@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v107, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n4@@3IA", align 4
  ret void
}

define internal void @"?say@n5@@YAXH@Z"(i32 %a0) {
L0:
  %v129 = alloca i32, align 4
  store i32 %a0, ptr %v129, align 4
  %t0 = load i32, ptr @"?said@n5@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v129, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n5@@3IA", align 4
  ret void
}

define internal void @"?say@n6@@YAXH@Z"(i32 %a0) {
L0:
  %v151 = alloca i32, align 4
  store i32 %a0, ptr %v151, align 4
  %t0 = load i32, ptr @"?said@n6@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v151, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n6@@3IA", align 4
  ret void
}

define internal void @"?say@n7@@YAXH@Z"(i32 %a0) {
L0:
  %v175 = alloca i32, align 4
  store i32 %a0, ptr %v175, align 4
  %t0 = load i32, ptr @"?said@n7@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v175, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n7@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [5 x i8] c"c%d \00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"d%d \00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

