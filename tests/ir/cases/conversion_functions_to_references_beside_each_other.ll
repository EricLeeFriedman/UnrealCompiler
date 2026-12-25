target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr @"?s@@3US@@A")
  ret void
}

@"?s@@3US@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?d@@3UD@@A")
  ret void
}

@"?d@@3UD@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?cref@@YAHAEBUS@@@Z"(ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v62, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

define dso_local i32 @"?rref@@YAH$$QEAUS@@@Z"(ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 2
  ret i32 %t4
}

define dso_local i32 @"?crref@@YAH$$QEBUS@@@Z"(ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 3
  ret i32 %t4
}

define dso_local i32 @"?value@@YAHUS@@@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 4
  ret i32 %t4
}

define dso_local i32 @"?part@@YAH$$QEAUB@@@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 -0
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 7
  ret i32 %t5
}

define dso_local i32 @"?both@@YAHAEBUS@@@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 5
  ret i32 %t4
}

define dso_local i32 @"?both@@YAH$$QEAUS@@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 6
  ret i32 %t4
}

define dso_local i32 @"?a1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UA1@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UA2@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UA3@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UA4@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UA5@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UA6@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UA7@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?a8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$asked@UA8@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?calls1@@YAHAEAUA1@@@Z"(ptr %a0) {
L0:
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  %t0 = load ptr, ptr %v106, align 8
  %t1 = call ptr @"??BA1@@QEAAAEAUS@@XZ"(ptr %t0)
  %t2 = call i32 @"?cref@@YAHAEBUS@@@Z"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?calls2@@YAHAEAUA2@@@Z"(ptr %a0) {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  %t0 = load ptr, ptr %v108, align 8
  %t1 = call ptr @"??BA2@@QEAAAEBUS@@XZ"(ptr %t0)
  %t2 = call i32 @"?cref@@YAHAEBUS@@@Z"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?calls3@@YAHAEAUA3@@@Z"(ptr %a0) {
L0:
  %v110 = alloca ptr, align 8
  store ptr %a0, ptr %v110, align 8
  %t0 = load ptr, ptr %v110, align 8
  %t1 = call ptr @"??BA3@@QEBAAEBUS@@XZ"(ptr %t0)
  %t2 = call i32 @"?cref@@YAHAEBUS@@@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load ptr, ptr %v110, align 8
  %t5 = call ptr @"??BA3@@QEAA$$QEAUD@@XZ"(ptr %t4)
  %t6 = call i32 @"?rref@@YAH$$QEAUS@@@Z"(ptr %t5)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t3, %t7
  %t9 = load ptr, ptr %v110, align 8
  %t10 = call ptr @"??BA3@@QEAA$$QEAUD@@XZ"(ptr %t9)
  %t11 = call i32 @"?part@@YAH$$QEAUB@@@Z"(ptr %t10)
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"?calls4@@YAHAEAUA4@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v112 = alloca ptr, align 8
  store ptr %a0, ptr %v112, align 8
  %t0 = load ptr, ptr %v112, align 8
  %t1 = call ptr @"??BA4@@QEAA$$QEBUS@@XZ"(ptr %t0)
  %t2 = call i32 @"?crref@@YAH$$QEBUS@@@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load ptr, ptr %v112, align 8
  call void @"??BA4@@QEBA?AUD@@XZ"(ptr %t4, ptr sret([8 x i8]) align 4 %m0)
  %t5 = call i32 @"?rref@@YAH$$QEAUS@@@Z"(ptr %m0)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?made4@@YAHAEAUA4@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  call void @"??BA4@@QEBA?AUD@@XZ"(ptr %t0, ptr sret([8 x i8]) align 4 %m1)
  %t1 = call ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %m1)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local ptr @"?bound2@@YAAEBUS@@AEAUA2@@@Z"(ptr %a0) {
L0:
  %v116 = alloca ptr, align 8
  store ptr %a0, ptr %v116, align 8
  %t0 = load ptr, ptr %v116, align 8
  %t1 = call ptr @"??BA2@@QEAAAEBUS@@XZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?bound3@@YA$$QEAUS@@AEAUA3@@@Z"(ptr %a0) {
L0:
  %v118 = alloca ptr, align 8
  store ptr %a0, ptr %v118, align 8
  %t0 = load ptr, ptr %v118, align 8
  %t1 = call ptr @"??BA3@@QEAA$$QEAUD@@XZ"(ptr %t0)
  ret ptr %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v121 = alloca [1 x i8], align 1
  %v122 = alloca [1 x i8], align 1
  %v123 = alloca [1 x i8], align 1
  %v124 = alloca [1 x i8], align 1
  %v125 = alloca i32, align 4
  %t0 = call i32 @"?calls1@@YAHAEAUA1@@@Z"(ptr %v121)
  %t1 = call i32 @"?calls2@@YAHAEAUA2@@@Z"(ptr %v122)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?calls3@@YAHAEAUA3@@@Z"(ptr %v123)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?calls4@@YAHAEAUA4@@@Z"(ptr %v124)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?made4@@YAHAEAUA4@@@Z"(ptr %v124)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call ptr @"?bound2@@YAAEBUS@@AEAUA2@@@Z"(ptr %v122)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t8, %t11
  %t13 = call ptr @"?bound3@@YA$$QEAUS@@AEAUA3@@@Z"(ptr %v123)
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v125, align 4
  %t17 = load i32, ptr %v125, align 4
  %t18 = call i32 @"??$asked@UA1@@@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  %t20 = call i32 @"??$asked@UA2@@@@YAHXZ"()
  %t21 = add nsw i32 %t19, %t20
  %t22 = call i32 @"??$asked@UA3@@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = call i32 @"??$asked@UA4@@@@YAHXZ"()
  %t25 = add nsw i32 %t23, %t24
  %t26 = call i32 @"??$asked@UA5@@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  %t28 = call i32 @"??$asked@UA6@@@@YAHXZ"()
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"??$asked@UA7@@@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  %t32 = call i32 @"??$asked@UA8@@@@YAHXZ"()
  %t33 = add nsw i32 %t31, %t32
  ret i32 %t33
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0S@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 5, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@XZ" = comdat any

define internal i32 @"??$asked@UA1@@@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 false to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v79, align 4
  %t8 = load i32, ptr %v79, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v79, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v79, align 4
  %t16 = load i32, ptr %v79, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v79, align 4
  %t20 = load i32, ptr %v79, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 true to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v79, align 4
  %t24 = load i32, ptr %v79, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 false to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 true to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 true to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 true to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v79, align 4
  %t40 = load i32, ptr %v79, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 true to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v79, align 4
  %t44 = load i32, ptr %v79, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 false to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v79, align 4
  %t48 = load i32, ptr %v79, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 true to i32
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define internal i32 @"??$asked@UA2@@@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 false to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v79, align 4
  %t8 = load i32, ptr %v79, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v79, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v79, align 4
  %t16 = load i32, ptr %v79, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v79, align 4
  %t20 = load i32, ptr %v79, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 true to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v79, align 4
  %t24 = load i32, ptr %v79, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 false to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 true to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 true to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 true to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v79, align 4
  %t40 = load i32, ptr %v79, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 true to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v79, align 4
  %t44 = load i32, ptr %v79, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 false to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v79, align 4
  %t48 = load i32, ptr %v79, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 true to i32
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define internal i32 @"??$asked@UA3@@@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 true to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v79, align 4
  %t8 = load i32, ptr %v79, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 true to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v79, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v79, align 4
  %t16 = load i32, ptr %v79, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 true to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v79, align 4
  %t20 = load i32, ptr %v79, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 false to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v79, align 4
  %t24 = load i32, ptr %v79, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 true to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 false to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 false to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 false to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v79, align 4
  %t40 = load i32, ptr %v79, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 true to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v79, align 4
  %t44 = load i32, ptr %v79, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 true to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v79, align 4
  %t48 = load i32, ptr %v79, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 true to i32
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define internal i32 @"??$asked@UA4@@@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 true to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v79, align 4
  %t8 = load i32, ptr %v79, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 true to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v79, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v79, align 4
  %t16 = load i32, ptr %v79, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 true to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v79, align 4
  %t20 = load i32, ptr %v79, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 true to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v79, align 4
  %t24 = load i32, ptr %v79, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 true to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 true to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 true to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 true to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v79, align 4
  %t40 = load i32, ptr %v79, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 true to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v79, align 4
  %t44 = load i32, ptr %v79, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 true to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v79, align 4
  %t48 = load i32, ptr %v79, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 true to i32
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define internal i32 @"??$asked@UA5@@@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 false to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v79, align 4
  %t8 = load i32, ptr %v79, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v79, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 false to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v79, align 4
  %t16 = load i32, ptr %v79, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v79, align 4
  %t20 = load i32, ptr %v79, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 false to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v79, align 4
  %t24 = load i32, ptr %v79, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 false to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 false to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 false to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 false to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v79, align 4
  %t40 = load i32, ptr %v79, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 false to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v79, align 4
  %t44 = load i32, ptr %v79, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 false to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v79, align 4
  %t48 = load i32, ptr %v79, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 false to i32
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define internal i32 @"??$asked@UA6@@@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 false to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v79, align 4
  %t8 = load i32, ptr %v79, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 true to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v79, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 false to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v79, align 4
  %t16 = load i32, ptr %v79, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v79, align 4
  %t20 = load i32, ptr %v79, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 false to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v79, align 4
  %t24 = load i32, ptr %v79, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 false to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 false to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 false to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 false to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v79, align 4
  %t40 = load i32, ptr %v79, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 true to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v79, align 4
  %t44 = load i32, ptr %v79, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 false to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v79, align 4
  %t48 = load i32, ptr %v79, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 false to i32
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define internal i32 @"??$asked@UA7@@@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 false to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v79, align 4
  %t8 = load i32, ptr %v79, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 true to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v79, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v79, align 4
  %t16 = load i32, ptr %v79, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v79, align 4
  %t20 = load i32, ptr %v79, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 false to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v79, align 4
  %t24 = load i32, ptr %v79, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 false to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 true to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 true to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 true to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v79, align 4
  %t40 = load i32, ptr %v79, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 true to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v79, align 4
  %t44 = load i32, ptr %v79, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 false to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v79, align 4
  %t48 = load i32, ptr %v79, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 true to i32
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define internal i32 @"??$asked@UA8@@@@YAHXZ"() {
L0:
  %v79 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v79, align 4
  %t4 = load i32, ptr %v79, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 false to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v79, align 4
  %t8 = load i32, ptr %v79, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v79, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 false to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v79, align 4
  %t16 = load i32, ptr %v79, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v79, align 4
  %t20 = load i32, ptr %v79, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 false to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v79, align 4
  %t24 = load i32, ptr %v79, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 false to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v79, align 4
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 2
  %t30 = zext i1 true to i32
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v79, align 4
  %t32 = load i32, ptr %v79, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = zext i1 true to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v79, align 4
  %t36 = load i32, ptr %v79, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 true to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v79, align 4
  %t40 = load i32, ptr %v79, align 4
  %t41 = mul nsw i32 %t40, 2
  %t42 = zext i1 false to i32
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v79, align 4
  %t44 = load i32, ptr %v79, align 4
  %t45 = mul nsw i32 %t44, 2
  %t46 = zext i1 false to i32
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v79, align 4
  %t48 = load i32, ptr %v79, align 4
  %t49 = mul nsw i32 %t48, 2
  %t50 = zext i1 false to i32
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define linkonce_odr dso_local ptr @"??BA1@@QEAAAEAUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?s@@3US@@A"
}

$"??BA1@@QEAAAEAUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BA2@@QEAAAEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?s@@3US@@A"
}

$"??BA2@@QEAAAEBUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BA3@@QEBAAEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?s@@3US@@A"
}

$"??BA3@@QEBAAEBUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BA3@@QEAA$$QEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?d@@3UD@@A"
}

$"??BA3@@QEAA$$QEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BA4@@QEAA$$QEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?s@@3US@@A"
}

$"??BA4@@QEAA$$QEBUS@@XZ" = comdat any

define linkonce_odr dso_local void @"??BA4@@QEBA?AUD@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %ret, ptr @"?d@@3UD@@A")
  ret void
}

$"??BA4@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v20, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 100
  store i32 %t6, ptr %t2, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v18, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 10
  store i32 %t6, ptr %t2, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

