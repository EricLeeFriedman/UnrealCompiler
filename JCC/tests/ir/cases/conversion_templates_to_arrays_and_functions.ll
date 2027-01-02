target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAHA" = dso_local global [3 x i32] [i32 4, i32 5, i32 6], align 4

define dso_local i32 @"?fi@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v24 = alloca [1 x i8], align 1
  %v25 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@A@@QEAAAEAY0A@HXZ"(ptr %v24)
  store ptr %t0, ptr %v25, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@A@@QEAAAEAY0A@HXZ"(ptr %v27)
  store ptr %t0, ptr %v28, align 8
  %t1 = load ptr, ptr %v28, align 8
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@B@@QEAAAEAY02HXZ"(ptr %v41)
  store ptr %t0, ptr %v42, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@B@@QEAAAEAY02HXZ"(ptr %v44)
  store ptr %t0, ptr %v45, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v56 = alloca [1 x i8], align 1
  %v58 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@C@@QEAAA6AHH@ZXZ"(ptr %v56)
  store ptr %t0, ptr %v58, align 8
  %t1 = load ptr, ptr %v58, align 8
  %t2 = call i32 %t1(i32 7)
  ret i32 %t2
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %v69 = alloca [1 x i8], align 1
  %v71 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@D@@QEAAA6AHH@ZXZ"(ptr %v69)
  store ptr %t0, ptr %v71, align 8
  %t1 = load ptr, ptr %v71, align 8
  %t2 = call i32 %t1(i32 7)
  ret i32 %t2
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %v78 = alloca [1 x i8], align 1
  %v79 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@F@@QEAAPEAHXZ"(ptr %v78)
  store ptr %t0, ptr %v79, align 8
  %t1 = load ptr, ptr %v79, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %v89 = alloca [1 x i8], align 1
  %v90 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@G@@QEAAAEAY02HXZ"(ptr %v89)
  store ptr %t0, ptr %v90, align 8
  %t1 = call ptr @"??$?BH@G@@QEAAAEAY02HXZ"(ptr %v89)
  store ptr %t1, ptr %v91, align 8
  %t2 = load ptr, ptr %v90, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v91, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v93 = alloca i32, align 4
  store i32 0, ptr %v93, align 4
  %t0 = load i32, ptr %v93, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v93, align 4
  %t4 = load i32, ptr %v93, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v93, align 4
  %t8 = load i32, ptr %v93, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v93, align 4
  %t12 = load i32, ptr %v93, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v93, align 4
  %t16 = load i32, ptr %v93, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v93, align 4
  %t20 = load i32, ptr %v93, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v93, align 4
  %t24 = load i32, ptr %v93, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v93, align 4
  %t28 = load i32, ptr %v93, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v93, align 4
  %t32 = load i32, ptr %v93, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define dso_local ptr @"??$?BH@A@@QEAAAEAY0A@HXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

define linkonce_odr dso_local ptr @"??$?BH@B@@QEAAAEAY02HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??$?BH@B@@QEAAAEAY02HXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@C@@QEAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fi@@YAHH@Z"
}

$"??$?BH@C@@QEAAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@D@@QEAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fi@@YAHH@Z"
}

$"??$?BH@D@@QEAAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@F@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??$?BH@F@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@G@@QEAAAEAY02HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??$?BH@G@@QEAAAEAY02HXZ" = comdat any

