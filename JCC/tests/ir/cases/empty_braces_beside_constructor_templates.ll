target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@c0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v34 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0?$S@H@c0@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v34, ptr %m1)
  %t2 = load i32, ptr %v34, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@c1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0S@c1@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v45, ptr %m1)
  store ptr null, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 16, i1 false)
  %t3 = call ptr @"??0S@c1@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v46, ptr %m3)
  %t4 = load i32, ptr %v45, align 4
  %t5 = load i32, ptr %v46, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@c2@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0S@c2@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v57, ptr %m1)
  store ptr null, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 16, i1 false)
  %t3 = call ptr @"??0S@c2@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v58, ptr %m3)
  %t4 = load i32, ptr %v57, align 4
  %t5 = load i32, ptr %v58, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@c3@@YAHXZ"() {
L0:
  %v70 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0$$V@S@c3@@QEAA@XZ"(ptr %v70)
  %t1 = load i32, ptr %v70, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@c4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v82 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0S@c4@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v82, ptr %m1)
  %t2 = load i32, ptr %v82, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@c5@@YAHXZ"() {
L0:
  %v94 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0H@S@c5@@QEAA@H@Z"(ptr %v94, i32 1)
  %t1 = load i32, ptr %v94, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@c6@@YAHUS@1@@Z"(i32 %a0) {
L0:
  %v109 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@c6@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %v112 = alloca [8 x i8], align 4
  %v113 = alloca [2 x [4 x i8]], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0S@c6@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v112, ptr %m1)
  %t2 = getelementptr inbounds i8, ptr %v112, i64 4
  store ptr null, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr null, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call ptr @"??0S@c6@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %t2, ptr %m3)
  call void @llvm.memset.p0.i64(ptr align 4 %v113, i8 0, i64 8, i1 false)
  store ptr null, ptr %m4, align 8
  %t5 = getelementptr inbounds i8, ptr %m4, i64 8
  store ptr null, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m4, i64 16, i1 false)
  %t6 = call ptr @"??0S@c6@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v113, ptr %m5)
  %t7 = getelementptr inbounds i8, ptr %v113, i64 4
  store ptr null, ptr %m6, align 8
  %t8 = getelementptr inbounds i8, ptr %m6, i64 8
  store ptr null, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 16, i1 false)
  %t9 = call ptr @"??0S@c6@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %t7, ptr %m7)
  %t10 = load i32, ptr %v112, align 4
  %t11 = getelementptr inbounds i8, ptr %v112, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t10, %t13
  store ptr null, ptr %m9, align 8
  %t15 = getelementptr inbounds i8, ptr %m9, i64 8
  store ptr null, ptr %t15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 16, i1 false)
  %t16 = call ptr @"??0S@c6@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m8, ptr %m10)
  %t17 = load i32, ptr %m8, align 4
  %t18 = call i32 @"?f@c6@@YAHUS@1@@Z"(i32 %t17)
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t14, %t19
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %v113, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = add nsw i32 %t20, %t25
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %v113, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 10000
  %t32 = add nsw i32 %t26, %t31
  ret i32 %t32
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v115 = alloca i32, align 4
  store i32 0, ptr %v115, align 4
  %t0 = load i32, ptr %v115, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"?run@c0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v115, align 4
  %t4 = load i32, ptr %v115, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = call i32 @"?run@c1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v115, align 4
  %t8 = load i32, ptr %v115, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i32 @"?run@c2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v115, align 4
  %t12 = load i32, ptr %v115, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = call i32 @"?run@c3@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v115, align 4
  %t16 = load i32, ptr %v115, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = call i32 @"?run@c4@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v115, align 4
  %t20 = load i32, ptr %v115, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"?run@c5@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v115, align 4
  %t24 = load i32, ptr %v115, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = call i32 @"?run@c6@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v115, align 4
  %t28 = load i32, ptr %v115, align 4
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0?$S@H@c0@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$S@H@c0@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c1@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@c1@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c2@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@c2@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$V@S@c3@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0$$V@S@c3@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@c4@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@c4@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@S@c5@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v88, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@S@c5@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@c6@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@c6@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

