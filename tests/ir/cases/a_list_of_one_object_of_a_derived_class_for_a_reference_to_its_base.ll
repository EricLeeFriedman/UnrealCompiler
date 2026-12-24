target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?D_dummy@n0@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  store ptr @"??_7B@n0@@6B@", ptr @"?gD@n0@@3UD@1@A", align 8
  store ptr @"??_7D@n0@@6B@", ptr @"?gD@n0@@3UD@1@A", align 8
  ret void
}

@"?gD@n0@@3UD@1@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  store ptr @"??_7B@n0@@6B@", ptr @"?gB@n0@@3UB@1@A", align 8
  ret void
}

@"?gB@n0@@3UB@1@A" = dso_local global [16 x i8] zeroinitializer, align 8

@"?gcD@n0@@3UD@1@B" = dso_local constant <{ ptr, [16 x i8] }> <{ ptr @"??_7D@n0@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"?gE@n0@@3UE@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?gi@n0@@3HA" = dso_local global i32 0, align 4

@"?gv@n1@@3UD@1@C" = dso_local global [4 x i8] zeroinitializer, align 4

@"?gcD@n1@@3UD@1@B" = dso_local constant [4 x i8] c"\01\00\00\00", align 4

@"?gi@n1@@3HB" = dso_local constant i32 5, align 4

@"?gcF@n1@@3UF@1@B" = dso_local constant [4 x i8] c"\00\00\00\00", align 4

@"?gF@n1@@3UF@1@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?gm@n1@@3UM@1@B" = internal constant [8 x i8] c"\01\00\00\00\01\00\00\00", align 4

@"?gn@n1@@3UM@1@A" = dso_local global [8 x i8] c"\01\00\00\00\01\00\00\00", align 4

define dso_local i32 @"?a@n0@@YAHAEAUB@1@@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 1
}

define dso_local i32 @"?a@n0@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?b@n0@@YAH$$QEAUB@1@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 1
}

define dso_local i32 @"?b@n0@@YAHAEAUB@1@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 2
}

define dso_local i32 @"?c@n0@@YAHAEBUB@1@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 1
}

define dso_local i32 @"?c@n0@@YAHAEAUB@1@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 2
}

define dso_local i32 @"?d@n0@@YAHAEAUD@1@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  ret i32 1
}

define dso_local i32 @"?d@n0@@YAHAEAUB@1@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  ret i32 2
}

define dso_local i32 @"?e@n0@@YAHAEAH@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 1
}

define dso_local i32 @"?e@n0@@YAHJ@Z"(i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  ret i32 2
}

define dso_local i32 @"?f@B@n0@@UEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local ptr @"??BE@n0@@QEAAAEAUB@1@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?gB@n0@@3UB@1@A"
}

define dso_local i32 @"?c@n1@@YAHAEBUD@1@@Z"(ptr %a0) {
L0:
  %v69 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  ret i32 1
}

define dso_local i32 @"?c@n1@@YAHAEAUD@1@@Z"(ptr %a0) {
L0:
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v71, align 8
  ret i32 2
}

define dso_local i32 @"?e@n1@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  ret i32 1
}

define dso_local i32 @"?e@n1@@YAHAEAH@Z"(ptr %a0) {
L0:
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  ret i32 2
}

define dso_local i32 @"?h@n1@@YAHUK@1@@Z"(i32 %a0) {
L0:
  %v100 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v100, align 4
  %t0 = load i32, ptr %v100, align 4
  ret i32 %t0
}

define dso_local i32 @"?j@n1@@YAH$$QEBUD@1@@Z"(ptr %a0) {
L0:
  %v102 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  ret i32 3
}

define dso_local i32 @"?j@n1@@YAH$$QEAUD@1@@Z"(ptr %a0) {
L0:
  %v104 = alloca ptr, align 8
  store ptr %a0, ptr %v104, align 8
  ret i32 4
}

define dso_local i32 @"?mk@n1@@YA?BUD@1@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?gcD@n1@@3UD@1@B", i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v116 = alloca i32, align 4
  store i32 7, ptr %v116, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v116, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v116, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v116, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v116, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v116, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v116, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v116, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v116, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v116, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v116, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v116, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v116, align 4
  %t18 = call i32 @"?t8@n0@@YAHXZ"()
  %t19 = load i32, ptr %v116, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v116, align 4
  %t21 = call i32 @"?t9@n0@@YAHXZ"()
  %t22 = load i32, ptr %v116, align 4
  %t23 = call i32 @"?add@@YAIIH@Z"(i32 %t22, i32 %t21)
  store i32 %t23, ptr %v116, align 4
  %t24 = call i32 @"?t1@n1@@YAHXZ"()
  %t25 = load i32, ptr %v116, align 4
  %t26 = call i32 @"?add@@YAIIH@Z"(i32 %t25, i32 %t24)
  store i32 %t26, ptr %v116, align 4
  %t27 = call i32 @"?t2@n1@@YAHXZ"()
  %t28 = load i32, ptr %v116, align 4
  %t29 = call i32 @"?add@@YAIIH@Z"(i32 %t28, i32 %t27)
  store i32 %t29, ptr %v116, align 4
  %t30 = call i32 @"?t3@n1@@YAHXZ"()
  %t31 = load i32, ptr %v116, align 4
  %t32 = call i32 @"?add@@YAIIH@Z"(i32 %t31, i32 %t30)
  store i32 %t32, ptr %v116, align 4
  %t33 = call i32 @"?t4@n1@@YAHXZ"()
  %t34 = load i32, ptr %v116, align 4
  %t35 = call i32 @"?add@@YAIIH@Z"(i32 %t34, i32 %t33)
  store i32 %t35, ptr %v116, align 4
  %t36 = call i32 @"?t5@n1@@YAHXZ"()
  %t37 = load i32, ptr %v116, align 4
  %t38 = call i32 @"?add@@YAIIH@Z"(i32 %t37, i32 %t36)
  store i32 %t38, ptr %v116, align 4
  %t39 = call i32 @"?t6@n1@@YAHXZ"()
  %t40 = load i32, ptr %v116, align 4
  %t41 = call i32 @"?add@@YAIIH@Z"(i32 %t40, i32 %t39)
  store i32 %t41, ptr %v116, align 4
  %t42 = call i32 @"?t7@n1@@YAHXZ"()
  %t43 = load i32, ptr %v116, align 4
  %t44 = call i32 @"?add@@YAIIH@Z"(i32 %t43, i32 %t42)
  store i32 %t44, ptr %v116, align 4
  %t45 = load i32, ptr %v116, align 4
  %t46 = and i32 %t45, 2147483647
  ret i32 %t46
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@n0@@YAHAEAUB@1@@Z"(ptr @"?gD@n0@@3UD@1@A")
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v112 = alloca i32, align 4
  %v113 = alloca i32, align 4
  store i32 %a0, ptr %v112, align 4
  store i32 %a1, ptr %v113, align 4
  %t0 = load i32, ptr %v112, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v113, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?b@n0@@YAHAEAUB@1@@Z"(ptr @"?gD@n0@@3UD@1@A")
  ret i32 %t0
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?c@n0@@YAHAEAUB@1@@Z"(ptr @"?gD@n0@@3UD@1@A")
  ret i32 %t0
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?c@n0@@YAHAEBUB@1@@Z"(ptr @"?gcD@n0@@3UD@1@B")
  ret i32 %t0
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?d@n0@@YAHAEAUD@1@@Z"(ptr @"?gD@n0@@3UD@1@A")
  ret i32 %t0
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?e@n0@@YAHAEAH@Z"(ptr @"?gi@n0@@3HA")
  ret i32 %t0
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store ptr @"??_7B@n0@@6B@", ptr %m0, align 8
  store ptr @"??_7D@n0@@6B@", ptr %m0, align 8
  %t0 = call i32 @"?b@n0@@YAH$$QEAUB@1@@Z"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %t0 = call ptr @"??BE@n0@@QEAAAEAUB@1@XZ"(ptr @"?gE@n0@@3UE@1@A")
  %t1 = call i32 @"?a@n0@@YAHAEAUB@1@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"?t1@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?c@n1@@YAHAEBUD@1@@Z"(ptr @"?gcD@n1@@3UD@1@B")
  ret i32 %t0
}

define internal i32 @"?t2@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?e@n1@@YAHAEBH@Z"(ptr @"?gi@n1@@3HB")
  ret i32 %t0
}

define internal i32 @"?t3@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?c@n1@@YAHAEBUD@1@@Z"(ptr @"?gcF@n1@@3UF@1@B")
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?c@n1@@YAHAEAUD@1@@Z"(ptr @"?gF@n1@@3UF@1@A")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t4@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?m@M@n1@@QEBAHXZ"(ptr @"?gm@n1@@3UM@1@B")
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?m@M@n1@@QEAAHXZ"(ptr @"?gn@n1@@3UM@1@A")
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t5@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@n1@@QEAA@AEBUD@1@@Z"(ptr %m0, ptr @"?gcD@n1@@3UD@1@B")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?h@n1@@YAHUK@1@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"?t6@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call i32 @"?mk@n1@@YA?BUD@1@XZ"()
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"?j@n1@@YAH$$QEBUD@1@@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t3 = call i32 @"?j@n1@@YAH$$QEAUD@1@@Z"(ptr %m1)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"?t7@n1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@n1@@QEAA@AEAUD@1@@Z"(ptr %m0, ptr @"?gF@n1@@3UF@1@A")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"?h@n1@@YAHUK@1@@Z"(i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?m@M@n1@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?e@n1@@YAHAEBH@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = call i32 @"?c@n1@@YAHAEBUD@1@@Z"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?m@M@n1@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@M@n1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?e@n1@@YAHAEAH@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = call i32 @"?c@n1@@YAHAEAUD@1@@Z"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?m@M@n1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0K@n1@@QEAA@AEBUD@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0K@n1@@QEAA@AEBUD@1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@n1@@QEAA@AEAUD@1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0K@n1@@QEAA@AEAUD@1@@Z" = comdat any

@"??_7B@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@B@n0@@UEAAHXZ"], comdat, align 8

$"??_7B@n0@@6B@" = comdat any

@"??_7D@n0@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@B@n0@@UEAAHXZ"], comdat, align 8

$"??_7D@n0@@6B@" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

