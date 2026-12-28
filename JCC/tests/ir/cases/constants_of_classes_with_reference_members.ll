target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?k1@@3HB" = dso_local constant i32 1515, align 4

@"?k2@@3HB" = dso_local constant i32 80, align 4

@"?k3@@3HB" = dso_local constant i32 8, align 4

@"?k4@@3HB" = dso_local constant i32 782, align 4

@"?k5@@3HB" = dso_local constant i32 62, align 4

@"?k6@@3HB" = dso_local constant i32 5, align 4

@"?k7@@3HB" = dso_local constant i32 11410, align 4

@"?k8@@3HB" = dso_local constant i32 67, align 4

@"?k9@@3HB" = dso_local constant i32 67, align 4

@"?k10@@3HB" = dso_local constant i32 9, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?k1@@3HB", align 4
  %t1 = icmp ne i32 %t0, 1515
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"?by_member@@YAHXZ"()
  %t3 = load i32, ptr @"?k1@@3HB", align 4
  %t4 = icmp ne i32 %t2, %t3
  br label %L2
L2:
  %t5 = phi i1 [ true, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t6 = load i32, ptr @"?k2@@3HB", align 4
  %t7 = icmp ne i32 %t6, 80
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = call i32 @"?by_base@@YAHXZ"()
  %t9 = load i32, ptr @"?k2@@3HB", align 4
  %t10 = icmp ne i32 %t8, %t9
  br label %L6
L6:
  %t11 = phi i1 [ true, %L4 ], [ %t10, %L5 ]
  br i1 %t11, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t12 = load i32, ptr @"?k3@@3HB", align 4
  %t13 = icmp ne i32 %t12, 8
  br i1 %t13, label %L10, label %L9
L9:
  %t14 = call i32 @"?copied@@YAHXZ"()
  %t15 = load i32, ptr @"?k3@@3HB", align 4
  %t16 = icmp ne i32 %t14, %t15
  br label %L10
L10:
  %t17 = phi i1 [ true, %L8 ], [ %t16, %L9 ]
  br i1 %t17, label %L11, label %L12
L11:
  ret i32 3
L12:
  %t18 = load i32, ptr @"?k4@@3HB", align 4
  %t19 = icmp ne i32 %t18, 782
  br i1 %t19, label %L14, label %L13
L13:
  %t20 = call i32 @"?views@@YAHXZ"()
  %t21 = load i32, ptr @"?k4@@3HB", align 4
  %t22 = icmp ne i32 %t20, %t21
  br label %L14
L14:
  %t23 = phi i1 [ true, %L12 ], [ %t22, %L13 ]
  br i1 %t23, label %L15, label %L16
L15:
  ret i32 4
L16:
  %t24 = load i32, ptr @"?k5@@3HB", align 4
  %t25 = icmp ne i32 %t24, 62
  br i1 %t25, label %L18, label %L17
L17:
  %t26 = call i32 @"?nested@@YAHXZ"()
  %t27 = load i32, ptr @"?k5@@3HB", align 4
  %t28 = icmp ne i32 %t26, %t27
  br label %L18
L18:
  %t29 = phi i1 [ true, %L16 ], [ %t28, %L17 ]
  br i1 %t29, label %L19, label %L20
L19:
  ret i32 5
L20:
  %t30 = load i32, ptr @"?k6@@3HB", align 4
  %t31 = icmp ne i32 %t30, 5
  br i1 %t31, label %L22, label %L21
L21:
  %t32 = call i32 @"?own@@YAHXZ"()
  %t33 = load i32, ptr @"?k6@@3HB", align 4
  %t34 = icmp ne i32 %t32, %t33
  br label %L22
L22:
  %t35 = phi i1 [ true, %L20 ], [ %t34, %L21 ]
  br i1 %t35, label %L23, label %L24
L23:
  ret i32 6
L24:
  %t36 = load i32, ptr @"?k7@@3HB", align 4
  %t37 = icmp ne i32 %t36, 11410
  br i1 %t37, label %L26, label %L25
L25:
  %t38 = call i32 @"?writes@@YAHXZ"()
  %t39 = load i32, ptr @"?k7@@3HB", align 4
  %t40 = icmp ne i32 %t38, %t39
  br label %L26
L26:
  %t41 = phi i1 [ true, %L24 ], [ %t40, %L25 ]
  br i1 %t41, label %L27, label %L28
L27:
  %t42 = call i32 @"?writes@@YAHXZ"()
  ret i32 %t42
L28:
  %t43 = load i32, ptr @"?k8@@3HB", align 4
  %t44 = icmp ne i32 %t43, 67
  br i1 %t44, label %L30, label %L29
L29:
  %t45 = call i32 @"?elements@@YAHXZ"()
  %t46 = load i32, ptr @"?k8@@3HB", align 4
  %t47 = icmp ne i32 %t45, %t46
  br label %L30
L30:
  %t48 = phi i1 [ true, %L28 ], [ %t47, %L29 ]
  br i1 %t48, label %L31, label %L32
L31:
  ret i32 8
L32:
  %t49 = load i32, ptr @"?k9@@3HB", align 4
  %t50 = icmp ne i32 %t49, 67
  br i1 %t50, label %L34, label %L33
L33:
  %t51 = call i32 @"?bound@@YAHXZ"()
  %t52 = load i32, ptr @"?k9@@3HB", align 4
  %t53 = icmp ne i32 %t51, %t52
  br label %L34
L34:
  %t54 = phi i1 [ true, %L32 ], [ %t53, %L33 ]
  br i1 %t54, label %L35, label %L36
L35:
  ret i32 9
L36:
  %t55 = load i32, ptr @"?k10@@3HB", align 4
  %t56 = icmp ne i32 %t55, 9
  br i1 %t56, label %L38, label %L37
L37:
  %t57 = call i32 @"?moved@@YAHXZ"()
  %t58 = load i32, ptr @"?k10@@3HB", align 4
  %t59 = icmp ne i32 %t57, %t58
  br label %L38
L38:
  %t60 = phi i1 [ true, %L36 ], [ %t59, %L37 ]
  br i1 %t60, label %L39, label %L40
L39:
  ret i32 10
L40:
  ret i32 0
}

define linkonce_odr dso_local i32 @"?by_member@@YAHXZ"() comdat {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca [8 x i8], align 8
  store i32 1, ptr %v56, align 4
  %t0 = call ptr @"??0Adder@@QEAA@AEAH@Z"(ptr %v57, ptr %v56)
  call void @"?add@Adder@@QEAAXH@Z"(ptr %v57, i32 4)
  %t1 = load i32, ptr %v56, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %v56, align 4
  %t3 = load ptr, ptr %v57, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = load i32, ptr %v56, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"?by_member@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?by_base@@YAHXZ"() comdat {
L0:
  %v59 = alloca i32, align 4
  %v60 = alloca [16 x i8], align 8
  store i32 1, ptr %v59, align 4
  %t0 = call ptr @"??0Twice@@QEAA@AEAHH@Z"(ptr %v60, ptr %v59, i32 3)
  call void @"?run@Twice@@QEAAXXZ"(ptr %v60)
  %t1 = call ptr @"?where@Adder@@QEBAAEAHXZ"(ptr %v60)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  call void @"??1Twice@@QEAA@XZ"(ptr %v60)
  %t4 = load i32, ptr %v59, align 4
  ret i32 %t4
}

$"?by_base@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?copied@@YAHXZ"() comdat {
L0:
  %v62 = alloca i32, align 4
  %v63 = alloca [8 x i8], align 8
  %v64 = alloca [8 x i8], align 8
  store i32 1, ptr %v62, align 4
  %t0 = call ptr @"??0Adder@@QEAA@AEAH@Z"(ptr %v63, ptr %v62)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v64, ptr align 8 %v63, i64 8, i1 false)
  call void @"?add@Adder@@QEAAXH@Z"(ptr %v64, i32 2)
  %t1 = load ptr, ptr %v63, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 5
  %t4 = call ptr @"?where@Adder@@QEBAAEAHXZ"(ptr %v63)
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v62, align 4
  ret i32 %t5
}

$"?copied@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?views@@YAHXZ"() comdat {
L0:
  %v66 = alloca [8 x i8], align 4
  %v67 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  store i32 1, ptr %v66, align 4
  %t0 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 16, i1 false)
  store ptr %v66, ptr %v67, align 8
  %t1 = getelementptr inbounds i8, ptr %v67, i64 8
  %t2 = getelementptr inbounds i8, ptr %v66, i64 4
  store ptr %t2, ptr %t1, align 8
  store i32 7, ptr %v66, align 4
  %t3 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 8, ptr %t3, align 4
  %t4 = load ptr, ptr %v67, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = getelementptr inbounds i8, ptr %v67, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %v67, align 8
  %t13 = icmp eq ptr %t12, %v66
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t11, %t14
  %t16 = getelementptr inbounds i8, ptr %v67, i64 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = getelementptr inbounds i8, ptr %v66, i64 4
  %t19 = icmp eq ptr %t17, %t18
  %t20 = zext i1 %t19 to i32
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

$"?views@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?nested@@YAHXZ"() comdat {
L0:
  %v69 = alloca [8 x i8], align 4
  %v70 = alloca i32, align 4
  %v71 = alloca [16 x i8], align 8
  %v72 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 8, i1 false)
  store i32 1, ptr %v69, align 4
  %t0 = getelementptr inbounds i8, ptr %v69, i64 4
  store i32 2, ptr %t0, align 4
  store i32 3, ptr %v70, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v71, i8 0, i64 16, i1 false)
  store ptr %v69, ptr %v71, align 8
  %t1 = getelementptr inbounds i8, ptr %v71, i64 8
  store ptr %v70, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v72, i8 0, i64 16, i1 false)
  store ptr %v71, ptr %v72, align 8
  %t2 = getelementptr inbounds i8, ptr %v72, i64 8
  store ptr %v70, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v72, i64 8
  %t4 = load ptr, ptr %t3, align 8
  store i32 6, ptr %t4, align 4
  %t5 = load ptr, ptr %v72, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %v72, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

$"?nested@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@@YAHXZ"() comdat {
L0:
  %v74 = alloca [16 x i8], align 8
  store i32 2, ptr %v74, align 4
  %t0 = getelementptr inbounds i8, ptr %v74, i64 8
  store ptr %v74, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v74, i64 8
  %t2 = load ptr, ptr %t1, align 8
  store i32 5, ptr %t2, align 4
  %t3 = load i32, ptr %v74, align 4
  ret i32 %t3
}

$"?own@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?writes@@YAHXZ"() comdat {
L0:
  %v76 = alloca i32, align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  store i32 3, ptr %v76, align 4
  %t0 = call ptr @"??0Writes@@QEAA@AEAH@Z"(ptr %v77, ptr %v76)
  %t1 = call ptr @"??0Writes@@QEAA@AEAHH@Z"(ptr %v78, ptr %v76, i32 6)
  %t2 = call ptr @"??0Writes@@QEAA@AEAH@Z"(ptr %v79, ptr %v76)
  %t3 = load i32, ptr %v76, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i32, ptr %v77, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v78, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v79, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"?writes@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?elements@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v81 = alloca [2 x i32], align 4
  %v82 = alloca [2 x [8 x i8]], align 8
  %v83 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  store i32 1, ptr %v81, align 4
  %t0 = getelementptr inbounds i8, ptr %v81, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v82, i8 0, i64 16, i1 false)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v81, i64 %t2
  %t4 = call ptr @"??0Adder@@QEAA@AEAH@Z"(ptr %v82, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %v82, i64 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v81, i64 %t7
  %t9 = call ptr @"??0Adder@@QEAA@AEAH@Z"(ptr %t5, ptr %t8)
  store ptr %v82, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %v82, i64 16
  store ptr %t10, ptr %m1, align 8
  br label %L1
L1:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = load ptr, ptr %m1, align 8
  %t13 = icmp ne ptr %t11, %t12
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %m0, align 8
  store ptr %t14, ptr %v83, align 8
  %t15 = load ptr, ptr %v83, align 8
  call void @"?add@Adder@@QEAAXH@Z"(ptr %t15, i32 5)
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v81, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v81, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t22, %t26
  ret i32 %t27
}

$"?elements@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bound@@YAHXZ"() comdat {
L0:
  %v85 = alloca i32, align 4
  %v86 = alloca [8 x i8], align 4
  %v91 = alloca [16 x i8], align 8
  %v92 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  store i32 3, ptr %v85, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v86, i8 0, i64 8, i1 false)
  store i32 4, ptr %v86, align 4
  %t0 = getelementptr inbounds i8, ptr %v86, i64 4
  store i32 5, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v91, i8 0, i64 16, i1 false)
  store ptr %v85, ptr %v91, align 8
  %t1 = getelementptr inbounds i8, ptr %v91, i64 8
  store ptr %v86, ptr %t1, align 8
  store ptr %v91, ptr %v92, align 8
  %t2 = load ptr, ptr %v92, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %v93, align 8
  %t4 = load ptr, ptr %v92, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  store ptr %t6, ptr %v94, align 8
  %t7 = load ptr, ptr %v93, align 8
  store i32 6, ptr %t7, align 4
  %t8 = load ptr, ptr %v94, align 8
  store i32 7, ptr %t8, align 4
  %t9 = load i32, ptr %v85, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v86, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

$"?bound@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?moved@@YAHXZ"() comdat {
L0:
  %v96 = alloca i32, align 4
  %v97 = alloca [8 x i8], align 8
  store i32 3, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v97, i8 0, i64 8, i1 false)
  store ptr %v96, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  store i32 9, ptr %t0, align 4
  %t1 = load i32, ptr %v96, align 4
  ret i32 %t1
}

$"?moved@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Adder@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v14, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Adder@@QEAA@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"?add@Adder@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t0
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?add@Adder@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Twice@@QEAA@AEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v22, align 8
  %t2 = call ptr @"??0Adder@@QEAA@AEAH@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %v23, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Twice@@QEAA@AEAHH@Z" = comdat any

define linkonce_odr dso_local void @"?run@Twice@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  call void @"?add@Adder@@QEAAXH@Z"(ptr %t0, i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  call void @"?add@Adder@@QEAAXH@Z"(ptr %t4, i32 %t7)
  ret void
}

$"?run@Twice@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?where@Adder@@QEBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?where@Adder@@QEBAAEAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Twice@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Twice@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Writes@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Writes@@QEAA@AEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Writes@@QEAA@AEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  store i32 %a1, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %v48, align 8
  store ptr %t2, ptr %v51, align 8
  %t3 = load i32, ptr %v49, align 4
  %t4 = load ptr, ptr %v51, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v48, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  store i32 %t8, ptr %t9, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Writes@@QEAA@AEAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

