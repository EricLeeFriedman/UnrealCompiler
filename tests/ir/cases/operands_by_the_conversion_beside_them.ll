target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?p@A@n0@@2PADA" = dso_local global [9 x i8] c"abcdefgh\00", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v113 = alloca i32, align 4
  store i32 7, ptr %v113, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v113, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v113, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v113, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v113, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v113, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v113, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v113, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v113, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v113, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v113, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v113, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v113, align 4
  %t18 = call i32 @"?t7@n0@@YAHXZ"()
  %t19 = load i32, ptr %v113, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v113, align 4
  %t21 = call i32 @"?t8@n0@@YAHXZ"()
  %t22 = load i32, ptr %v113, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v113, align 4
  %t24 = call i32 @"?t9@n0@@YAHXZ"()
  %t25 = load i32, ptr %v113, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v113, align 4
  %t27 = call i32 @"?t10@n0@@YAHXZ"()
  %t28 = load i32, ptr %v113, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v113, align 4
  %t30 = load i32, ptr %v113, align 4
  %t31 = and i32 %t30, 2147483647
  ret i32 %t31
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v19 = alloca i32, align 4
  store i32 4, ptr %v19, align 4
  store i32 -1, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = icmp eq i32 %t0, -1
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v19, align 4
  %t5 = icmp eq i32 %t4, -1
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v109 = alloca i32, align 4
  %v110 = alloca i32, align 4
  store i32 %a0, ptr %v109, align 4
  store i32 %a1, ptr %v110, align 4
  %t0 = load i32, ptr %v109, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v110, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca ptr, align 8
  store i32 4, ptr %v21, align 4
  store i32 -1, ptr %v21, align 4
  store ptr @"?f@S@n0@@QEAAHXZ", ptr %v22, align 8
  store ptr null, ptr %v22, align 8
  %t0 = load i32, ptr %v21, align 4
  %t1 = icmp ne i32 %t0, -1
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v22, align 8
  %t6 = icmp ne ptr %t5, null
  %t7 = xor i1 %t6, true
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BA@n0@@QEBAPEADXZ"(ptr %v33)
  %t1 = call ptr @"??BB@n0@@QEBAPEADXZ"(ptr %v34)
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  ret i32 %t6
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca ptr, align 8
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr @"?p@A@n0@@2PADA", i64 %t0
  store ptr %t1, ptr %v38, align 8
  %t2 = call ptr @"??BB@n0@@QEBAPEADXZ"(ptr %v37)
  %t3 = call ptr @"??BA@n0@@QEBAPEADXZ"(ptr %v36)
  %t4 = icmp eq ptr %t2, %t3
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = call ptr @"??BA@n0@@QEBAPEADXZ"(ptr %v36)
  %t8 = call ptr @"??BB@n0@@QEBAPEADXZ"(ptr %v37)
  %t9 = icmp ult ptr %t7, %t8
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t6, %t11
  %t13 = call ptr @"??BA@n0@@QEBAPEADXZ"(ptr %v36)
  %t14 = load ptr, ptr %v38, align 8
  %t15 = ptrtoint ptr %t13 to i64
  %t16 = ptrtoint ptr %t14 to i64
  %t17 = sub i64 %t15, %t16
  %t18 = trunc i64 %t17 to i32
  %t19 = add nsw i32 %t12, %t18
  ret i32 %t19
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [6 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 24, i1 false)
  store i32 1, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v41, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v41, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v41, i64 20
  store i32 6, ptr %t4, align 4
  %t5 = call i32 @"??BA@n0@@QEBAHXZ"(ptr %v40)
  %t6 = add nsw i32 %t5, 1
  %t7 = mul nsw i32 %t6, 10
  %t8 = call i32 @"??BA@n0@@QEBAHXZ"(ptr %v40)
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v41, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %v79 = alloca i8, align 1
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca [1 x i8], align 1
  %v84 = alloca i32, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v79, align 1
  %t1 = load atomic volatile i8, ptr %v79 acquire, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call double @"??BD1@n0@@QEBANXZ"(ptr %v80)
  br label %L3
L2:
  %t4 = sitofp i32 5 to double
  br label %L3
L3:
  %t5 = phi double [ %t3, %L1 ], [ %t4, %L2 ]
  %t6 = call i32 @"?kind@n0@@YAHN@Z"(double %t5)
  store i32 %t6, ptr %v84, align 4
  %t7 = load i32, ptr %v84, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load atomic volatile i8, ptr %v79 acquire, align 1
  %t10 = trunc i8 %t9 to i1
  br i1 %t10, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t11 = phi ptr [ %v81, %L4 ], [ %v81, %L5 ]
  %t12 = call zeroext i1 @"??BBl@n0@@QEBA_NXZ"(ptr %t11)
  %t13 = call i32 @"?kind@n0@@YAH_N@Z"(i1 zeroext %t12)
  %t14 = add nsw i32 %t8, %t13
  store i32 %t14, ptr %v84, align 4
  %t15 = load i32, ptr %v84, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = load atomic volatile i8, ptr %v79 acquire, align 1
  %t18 = trunc i8 %t17 to i1
  br i1 %t18, label %L7, label %L8
L7:
  %t19 = call zeroext i1 @"??BBl@n0@@QEBA_NXZ"(ptr %v81)
  %t20 = zext i1 %t19 to i64
  br label %L9
L8:
  %t21 = call i64 @"??BUn@n0@@QEBA_KXZ"(ptr %v82)
  br label %L9
L9:
  %t22 = phi i64 [ %t20, %L7 ], [ %t21, %L8 ]
  %t23 = call i32 @"?kind@n0@@YAH_K@Z"(i64 %t22)
  %t24 = add nsw i32 %t16, %t23
  store i32 %t24, ptr %v84, align 4
  %t25 = load i32, ptr %v84, align 4
  %t26 = mul nsw i32 %t25, 10
  %t27 = load atomic volatile i8, ptr %v79 acquire, align 1
  %t28 = trunc i8 %t27 to i1
  br i1 %t28, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t29 = phi ptr [ %v83, %L10 ], [ %v83, %L11 ]
  %t30 = call i32 @"??BEn@n0@@QEBA?AW4E1@1@XZ"(ptr %t29)
  %t31 = call i32 @"?kind@n0@@YAHW4E1@1@@Z"(i32 %t30)
  %t32 = add nsw i32 %t26, %t31
  store i32 %t32, ptr %v84, align 4
  %t33 = load i32, ptr %v84, align 4
  %t34 = mul nsw i32 %t33, 10
  %t35 = load atomic volatile i8, ptr %v79 acquire, align 1
  %t36 = trunc i8 %t35 to i1
  br i1 %t36, label %L13, label %L14
L13:
  %t37 = call i32 @"??BEn@n0@@QEBA?AW4E1@1@XZ"(ptr %v83)
  %t38 = trunc i32 %t37 to i8
  br label %L15
L14:
  br label %L15
L15:
  %t39 = phi i8 [ %t38, %L13 ], [ 97, %L14 ]
  %t40 = sext i8 %t39 to i32
  %t41 = call i32 @"?kind@n0@@YAHH@Z"(i32 %t40)
  %t42 = add nsw i32 %t34, %t41
  store i32 %t42, ptr %v84, align 4
  %t43 = load i32, ptr %v84, align 4
  ret i32 %t43
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %v86 = alloca i8, align 1
  %v87 = alloca [1 x i8], align 1
  %v88 = alloca [1 x i8], align 1
  %v89 = alloca [1 x i8], align 1
  %v90 = alloca [1 x i8], align 1
  %v91 = alloca ptr, align 8
  %v92 = alloca [1 x i8], align 1
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v86, align 1
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr @"?p@A@n0@@2PADA", i64 %t1
  store ptr %t2, ptr %v91, align 8
  %t3 = load atomic volatile i8, ptr %v86 acquire, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = call double @"??BD1@n0@@QEBANXZ"(ptr %v87)
  br label %L3
L2:
  %t6 = sitofp i32 5 to double
  br label %L3
L3:
  %t7 = phi double [ %t5, %L1 ], [ %t6, %L2 ]
  %t8 = sitofp i32 10 to double
  %t9 = fmul double %t7, %t8
  %t10 = fptosi double %t9 to i32
  %t11 = load atomic volatile i8, ptr %v86 acquire, align 1
  %t12 = trunc i8 %t11 to i1
  br i1 %t12, label %L4, label %L5
L4:
  %t13 = call zeroext i1 @"??BBl@n0@@QEBA_NXZ"(ptr %v88)
  %t14 = zext i1 %t13 to i64
  br label %L6
L5:
  %t15 = call i64 @"??BUn@n0@@QEBA_KXZ"(ptr %v89)
  br label %L6
L6:
  %t16 = phi i64 [ %t14, %L4 ], [ %t15, %L5 ]
  %t17 = sext i32 100 to i64
  %t18 = mul i64 %t16, %t17
  %t19 = sext i32 %t10 to i64
  %t20 = add i64 %t19, %t18
  %t21 = load atomic volatile i8, ptr %v86 acquire, align 1
  %t22 = trunc i8 %t21 to i1
  br i1 %t22, label %L7, label %L8
L7:
  %t23 = call ptr @"??BCp@n0@@QEBAPEBDXZ"(ptr %v92)
  br label %L9
L8:
  %t24 = load ptr, ptr %v91, align 8
  br label %L9
L9:
  %t25 = phi ptr [ %t23, %L7 ], [ %t24, %L8 ]
  %t26 = load i8, ptr %t25, align 1
  %t27 = sext i8 %t26 to i32
  %t28 = sext i32 %t27 to i64
  %t29 = add i64 %t20, %t28
  %t30 = load atomic volatile i8, ptr %v86 acquire, align 1
  %t31 = trunc i8 %t30 to i1
  br i1 %t31, label %L10, label %L11
L10:
  %t32 = load ptr, ptr %v91, align 8
  br label %L12
L11:
  %t33 = call ptr @"??BCp@n0@@QEBAPEBDXZ"(ptr %v92)
  br label %L12
L12:
  %t34 = phi ptr [ %t32, %L10 ], [ %t33, %L11 ]
  %t35 = load i8, ptr %t34, align 1
  %t36 = sext i8 %t35 to i32
  %t37 = sext i32 %t36 to i64
  %t38 = add i64 %t29, %t37
  %t39 = trunc i64 %t38 to i32
  ret i32 %t39
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %v94 = alloca [1 x i8], align 1
  %t0 = call i64 @"??BMx@n0@@QEBA_JXZ"(ptr %v94)
  %t1 = sext i32 1 to i64
  %t2 = add nsw i64 %t0, %t1
  %t3 = sext i32 10 to i64
  %t4 = mul nsw i64 %t2, %t3
  %t5 = call i64 @"??BMx@n0@@QEBA_JXZ"(ptr %v94)
  %t6 = sext i32 50 to i64
  %t7 = icmp slt i64 %t5, %t6
  %t8 = zext i1 %t7 to i64
  %t9 = add nsw i64 %t4, %t8
  %t10 = call i64 @"??BMx@n0@@QEBA_JXZ"(ptr %v94)
  %t11 = sext i32 1 to i64
  %t12 = xor i64 %t10, %t11
  %t13 = add nsw i64 %t9, %t12
  %t14 = call i64 @"??BMx@n0@@QEBA_JXZ"(ptr %v94)
  %t15 = sext i32 3 to i64
  %t16 = sdiv i64 %t14, %t15
  %t17 = add nsw i64 %t13, %t16
  %t18 = trunc i64 %t17 to i32
  ret i32 %t18
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %v96 = alloca [1 x i8], align 1
  %v97 = alloca [1 x i8], align 1
  %v98 = alloca ptr, align 8
  %v99 = alloca i32, align 4
  %v100 = alloca ptr, align 8
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr @"?p@A@n0@@2PADA", i64 %t0
  store ptr %t1, ptr %v98, align 8
  %t2 = call i32 @"??BEn@n0@@QEBA?AW4E1@1@XZ"(ptr %v96)
  %t3 = load ptr, ptr %v98, align 8
  %t4 = sext i32 %t2 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  store i32 %t7, ptr %v99, align 4
  %t8 = load i32, ptr %v99, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = call ptr @"??BCp@n0@@QEBAPEBDXZ"(ptr %v97)
  %t11 = call i32 @"??BEn@n0@@QEBA?AW4E1@1@XZ"(ptr %v96)
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = add nsw i32 %t9, %t15
  store i32 %t16, ptr %v99, align 4
  %t17 = load i32, ptr %v99, align 4
  %t18 = mul nsw i32 %t17, 2
  %t19 = call ptr @"??BCp@n0@@QEBAPEBDXZ"(ptr %v97)
  %t20 = sext i32 5 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t18, %t23
  store i32 %t24, ptr %v99, align 4
  store ptr %v97, ptr %v100, align 8
  %t25 = load i32, ptr %v99, align 4
  %t26 = mul nsw i32 %t25, 2
  %t27 = load ptr, ptr %v100, align 8
  %t28 = call ptr @"??BCp@n0@@QEBAPEBDXZ"(ptr %t27)
  %t29 = sext i32 2 to i64
  %t30 = getelementptr inbounds i8, ptr %t28, i64 %t29
  %t31 = load i8, ptr %t30, align 1
  %t32 = sext i8 %t31 to i32
  %t33 = add nsw i32 %t26, %t32
  store i32 %t33, ptr %v99, align 4
  %t34 = load i32, ptr %v99, align 4
  %t35 = mul nsw i32 %t34, 2
  %t36 = load ptr, ptr %v98, align 8
  %t37 = call i32 @"??BEn@n0@@QEBA?AW4E1@1@XZ"(ptr %v96)
  %t38 = sext i32 %t37 to i64
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i8, ptr %t39, align 1
  %t41 = sext i8 %t40 to i32
  %t42 = add nsw i32 %t35, %t41
  ret i32 %t42
}

define internal i32 @"?t10@n0@@YAHXZ"() {
L0:
  %v107 = alloca [4 x i8], align 4
  %v108 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v107, i8 0, i64 4, i1 false)
  store i32 3, ptr %v107, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v108, i8 0, i64 4, i1 false)
  store i32 4, ptr %v108, align 4
  %t0 = call ptr @"??BPl@n0@@QEBAPEBHXZ"(ptr %v108)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = call ptr @"??BPl@n0@@QEAAAEAHXZ"(ptr %v107)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  %t8 = call ptr @"??BPl@n0@@QEAAAEAHXZ"(ptr %v107)
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  %t11 = call ptr @"??BPl@n0@@QEAAAEAHXZ"(ptr %v107)
  %t12 = load i32, ptr %t11, align 4
  %t13 = call ptr @"??BPl@n0@@QEAAAEAHXZ"(ptr %v107)
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, %t12
  store i32 %t15, ptr %t13, align 4
  %t16 = call ptr @"??BPl@n0@@QEAAAEAHXZ"(ptr %v107)
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = call ptr @"??BPl@n0@@QEBAPEBHXZ"(ptr %v108)
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  %t22 = call ptr @"??BPl@n0@@QEBAPEBHXZ"(ptr %v107)
  %t23 = call ptr @"??BPl@n0@@QEBAPEBHXZ"(ptr %v108)
  %t24 = icmp eq ptr %t22, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t21, %t25
  ret i32 %t26
}

define linkonce_odr dso_local i32 @"?f@S@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?f@S@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BA@n0@@QEBAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?p@A@n0@@2PADA"
}

$"??BA@n0@@QEBAPEADXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@n0@@QEBAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 6 to i64
  %t1 = getelementptr inbounds i8, ptr @"?p@A@n0@@2PADA", i64 %t0
  ret ptr %t1
}

$"??BB@n0@@QEBAPEADXZ" = comdat any

define linkonce_odr dso_local i32 @"??BA@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"??BA@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local double @"??BD1@n0@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret double 0x4022800000000000
}

$"??BD1@n0@@QEBANXZ" = comdat any

define internal i32 @"?kind@n0@@YAHN@Z"(double %a0) {
L0:
  %v51 = alloca double, align 8
  store double %a0, ptr %v51, align 8
  ret i32 2
}

define linkonce_odr dso_local zeroext i1 @"??BBl@n0@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BBl@n0@@QEBA_NXZ" = comdat any

define internal i32 @"?kind@n0@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v53 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v53, align 1
  ret i32 3
}

define linkonce_odr dso_local i64 @"??BUn@n0@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 7 to i64
  ret i64 %t0
}

$"??BUn@n0@@QEBA_KXZ" = comdat any

define internal i32 @"?kind@n0@@YAH_K@Z"(i64 %a0) {
L0:
  %v57 = alloca i64, align 8
  store i64 %a0, ptr %v57, align 8
  ret i32 5
}

define linkonce_odr dso_local i32 @"??BEn@n0@@QEBA?AW4E1@1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??BEn@n0@@QEBA?AW4E1@1@XZ" = comdat any

define internal i32 @"?kind@n0@@YAHW4E1@1@@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 6
}

define internal i32 @"?kind@n0@@YAHH@Z"(i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  ret i32 1
}

define linkonce_odr dso_local ptr @"??BCp@n0@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 3 to i64
  %t1 = getelementptr inbounds i8, ptr @"?p@A@n0@@2PADA", i64 %t0
  ret ptr %t1
}

$"??BCp@n0@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local i64 @"??BMx@n0@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 40 to i64
  ret i64 %t0
}

$"??BMx@n0@@QEBA_JXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPl@n0@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BPl@n0@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPl@n0@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BPl@n0@@QEAAAEAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [9 x i8] c"abcdefgh\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

