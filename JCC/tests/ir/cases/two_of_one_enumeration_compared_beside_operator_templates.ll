target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?ra@x@@YAHXZ"() {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  store i32 0, ptr %v56, align 4
  store i32 0, ptr %v57, align 4
  store i32 0, ptr %v58, align 4
  store i32 0, ptr %v59, align 4
  store i32 0, ptr %v60, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = load i32, ptr %v57, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = load i32, ptr %v56, align 4
  %t4 = load i32, ptr %v58, align 4
  %t5 = icmp eq i32 %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = load i32, ptr %v58, align 4
  %t11 = load i32, ptr %v58, align 4
  %t12 = icmp eq i32 %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t9, %t14
  %t16 = load i32, ptr %v59, align 4
  %t17 = load i32, ptr %v60, align 4
  %t18 = icmp eq i32 %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t15, %t20
  %t22 = load i32, ptr %v56, align 4
  %t23 = load i32, ptr %v57, align 4
  %t24 = icmp slt i32 %t22, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t21, %t26
  %t28 = load i32, ptr %v59, align 4
  %t29 = load i32, ptr %v60, align 4
  %t30 = icmp slt i32 %t28, %t29
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 100000
  %t33 = add nsw i32 %t27, %t32
  %t34 = load i32, ptr %v56, align 4
  %t35 = load i32, ptr %v57, align 4
  %t36 = icmp ne i32 %t34, %t35
  %t37 = zext i1 %t36 to i32
  %t38 = mul nsw i32 %t37, 1000000
  %t39 = add nsw i32 %t33, %t38
  ret i32 %t39
}

define dso_local zeroext i1 @"??Py@@YA_NW4A@0@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  ret i1 false
}

define dso_local i32 @"?re@y@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v130 = alloca i32, align 4
  %v131 = alloca i32, align 4
  %v132 = alloca i32, align 4
  %v133 = alloca i32, align 4
  store i32 0, ptr %v130, align 4
  store i32 0, ptr %v131, align 4
  store i32 0, ptr %v132, align 4
  store i32 0, ptr %v133, align 4
  %t0 = load i32, ptr %v131, align 4
  %t1 = load i32, ptr %v130, align 4
  %t2 = call zeroext i1 @"??Py@@YA_NW4A@0@0@Z"(i32 %t1, i32 %t0)
  %t3 = load i32, ptr %v131, align 4
  %t4 = load i32, ptr %v130, align 4
  %t5 = call i32 @"??$?UW4A@y@@@y@@YAHW4A@0@0@Z"(i32 %t4, i32 %t3)
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = load i32, ptr %v133, align 4
  %t10 = load i32, ptr %v132, align 4
  %t11 = call i32 @"??$?UW4B@y@@@y@@YAHW4B@0@0@Z"(i32 %t10, i32 %t9)
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t8, %t12
  %t14 = load i32, ptr %v132, align 4
  %t15 = call i32 @"??$?HW4B@y@@@y@@YAHW4B@0@H@Z"(i32 %t14, i32 1)
  %t16 = mul nsw i32 %t15, 128
  %t17 = add nsw i32 %t13, %t16
  %t18 = load i32, ptr %v130, align 4
  %t19 = call i32 @"??$?NW4A@y@@H@y@@YAHW4A@0@H@Z"(i32 %t18, i32 0)
  %t20 = mul nsw i32 %t19, 1024
  %t21 = add nsw i32 %t17, %t20
  %t22 = load i32, ptr %v130, align 4
  %t23 = load i32, ptr %v131, align 4
  %t24 = icmp sle i32 %t22, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 8192
  %t27 = add nsw i32 %t21, %t26
  %t28 = load i32, ptr %v130, align 4
  %t29 = load i32, ptr %v131, align 4
  %t30 = icmp eq i32 %t28, %t29
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 %t31, 65536
  %t33 = add nsw i32 %t27, %t32
  %t34 = load i32, ptr %v130, align 4
  %t35 = load i32, ptr %v131, align 4
  %t36 = icmp ne i32 %t34, %t35
  %t37 = zext i1 %t36 to i32
  %t38 = mul nsw i32 %t37, 131072
  %t39 = add nsw i32 %t33, %t38
  %t40 = call i32 @"??$k@W4A@y@@@y@@YAHXZ"()
  %t41 = mul nsw i32 %t40, 262144
  %t42 = add nsw i32 %t39, %t41
  %t43 = call i32 @"??$k@W4B@y@@@y@@YAHXZ"()
  %t44 = mul nsw i32 %t43, 4194304
  %t45 = add nsw i32 %t42, %t44
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t46 = call zeroext i1 @"??8S@y@@QEBA_NAEBU01@@Z"(ptr %m0, ptr %m1)
  %t47 = zext i1 %t46 to i32
  %t48 = add nsw i32 %t45, %t47
  ret i32 %t48
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?ra@x@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 1111
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"?g@n@x@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 111
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = call i32 @"?re@y@@YAHXZ"()
  %t6 = icmp ne i32 %t5, 8996059
  br label %L4
L4:
  %t7 = phi i1 [ true, %L2 ], [ %t6, %L3 ]
  %t8 = zext i1 %t7 to i32
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$?UW4A@y@@@y@@YAHW4A@0@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v95, align 4
  store i32 %a1, ptr %v96, align 4
  ret i32 5
}

$"??$?UW4A@y@@@y@@YAHW4A@0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?UW4B@y@@@y@@YAHW4B@0@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v95, align 4
  store i32 %a1, ptr %v96, align 4
  ret i32 5
}

$"??$?UW4B@y@@@y@@YAHW4B@0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HW4B@y@@@y@@YAHW4B@0@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v100 = alloca i32, align 4
  %v101 = alloca i32, align 4
  store i32 %a0, ptr %v100, align 4
  store i32 %a1, ptr %v101, align 4
  ret i32 9
}

$"??$?HW4B@y@@@y@@YAHW4B@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?NW4A@y@@H@y@@YAHW4A@0@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v106 = alloca i32, align 4
  %v107 = alloca i32, align 4
  store i32 %a0, ptr %v106, align 4
  store i32 %a1, ptr %v107, align 4
  ret i32 8
}

$"??$?NW4A@y@@H@y@@YAHW4A@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@W4A@y@@@y@@YAHXZ"() comdat {
L0:
  %v113 = alloca i32, align 4
  %v114 = alloca i32, align 4
  store i32 0, ptr %v113, align 4
  store i32 0, ptr %v114, align 4
  %t0 = load i32, ptr %v113, align 4
  %t1 = load i32, ptr %v114, align 4
  %t2 = icmp ne i32 %t0, %t1
  %t3 = load i32, ptr %v113, align 4
  %t4 = load i32, ptr %v114, align 4
  %t5 = icmp eq i32 %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 2
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = load i32, ptr %v113, align 4
  %t11 = load i32, ptr %v114, align 4
  %t12 = icmp slt i32 %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t9, %t14
  %t16 = load i32, ptr %v113, align 4
  %t17 = load i32, ptr %v114, align 4
  %t18 = icmp sgt i32 %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 8
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

$"??$k@W4A@y@@@y@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@W4B@y@@@y@@YAHXZ"() comdat {
L0:
  %v113 = alloca i32, align 4
  %v114 = alloca i32, align 4
  store i32 0, ptr %v113, align 4
  store i32 0, ptr %v114, align 4
  %t0 = load i32, ptr %v113, align 4
  %t1 = load i32, ptr %v114, align 4
  %t2 = icmp ne i32 %t0, %t1
  %t3 = load i32, ptr %v113, align 4
  %t4 = load i32, ptr %v114, align 4
  %t5 = icmp eq i32 %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 2
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = load i32, ptr %v113, align 4
  %t11 = load i32, ptr %v114, align 4
  %t12 = icmp slt i32 %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t9, %t14
  %t16 = load i32, ptr %v113, align 4
  %t17 = load i32, ptr %v114, align 4
  %t18 = icmp sgt i32 %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 8
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

$"??$k@W4B@y@@@y@@YAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8S@y@@QEBA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v127 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v127, align 8
  %t0 = load ptr, ptr %v127, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = load i32, ptr %t6, align 4
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L3, label %L1
L3:
  ret i1 true
L1:
  ret i1 false
}

$"??8S@y@@QEBA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@n@x@@YAHXZ"() comdat {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 0, ptr %v28, align 4
  store i32 0, ptr %v29, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = icmp eq i32 %t0, %t1
  %t3 = load i32, ptr %v28, align 4
  %t4 = load i32, ptr %v29, align 4
  %t5 = icmp eq i32 %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = load i32, ptr %v28, align 4
  %t11 = load i32, ptr %v29, align 4
  %t12 = icmp eq i32 %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

$"?g@n@x@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

