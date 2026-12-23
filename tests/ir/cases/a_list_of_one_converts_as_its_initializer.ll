target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?h@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 1
}

define dso_local i32 @"?h@@YAHAEAH@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 2
}

define dso_local i32 @"?g@@YAHAEBQEBH@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  ret i32 1
}

define dso_local i32 @"?g@@YAHAEAPEBH@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 2
}

define dso_local i32 @"?m@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v30 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v30, align 1
  ret i32 1
}

define dso_local i32 @"?m@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 2
}

define dso_local i32 @"?l@@YAHV?$initializer_list@PEBH@std@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i64 @"?size@?$initializer_list@PEBH@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?q@@YAHAEBUQ@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 1
}

define dso_local i32 @"?q@@YAH$$QEAUQ@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  ret i32 2
}

define dso_local i32 @"?q2@@YAHAEBUQ@@@Z"(ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i32 1
}

define dso_local i32 @"?q2@@YAHAEAUQ@@@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  ret i32 2
}

define dso_local i32 @"?n@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v51 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v51, align 1
  ret i32 1
}

define dso_local i32 @"?n@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?k@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  ret i32 1
}

define dso_local i32 @"?k@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?u@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v57 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v57, align 1
  ret i32 1
}

define dso_local i32 @"?u@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  ret i32 2
}

define dso_local i32 @"?t0@@YAHXZ"() {
L0:
  %v62 = alloca i32, align 4
  store i32 3, ptr %v62, align 4
  %t0 = call i32 @"?h@@YAHAEBH@Z"(ptr %v62)
  ret i32 %t0
}

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  store i32 3, ptr %v64, align 4
  %t0 = call i32 @"?h@@YAHAEAH@Z"(ptr %v64)
  ret i32 %t0
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %v66 = alloca i32, align 4
  %v67 = alloca ptr, align 8
  store i32 1, ptr %v66, align 4
  store ptr %v66, ptr %v67, align 8
  %t0 = call i32 @"?g@@YAHAEBQEBH@Z"(ptr %v67)
  ret i32 %t0
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca ptr, align 8
  store i32 1, ptr %v69, align 4
  store ptr %v69, ptr %v70, align 8
  %t0 = call i32 @"?g@@YAHAEAPEBH@Z"(ptr %v70)
  ret i32 %t0
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  store ptr @.str.0, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t1, ptr %t0, align 8
  %t2 = call i32 @"?m@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"??$j@H@@YAHAEAY02$$CBH@Z"(ptr %m0)
  %t3 = mul nsw i32 %t2, 10
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store double 0x3FF8000000000000, ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store double 0x4004000000000000, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 16
  store double 0x400C000000000000, ptr %t5, align 8
  %t6 = call i32 @"??$j@N@@YAHAEAY02$$CBN@Z"(ptr %m1)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v74 = alloca i32, align 4
  store i32 1, ptr %v74, align 4
  store ptr %v74, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr null, ptr %t0, align 8
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"?l@@YAHV?$initializer_list@PEBH@std@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?t7@@YAHXZ"() {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 4, i1 false)
  store i32 1, ptr %v76, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 2, ptr %v77, align 4
  %t0 = call i32 @"?q@@YAHAEBUQ@@@Z"(ptr %v76)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?q@@YAHAEBUQ@@@Z"(ptr %v77)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?q2@@YAHAEBUQ@@@Z"(ptr %v76)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?q2@@YAHAEAUQ@@@Z"(ptr %v77)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v79 = alloca ptr, align 8
  store ptr @.str.1, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  store ptr %t0, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"?m@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?t12@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  store ptr @.str.2, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t1, ptr %t0, align 8
  %t2 = call i32 @"?k@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?t13@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v82 = alloca ptr, align 8
  store ptr @.str.3, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  store ptr %t0, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"?k@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?t15@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  store ptr @.str.4, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr @.str.5, ptr %t0, align 8
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"?m@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?t16@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  store ptr null, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t1, ptr %t0, align 8
  %t2 = call i32 @"?m@@YAHV?$initializer_list@PEBD@std@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?t17@@YAHXZ"() {
L0:
  %v86 = alloca i32, align 4
  store i32 0, ptr %v86, align 4
  %t0 = call i32 @"?u@@YAHPEAH@Z"(ptr %v86)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 2
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 1
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 2
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 2
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t5@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 48
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t6@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 2
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t7@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 1112
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t10@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 2
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t12@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 1
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t13@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 1
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t15@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 2
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"?t16@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 2
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"?t17@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 2
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  ret i32 0
}

define linkonce_odr dso_local i64 @"?size@?$initializer_list@PEBH@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@PEBH@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@H@@YAHAEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$j@H@@YAHAEAY02$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$j@N@@YAHAEAY02$$CBN@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$j@N@@YAHAEAY02$$CBN@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

