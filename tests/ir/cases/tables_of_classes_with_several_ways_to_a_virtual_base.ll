target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@n0@@3HA" = dso_local global i32 0, align 4

@"?gone@n0@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?t10@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v198 = alloca [88 x i8], align 8
  %v199 = alloca ptr, align 8
  %v200 = alloca ptr, align 8
  %v201 = alloca ptr, align 8
  %t0 = call ptr @"??0AA@n0@@QEAA@XZ"(ptr %v198, i32 1)
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %v198, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %v198, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %v198, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v199, align 8
  store ptr null, ptr %m1, align 8
  %t8 = icmp eq ptr %v198, null
  br i1 %t8, label %L4, label %L3
L3:
  %t9 = load ptr, ptr %v198, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %v198, i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  store ptr %t14, ptr %m1, align 8
  br label %L4
L4:
  %t15 = load ptr, ptr %m1, align 8
  store ptr %t15, ptr %v200, align 8
  store ptr null, ptr %m2, align 8
  %t16 = icmp eq ptr %v198, null
  br i1 %t16, label %L6, label %L5
L5:
  %t17 = load ptr, ptr %v198, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %v198, i64 %t20
  store ptr %t21, ptr %m2, align 8
  br label %L6
L6:
  %t22 = load ptr, ptr %m2, align 8
  store ptr %t22, ptr %v201, align 8
  %t23 = load ptr, ptr %v199, align 8
  %t24 = load ptr, ptr %t23, align 8
  %t25 = getelementptr inbounds ptr, ptr %t24, i64 1
  %t26 = load ptr, ptr %t25, align 8
  %t27 = call i32 %t26(ptr %t23)
  %t28 = mul nsw i32 %t27, 100
  %t29 = load ptr, ptr %v200, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = getelementptr inbounds i8, ptr %t30, i64 %t34
  %t36 = load ptr, ptr %t35, align 8
  %t37 = getelementptr inbounds ptr, ptr %t36, i64 1
  %t38 = load ptr, ptr %t37, align 8
  %t39 = call i32 %t38(ptr %t35)
  %t40 = mul nsw i32 %t39, 10
  %t41 = add nsw i32 %t28, %t40
  %t42 = load ptr, ptr %v201, align 8
  %t43 = load ptr, ptr %t42, align 8
  %t44 = getelementptr inbounds ptr, ptr %t43, i64 0
  %t45 = load ptr, ptr %t44, align 8
  %t46 = call i32 %t45(ptr %t42)
  %t47 = add nsw i32 %t41, %t46
  %t48 = load ptr, ptr %v199, align 8
  %t49 = load ptr, ptr %t48, align 8
  %t50 = getelementptr inbounds ptr, ptr %t49, i64 0
  %t51 = load ptr, ptr %t50, align 8
  %t52 = call i32 %t51(ptr %t48)
  %t53 = add nsw i32 %t47, %t52
  %t54 = getelementptr i8, ptr %v198, i64 40
  call void @"??1AA@n0@@UEAA@XZ"(ptr %t54)
  %t55 = getelementptr inbounds i8, ptr %v198, i64 40
  %t56 = getelementptr inbounds i8, ptr %t55, i64 16
  call void @"??1P@n0@@UEAA@XZ"(ptr %t56)
  %t57 = getelementptr inbounds i8, ptr %v198, i64 24
  ret i32 %t53
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v206 = alloca i32, align 4
  store i32 7, ptr %v206, align 4
  %t0 = call i32 @"?t0@n0@@YAHXZ"()
  %t1 = load i32, ptr %v206, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v206, align 4
  %t3 = call i32 @"?t1@n0@@YAHXZ"()
  %t4 = load i32, ptr %v206, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v206, align 4
  %t6 = call i32 @"?t2@n0@@YAHXZ"()
  %t7 = load i32, ptr %v206, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v206, align 4
  %t9 = call i32 @"?t3@n0@@YAHXZ"()
  %t10 = load i32, ptr %v206, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v206, align 4
  %t12 = call i32 @"?t4@n0@@YAHXZ"()
  %t13 = load i32, ptr %v206, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v206, align 4
  %t15 = call i32 @"?t5@n0@@YAHXZ"()
  %t16 = load i32, ptr %v206, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v206, align 4
  %t18 = call i32 @"?t6@n0@@YAHXZ"()
  %t19 = load i32, ptr %v206, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v206, align 4
  %t21 = call i32 @"?t7@n0@@YAHXZ"()
  %t22 = load i32, ptr %v206, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v206, align 4
  %t24 = call i32 @"?t8@n0@@YAHXZ"()
  %t25 = load i32, ptr %v206, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v206, align 4
  %t27 = call i32 @"?t9@n0@@YAHXZ"()
  %t28 = load i32, ptr %v206, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v206, align 4
  %t30 = load i32, ptr %v206, align 4
  %t31 = and i32 %t30, 2147483647
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0AA@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8AA@n0@@7B01@@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 64
  store ptr @"??_8AA@n0@@7BQ@1@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  %t4 = call ptr @"??0O@n0@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 40
  %t6 = call ptr @"??0Q@n0@@QEAA@XZ"(ptr %t5, i32 0)
  br label %L2
L2:
  %t7 = load ptr, ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t0, i64 %t10
  store ptr @"??_7AA@n0@@6BO@1@@", ptr %t11, align 8
  %t12 = load ptr, ptr %t0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t15
  store ptr @"??_7AA@n0@@6B@", ptr %t16, align 8
  %t17 = load ptr, ptr %t0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %t0, i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t21, i64 16
  store ptr @"??_7AA@n0@@6BP@1@@", ptr %t22, align 8
  %t23 = load ptr, ptr %t0, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = add nsw i64 0, %t26
  %t28 = sub i64 %t27, 24
  %t29 = trunc i64 %t28 to i32
  %t30 = getelementptr inbounds i8, ptr %t0, i64 %t27
  %t31 = getelementptr i8, ptr %t30, i64 -4
  store i32 %t29, ptr %t31, align 4
  %t32 = load ptr, ptr %this.addr, align 8
  %t33 = load ptr, ptr %this.addr, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  store i32 13, ptr %t34, align 4
  %t35 = load ptr, ptr %this.addr, align 8
  ret ptr %t35
}

$"??0AA@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1AA@n0@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7AA@n0@@6BO@1@@", ptr %t5, align 8
  %t6 = load ptr, ptr %t0, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t0, i64 %t9
  store ptr @"??_7AA@n0@@6B@", ptr %t10, align 8
  %t11 = load ptr, ptr %t0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t0, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  store ptr @"??_7AA@n0@@6BP@1@@", ptr %t16, align 8
  %t17 = load ptr, ptr %t0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = add nsw i64 0, %t20
  %t22 = sub i64 %t21, 24
  %t23 = trunc i64 %t22 to i32
  %t24 = getelementptr inbounds i8, ptr %t0, i64 %t21
  %t25 = getelementptr i8, ptr %t24, i64 -4
  store i32 %t23, ptr %t25, align 4
  br label %L1
L1:
  %t26 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1AA@n0@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1P@n0@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7P@n0@@6B01@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr @"??_7P@n0@@6BO@1@@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = add nsw i64 8, %t11
  %t13 = sub i64 %t12, 32
  %t14 = trunc i64 %t13 to i32
  %t15 = getelementptr inbounds i8, ptr %t0, i64 %t12
  %t16 = getelementptr i8, ptr %t15, i64 -4
  store i32 %t14, ptr %t16, align 4
  br label %L1
L1:
  %t17 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1P@n0@@UEAA@XZ" = comdat any

define internal i32 @"?t0@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v43 = alloca [56 x i8], align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %t0 = call ptr @"??0C@n0@@QEAA@XZ"(ptr %v43, i32 1)
  %t1 = load ptr, ptr %v43, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 2
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %v43)
  store i32 %t4, ptr %v44, align 4
  store ptr %v43, ptr %v45, align 8
  %t5 = load ptr, ptr %v45, align 8
  store ptr null, ptr %m0, align 8
  %t6 = icmp eq ptr %t5, null
  br i1 %t6, label %L2, label %L1
L1:
  %t7 = getelementptr inbounds i8, ptr %t5, i64 24
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr %t12, ptr %m0, align 8
  br label %L2
L2:
  %t13 = load ptr, ptr %m0, align 8
  store ptr %t13, ptr %v46, align 8
  %t14 = load ptr, ptr %v46, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds ptr, ptr %t15, i64 0
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call i32 %t17(ptr %t14)
  %t19 = load ptr, ptr %v46, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = getelementptr inbounds ptr, ptr %t20, i64 1
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call i32 %t22(ptr %t19)
  %t24 = add nsw i32 %t18, %t23
  %t25 = load i32, ptr %v44, align 4
  %t26 = add nsw i32 %t24, %t25
  ret i32 %t26
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v202 = alloca i32, align 4
  %v203 = alloca i32, align 4
  store i32 %a0, ptr %v202, align 4
  store i32 %a1, ptr %v203, align 4
  %t0 = load i32, ptr %v202, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v203, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v48 = alloca [72 x i8], align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %t0 = call ptr @"??0E@n0@@QEAA@XZ"(ptr %v48, i32 1)
  %t1 = icmp eq ptr %v48, null
  %t2 = getelementptr inbounds i8, ptr %v48, i64 24
  %t3 = select i1 %t1, ptr null, ptr %t2
  store ptr %t3, ptr %v49, align 8
  %t4 = load ptr, ptr %v49, align 8
  store ptr null, ptr %m0, align 8
  %t5 = icmp eq ptr %t4, null
  br i1 %t5, label %L2, label %L1
L1:
  %t6 = load ptr, ptr %t4, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t4, i64 %t9
  store ptr %t10, ptr %m0, align 8
  br label %L2
L2:
  %t11 = load ptr, ptr %m0, align 8
  store ptr %t11, ptr %v50, align 8
  %t12 = load ptr, ptr %v50, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store i32 40, ptr %t13, align 4
  %t14 = load ptr, ptr %v50, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds ptr, ptr %t15, i64 0
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call i32 %t17(ptr %t14)
  %t19 = load ptr, ptr %v50, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = getelementptr inbounds ptr, ptr %t20, i64 1
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call i32 %t22(ptr %t19)
  %t24 = mul nsw i32 %t23, 3
  %t25 = add nsw i32 %t18, %t24
  %t26 = call i32 @"?f@B@n0@@UEAAHXZ"(ptr %v48)
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v76 = alloca [56 x i8], align 8
  %v77 = alloca ptr, align 8
  %t0 = call ptr @"??0X@n0@@QEAA@XZ"(ptr %v76, i32 1)
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %v76, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %v76, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %v76, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v77, align 8
  %t8 = load ptr, ptr %v77, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds ptr, ptr %t9, i64 0
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call i32 %t11(ptr %t8)
  %t13 = load ptr, ptr %v77, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 1
  %t16 = load ptr, ptr %t15, align 8
  %t17 = call i32 %t16(ptr %t13)
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v79 = alloca [88 x i8], align 8
  %v80 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store i32 0, ptr @"?seen@n0@@3HA", align 4
  %t0 = call ptr @"??0Y@n0@@QEAA@XZ"(ptr %v79, i32 1)
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %v79, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = getelementptr inbounds i8, ptr %v79, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  store ptr %t7, ptr %m0, align 8
  br label %L2
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v80, align 8
  %t9 = icmp eq ptr %v79, null
  %t10 = getelementptr inbounds i8, ptr %v79, i64 8
  %t11 = select i1 %t9, ptr null, ptr %t10
  store ptr %t11, ptr %v81, align 8
  %t12 = load ptr, ptr %v80, align 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds ptr, ptr %t13, i64 0
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call i32 %t15(ptr %t12)
  %t17 = load ptr, ptr %v80, align 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds ptr, ptr %t18, i64 1
  %t20 = load ptr, ptr %t19, align 8
  %t21 = call i32 %t20(ptr %t17)
  %t22 = add nsw i32 %t16, %t21
  %t23 = load ptr, ptr %v81, align 8
  %t24 = load ptr, ptr %t23, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = sext i32 %t26 to i64
  %t28 = getelementptr inbounds i8, ptr %t23, i64 %t27
  %t29 = load ptr, ptr %t28, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = sext i32 %t31 to i64
  %t33 = getelementptr inbounds i8, ptr %t28, i64 %t32
  %t34 = load ptr, ptr %t33, align 8
  %t35 = getelementptr inbounds ptr, ptr %t34, i64 0
  %t36 = load ptr, ptr %t35, align 8
  %t37 = call i32 %t36(ptr %t33)
  %t38 = add nsw i32 %t22, %t37
  %t39 = load i32, ptr @"?seen@n0@@3HA", align 4
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v83 = alloca [88 x i8], align 8
  %v84 = alloca [88 x i8], align 8
  %v85 = alloca ptr, align 8
  store i32 0, ptr @"?seen@n0@@3HA", align 4
  %t0 = call ptr @"??0Y@n0@@QEAA@XZ"(ptr %v83, i32 1)
  %t1 = call ptr @"??0Y@n0@@QEAA@AEBU01@@Z"(ptr %v84, ptr %v83, i32 1)
  %t2 = getelementptr inbounds i8, ptr %v84, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  store ptr %t7, ptr %v85, align 8
  %t8 = getelementptr inbounds i8, ptr %v84, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  store i32 50, ptr %t14, align 4
  %t15 = load ptr, ptr %v85, align 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = getelementptr inbounds ptr, ptr %t16, i64 0
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call i32 %t18(ptr %t15)
  %t20 = mul nsw i32 %t19, 2
  %t21 = load ptr, ptr %v85, align 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 1
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(ptr %t21)
  %t26 = add nsw i32 %t20, %t25
  ret i32 %t26
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v111 = alloca ptr, align 8
  %v112 = alloca i32, align 4
  %v113 = alloca ptr, align 8
  store i32 0, ptr @"?gone@n0@@3HA", align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 56)
  %t1 = call ptr @"??0H@n0@@QEAA@XZ"(ptr %t0, i32 1)
  store ptr %t0, ptr %v111, align 8
  %t2 = load ptr, ptr %v111, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  store i32 %t6, ptr %v112, align 4
  %t7 = load ptr, ptr %v111, align 8
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load ptr, ptr %t7, align 8
  %t10 = getelementptr inbounds ptr, ptr %t9, i64 1
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call ptr %t11(ptr %t7, i32 1)
  br label %L2
L2:
  %t13 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 56)
  %t14 = call ptr @"??0H@n0@@QEAA@XZ"(ptr %t13, i32 1)
  store ptr null, ptr %m0, align 8
  %t15 = icmp eq ptr %t13, null
  br i1 %t15, label %L4, label %L3
L3:
  %t16 = getelementptr inbounds i8, ptr %t13, i64 16
  %t17 = load ptr, ptr %t16, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %t16, i64 %t20
  store ptr %t21, ptr %m0, align 8
  br label %L4
L4:
  %t22 = load ptr, ptr %m0, align 8
  store ptr %t22, ptr %v113, align 8
  %t23 = load i32, ptr %v112, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = load ptr, ptr %v113, align 8
  %t26 = load ptr, ptr %t25, align 8
  %t27 = getelementptr inbounds ptr, ptr %t26, i64 0
  %t28 = load ptr, ptr %t27, align 8
  %t29 = call i32 %t28(ptr %t25)
  %t30 = add nsw i32 %t24, %t29
  store i32 %t30, ptr %v112, align 4
  %t31 = load ptr, ptr %v113, align 8
  %t32 = icmp ne ptr %t31, null
  br i1 %t32, label %L5, label %L6
L5:
  %t33 = load ptr, ptr %t31, align 8
  %t34 = getelementptr inbounds ptr, ptr %t33, i64 1
  %t35 = load ptr, ptr %t34, align 8
  %t36 = call ptr %t35(ptr %t31, i32 1)
  br label %L6
L6:
  %t37 = load i32, ptr @"?gone@n0@@3HA", align 4
  %t38 = mul nsw i32 %t37, 100
  %t39 = load i32, ptr %v112, align 4
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v115 = alloca ptr, align 8
  %v116 = alloca i32, align 4
  %v117 = alloca ptr, align 8
  store i32 0, ptr @"?gone@n0@@3HA", align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 80)
  %t1 = call ptr @"??0I@n0@@QEAA@XZ"(ptr %t0, i32 1)
  store ptr %t0, ptr %v115, align 8
  %t2 = load ptr, ptr %v115, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds ptr, ptr %t9, i64 0
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call i32 %t11(ptr %t8)
  store i32 %t12, ptr %v116, align 4
  %t13 = load ptr, ptr %v115, align 8
  %t14 = icmp ne ptr %t13, null
  br i1 %t14, label %L1, label %L2
L1:
  %t15 = load ptr, ptr %t13, align 8
  %t16 = getelementptr inbounds ptr, ptr %t15, i64 1
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call ptr %t17(ptr %t13, i32 1)
  br label %L2
L2:
  %t19 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 80)
  %t20 = call ptr @"??0I@n0@@QEAA@XZ"(ptr %t19, i32 1)
  store ptr null, ptr %m0, align 8
  %t21 = icmp eq ptr %t19, null
  br i1 %t21, label %L4, label %L3
L3:
  %t22 = getelementptr inbounds i8, ptr %t19, i64 16
  %t23 = load ptr, ptr %t22, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %t22, i64 %t26
  store ptr %t27, ptr %m0, align 8
  br label %L4
L4:
  %t28 = load ptr, ptr %m0, align 8
  store ptr %t28, ptr %v117, align 8
  %t29 = load i32, ptr %v116, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = load ptr, ptr %v117, align 8
  %t32 = load ptr, ptr %t31, align 8
  %t33 = getelementptr inbounds ptr, ptr %t32, i64 0
  %t34 = load ptr, ptr %t33, align 8
  %t35 = call i32 %t34(ptr %t31)
  %t36 = add nsw i32 %t30, %t35
  store i32 %t36, ptr %v116, align 4
  %t37 = load ptr, ptr %v117, align 8
  %t38 = icmp ne ptr %t37, null
  br i1 %t38, label %L5, label %L6
L5:
  %t39 = load ptr, ptr %t37, align 8
  %t40 = getelementptr inbounds ptr, ptr %t39, i64 1
  %t41 = load ptr, ptr %t40, align 8
  %t42 = call ptr %t41(ptr %t37, i32 1)
  br label %L6
L6:
  %t43 = load i32, ptr @"?gone@n0@@3HA", align 4
  %t44 = mul nsw i32 %t43, 10
  %t45 = load i32, ptr %v116, align 4
  %t46 = add nsw i32 %t44, %t45
  ret i32 %t46
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v141 = alloca [64 x i8], align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %t0 = call ptr @"??0M@n0@@QEAA@XZ"(ptr %v141, i32 1)
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %v141, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = getelementptr inbounds i8, ptr %v141, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  store ptr %t7, ptr %m0, align 8
  br label %L2
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v142, align 8
  store ptr null, ptr %m1, align 8
  %t9 = icmp eq ptr %v141, null
  br i1 %t9, label %L4, label %L3
L3:
  %t10 = getelementptr inbounds i8, ptr %v141, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  store ptr %t15, ptr %m1, align 8
  br label %L4
L4:
  %t16 = load ptr, ptr %m1, align 8
  store ptr %t16, ptr %v143, align 8
  %t17 = load ptr, ptr %v142, align 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds ptr, ptr %t18, i64 0
  %t20 = load ptr, ptr %t19, align 8
  %t21 = call ptr %t20(ptr %t17)
  %t22 = getelementptr inbounds i8, ptr %t21, i64 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = load ptr, ptr %v143, align 8
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = sext i32 %t27 to i64
  %t29 = getelementptr inbounds i8, ptr %t24, i64 %t28
  %t30 = load ptr, ptr %t29, align 8
  %t31 = getelementptr inbounds ptr, ptr %t30, i64 2
  %t32 = load ptr, ptr %t31, align 8
  %t33 = call ptr %t32(ptr %t29)
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t23, %t35
  %t37 = load ptr, ptr %v142, align 8
  %t38 = load ptr, ptr %t37, align 8
  %t39 = getelementptr inbounds ptr, ptr %t38, i64 1
  %t40 = load ptr, ptr %t39, align 8
  %t41 = call i32 %t40(ptr %t37)
  %t42 = add nsw i32 %t36, %t41
  ret i32 %t42
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v145 = alloca [72 x i8], align 8
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %t0 = call ptr @"??0N@n0@@QEAA@XZ"(ptr %v145, i32 1)
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %v145, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = getelementptr inbounds i8, ptr %v145, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  store ptr %t7, ptr %m0, align 8
  br label %L2
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v146, align 8
  store ptr null, ptr %m1, align 8
  %t9 = icmp eq ptr %v145, null
  br i1 %t9, label %L4, label %L3
L3:
  %t10 = getelementptr inbounds i8, ptr %v145, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  store ptr %t15, ptr %m1, align 8
  br label %L4
L4:
  %t16 = load ptr, ptr %m1, align 8
  store ptr %t16, ptr %v147, align 8
  %t17 = load ptr, ptr %v146, align 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds ptr, ptr %t18, i64 0
  %t20 = load ptr, ptr %t19, align 8
  %t21 = call ptr %t20(ptr %t17)
  %t22 = getelementptr inbounds i8, ptr %t21, i64 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = load ptr, ptr %v147, align 8
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = sext i32 %t27 to i64
  %t29 = getelementptr inbounds i8, ptr %t24, i64 %t28
  %t30 = load ptr, ptr %t29, align 8
  %t31 = getelementptr inbounds ptr, ptr %t30, i64 2
  %t32 = load ptr, ptr %t31, align 8
  %t33 = call ptr %t32(ptr %t29)
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 2
  %t37 = add nsw i32 %t23, %t36
  %t38 = getelementptr inbounds i8, ptr %v145, i64 8
  %t39 = load ptr, ptr %t38, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 4
  %t41 = load i32, ptr %t40, align 4
  %t42 = sext i32 %t41 to i64
  %t43 = getelementptr inbounds i8, ptr %t38, i64 %t42
  %t44 = load ptr, ptr %t43, align 8
  %t45 = getelementptr inbounds ptr, ptr %t44, i64 3
  %t46 = load ptr, ptr %t45, align 8
  %t47 = call ptr %t46(ptr %t43)
  %t48 = getelementptr inbounds i8, ptr %t47, i64 24
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t37, %t49
  %t51 = load ptr, ptr %v146, align 8
  %t52 = load ptr, ptr %t51, align 8
  %t53 = getelementptr inbounds ptr, ptr %t52, i64 0
  %t54 = load ptr, ptr %t53, align 8
  %t55 = call ptr %t54(ptr %t51)
  %t56 = load ptr, ptr %t55, align 8
  %t57 = getelementptr inbounds ptr, ptr %t56, i64 1
  %t58 = load ptr, ptr %t57, align 8
  %t59 = call i32 %t58(ptr %t55)
  %t60 = add nsw i32 %t50, %t59
  ret i32 %t60
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v194 = alloca [104 x i8], align 8
  %v195 = alloca ptr, align 8
  %v196 = alloca ptr, align 8
  %t0 = call ptr @"??0U@n0@@QEAA@XZ"(ptr %v194, i32 1)
  store ptr null, ptr %m0, align 8
  %t1 = icmp eq ptr %v194, null
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr %v194, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %v194, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v195, align 8
  store ptr null, ptr %m1, align 8
  %t8 = icmp eq ptr %v194, null
  br i1 %t8, label %L4, label %L3
L3:
  %t9 = load ptr, ptr %v194, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %v194, i64 %t12
  store ptr %t13, ptr %m1, align 8
  br label %L4
L4:
  %t14 = load ptr, ptr %m1, align 8
  store ptr %t14, ptr %v196, align 8
  %t15 = load ptr, ptr %v195, align 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = getelementptr inbounds ptr, ptr %t16, i64 0
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call i32 %t18(ptr %t15)
  %t20 = mul nsw i32 %t19, 10000
  %t21 = load ptr, ptr %v195, align 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 1
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(ptr %t21)
  %t26 = add nsw i32 %t20, %t25
  %t27 = load ptr, ptr %v196, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  %t29 = load ptr, ptr %t28, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = sext i32 %t31 to i64
  %t33 = getelementptr inbounds i8, ptr %t28, i64 %t32
  %t34 = load ptr, ptr %t33, align 8
  %t35 = getelementptr inbounds ptr, ptr %t34, i64 1
  %t36 = load ptr, ptr %t35, align 8
  %t37 = call i32 %t36(ptr %t33)
  %t38 = add nsw i32 %t26, %t37
  %t39 = getelementptr inbounds i8, ptr %v194, i64 88
  %t40 = getelementptr inbounds i8, ptr %v194, i64 72
  %t41 = getelementptr inbounds i8, ptr %v194, i64 40
  call void @"??1P@n0@@UEAA@XZ"(ptr %t41)
  %t42 = getelementptr inbounds i8, ptr %v194, i64 24
  ret i32 %t38
}

define linkonce_odr dso_local ptr @"??0O@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7O@n0@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 8, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0O@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_8Q@n0@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 56
  %t4 = call ptr @"??0O@n0@@QEAA@XZ"(ptr %t3)
  br label %L2
L2:
  %t5 = call ptr @"??0Z@n0@@QEAA@XZ"(ptr %t0)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 16
  %t7 = call ptr @"??0P@n0@@QEAA@XZ"(ptr %t6, i32 0)
  store ptr @"??_7Q@n0@@6B@", ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7Q@n0@@6BP@1@@", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 24
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %t9, i64 %t13
  store ptr @"??_7Q@n0@@6BO@1@@", ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %t0, i64 24
  %t16 = load ptr, ptr %t15, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = add nsw i64 24, %t19
  %t21 = sub i64 %t20, 56
  %t22 = trunc i64 %t21 to i32
  %t23 = getelementptr inbounds i8, ptr %t0, i64 %t20
  %t24 = getelementptr i8, ptr %t23, i64 -4
  store i32 %t22, ptr %t24, align 4
  %t25 = load ptr, ptr %this.addr, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 40
  store i32 12, ptr %t27, align 4
  %t28 = load ptr, ptr %this.addr, align 8
  ret ptr %t28
}

$"??0Q@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_8C@n0@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 40
  %t4 = call ptr @"??0A@n0@@QEAA@XZ"(ptr %t3)
  br label %L2
L2:
  %t5 = call ptr @"??0B@n0@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7C@n0@@6BB@1@@", ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t0, i64 24
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  store ptr @"??_7C@n0@@6BA@1@@", ptr %t11, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 32
  store i32 100, ptr %t14, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0C@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_8E@n0@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 56
  %t4 = call ptr @"??0A@n0@@QEAA@XZ"(ptr %t3)
  br label %L2
L2:
  %t5 = call ptr @"??0B@n0@@QEAA@XZ"(ptr %t0)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 24
  %t7 = call ptr @"??0D@n0@@QEAA@XZ"(ptr %t6, i32 0)
  store ptr @"??_7E@n0@@6BB@1@@", ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t0, i64 24
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  store ptr @"??_7E@n0@@6BD@1@@", ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %t0, i64 24
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 24, %t18
  %t20 = sub i64 %t19, 56
  %t21 = trunc i64 %t20 to i32
  %t22 = getelementptr inbounds i8, ptr %t0, i64 %t19
  %t23 = getelementptr i8, ptr %t22, i64 -4
  store i32 %t21, ptr %t23, align 4
  %t24 = load ptr, ptr %this.addr, align 8
  %t25 = load ptr, ptr %this.addr, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 40
  store i32 5, ptr %t26, align 4
  %t27 = load ptr, ptr %this.addr, align 8
  ret ptr %t27
}

$"??0E@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@B@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?f@B@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0X@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8X@n0@@7B01@@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 40
  store ptr @"??_8X@n0@@7BW@1@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  %t4 = call ptr @"??0V@n0@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 40
  %t6 = call ptr @"??0W@n0@@QEAA@XZ"(ptr %t5, i32 0)
  br label %L2
L2:
  %t7 = load ptr, ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t0, i64 %t10
  store ptr @"??_7X@n0@@6B@", ptr %t11, align 8
  %t12 = load ptr, ptr %t0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 0, %t15
  %t17 = sub i64 %t16, 24
  %t18 = trunc i64 %t17 to i32
  %t19 = getelementptr inbounds i8, ptr %t0, i64 %t16
  %t20 = getelementptr i8, ptr %t19, i64 -4
  store i32 %t18, ptr %t20, align 4
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  store i32 300, ptr %t23, align 4
  %t24 = load i32, ptr @"?seen@n0@@3HA", align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %m0, align 8
  %t27 = icmp eq ptr %t26, null
  br i1 %t27, label %L4, label %L3
L3:
  %t28 = load ptr, ptr %t26, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = sext i32 %t30 to i64
  %t32 = getelementptr inbounds i8, ptr %t26, i64 %t31
  store ptr %t32, ptr %m0, align 8
  br label %L4
L4:
  %t33 = load ptr, ptr %m0, align 8
  %t34 = call i32 @"?call@W@n0@@SAHPEAUV@2@@Z"(ptr %t33)
  %t35 = add nsw i32 %t25, %t34
  store i32 %t35, ptr @"?seen@n0@@3HA", align 4
  %t36 = load ptr, ptr %this.addr, align 8
  ret ptr %t36
}

$"??0X@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Y@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8Y@n0@@7BX@1@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 72
  store ptr @"??_8Y@n0@@7BW@1@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 56
  %t5 = call ptr @"??0V@n0@@QEAA@XZ"(ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 72
  %t7 = call ptr @"??0W@n0@@QEAA@XZ"(ptr %t6, i32 0)
  br label %L2
L2:
  %t8 = getelementptr inbounds i8, ptr %t0, i64 8
  %t9 = call ptr @"??0X@n0@@QEAA@XZ"(ptr %t8, i32 0)
  store ptr @"??_7Y@n0@@6B01@@", ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t0, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  store ptr @"??_7Y@n0@@6BX@1@@", ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %t0, i64 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = add nsw i64 8, %t20
  %t22 = sub i64 %t21, 56
  %t23 = trunc i64 %t22 to i32
  %t24 = getelementptr inbounds i8, ptr %t0, i64 %t21
  %t25 = getelementptr i8, ptr %t24, i64 -4
  store i32 %t23, ptr %t25, align 4
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 24
  %t29 = sext i32 4 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  store i32 9, ptr %t31, align 4
  %t32 = load ptr, ptr %this.addr, align 8
  ret ptr %t32
}

$"??0Y@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0H@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_8H@n0@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 40
  %t4 = call ptr @"??0F@n0@@QEAA@XZ"(ptr %t3)
  br label %L2
L2:
  %t5 = call ptr @"??0G@n0@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7H@n0@@6BG@1@@", ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t0, i64 16
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  store ptr @"??_7H@n0@@6BF@1@@", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %t0, i64 16
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = add nsw i64 16, %t16
  %t18 = sub i64 %t17, 40
  %t19 = trunc i64 %t18 to i32
  %t20 = getelementptr inbounds i8, ptr %t0, i64 %t17
  %t21 = getelementptr i8, ptr %t20, i64 -4
  store i32 %t19, ptr %t21, align 4
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = load ptr, ptr %this.addr, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 24
  store i32 3, ptr %t24, align 4
  %t25 = load ptr, ptr %this.addr, align 8
  ret ptr %t25
}

$"??0H@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0I@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_8I@n0@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 48
  %t4 = call ptr @"??0F@n0@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 64
  %t6 = call ptr @"??0G@n0@@QEAA@XZ"(ptr %t5)
  br label %L2
L2:
  %t7 = call ptr @"??0H@n0@@QEAA@XZ"(ptr %t0, i32 0)
  store ptr @"??_7I@n0@@6BG@1@@", ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t0, i64 16
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  store ptr @"??_7I@n0@@6BF@1@@", ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %t0, i64 16
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t14, i64 %t18
  store ptr @"??_7I@n0@@6B@", ptr %t19, align 8
  %t20 = getelementptr inbounds i8, ptr %t0, i64 16
  %t21 = load ptr, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = add nsw i64 16, %t24
  %t26 = sub i64 %t25, 48
  %t27 = trunc i64 %t26 to i32
  %t28 = getelementptr inbounds i8, ptr %t0, i64 %t25
  %t29 = getelementptr i8, ptr %t28, i64 -4
  store i32 %t27, ptr %t29, align 4
  %t30 = load ptr, ptr %this.addr, align 8
  %t31 = load ptr, ptr %this.addr, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 32
  store i32 4, ptr %t32, align 4
  %t33 = load ptr, ptr %this.addr, align 8
  ret ptr %t33
}

$"??0I@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8M@n0@@7B01@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 48
  store ptr @"??_8M@n0@@7BL@1@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 32
  %t5 = call ptr @"??0K@n0@@QEAA@XZ"(ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 48
  %t7 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %t6, i32 0)
  br label %L2
L2:
  store ptr @"??_7M@n0@@6B01@@", ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t0, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  store ptr @"??_7M@n0@@6BL@1@@", ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %t0, i64 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = add nsw i64 8, %t18
  %t20 = sub i64 %t19, 32
  %t21 = trunc i64 %t20 to i32
  %t22 = getelementptr inbounds i8, ptr %t0, i64 %t19
  %t23 = getelementptr i8, ptr %t22, i64 -4
  store i32 %t21, ptr %t23, align 4
  %t24 = load ptr, ptr %this.addr, align 8
  %t25 = load ptr, ptr %this.addr, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 16
  store i32 600, ptr %t26, align 4
  %t27 = load ptr, ptr %this.addr, align 8
  ret ptr %t27
}

$"??0M@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0N@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8N@n0@@7BM@1@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 56
  store ptr @"??_8N@n0@@7BL@1@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 40
  %t5 = call ptr @"??0K@n0@@QEAA@XZ"(ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 56
  %t7 = call ptr @"??0L@n0@@QEAA@XZ"(ptr %t6, i32 0)
  br label %L2
L2:
  %t8 = call ptr @"??0M@n0@@QEAA@XZ"(ptr %t0, i32 0)
  store ptr @"??_7N@n0@@6BM@1@@", ptr %t0, align 8
  %t9 = getelementptr inbounds i8, ptr %t0, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %t9, i64 %t13
  store ptr @"??_7N@n0@@6BL@1@@", ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %t0, i64 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = add nsw i64 8, %t19
  %t21 = sub i64 %t20, 40
  %t22 = trunc i64 %t21 to i32
  %t23 = getelementptr inbounds i8, ptr %t0, i64 %t20
  %t24 = getelementptr i8, ptr %t23, i64 -4
  store i32 %t22, ptr %t24, align 4
  %t25 = load ptr, ptr %this.addr, align 8
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 24
  store i32 6000, ptr %t27, align 4
  %t28 = load ptr, ptr %this.addr, align 8
  ret ptr %t28
}

$"??0N@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0U@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8U@n0@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 48
  store ptr @"??_8U@n0@@7BR@1@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 72
  store ptr @"??_8U@n0@@7BS@1@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 88
  store ptr @"??_8U@n0@@7BT@1@@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 24
  %t6 = call ptr @"??0O@n0@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t0, i64 40
  %t8 = call ptr @"??0R@n0@@QEAA@XZ"(ptr %t7, i32 0)
  %t9 = getelementptr inbounds i8, ptr %t0, i64 72
  %t10 = call ptr @"??0S@n0@@QEAA@XZ"(ptr %t9, i32 0)
  %t11 = getelementptr inbounds i8, ptr %t0, i64 88
  %t12 = call ptr @"??0T@n0@@QEAA@XZ"(ptr %t11, i32 0)
  br label %L2
L2:
  %t13 = load ptr, ptr %t0, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %t0, i64 %t16
  store ptr @"??_7U@n0@@6B@", ptr %t17, align 8
  %t18 = load ptr, ptr %t0, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr %t0, i64 %t21
  store ptr @"??_7U@n0@@6BP@1@@", ptr %t22, align 8
  %t23 = load ptr, ptr %t0, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = add nsw i64 0, %t26
  %t28 = sub i64 %t27, 24
  %t29 = trunc i64 %t28 to i32
  %t30 = getelementptr inbounds i8, ptr %t0, i64 %t27
  %t31 = getelementptr i8, ptr %t30, i64 -4
  store i32 %t29, ptr %t31, align 4
  %t32 = load ptr, ptr %this.addr, align 8
  %t33 = load ptr, ptr %this.addr, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  store i32 4, ptr %t34, align 4
  %t35 = load ptr, ptr %this.addr, align 8
  ret ptr %t35
}

$"??0U@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Z@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Z@n0@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 11, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Z@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0P@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8P@n0@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  %t4 = call ptr @"??0O@n0@@QEAA@XZ"(ptr %t3)
  br label %L2
L2:
  store ptr @"??_7P@n0@@6B01@@", ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t5, i64 %t9
  store ptr @"??_7P@n0@@6BO@1@@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %t0, i64 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = add nsw i64 8, %t15
  %t17 = sub i64 %t16, 32
  %t18 = trunc i64 %t17 to i32
  %t19 = getelementptr inbounds i8, ptr %t0, i64 %t16
  %t20 = getelementptr i8, ptr %t19, i64 -4
  store i32 %t18, ptr %t20, align 4
  %t21 = load ptr, ptr %this.addr, align 8
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 16
  store i32 80, ptr %t23, align 4
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??0P@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@n0@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0A@n0@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7B@n0@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  store i32 10, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8D@n0@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  %t3 = call ptr @"??0A@n0@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7D@n0@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 0, %t12
  %t14 = sub i64 %t13, 24
  %t15 = trunc i64 %t14 to i32
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t13
  %t17 = getelementptr i8, ptr %t16, i64 -4
  store i32 %t15, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store i32 1000, ptr %t20, align 4
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0D@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0V@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7V@n0@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0V@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0W@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8W@n0@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  %t3 = call ptr @"??0V@n0@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7W@n0@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 0, %t12
  %t14 = sub i64 %t13, 24
  %t15 = trunc i64 %t14 to i32
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t13
  %t17 = getelementptr i8, ptr %t16, i64 -4
  store i32 %t15, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store i32 20, ptr %t20, align 4
  %t21 = load i32, ptr @"?seen@n0@@3HA", align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %m0, align 8
  %t24 = icmp eq ptr %t23, null
  br i1 %t24, label %L4, label %L3
L3:
  %t25 = load ptr, ptr %t23, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = sext i32 %t27 to i64
  %t29 = getelementptr inbounds i8, ptr %t23, i64 %t28
  store ptr %t29, ptr %m0, align 8
  br label %L4
L4:
  %t30 = load ptr, ptr %m0, align 8
  %t31 = call i32 @"?call@W@n0@@SAHPEAUV@2@@Z"(ptr %t30)
  %t32 = add nsw i32 %t22, %t31
  store i32 %t32, ptr @"?seen@n0@@3HA", align 4
  %t33 = load ptr, ptr %this.addr, align 8
  ret ptr %t33
}

$"??0W@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?call@W@n0@@SAHPEAUV@2@@Z"(ptr %a0) comdat {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

$"?call@W@n0@@SAHPEAUV@2@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7F@n0@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0F@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0G@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7G@n0@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0G@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@n0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7K@n0@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 6, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0K@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8L@n0@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  %t3 = call ptr @"??0K@n0@@QEAA@XZ"(ptr %t2)
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7L@n0@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 0, %t12
  %t14 = sub i64 %t13, 24
  %t15 = trunc i64 %t14 to i32
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t13
  %t17 = getelementptr i8, ptr %t16, i64 -4
  store i32 %t15, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store i32 60, ptr %t20, align 4
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0L@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr @"??_8R@n0@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 40
  %t4 = call ptr @"??0O@n0@@QEAA@XZ"(ptr %t3)
  br label %L2
L2:
  %t5 = call ptr @"??0P@n0@@QEAA@XZ"(ptr %t0, i32 0)
  store ptr @"??_7R@n0@@6BP@1@@", ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t0, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t6, i64 %t10
  store ptr @"??_7R@n0@@6B@", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %t0, i64 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = add nsw i64 8, %t16
  %t18 = sub i64 %t17, 40
  %t19 = trunc i64 %t18 to i32
  %t20 = getelementptr inbounds i8, ptr %t0, i64 %t17
  %t21 = getelementptr i8, ptr %t20, i64 -4
  store i32 %t19, ptr %t21, align 4
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = load ptr, ptr %this.addr, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 24
  store i32 800, ptr %t24, align 4
  %t25 = load ptr, ptr %this.addr, align 8
  ret ptr %t25
}

$"??0R@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8S@n0@@7B01@@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 48
  store ptr @"??_8S@n0@@7BR@1@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  %t4 = call ptr @"??0O@n0@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 40
  %t6 = call ptr @"??0R@n0@@QEAA@XZ"(ptr %t5, i32 0)
  br label %L2
L2:
  %t7 = load ptr, ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t0, i64 %t10
  store ptr @"??_7S@n0@@6B@", ptr %t11, align 8
  %t12 = load ptr, ptr %t0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t15
  store ptr @"??_7S@n0@@6BP@1@@", ptr %t16, align 8
  %t17 = load ptr, ptr %t0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = add nsw i64 0, %t20
  %t22 = sub i64 %t21, 24
  %t23 = trunc i64 %t22 to i32
  %t24 = getelementptr inbounds i8, ptr %t0, i64 %t21
  %t25 = getelementptr i8, ptr %t24, i64 -4
  store i32 %t23, ptr %t25, align 4
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  store i32 8000, ptr %t28, align 4
  %t29 = load ptr, ptr %this.addr, align 8
  ret ptr %t29
}

$"??0S@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@n0@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8T@n0@@7B01@@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 48
  store ptr @"??_8T@n0@@7BR@1@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 24
  %t4 = call ptr @"??0O@n0@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t0, i64 40
  %t6 = call ptr @"??0R@n0@@QEAA@XZ"(ptr %t5, i32 0)
  br label %L2
L2:
  %t7 = load ptr, ptr %t0, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t0, i64 %t10
  store ptr @"??_7T@n0@@6B@", ptr %t11, align 8
  %t12 = load ptr, ptr %t0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t15
  store ptr @"??_7T@n0@@6BP@1@@", ptr %t16, align 8
  %t17 = load ptr, ptr %t0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = add nsw i64 0, %t20
  %t22 = sub i64 %t21, 24
  %t23 = trunc i64 %t22 to i32
  %t24 = getelementptr inbounds i8, ptr %t0, i64 %t21
  %t25 = getelementptr i8, ptr %t24, i64 -4
  store i32 %t23, ptr %t25, align 4
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %this.addr, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  store i32 3, ptr %t28, align 4
  %t29 = load ptr, ptr %this.addr, align 8
  ret ptr %t29
}

$"??0T@n0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?g@P@n0@@$R4BI@7PPPPPPPM@DA@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -24
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 8
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 48
  %t1 = tail call i32 @"?g@P@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@P@n0@@$R4BI@7PPPPPPPM@DA@EAAHXZ" = comdat any

@"??_7AA@n0@@6BO@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@O@n0@@UEAAHXZ", ptr @"?g@P@n0@@$R4BI@7PPPPPPPM@DA@EAAHXZ"], comdat, align 8

$"??_7AA@n0@@6BO@1@@" = comdat any

@"??_7AA@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Q@n0@@UEAAHXZ"], comdat, align 8

$"??_7AA@n0@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_EAA@n0@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GAA@n0@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EAA@n0@@WBA@EAAPEAXI@Z" = comdat any

@"??_7AA@n0@@6BP@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_EAA@n0@@WBA@EAAPEAXI@Z"], comdat, align 8

$"??_7AA@n0@@6BP@1@@" = comdat any

@"??_7P@n0@@6B01@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GP@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7P@n0@@6B01@@" = comdat any

define linkonce_odr dso_local i32 @"?g@P@n0@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?g@P@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@P@n0@@$4PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7P@n0@@6BO@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@O@n0@@UEAAHXZ", ptr @"?g@P@n0@@$4PPPPPPPM@A@EAAHXZ"], comdat, align 8

$"??_7P@n0@@6BO@1@@" = comdat any

@"??_7O@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@O@n0@@UEAAHXZ", ptr @"?g@O@n0@@UEAAHXZ"], comdat, align 8

$"??_7O@n0@@6B@" = comdat any

@"??_7Q@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Q@n0@@UEAAHXZ"], comdat, align 8

$"??_7Q@n0@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_EQ@n0@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GQ@n0@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EQ@n0@@WBA@EAAPEAXI@Z" = comdat any

@"??_7Q@n0@@6BP@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_EQ@n0@@WBA@EAAPEAXI@Z"], comdat, align 8

$"??_7Q@n0@@6BP@1@@" = comdat any

define linkonce_odr dso_local i32 @"?g@P@n0@@$4PPPPPPPM@7EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 -8
  %t1 = tail call i32 @"?g@P@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@P@n0@@$4PPPPPPPM@7EAAHXZ" = comdat any

@"??_7Q@n0@@6BO@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@O@n0@@UEAAHXZ", ptr @"?g@P@n0@@$4PPPPPPPM@7EAAHXZ"], comdat, align 8

$"??_7Q@n0@@6BO@1@@" = comdat any

@"??_7C@n0@@6BB@1@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?f@B@n0@@UEAAHXZ", ptr @"?g@A@n0@@UEAAHXZ", ptr @"?h@C@n0@@UEAAHXZ"], comdat, align 8

$"??_7C@n0@@6BB@1@@" = comdat any

@"??_7C@n0@@6BA@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@A@n0@@UEAAHXZ", ptr @"?g@A@n0@@UEAAHXZ"], comdat, align 8

$"??_7C@n0@@6BA@1@@" = comdat any

@"??_7E@n0@@6BB@1@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?f@B@n0@@UEAAHXZ", ptr @"?g@A@n0@@UEAAHXZ", ptr @"?h@E@n0@@UEAAHXZ"], comdat, align 8

$"??_7E@n0@@6BB@1@@" = comdat any

define linkonce_odr dso_local i32 @"?g@D@n0@@$4PPPPPPPM@7EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 -8
  %t1 = tail call i32 @"?g@D@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@D@n0@@$4PPPPPPPM@7EAAHXZ" = comdat any

@"??_7E@n0@@6BD@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@A@n0@@UEAAHXZ", ptr @"?g@D@n0@@$4PPPPPPPM@7EAAHXZ"], comdat, align 8

$"??_7E@n0@@6BD@1@@" = comdat any

define linkonce_odr dso_local i32 @"?f@W@n0@@$R4BI@7PPPPPPPM@BI@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -24
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 8
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 24
  %t1 = tail call i32 @"?f@W@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@W@n0@@$R4BI@7PPPPPPPM@BI@EAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@X@n0@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?g@X@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@X@n0@@$4PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7X@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@W@n0@@$R4BI@7PPPPPPPM@BI@EAAHXZ", ptr @"?g@X@n0@@$4PPPPPPPM@A@EAAHXZ"], comdat, align 8

$"??_7X@n0@@6B@" = comdat any

@"??_7Y@n0@@6B01@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?last@Y@n0@@UEAAHXZ"], comdat, align 8

$"??_7Y@n0@@6B01@@" = comdat any

define linkonce_odr dso_local i32 @"?f@W@n0@@$R4DA@7PPPPPPPM@BI@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -48
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 8
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 24
  %t1 = tail call i32 @"?f@W@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@W@n0@@$R4DA@7PPPPPPPM@BI@EAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@X@n0@@$4PPPPPPPM@BI@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 -24
  %t1 = tail call i32 @"?g@X@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@X@n0@@$4PPPPPPPM@BI@EAAHXZ" = comdat any

@"??_7Y@n0@@6BX@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@W@n0@@$R4DA@7PPPPPPPM@BI@EAAHXZ", ptr @"?g@X@n0@@$4PPPPPPPM@BI@EAAHXZ"], comdat, align 8

$"??_7Y@n0@@6BX@1@@" = comdat any

@"??_7H@n0@@6BG@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?two@G@n0@@UEAAHXZ", ptr @"??_GH@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7H@n0@@6BG@1@@" = comdat any

define linkonce_odr dso_local i32 @"?one@H@n0@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?one@H@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?one@H@n0@@$4PPPPPPPM@A@EAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??_EH@n0@@$4PPPPPPPM@CI@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 -40
  %t1 = tail call ptr @"??_GH@n0@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EH@n0@@$4PPPPPPPM@CI@EAAPEAXI@Z" = comdat any

@"??_7H@n0@@6BF@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?one@H@n0@@$4PPPPPPPM@A@EAAHXZ", ptr @"??_EH@n0@@$4PPPPPPPM@CI@EAAPEAXI@Z"], comdat, align 8

$"??_7H@n0@@6BF@1@@" = comdat any

@"??_7I@n0@@6BG@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?two@G@n0@@UEAAHXZ", ptr @"??_GI@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7I@n0@@6BG@1@@" = comdat any

define linkonce_odr dso_local i32 @"?one@H@n0@@$4PPPPPPPM@7EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 -8
  %t1 = tail call i32 @"?one@H@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?one@H@n0@@$4PPPPPPPM@7EAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??_EI@n0@@$4PPPPPPPM@DA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 -48
  %t1 = tail call ptr @"??_GI@n0@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EI@n0@@$4PPPPPPPM@DA@EAAPEAXI@Z" = comdat any

@"??_7I@n0@@6BF@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?one@H@n0@@$4PPPPPPPM@7EAAHXZ", ptr @"??_EI@n0@@$4PPPPPPPM@DA@EAAPEAXI@Z"], comdat, align 8

$"??_7I@n0@@6BF@1@@" = comdat any

define linkonce_odr dso_local ptr @"??_EI@n0@@WEA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -64
  %t1 = tail call ptr @"??_GI@n0@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EI@n0@@WEA@EAAPEAXI@Z" = comdat any

@"??_7I@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?two@G@n0@@UEAAHXZ", ptr @"??_EI@n0@@WEA@EAAPEAXI@Z"], comdat, align 8

$"??_7I@n0@@6B@" = comdat any

@"??_7M@n0@@6B01@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@M@n0@@UEAAHXZ"], comdat, align 8

$"??_7M@n0@@6B01@@" = comdat any

define linkonce_odr dso_local ptr @"?self@L@n0@@$R4BI@7PPPPPPPM@BI@EAAPEAUK@2@XZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -24
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 8
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 24
  %t1 = call ptr @"?self@L@n0@@UEAAPEAU12@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r1 = getelementptr inbounds i8, ptr %t1, i64 0
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
L2:
  ret ptr null
}

$"?self@L@n0@@$R4BI@7PPPPPPPM@BI@EAAPEAUK@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"?pure@L@n0@@$R4BI@7PPPPPPPM@BI@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -24
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 8
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 24
  %t1 = tail call i32 @"?pure@L@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?pure@L@n0@@$R4BI@7PPPPPPPM@BI@EAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?self@L@n0@@$R4BI@7PPPPPPPM@BI@EAAPEAU12@XZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -24
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 8
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 24
  %t1 = tail call ptr @"?self@L@n0@@UEAAPEAU12@XZ"(ptr %t0)
  ret ptr %t1
}

$"?self@L@n0@@$R4BI@7PPPPPPPM@BI@EAAPEAU12@XZ" = comdat any

@"??_7M@n0@@6BL@1@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?self@L@n0@@$R4BI@7PPPPPPPM@BI@EAAPEAUK@2@XZ", ptr @"?pure@L@n0@@$R4BI@7PPPPPPPM@BI@EAAHXZ", ptr @"?self@L@n0@@$R4BI@7PPPPPPPM@BI@EAAPEAU12@XZ"], comdat, align 8

$"??_7M@n0@@6BL@1@@" = comdat any

@"??_7N@n0@@6BM@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?id@M@n0@@UEAAHXZ"], comdat, align 8

$"??_7N@n0@@6BM@1@@" = comdat any

define linkonce_odr dso_local ptr @"?self@N@n0@@$4PPPPPPPM@A@EAAPEAUK@2@XZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = call ptr @"?self@N@n0@@UEAAPEAU12@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r1 = getelementptr inbounds i8, ptr %t1, i64 8
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
L2:
  ret ptr null
}

$"?self@N@n0@@$4PPPPPPPM@A@EAAPEAUK@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"?pure@L@n0@@$R4CA@7PPPPPPPM@BI@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -32
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 8
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 24
  %t1 = tail call i32 @"?pure@L@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?pure@L@n0@@$R4CA@7PPPPPPPM@BI@EAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?self@N@n0@@$4PPPPPPPM@A@EAAPEAUL@2@XZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = call ptr @"?self@N@n0@@UEAAPEAU12@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r1 = getelementptr inbounds i8, ptr %t1, i64 8
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 8
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
L2:
  ret ptr null
}

$"?self@N@n0@@$4PPPPPPPM@A@EAAPEAUL@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?self@N@n0@@$4PPPPPPPM@A@EAAPEAU12@XZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"?self@N@n0@@UEAAPEAU12@XZ"(ptr %t0)
  ret ptr %t1
}

$"?self@N@n0@@$4PPPPPPPM@A@EAAPEAU12@XZ" = comdat any

@"??_7N@n0@@6BL@1@@" = linkonce_odr dso_local unnamed_addr constant [4 x ptr] [ptr @"?self@N@n0@@$4PPPPPPPM@A@EAAPEAUK@2@XZ", ptr @"?pure@L@n0@@$R4CA@7PPPPPPPM@BI@EAAHXZ", ptr @"?self@N@n0@@$4PPPPPPPM@A@EAAPEAUL@2@XZ", ptr @"?self@N@n0@@$4PPPPPPPM@A@EAAPEAU12@XZ"], comdat, align 8

$"??_7N@n0@@6BL@1@@" = comdat any

define linkonce_odr dso_local i32 @"?f@U@n0@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?f@U@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@U@n0@@$4PPPPPPPM@A@EAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@S@n0@@$R4BI@M@PPPPPPPM@BI@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -24
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 12
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 24
  %t1 = tail call i32 @"?g@S@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@S@n0@@$R4BI@M@PPPPPPPM@BI@EAAHXZ" = comdat any

@"??_7U@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@U@n0@@$4PPPPPPPM@A@EAAHXZ", ptr @"?g@S@n0@@$R4BI@M@PPPPPPPM@BI@EAAHXZ"], comdat, align 8

$"??_7U@n0@@6B@" = comdat any

@"??_7U@n0@@6BP@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GU@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7U@n0@@6BP@1@@" = comdat any

@"??_7Z@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?h@Z@n0@@UEAAHXZ"], comdat, align 8

$"??_7Z@n0@@6B@" = comdat any

@"??_7A@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@A@n0@@UEAAHXZ", ptr @"?g@A@n0@@UEAAHXZ"], comdat, align 8

$"??_7A@n0@@6B@" = comdat any

@"??_7B@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@B@n0@@UEAAHXZ", ptr @"?g@A@n0@@UEAAHXZ"], comdat, align 8

$"??_7B@n0@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?g@D@n0@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?g@D@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@D@n0@@$4PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7D@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@A@n0@@UEAAHXZ", ptr @"?g@D@n0@@$4PPPPPPPM@A@EAAHXZ"], comdat, align 8

$"??_7D@n0@@6B@" = comdat any

@"??_7V@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@V@n0@@UEAAHXZ", ptr @"?g@V@n0@@UEAAHXZ"], comdat, align 8

$"??_7V@n0@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@W@n0@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?f@W@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@W@n0@@$4PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7W@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@W@n0@@$4PPPPPPPM@A@EAAHXZ", ptr @"?g@V@n0@@UEAAHXZ"], comdat, align 8

$"??_7W@n0@@6B@" = comdat any

@"??_7F@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?one@F@n0@@UEAAHXZ", ptr @"??_GF@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7F@n0@@6B@" = comdat any

@"??_7G@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?two@G@n0@@UEAAHXZ", ptr @"??_GG@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7G@n0@@6B@" = comdat any

@"??_7K@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?self@K@n0@@UEAAPEAU12@XZ", ptr @"_purecall"], comdat, align 8

$"??_7K@n0@@6B@" = comdat any

define linkonce_odr dso_local ptr @"?self@L@n0@@$4PPPPPPPM@A@EAAPEAUK@2@XZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = call ptr @"?self@L@n0@@UEAAPEAU12@XZ"(ptr %t0)
  %r0 = icmp eq ptr %t1, null
  br i1 %r0, label %L2, label %L1
L1:
  %r1 = getelementptr inbounds i8, ptr %t1, i64 0
  %r2 = load ptr, ptr %r1, align 8
  %r3 = getelementptr inbounds i8, ptr %r2, i64 4
  %r4 = load i32, ptr %r3, align 4
  %r5 = sext i32 %r4 to i64
  %r6 = getelementptr inbounds i8, ptr %r1, i64 %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 0
  ret ptr %r7
L2:
  ret ptr null
}

$"?self@L@n0@@$4PPPPPPPM@A@EAAPEAUK@2@XZ" = comdat any

define linkonce_odr dso_local i32 @"?pure@L@n0@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?pure@L@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?pure@L@n0@@$4PPPPPPPM@A@EAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?self@L@n0@@$4PPPPPPPM@A@EAAPEAU12@XZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"?self@L@n0@@UEAAPEAU12@XZ"(ptr %t0)
  ret ptr %t1
}

$"?self@L@n0@@$4PPPPPPPM@A@EAAPEAU12@XZ" = comdat any

@"??_7L@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?self@L@n0@@$4PPPPPPPM@A@EAAPEAUK@2@XZ", ptr @"?pure@L@n0@@$4PPPPPPPM@A@EAAHXZ", ptr @"?self@L@n0@@$4PPPPPPPM@A@EAAPEAU12@XZ"], comdat, align 8

$"??_7L@n0@@6B@" = comdat any

@"??_7R@n0@@6BP@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GR@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7R@n0@@6BP@1@@" = comdat any

@"??_7R@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@O@n0@@UEAAHXZ", ptr @"?g@P@n0@@$4PPPPPPPM@7EAAHXZ"], comdat, align 8

$"??_7R@n0@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?g@S@n0@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?g@S@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@S@n0@@$4PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7S@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@O@n0@@UEAAHXZ", ptr @"?g@S@n0@@$4PPPPPPPM@A@EAAHXZ"], comdat, align 8

$"??_7S@n0@@6B@" = comdat any

@"??_7S@n0@@6BP@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GS@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7S@n0@@6BP@1@@" = comdat any

define linkonce_odr dso_local i32 @"?g@P@n0@@$R4BI@7PPPPPPPM@CA@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %b0 = getelementptr inbounds i8, ptr %d3, i64 -24
  %b1 = load ptr, ptr %b0, align 8
  %b2 = getelementptr inbounds i8, ptr %b1, i64 8
  %b3 = load i32, ptr %b2, align 4
  %b4 = sext i32 %b3 to i64
  %b5 = getelementptr inbounds i8, ptr %b0, i64 %b4
  %t0 = getelementptr i8, ptr %b5, i64 32
  %t1 = tail call i32 @"?g@P@n0@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?g@P@n0@@$R4BI@7PPPPPPPM@CA@EAAHXZ" = comdat any

@"??_7T@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@O@n0@@UEAAHXZ", ptr @"?g@P@n0@@$R4BI@7PPPPPPPM@CA@EAAHXZ"], comdat, align 8

$"??_7T@n0@@6B@" = comdat any

@"??_7T@n0@@6BP@1@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GT@n0@@UEAAPEAXI@Z"], comdat, align 8

$"??_7T@n0@@6BP@1@@" = comdat any

define linkonce_odr dso_local ptr @"??0Y@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Y@n0@@7BX@1@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 72
  store ptr @"??_8Y@n0@@7BW@1@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 56
  %t3 = getelementptr inbounds i8, ptr %other, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %t8, i64 16, i1 false)
  store ptr @"??_7V@n0@@6B@", ptr %t2, align 8
  %t9 = getelementptr inbounds i8, ptr %this, i64 72
  %t10 = getelementptr inbounds i8, ptr %other, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  %t16 = call ptr @"??0W@n0@@QEAA@AEBU01@@Z"(ptr %t9, ptr %t15, i32 0)
  br label %L2
L2:
  %t17 = getelementptr inbounds i8, ptr %this, i64 8
  %t18 = getelementptr inbounds i8, ptr %other, i64 8
  %t19 = call ptr @"??0X@n0@@QEAA@AEBU01@@Z"(ptr %t17, ptr %t18, i32 0)
  store ptr @"??_7Y@n0@@6B01@@", ptr %this, align 8
  %t20 = getelementptr inbounds i8, ptr %this, i64 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = getelementptr inbounds i8, ptr %t20, i64 %t24
  store ptr @"??_7Y@n0@@6BX@1@@", ptr %t25, align 8
  %t26 = getelementptr inbounds i8, ptr %this, i64 8
  %t27 = load ptr, ptr %t26, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = add nsw i64 8, %t30
  %t32 = sub i64 %t31, 56
  %t33 = trunc i64 %t32 to i32
  %t34 = getelementptr inbounds i8, ptr %this, i64 %t31
  %t35 = getelementptr i8, ptr %t34, i64 -4
  store i32 %t33, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %this, i64 24
  %t37 = getelementptr inbounds i8, ptr %other, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t36, ptr align 4 %t37, i64 20, i1 false)
  store ptr @"??_7Y@n0@@6B01@@", ptr %this, align 8
  %t38 = getelementptr inbounds i8, ptr %this, i64 8
  %t39 = load ptr, ptr %t38, align 8
  %t40 = getelementptr inbounds i8, ptr %t39, i64 4
  %t41 = load i32, ptr %t40, align 4
  %t42 = sext i32 %t41 to i64
  %t43 = getelementptr inbounds i8, ptr %t38, i64 %t42
  store ptr @"??_7Y@n0@@6BX@1@@", ptr %t43, align 8
  %t44 = getelementptr inbounds i8, ptr %this, i64 8
  %t45 = load ptr, ptr %t44, align 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = sext i32 %t47 to i64
  %t49 = add nsw i64 8, %t48
  %t50 = sub i64 %t49, 56
  %t51 = trunc i64 %t50 to i32
  %t52 = getelementptr inbounds i8, ptr %this, i64 %t49
  %t53 = getelementptr i8, ptr %t52, i64 -4
  store i32 %t51, ptr %t53, align 4
  ret ptr %this
}

$"??0Y@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8W@n0@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t0, ptr align 8 %t5, i64 16, i1 false)
  store ptr @"??_7V@n0@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7W@n0@@6B@", ptr %t10, align 8
  %t11 = load ptr, ptr %this, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = add nsw i64 0, %t14
  %t16 = sub i64 %t15, 24
  %t17 = trunc i64 %t16 to i32
  %t18 = getelementptr inbounds i8, ptr %this, i64 %t15
  %t19 = getelementptr i8, ptr %t18, i64 -4
  store i32 %t17, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %this, i64 8
  %t21 = getelementptr inbounds i8, ptr %other, i64 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %t20, align 4
  %t23 = load ptr, ptr %this, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %this, i64 %t26
  store ptr @"??_7W@n0@@6B@", ptr %t27, align 8
  %t28 = load ptr, ptr %this, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = sext i32 %t30 to i64
  %t32 = add nsw i64 0, %t31
  %t33 = sub i64 %t32, 24
  %t34 = trunc i64 %t33 to i32
  %t35 = getelementptr inbounds i8, ptr %this, i64 %t32
  %t36 = getelementptr i8, ptr %t35, i64 -4
  store i32 %t34, ptr %t36, align 4
  ret ptr %this
}

$"??0W@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@n0@@QEAA@AEBU01@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8X@n0@@7B01@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_8X@n0@@7BW@1@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  %t2 = load ptr, ptr %other, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %other, i64 %t5
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t6, i64 16, i1 false)
  store ptr @"??_7V@n0@@6B@", ptr %t1, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 40
  %t8 = load ptr, ptr %other, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %other, i64 %t11
  %t13 = call ptr @"??0W@n0@@QEAA@AEBU01@@Z"(ptr %t7, ptr %t12, i32 0)
  br label %L2
L2:
  %t14 = load ptr, ptr %this, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %this, i64 %t17
  store ptr @"??_7X@n0@@6B@", ptr %t18, align 8
  %t19 = load ptr, ptr %this, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  %t21 = load i32, ptr %t20, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = add nsw i64 0, %t22
  %t24 = sub i64 %t23, 24
  %t25 = trunc i64 %t24 to i32
  %t26 = getelementptr inbounds i8, ptr %this, i64 %t23
  %t27 = getelementptr i8, ptr %t26, i64 -4
  store i32 %t25, ptr %t27, align 4
  %t28 = getelementptr inbounds i8, ptr %this, i64 8
  %t29 = getelementptr inbounds i8, ptr %other, i64 8
  %t30 = load i32, ptr %t29, align 4
  store i32 %t30, ptr %t28, align 4
  %t31 = load ptr, ptr %this, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = getelementptr inbounds i8, ptr %this, i64 %t34
  store ptr @"??_7X@n0@@6B@", ptr %t35, align 8
  %t36 = load ptr, ptr %this, align 8
  %t37 = getelementptr inbounds i8, ptr %t36, i64 4
  %t38 = load i32, ptr %t37, align 4
  %t39 = sext i32 %t38 to i64
  %t40 = add nsw i64 0, %t39
  %t41 = sub i64 %t40, 24
  %t42 = trunc i64 %t41 to i32
  %t43 = getelementptr inbounds i8, ptr %this, i64 %t40
  %t44 = getelementptr i8, ptr %t43, i64 -4
  store i32 %t42, ptr %t44, align 4
  ret ptr %this
}

$"??0X@n0@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GAA@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -40
  %t0 = getelementptr i8, ptr %start, i64 40
  call void @"??1AA@n0@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 40
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  call void @"??1P@n0@@UEAA@XZ"(ptr %t2)
  %t3 = getelementptr inbounds i8, ptr %start, i64 24
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 88)
  br label %L2
L2:
  ret ptr %start
}

$"??_GAA@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GP@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@n0@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 32
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 48)
  br label %L2
L2:
  ret ptr %this
}

$"??_GP@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GQ@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1P@n0@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 56
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 72)
  br label %L2
L2:
  ret ptr %this
}

$"??_GQ@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GH@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1H@n0@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 40
  call void @"??1F@n0@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 56)
  br label %L2
L2:
  ret ptr %this
}

$"??_GH@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GI@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1I@n0@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 64
  call void @"??1G@n0@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 48
  call void @"??1F@n0@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 80)
  br label %L2
L2:
  ret ptr %this
}

$"??_GI@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GU@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -40
  %t0 = getelementptr inbounds i8, ptr %start, i64 88
  %t1 = getelementptr inbounds i8, ptr %start, i64 72
  %t2 = getelementptr inbounds i8, ptr %start, i64 40
  call void @"??1P@n0@@UEAA@XZ"(ptr %t2)
  %t3 = getelementptr inbounds i8, ptr %start, i64 24
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 104)
  br label %L2
L2:
  ret ptr %start
}

$"??_GU@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GF@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1F@n0@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GF@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GG@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1G@n0@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GG@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GR@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1P@n0@@UEAA@XZ"(ptr %this)
  %t0 = getelementptr inbounds i8, ptr %this, i64 40
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 56)
  br label %L2
L2:
  ret ptr %this
}

$"??_GR@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -40
  %t0 = getelementptr inbounds i8, ptr %start, i64 40
  call void @"??1P@n0@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 24
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 72)
  br label %L2
L2:
  ret ptr %start
}

$"??_GS@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GT@n0@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -40
  %t0 = getelementptr inbounds i8, ptr %start, i64 40
  call void @"??1P@n0@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 24
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 72)
  br label %L2
L2:
  ret ptr %start
}

$"??_GT@n0@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@O@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@O@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@P@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -32
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?g@P@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@Q@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 40
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?h@Q@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@O@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?g@O@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@A@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?g@A@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@C@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?h@C@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@A@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@E@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 40
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?h@E@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@D@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"?g@D@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@W@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"?f@W@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@X@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t2, %t10
  ret i32 %t11
}

$"?g@X@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?last@Y@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = sext i32 4 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?last@Y@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?two@G@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?two@G@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?one@H@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?one@H@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?id@M@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?id@M@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?self@L@n0@@UEAAPEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?self@L@n0@@UEAAPEAU12@XZ" = comdat any

define linkonce_odr dso_local i32 @"?pure@L@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?pure@L@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?self@N@n0@@UEAAPEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?self@N@n0@@UEAAPEAU12@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@U@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@U@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@S@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t2, %t10
  ret i32 %t11
}

$"?g@S@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@Z@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?h@Z@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@V@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@V@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@V@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?g@V@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?one@F@n0@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?one@F@n0@@UEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?self@K@n0@@UEAAPEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?self@K@n0@@UEAAPEAU12@XZ" = comdat any

define linkonce_odr dso_local void @"??1H@n0@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7H@n0@@6BG@1@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr @"??_7H@n0@@6BF@1@@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 16
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = add nsw i64 16, %t11
  %t13 = sub i64 %t12, 40
  %t14 = trunc i64 %t13 to i32
  %t15 = getelementptr inbounds i8, ptr %t0, i64 %t12
  %t16 = getelementptr i8, ptr %t15, i64 -4
  store i32 %t14, ptr %t16, align 4
  %t17 = load i32, ptr @"?gone@n0@@3HA", align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 24
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t18, %t21
  store i32 %t22, ptr @"?gone@n0@@3HA", align 4
  br label %L1
L1:
  %t23 = load ptr, ptr %this.addr, align 8
  call void @"??1G@n0@@UEAA@XZ"(ptr %t23)
  ret void
}

$"??1H@n0@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1F@n0@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7F@n0@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?gone@n0@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?gone@n0@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1F@n0@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1I@n0@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7I@n0@@6BG@1@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr @"??_7I@n0@@6BF@1@@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 16
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr @"??_7I@n0@@6B@", ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %t0, i64 16
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = add nsw i64 16, %t17
  %t19 = sub i64 %t18, 48
  %t20 = trunc i64 %t19 to i32
  %t21 = getelementptr inbounds i8, ptr %t0, i64 %t18
  %t22 = getelementptr i8, ptr %t21, i64 -4
  store i32 %t20, ptr %t22, align 4
  %t23 = load i32, ptr @"?gone@n0@@3HA", align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = load ptr, ptr %this.addr, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 32
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t24, %t27
  store i32 %t28, ptr @"?gone@n0@@3HA", align 4
  br label %L1
L1:
  %t29 = load ptr, ptr %this.addr, align 8
  call void @"??1H@n0@@UEAA@XZ"(ptr %t29)
  ret void
}

$"??1I@n0@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1G@n0@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7G@n0@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?gone@n0@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr @"?gone@n0@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1G@n0@@UEAA@XZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"??_8AA@n0@@7B01@@" = comdat any

@"??_8AA@n0@@7B01@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 24, i32 40], comdat, align 4

$"??_8AA@n0@@7BQ@1@@" = comdat any

@"??_8AA@n0@@7BQ@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 -40], comdat, align 4

$"??_8Q@n0@@7B@" = comdat any

@"??_8Q@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 32], comdat, align 4

$"??_8C@n0@@7B@" = comdat any

@"??_8C@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -24, i32 16], comdat, align 4

$"??_8E@n0@@7B@" = comdat any

@"??_8E@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 32], comdat, align 4

$"??_8X@n0@@7B01@@" = comdat any

@"??_8X@n0@@7B01@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 24, i32 40], comdat, align 4

$"??_8X@n0@@7BW@1@@" = comdat any

@"??_8X@n0@@7BW@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8Y@n0@@7BX@1@@" = comdat any

@"??_8Y@n0@@7BX@1@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 48, i32 64], comdat, align 4

$"??_8Y@n0@@7BW@1@@" = comdat any

@"??_8Y@n0@@7BW@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8H@n0@@7B@" = comdat any

@"??_8H@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -16, i32 24], comdat, align 4

$"??_8I@n0@@7B@" = comdat any

@"??_8I@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 -16, i32 32, i32 48], comdat, align 4

$"??_8M@n0@@7B01@@" = comdat any

@"??_8M@n0@@7B01@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 -8, i32 24, i32 40], comdat, align 4

$"??_8M@n0@@7BL@1@@" = comdat any

@"??_8M@n0@@7BL@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8N@n0@@7BM@1@@" = comdat any

@"??_8N@n0@@7BM@1@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 -8, i32 32, i32 48], comdat, align 4

$"??_8N@n0@@7BL@1@@" = comdat any

@"??_8N@n0@@7BL@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -16], comdat, align 4

$"??_8U@n0@@7B@" = comdat any

@"??_8U@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [5 x i32] [i32 0, i32 24, i32 40, i32 72, i32 88], comdat, align 4

$"??_8U@n0@@7BR@1@@" = comdat any

@"??_8U@n0@@7BR@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 -24], comdat, align 4

$"??_8U@n0@@7BS@1@@" = comdat any

@"??_8U@n0@@7BS@1@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 -48, i32 -32], comdat, align 4

$"??_8U@n0@@7BT@1@@" = comdat any

@"??_8U@n0@@7BT@1@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 -64, i32 -48], comdat, align 4

$"??_8P@n0@@7B@" = comdat any

@"??_8P@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 24], comdat, align 4

$"??_8D@n0@@7B@" = comdat any

@"??_8D@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8W@n0@@7B@" = comdat any

@"??_8W@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8L@n0@@7B@" = comdat any

@"??_8L@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8R@n0@@7B@" = comdat any

@"??_8R@n0@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 32], comdat, align 4

$"??_8S@n0@@7B01@@" = comdat any

@"??_8S@n0@@7B01@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 24, i32 40], comdat, align 4

$"??_8S@n0@@7BR@1@@" = comdat any

@"??_8S@n0@@7BR@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 -24], comdat, align 4

$"??_8T@n0@@7B01@@" = comdat any

@"??_8T@n0@@7B01@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 24, i32 40], comdat, align 4

$"??_8T@n0@@7BR@1@@" = comdat any

@"??_8T@n0@@7BR@1@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 -24], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

