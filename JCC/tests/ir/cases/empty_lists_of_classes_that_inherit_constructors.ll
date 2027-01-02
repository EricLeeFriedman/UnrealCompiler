target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$can@U?$F1@$0A@@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$can@U?$F2@$0A@@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$can@U?$F3@$0A@@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$can@U?$F4@$0A@@@@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t4@@YAHUD4@@@Z"(i32 %a0) {
L0:
  %v107 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr %v107, align 4
  ret i32 %t0
}

define dso_local i32 @"?t4@@YAHZZ"(...) {
L0:
  ret i32 9
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C4@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?t4@@YAHUD4@@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v112 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0C4@@QEAA@XZ"(ptr %v112)
  %t1 = load i32, ptr %v112, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %v114 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v114, i8 0, i64 8, i1 false)
  store i32 1, ptr %v114, align 4
  %t0 = getelementptr inbounds i8, ptr %v114, i64 4
  %t1 = call ptr @"??0C4@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v114, i64 4
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %v116 = alloca [2 x [8 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v116, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v116, i64 4
  %t1 = call ptr @"??0C4@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v116, i64 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = call ptr @"??0C4@@QEAA@XZ"(ptr %t3)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v116, i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  ret i32 %t9
}

define dso_local void @"?r4@@YA?AUD4@@XZ"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0C4@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @"?r4@@YA?AUD4@@XZ"(ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 10, 7
  %t1 = add nsw i32 0, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v131 = alloca i32, align 4
  store i32 0, ptr %v131, align 4
  %t0 = load i32, ptr %v131, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v131, align 4
  %t4 = load i32, ptr %v131, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v131, align 4
  %t8 = load i32, ptr %v131, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v131, align 4
  %t12 = load i32, ptr %v131, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v131, align 4
  %t16 = load i32, ptr %v131, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v131, align 4
  %t20 = load i32, ptr %v131, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v131, align 4
  %t24 = load i32, ptr %v131, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v131, align 4
  %t28 = load i32, ptr %v131, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v131, align 4
  %t32 = load i32, ptr %v131, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v131, align 4
  %t36 = load i32, ptr %v131, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v131, align 4
  %t40 = load i32, ptr %v131, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define linkonce_odr dso_local i32 @"??$can@U?$F1@$0A@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$can@U?$F1@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$can@U?$F2@$0A@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$can@U?$F2@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$can@U?$F3@$0A@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$can@U?$F3@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$can@U?$F4@$0A@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$can@U?$F4@$0A@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0C4@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0C4@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

