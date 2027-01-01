target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ga@ti@@3PEQA@1@HEQ21@" = dso_local global { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, align 4

@"?gf@ti@@3P8A@1@EAAHXZEQ21@" = dso_local global { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, align 8

define dso_local i32 @"?t0@ti@@YAHXZ"() {
L0:
  %v30 = alloca [16 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca { i32, i32, i32 }, align 4
  %v33 = alloca ptr, align 8
  store i32 1, ptr %v30, align 4
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v30, i64 12
  store i32 5, ptr %t2, align 4
  store i32 8, ptr %v31, align 4
  %t3 = load i32, ptr %v31, align 4
  %t4 = icmp eq i32 %t3, -1
  %t5 = add i32 %t3, -4
  %t6 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t5, 0
  %t7 = select i1 %t4, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t6
  store { i32, i32, i32 } %t7, ptr %v32, align 4
  %t8 = getelementptr inbounds i8, ptr %v30, i64 4
  store ptr %t8, ptr %v33, align 8
  %t9 = load ptr, ptr %v33, align 8
  %t10 = load { i32, i32, i32 }, ptr %v32, align 4
  %t11 = extractvalue { i32, i32, i32 } %t10, 2
  %t12 = extractvalue { i32, i32, i32 } %t10, 1
  %t13 = icmp ne i32 %t11, 0
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = getelementptr inbounds i8, ptr %t9, i32 %t12
  %t15 = load ptr, ptr %t14, align 8
  %t16 = ashr exact i32 %t11, 2
  %t17 = getelementptr inbounds i32, ptr %t15, i32 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %t14, i32 %t18
  br label %L2
L2:
  %t20 = phi ptr [ %t9, %L0 ], [ %t19, %L1 ]
  %t21 = extractvalue { i32, i32, i32 } %t10, 0
  %t22 = getelementptr inbounds i8, ptr %t20, i32 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 4 to i64
  %t25 = shl i64 12, %t24
  %t26 = sext i32 %t23 to i64
  %t27 = add i64 %t26, %t25
  %t28 = trunc i64 %t27 to i32
  ret i32 %t28
}

define dso_local i32 @"?t1@ti@@YAHXZ"() {
L0:
  %v35 = alloca [16 x i8], align 4
  %v36 = alloca i32, align 4
  %v37 = alloca { i32, i32, i32 }, align 4
  store i32 1, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %v35, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v35, i64 12
  store i32 5, ptr %t2, align 4
  store i32 -1, ptr %v36, align 4
  %t3 = load i32, ptr %v36, align 4
  %t4 = icmp eq i32 %t3, -1
  %t5 = add i32 %t3, -4
  %t6 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t5, 0
  %t7 = select i1 %t4, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t6
  store { i32, i32, i32 } %t7, ptr %v37, align 4
  %t8 = load { i32, i32, i32 }, ptr %v37, align 4
  %t9 = extractvalue { i32, i32, i32 } %t8, 0
  %t10 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 0
  %t11 = icmp eq i32 %t9, %t10
  %t12 = extractvalue { i32, i32, i32 } %t8, 1
  %t13 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 1
  %t14 = icmp eq i32 %t12, %t13
  %t15 = and i1 %t11, %t14
  %t16 = extractvalue { i32, i32, i32 } %t8, 2
  %t17 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 2
  %t18 = icmp eq i32 %t16, %t17
  %t19 = and i1 %t15, %t18
  %t20 = load { i32, i32, i32 }, ptr %v37, align 4
  %t21 = extractvalue { i32, i32, i32 } %t20, 0
  %t22 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 0 }, 0
  %t23 = icmp eq i32 %t21, %t22
  %t24 = extractvalue { i32, i32, i32 } %t20, 1
  %t25 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 0 }, 1
  %t26 = icmp eq i32 %t24, %t25
  %t27 = and i1 %t23, %t26
  %t28 = extractvalue { i32, i32, i32 } %t20, 2
  %t29 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 0 }, 2
  %t30 = icmp eq i32 %t28, %t29
  %t31 = and i1 %t27, %t30
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 2, %t32
  %t34 = zext i1 %t19 to i32
  %t35 = add nsw i32 %t34, %t33
  ret i32 %t35
}

define dso_local i32 @"?t2@ti@@YAHXZ"() {
L0:
  %v39 = alloca [16 x i8], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca { i32, i32, i32 }, align 4
  %v42 = alloca ptr, align 8
  store i32 1, ptr %v39, align 4
  %t0 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v39, i64 12
  store i32 5, ptr %t2, align 4
  store i32 12, ptr %v40, align 4
  %t3 = load i32, ptr %v40, align 4
  %t4 = icmp eq i32 %t3, -1
  %t5 = add i32 %t3, -4
  %t6 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t5, 0
  %t7 = select i1 %t4, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t6
  store { i32, i32, i32 } %t7, ptr %v41, align 4
  %t8 = getelementptr inbounds i8, ptr %v39, i64 4
  store ptr %t8, ptr %v42, align 8
  %t9 = load ptr, ptr %v42, align 8
  %t10 = load { i32, i32, i32 }, ptr %v41, align 4
  %t11 = extractvalue { i32, i32, i32 } %t10, 2
  %t12 = extractvalue { i32, i32, i32 } %t10, 1
  %t13 = icmp ne i32 %t11, 0
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = getelementptr inbounds i8, ptr %t9, i32 %t12
  %t15 = load ptr, ptr %t14, align 8
  %t16 = ashr exact i32 %t11, 2
  %t17 = getelementptr inbounds i32, ptr %t15, i32 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %t14, i32 %t18
  br label %L2
L2:
  %t20 = phi ptr [ %t9, %L0 ], [ %t19, %L1 ]
  %t21 = extractvalue { i32, i32, i32 } %t10, 0
  %t22 = getelementptr inbounds i8, ptr %t20, i32 %t21
  %t23 = load i32, ptr %t22, align 4
  ret i32 %t23
}

define dso_local i32 @"?t3@ti@@YAHXZ"() {
L0:
  %v44 = alloca [16 x i8], align 4
  %v45 = alloca { ptr, i32 }, align 8
  %v46 = alloca { ptr, i32, i32, i32 }, align 8
  %v47 = alloca ptr, align 8
  store i32 1, ptr %v44, align 4
  %t0 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v44, i64 12
  store i32 5, ptr %t2, align 4
  store { ptr, i32 } { ptr @"?g@DA@ti@@QEAAHXZ", i32 0 }, ptr %v45, align 8
  %t3 = load { ptr, i32 }, ptr %v45, align 8
  %t4 = extractvalue { ptr, i32 } %t3, 0
  %t5 = extractvalue { ptr, i32 } %t3, 1
  %t6 = icmp eq ptr %t4, null
  %t7 = add i32 %t5, -4
  %t8 = insertvalue { ptr, i32, i32, i32 } zeroinitializer, ptr %t4, 0
  %t9 = insertvalue { ptr, i32, i32, i32 } %t8, i32 %t7, 1
  %t10 = select i1 %t6, { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, { ptr, i32, i32, i32 } %t9
  store { ptr, i32, i32, i32 } %t10, ptr %v46, align 8
  %t11 = getelementptr inbounds i8, ptr %v44, i64 4
  store ptr %t11, ptr %v47, align 8
  %t12 = load ptr, ptr %v47, align 8
  %t13 = load { ptr, i32, i32, i32 }, ptr %v46, align 8
  %t14 = extractvalue { ptr, i32, i32, i32 } %t13, 0
  %t15 = extractvalue { ptr, i32, i32, i32 } %t13, 1
  %t16 = extractvalue { ptr, i32, i32, i32 } %t13, 3
  %t17 = extractvalue { ptr, i32, i32, i32 } %t13, 2
  %t18 = icmp ne i32 %t16, 0
  br i1 %t18, label %L1, label %L2
L1:
  %t19 = getelementptr inbounds i8, ptr %t12, i32 %t17
  %t20 = load ptr, ptr %t19, align 8
  %t21 = ashr exact i32 %t16, 2
  %t22 = getelementptr inbounds i32, ptr %t20, i32 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = getelementptr inbounds i8, ptr %t19, i32 %t23
  br label %L2
L2:
  %t25 = phi ptr [ %t12, %L0 ], [ %t24, %L1 ]
  %t26 = getelementptr inbounds i8, ptr %t25, i32 %t15
  %t27 = call i32 %t14(ptr %t26)
  ret i32 %t27
}

define dso_local i32 @"?t4@ti@@YAHXZ"() {
L0:
  %v49 = alloca [16 x i8], align 4
  %v50 = alloca { ptr, i32 }, align 8
  %v51 = alloca { ptr, i32, i32, i32 }, align 8
  store i32 1, ptr %v49, align 4
  %t0 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v49, i64 12
  store i32 5, ptr %t2, align 4
  store { ptr, i32 } zeroinitializer, ptr %v50, align 8
  %t3 = load { ptr, i32 }, ptr %v50, align 8
  %t4 = extractvalue { ptr, i32 } %t3, 0
  %t5 = extractvalue { ptr, i32 } %t3, 1
  %t6 = icmp eq ptr %t4, null
  %t7 = add i32 %t5, -4
  %t8 = insertvalue { ptr, i32, i32, i32 } zeroinitializer, ptr %t4, 0
  %t9 = insertvalue { ptr, i32, i32, i32 } %t8, i32 %t7, 1
  %t10 = select i1 %t6, { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, { ptr, i32, i32, i32 } %t9
  store { ptr, i32, i32, i32 } %t10, ptr %v51, align 8
  %t11 = load { ptr, i32, i32, i32 }, ptr %v51, align 8
  %t12 = extractvalue { ptr, i32, i32, i32 } %t11, 0
  %t13 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 0
  %t14 = icmp eq ptr %t12, %t13
  %t15 = icmp eq ptr %t12, null
  %t16 = extractvalue { ptr, i32, i32, i32 } %t11, 1
  %t17 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 1
  %t18 = icmp eq i32 %t16, %t17
  %t19 = extractvalue { ptr, i32, i32, i32 } %t11, 2
  %t20 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 2
  %t21 = icmp eq i32 %t19, %t20
  %t22 = and i1 %t18, %t21
  %t23 = extractvalue { ptr, i32, i32, i32 } %t11, 3
  %t24 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 3
  %t25 = icmp eq i32 %t23, %t24
  %t26 = and i1 %t22, %t25
  %t27 = or i1 %t15, %t26
  %t28 = and i1 %t14, %t27
  %t29 = zext i1 %t28 to i32
  ret i32 %t29
}

define dso_local i32 @"?t5@ti@@YAHXZ"() {
L0:
  %v53 = alloca [16 x i8], align 4
  %v54 = alloca i32, align 4
  %v55 = alloca { i32, i32, i32 }, align 4
  %v56 = alloca ptr, align 8
  store i32 1, ptr %v53, align 4
  %t0 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v53, i64 12
  store i32 5, ptr %t2, align 4
  store i32 8, ptr %v54, align 4
  %t3 = load i32, ptr %v54, align 4
  %t4 = icmp eq i32 %t3, -1
  %t5 = add i32 %t3, -4
  %t6 = insertvalue { i32, i32, i32 } zeroinitializer, i32 %t5, 0
  %t7 = select i1 %t4, { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, { i32, i32, i32 } %t6
  store { i32, i32, i32 } %t7, ptr %v55, align 4
  %t8 = getelementptr inbounds i8, ptr %v53, i64 4
  store ptr %t8, ptr %v56, align 8
  %t9 = load ptr, ptr %v56, align 8
  %t10 = load { i32, i32, i32 }, ptr %v55, align 4
  %t11 = extractvalue { i32, i32, i32 } %t10, 2
  %t12 = extractvalue { i32, i32, i32 } %t10, 1
  %t13 = icmp ne i32 %t11, 0
  br i1 %t13, label %L1, label %L2
L1:
  %t14 = getelementptr inbounds i8, ptr %t9, i32 %t12
  %t15 = load ptr, ptr %t14, align 8
  %t16 = ashr exact i32 %t11, 2
  %t17 = getelementptr inbounds i32, ptr %t15, i32 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %t14, i32 %t18
  br label %L2
L2:
  %t20 = phi ptr [ %t9, %L0 ], [ %t19, %L1 ]
  %t21 = extractvalue { i32, i32, i32 } %t10, 0
  %t22 = getelementptr inbounds i8, ptr %t20, i32 %t21
  %t23 = load i32, ptr %t22, align 4
  ret i32 %t23
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@ti@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 132
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@ti@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 1
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@ti@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 5
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@ti@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 9
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@ti@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 1
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t5@ti@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 4
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  ret i32 0
}

define linkonce_odr dso_local i32 @"?g@DA@ti@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?g@DA@ti@@QEAAHXZ" = comdat any

