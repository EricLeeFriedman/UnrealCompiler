target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?q@part7@@3PEQ?$D@$01@1@HEQ21@" = dso_local global [4 x i8] c"\00\00\00\00", align 4

@"?gp@part8@@3PAPEQ?$A@H$03@1@HA" = dso_local global [2 x i32] [i32 -1, i32 -1], align 4

define dso_local i32 @"?run@part1@@YAHXZ"() {
L0:
  %v18 = alloca [4 x i8], align 4
  %v19 = alloca i32, align 4
  store i32 2, ptr %v18, align 4
  store i32 0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr %v18, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@part2@@YAHXZ"() {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  store i32 2, ptr %v28, align 4
  store i32 0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr %v28, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@part3@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  %t0 = zext i1 true to i32
  store i32 %t0, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  %t1 = load i32, ptr %v38, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v37, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@part4@@YAHXZ"() {
L0:
  %v48 = alloca [4 x i8], align 4
  %v50 = alloca ptr, align 8
  store i32 2, ptr %v48, align 4
  store ptr @"?f@?$D@$01@part4@@QEAAHH@Z", ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call i32 %t0(ptr %v48, i32 5)
  ret i32 %t1
}

define dso_local i32 @"?g@part5@@YAHPEQ?$D@$01@1@H@Z"(i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  %v59 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v57, align 4
  store i32 2, ptr %v59, align 4
  %t0 = load i32, ptr %v57, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr %v59, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@part5@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@part5@@YAHPEQ?$D@$01@1@H@Z"(i32 0)
  ret i32 %t0
}

define dso_local i32 @"?run@part6@@YAHXZ"() {
L0:
  %v73 = alloca [12 x i8], align 4
  %v74 = alloca i32, align 4
  store i32 3, ptr %v73, align 4
  %t0 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v73, i64 8
  store i32 2, ptr %t1, align 4
  store i32 8, ptr %v74, align 4
  %t2 = load i32, ptr %v74, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v73, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@part7@@YAHXZ"() {
L0:
  %v86 = alloca [8 x i8], align 4
  store i32 3, ptr %v86, align 4
  %t0 = getelementptr inbounds i8, ptr %v86, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load i32, ptr @"?q@part7@@3PEQ?$D@$01@1@HEQ21@", align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v86, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@part8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v96 = alloca [2 x ptr], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v96, i8 0, i64 16, i1 false)
  store ptr @"?g@?$A@H$03@part8@@QEAAHXZ", ptr %v96, align 8
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?gp@part8@@3PAPEQ?$A@H$03@1@HA", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t3, -1
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v96, i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %m0)
  %t10 = zext i1 %t4 to i32
  %t11 = add nsw i32 %t10, %t9
  ret i32 %t11
}

define dso_local i32 @"?run@part9@@YAHXZ"() {
L0:
  %v110 = alloca [4 x i8], align 4
  %v111 = alloca i32, align 4
  %v112 = alloca ptr, align 8
  store i32 1, ptr %v110, align 4
  store i32 0, ptr %v111, align 4
  store ptr @"?f@?$In@$00@?$A@H$01@part9@@QEAAHXZ", ptr %v112, align 8
  %t0 = load i32, ptr %v111, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr %v110, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v112, align 8
  %t5 = call i32 %t4(ptr %v110)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@part10@@YAHXZ"() {
L0:
  %v124 = alloca ptr, align 8
  %v125 = alloca [1 x i8], align 1
  store ptr @"?g@?$A@H$04@part10@@QEAAHXZ", ptr %v124, align 8
  %t0 = load ptr, ptr %v124, align 8
  %t1 = call i32 %t0(ptr %v125)
  ret i32 %t1
}

define dso_local i32 @"?run@part11@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v138 = alloca [4 x i8], align 4
  %v139 = alloca [8 x i8], align 4
  store i32 2, ptr %v138, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v139, i8 0, i64 8, i1 false)
  store i32 -1, ptr %v139, align 4
  %t0 = getelementptr inbounds i8, ptr %v139, i64 4
  store i32 -1, ptr %t0, align 4
  store i32 0, ptr %v139, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 -1, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 -1, ptr %t1, align 4
  store i32 0, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v138, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v139, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v138, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t5, %t9
  %t11 = getelementptr inbounds i8, ptr %v139, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp eq i32 %t12, -1
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v149 = alloca i32, align 4
  %v150 = alloca ptr, align 8
  store i32 %a0, ptr %v149, align 4
  store ptr %a1, ptr %v150, align 8
  %t0 = load ptr, ptr %v150, align 8
  %t1 = load i32, ptr %v149, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@part12@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v148 = alloca [1 x i8], align 1
  %v151 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v148, ptr align 1 %m0, i64 1, i1 false)
  store i32 2, ptr %v151, align 4
  %t0 = call i32 @"lambda.0"(ptr %v148, i32 0, ptr %v151)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v153 = alloca i32, align 4
  store i32 0, ptr %v153, align 4
  %t0 = load i32, ptr %v153, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@part1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v153, align 4
  %t4 = load i32, ptr %v153, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@part2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v153, align 4
  %t8 = load i32, ptr %v153, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@part3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v153, align 4
  %t12 = load i32, ptr %v153, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@part4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v153, align 4
  %t16 = load i32, ptr %v153, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@part5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v153, align 4
  %t20 = load i32, ptr %v153, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@part6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v153, align 4
  %t24 = load i32, ptr %v153, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@part7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v153, align 4
  %t28 = load i32, ptr %v153, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@part8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v153, align 4
  %t32 = load i32, ptr %v153, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@part9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v153, align 4
  %t36 = load i32, ptr %v153, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@part10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v153, align 4
  %t40 = load i32, ptr %v153, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@part11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v153, align 4
  %t44 = load i32, ptr %v153, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@part12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v153, align 4
  %t48 = load i32, ptr %v153, align 4
  ret i32 %t48
}

define linkonce_odr dso_local i32 @"?f@?$D@$01@part4@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?f@?$D@$01@part4@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@H$03@part8@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?g@?$A@H$03@part8@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$In@$00@?$A@H$01@part9@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

$"?f@?$In@$00@?$A@H$01@part9@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$A@H$04@part10@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?g@?$A@H$04@part10@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

