target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 3, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = load i64, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t4 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = load i64, ptr %m2, align 4
  %t6 = call i32 @"??$f@UV@n0@@U12@U12@@n0@@YAHUV@0@00@Z"(i64 %t5, i64 %t3, i64 %t1)
  ret i32 %t6
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"??$f@UV@n1@@@n1@@YAHAEBUV@0@@Z"(ptr %m0)
  %t2 = call i32 @"??$f@$$V@n1@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 3, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 2, ptr %m2, align 4
  %t5 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 1, ptr %t5, align 4
  %t6 = call i32 @"??$f@UV@n1@@U12@@n1@@YAHAEBUV@0@0@Z"(ptr %m2, ptr %m1)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v48 = alloca [8 x i8], align 4
  %v49 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 8, i1 false)
  store i32 3, ptr %v48, align 4
  %t0 = getelementptr inbounds i8, ptr %v48, i64 4
  store i32 1, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 8, i1 false)
  store i32 4, ptr %v49, align 4
  %t1 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 4, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = call i32 @"??$f@UV@n2@@AEAU12@AEBU12@@n2@@YAH$$QEAUV@0@AEAU10@AEBU10@@Z"(ptr %m0, ptr %v48, ptr %v49)
  %t4 = call i32 @"??$f@AEAUV@n2@@@n2@@YAHAEAUV@0@@Z"(ptr %v48)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i64 @"?mk@n3@@YA?AUV@1@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v55, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v55, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

define dso_local i64 @"?mk@n3@@YA?AUV@1@U21@@Z"(i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v57 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v57, i64 4
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %v57, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load i64, ptr %m0, align 4
  ret i64 %t4
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"??$f@HUV@n3@@H@n3@@YAHHUV@0@H@Z"(i32 1, i64 %t1, i32 4)
  ret i32 %t2
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 4, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = load i64, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t3 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = call i32 @"??$f@UD@n4@@UV@2@UC@2@@n4@@YAHUD@0@UV@0@UC@0@@Z"(ptr %m2, i64 %t2, i8 %t0)
  ret i32 %t5
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = load i64, ptr %m1, align 4
  %t4 = call i32 @"??$f@UV@n5@@U12@@n5@@YAHUV@0@0@Z"(i64 %t3, i64 %t1)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v100 = alloca i32, align 4
  store i32 7, ptr %v100, align 4
  %t0 = load i32, ptr %v100, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v100, align 4
  %t4 = load i32, ptr %v100, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v100, align 4
  %t8 = load i32, ptr %v100, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v100, align 4
  %t12 = load i32, ptr %v100, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v100, align 4
  %t16 = load i32, ptr %v100, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v100, align 4
  %t20 = load i32, ptr %v100, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v100, align 4
  %t24 = load i32, ptr %v100, align 4
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$f@UV@n0@@U12@U12@@n0@@YAHUV@0@00@Z"(i64 %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v102 = alloca [8 x i8], align 4
  %v103 = alloca [8 x i8], align 4
  %v104 = alloca [8 x i8], align 4
  %v20 = alloca [3 x [8 x i8]], align 4
  store i64 %a0, ptr %v102, align 4
  store i64 %a1, ptr %v103, align 4
  store i64 %a2, ptr %v104, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v20, ptr align 4 %v102, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v20, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v103, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v20, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v104, i64 8, i1 false)
  %t2 = udiv i64 24, 8
  %t3 = sext i32 100 to i64
  %t4 = mul i64 %t2, %t3
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v20, i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t4, %t10
  %t12 = trunc i64 %t11 to i32
  ret i32 %t12
}

$"??$f@UV@n0@@U12@U12@@n0@@YAHUV@0@00@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UV@n1@@@n1@@YAHAEBUV@0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v102 = alloca ptr, align 8
  %v31 = alloca [4 x [8 x i8]], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  store i32 0, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v31, i64 8
  %t2 = load ptr, ptr %v102, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v31, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 8, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 9, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v31, i64 24
  %t6 = load ptr, ptr %v102, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t6, i64 8, i1 false)
  store i32 0, ptr %v32, align 4
  store ptr %v31, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %v31, i64 32
  store ptr %t7, ptr %m1, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load ptr, ptr %m1, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m0, align 8
  store ptr %t11, ptr %v33, align 8
  %t12 = load i32, ptr %v32, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = load ptr, ptr %v33, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 2
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr %v33, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t17, %t20
  store i32 %t21, ptr %v32, align 4
  br label %L3
L3:
  %t22 = load ptr, ptr %m0, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  store ptr %t23, ptr %m0, align 8
  br label %L1
L4:
  %t24 = load i32, ptr %v32, align 4
  %t25 = sext i32 1000 to i64
  %t26 = mul i64 32, %t25
  %t27 = sext i32 %t24 to i64
  %t28 = add i64 %t27, %t26
  %t29 = trunc i64 %t28 to i32
  ret i32 %t29
}

$"??$f@UV@n1@@@n1@@YAHAEBUV@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$V@n1@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v31 = alloca [2 x [8 x i8]], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  store i32 0, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v31, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 8, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 9, ptr %t2, align 4
  store i32 0, ptr %v32, align 4
  store ptr %v31, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %v31, i64 16
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v33, align 8
  %t8 = load i32, ptr %v32, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = load ptr, ptr %v33, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v33, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v32, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  store ptr %t19, ptr %m0, align 8
  br label %L1
L4:
  %t20 = load i32, ptr %v32, align 4
  %t21 = sext i32 1000 to i64
  %t22 = mul i64 16, %t21
  %t23 = sext i32 %t20 to i64
  %t24 = add i64 %t23, %t22
  %t25 = trunc i64 %t24 to i32
  ret i32 %t25
}

$"??$f@$$V@n1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@UV@n1@@U12@@n1@@YAHAEBUV@0@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v31 = alloca [6 x [8 x i8]], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  store ptr %a1, ptr %v103, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  store i32 0, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v31, i64 8
  %t2 = load ptr, ptr %v102, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v31, i64 16
  %t4 = load ptr, ptr %v103, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr %v31, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 8, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 9, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v31, i64 32
  %t8 = load ptr, ptr %v102, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t7, ptr align 4 %t8, i64 8, i1 false)
  %t9 = getelementptr inbounds i8, ptr %v31, i64 40
  %t10 = load ptr, ptr %v103, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t9, ptr align 4 %t10, i64 8, i1 false)
  store i32 0, ptr %v32, align 4
  store ptr %v31, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %v31, i64 48
  store ptr %t11, ptr %m1, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load ptr, ptr %m1, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m0, align 8
  store ptr %t15, ptr %v33, align 8
  %t16 = load i32, ptr %v32, align 4
  %t17 = mul nsw i32 %t16, 7
  %t18 = load ptr, ptr %v33, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 2
  %t21 = add nsw i32 %t17, %t20
  %t22 = load ptr, ptr %v33, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t21, %t24
  store i32 %t25, ptr %v32, align 4
  br label %L3
L3:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  store ptr %t27, ptr %m0, align 8
  br label %L1
L4:
  %t28 = load i32, ptr %v32, align 4
  %t29 = sext i32 1000 to i64
  %t30 = mul i64 48, %t29
  %t31 = sext i32 %t28 to i64
  %t32 = add i64 %t31, %t30
  %t33 = trunc i64 %t32 to i32
  ret i32 %t33
}

$"??$f@UV@n1@@U12@@n1@@YAHAEBUV@0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UV@n2@@AEAU12@AEBU12@@n2@@YAH$$QEAUV@0@AEAU10@AEBU10@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  %v44 = alloca [3 x [8 x i8]], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  store ptr %a1, ptr %v103, align 8
  store ptr %a2, ptr %v104, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v102, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v44, i64 8
  %t2 = load ptr, ptr %v103, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v44, i64 16
  %t4 = load ptr, ptr %v104, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %t4, i64 8, i1 false)
  store i32 0, ptr %v45, align 4
  store ptr %v44, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %v44, i64 24
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr %v46, align 8
  %t10 = load i32, ptr %v45, align 4
  %t11 = mul nsw i32 %t10, 7
  %t12 = load ptr, ptr %v46, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr %v46, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t15, %t18
  store i32 %t19, ptr %v45, align 4
  br label %L3
L3:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  store ptr %t21, ptr %m0, align 8
  br label %L1
L4:
  %t22 = load i32, ptr %v45, align 4
  %t23 = sext i32 1000 to i64
  %t24 = mul i64 24, %t23
  %t25 = sext i32 %t22 to i64
  %t26 = add i64 %t25, %t24
  %t27 = trunc i64 %t26 to i32
  ret i32 %t27
}

$"??$f@UV@n2@@AEAU12@AEBU12@@n2@@YAH$$QEAUV@0@AEAU10@AEBU10@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@AEAUV@n2@@@n2@@YAHAEAUV@0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v102 = alloca ptr, align 8
  %v44 = alloca [1 x [8 x i8]], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v102, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %t0, i64 8, i1 false)
  store i32 0, ptr %v45, align 4
  store ptr %v44, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %v44, i64 8
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v46, align 8
  %t6 = load i32, ptr %v45, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = load ptr, ptr %v46, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v46, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t11, %t14
  store i32 %t15, ptr %v45, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v45, align 4
  %t19 = sext i32 1000 to i64
  %t20 = mul i64 8, %t19
  %t21 = sext i32 %t18 to i64
  %t22 = add i64 %t21, %t20
  %t23 = trunc i64 %t22 to i32
  ret i32 %t23
}

$"??$f@AEAUV@n2@@@n2@@YAHAEAUV@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@HUV@n3@@H@n3@@YAHHUV@0@H@Z"(i32 %a0, i64 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v102 = alloca i32, align 4
  %v103 = alloca [8 x i8], align 4
  %v104 = alloca i32, align 4
  %v63 = alloca [3 x [8 x i8]], align 4
  %v64 = alloca i32, align 4
  %v65 = alloca ptr, align 8
  store i32 %a0, ptr %v102, align 4
  store i64 %a1, ptr %v103, align 4
  store i32 %a2, ptr %v104, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 24, i1 false)
  %t0 = load i32, ptr %v102, align 4
  %t1 = call i64 @"?mk@n3@@YA?AUV@1@H@Z"(i32 %t0)
  store i64 %t1, ptr %v63, align 4
  %t2 = getelementptr inbounds i8, ptr %v63, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v103, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 4
  %t4 = call i64 @"?mk@n3@@YA?AUV@1@U21@@Z"(i64 %t3)
  store i64 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v63, i64 16
  %t6 = load i32, ptr %v104, align 4
  %t7 = call i64 @"?mk@n3@@YA?AUV@1@H@Z"(i32 %t6)
  store i64 %t7, ptr %t5, align 4
  store i32 0, ptr %v64, align 4
  store ptr %v63, ptr %m1, align 8
  %t8 = getelementptr inbounds i8, ptr %v63, i64 24
  store ptr %t8, ptr %m2, align 8
  br label %L1
L1:
  %t9 = load ptr, ptr %m1, align 8
  %t10 = load ptr, ptr %m2, align 8
  %t11 = icmp ne ptr %t9, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %m1, align 8
  store ptr %t12, ptr %v65, align 8
  %t13 = load i32, ptr %v64, align 4
  %t14 = mul nsw i32 %t13, 7
  %t15 = load ptr, ptr %v65, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v65, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t18, %t21
  store i32 %t22, ptr %v64, align 4
  br label %L3
L3:
  %t23 = load ptr, ptr %m1, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  store ptr %t24, ptr %m1, align 8
  br label %L1
L4:
  %t25 = load i32, ptr %v64, align 4
  %t26 = sext i32 1000 to i64
  %t27 = mul i64 24, %t26
  %t28 = sext i32 %t25 to i64
  %t29 = add i64 %t28, %t27
  %t30 = trunc i64 %t29 to i32
  ret i32 %t30
}

$"??$f@HUV@n3@@H@n3@@YAHHUV@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UD@n4@@UV@2@UC@2@@n4@@YAHUD@0@UV@0@UC@0@@Z"(ptr %a0, i64 %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca [8 x i8], align 4
  %v104 = alloca [1 x i8], align 1
  %v82 = alloca [3 x [8 x i8]], align 4
  %v83 = alloca i32, align 4
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  store i64 %a1, ptr %v103, align 4
  store i8 %a2, ptr %v104, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v82, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v102, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v82, ptr align 4 %t0, i64 8, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v82, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v103, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v82, i64 16
  call void @"??BC@n4@@QEBA?AUV@1@XZ"(ptr %v104, ptr sret([8 x i8]) align 4 %t2)
  store i32 0, ptr %v83, align 4
  store ptr %v82, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %v82, i64 24
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v84, align 8
  %t8 = load i32, ptr %v83, align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = load ptr, ptr %v84, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v84, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t13, %t16
  store i32 %t17, ptr %v83, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  store ptr %t19, ptr %m0, align 8
  br label %L1
L4:
  %t20 = load i32, ptr %v83, align 4
  %t21 = sext i32 1000 to i64
  %t22 = mul i64 24, %t21
  %t23 = sext i32 %t20 to i64
  %t24 = add i64 %t23, %t22
  %t25 = trunc i64 %t24 to i32
  ret i32 %t25
}

$"??$f@UD@n4@@UV@2@UC@2@@n4@@YAHUD@0@UV@0@UC@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UV@n5@@U12@@n5@@YAHUV@0@0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v102 = alloca [8 x i8], align 4
  %v103 = alloca [8 x i8], align 4
  %v95 = alloca [2 x [8 x i8]], align 4
  %v96 = alloca i32, align 4
  %v97 = alloca ptr, align 8
  store i64 %a0, ptr %v102, align 4
  store i64 %a1, ptr %v103, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v95, ptr align 4 %v102, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v95, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %v103, i64 8, i1 false)
  store i32 0, ptr %v96, align 4
  store ptr %v95, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %v95, i64 16
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v97, align 8
  %t6 = load i32, ptr %v96, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = load ptr, ptr %v97, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v97, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t11, %t14
  store i32 %t15, ptr %v96, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v96, align 4
  %t19 = sext i32 1000 to i64
  %t20 = mul i64 16, %t19
  %t21 = sext i32 %t18 to i64
  %t22 = add i64 %t21, %t20
  %t23 = trunc i64 %t22 to i32
  ret i32 %t23
}

$"??$f@UV@n5@@U12@@n5@@YAHUV@0@0@Z" = comdat any

define linkonce_odr dso_local void @"??BC@n4@@QEBA?AUV@1@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 7, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 8, ptr %t0, align 4
  ret void
}

$"??BC@n4@@QEBA?AUV@1@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

