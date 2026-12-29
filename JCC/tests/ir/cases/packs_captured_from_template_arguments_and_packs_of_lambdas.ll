target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v76, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v77, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$twice@$00$01$02@@YAHXZ"() comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %t0 = mul nsw i32 1, 2
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = mul nsw i32 2, 2
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = mul nsw i32 3, 2
  store i32 %t4, ptr %t3, align 4
  %t5 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t5
}

$"??$twice@$00$01$02@@YAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v76, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v76, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 1, %t1
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v76, align 8
  %t0 = load ptr, ptr %v75, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v76, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"lambda.2"(ptr %m0)
  %t4 = load ptr, ptr %v75, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %m1, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 4
  %t7 = load ptr, ptr %v76, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = call i32 @"lambda.3"(ptr %m1)
  %t10 = add nsw i32 %t3, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$inner@$00$01@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = mul nsw i32 1, 2
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = mul nsw i32 2, 2
  store i32 %t2, ptr %t1, align 4
  %t3 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t3
}

$"??$inner@$00$01@@YAHXZ" = comdat any

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v76, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v76, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  %t4 = load ptr, ptr %v76, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t3, align 4
  %t7 = call i32 @"lambda.5"(ptr %m0)
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??$again@$03$04@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %t0 = mul nsw i32 4, 2
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = mul nsw i32 5, 2
  store i32 %t2, ptr %t1, align 4
  %t3 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t3
}

$"??$again@$03$04@@YAHXZ" = comdat any

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$twice@$S@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.6"(ptr %m0)
  ret i32 %t0
}

$"??$twice@$S@@YAHXZ" = comdat any

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v76, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = add i64 %t2, %t1
  %t4 = load ptr, ptr %v76, align 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = add i64 %t3, %t5
  %t7 = load ptr, ptr %v77, align 8
  %t8 = load i64, ptr %t7, align 8
  %t9 = add i64 %t6, %t8
  %t10 = trunc i64 %t9 to i32
  ret i32 %t10
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v76, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v77, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v77, align 8
  %t8 = load double, ptr %t7, align 8
  %t9 = fptosi double %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$sizes@HDN@@YAHXZ"() comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  store i64 4, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store i64 8, ptr %t1, align 8
  %t2 = call i32 @"lambda.7"(ptr %m0)
  store i32 3, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  %t4 = trunc i32 3 to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  %t6 = sitofp i32 3 to double
  store double %t6, ptr %t5, align 8
  %t7 = call i32 @"lambda.8"(ptr %m1)
  %t8 = add nsw i32 %t2, %t7
  ret i32 %t8
}

$"??$sizes@HDN@@YAHXZ" = comdat any

define internal void @"lambda.9"(ptr %closure) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v76, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 3
  store i32 %t5, ptr %t3, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$into@$00$02@@YAHAEAY03H@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load ptr, ptr %v30, align 8
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  store ptr %t8, ptr %t4, align 8
  call void @"lambda.9"(ptr %m0)
  %t9 = load ptr, ptr %v30, align 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = load ptr, ptr %v30, align 8
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t14, %t20
  %t22 = load ptr, ptr %v30, align 8
  %t23 = sext i32 2 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t21, %t27
  %t29 = load ptr, ptr %v30, align 8
  %t30 = sext i32 3 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t28, %t33
  ret i32 %t34
}

$"??$into@$00$02@@YAHAEAY03H@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca [3 x i32], align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v76, align 8
  store i32 %a0, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v39, align 4
  %t2 = getelementptr inbounds i8, ptr %v39, i64 4
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v39, i64 8
  %t6 = load i32, ptr %v38, align 4
  store i32 %t6, ptr %t5, align 4
  store i32 0, ptr %v40, align 4
  store ptr %v39, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %v39, i64 12
  store ptr %t7, ptr %m1, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load ptr, ptr %m1, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %v41, align 4
  %t13 = load i32, ptr %v40, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load i32, ptr %v41, align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v40, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v40, align 4
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"??$list@$00$01@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"lambda.11"(ptr %m0, i32 9)
  ret i32 %t1
}

$"??$list@$00$01@@YAHXZ" = comdat any

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca [3 x i32], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v76, align 8
  store i32 %a0, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v48, align 4
  %t2 = getelementptr inbounds i8, ptr %v48, i64 4
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %v48, i64 8
  %t6 = load i32, ptr %v47, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v48, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = trunc i64 12 to i32
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$list_of@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  store i32 %a1, ptr %v76, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %v76, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = call i32 @"lambda.13"(ptr %m0, i32 7)
  ret i32 %t5
}

$"??$list_of@HH@@YAHHH@Z" = comdat any

define internal i64 @"lambda.14"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c1, ptr %v76, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 100 to i64
  %t1 = mul i64 2, %t0
  %t2 = load ptr, ptr %v75, align 8
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t3, align 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %t2, align 4
  %t9 = add nsw i32 %t8, %t7
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t1, %t10
  ret i64 %t11
}

define linkonce_odr dso_local void @"??$counted@$00$01@Counted@@QEAA?A_PXZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 1, %t2
  store i32 %t3, ptr %t0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 12
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 2, %t6
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  store ptr %t8, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"??$counted@$00$01@Counted@@QEAA?A_PXZ" = comdat any

define internal i64 @"lambda.15"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 100 to i64
  %t1 = mul i64 0, %t0
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t1, %t4
  ret i64 %t5
}

define linkonce_odr dso_local void @"??$counted@$S@Counted@@QEAA?A_PXZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"??$counted@$S@Counted@@QEAA?A_PXZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v71 = alloca [4 x i32], align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 16, i1 false)
  store i32 1, ptr %v71, align 4
  %t0 = getelementptr inbounds i8, ptr %v71, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v71, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v71, i64 12
  store i32 4, ptr %t2, align 4
  store i32 5, ptr %v72, align 4
  %t3 = call i32 @"??$twice@$00$01$02@@YAHXZ"()
  %t4 = call i32 @"??$inner@$00$01@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$again@$03$04@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$twice@$00$01$02@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$inner@$00$01@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 11
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??$again@$03$04@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 13
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"??$twice@$S@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v73, align 4
  %t21 = load i32, ptr %v73, align 4
  %t22 = mul nsw i32 %t21, 31
  %t23 = call i32 @"??$sizes@HDN@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v73, align 4
  %t25 = load i32, ptr %v73, align 4
  %t26 = mul nsw i32 %t25, 31
  %t27 = call i32 @"??$into@$00$02@@YAHAEAY03H@Z"(ptr %v71)
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v73, align 4
  %t29 = load i32, ptr %v73, align 4
  %t30 = mul nsw i32 %t29, 31
  %t31 = call i32 @"??$list@$00$01@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v73, align 4
  %t33 = load i32, ptr %v73, align 4
  %t34 = mul nsw i32 %t33, 31
  %t35 = call i32 @"??$list_of@HH@@YAHHH@Z"(i32 1, i32 2)
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v73, align 4
  %t37 = load i32, ptr %v73, align 4
  %t38 = mul nsw i32 %t37, 31
  call void @"??$counted@$00$01@Counted@@QEAA?A_PXZ"(ptr %v72, ptr sret([16 x i8]) align 8 %m0)
  %t39 = call i64 @"lambda.14"(ptr %m0)
  %t40 = trunc i64 %t39 to i32
  %t41 = add nsw i32 %t38, %t40
  call void @"??$counted@$S@Counted@@QEAA?A_PXZ"(ptr %v72, ptr sret([8 x i8]) align 8 %m1)
  %t42 = call i64 @"lambda.15"(ptr %m1)
  %t43 = trunc i64 %t42 to i32
  %t44 = add nsw i32 %t41, %t43
  store i32 %t44, ptr %v73, align 4
  %t45 = load i32, ptr %v73, align 4
  %t46 = mul nsw i32 %t45, 31
  %t47 = call i32 @"??$called@$00$01$02@@YAHXZ"()
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v73, align 4
  %t49 = load i32, ptr %v73, align 4
  %t50 = mul nsw i32 %t49, 31
  %t51 = call i32 @"??$called_with@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t52 = add nsw i32 %t50, %t51
  ret i32 %t52
}

define internal i32 @"lambda.17"(ptr %closure) {
L0:
  %v60 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %v60 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %v60 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.20"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v75, align 4
  store i32 %a1, ptr %v76, align 4
  store i32 %a2, ptr %v77, align 4
  %t0 = call i32 @"lambda.17"(ptr %v75)
  %t1 = call i32 @"lambda.18"(ptr %v76)
  %t2 = call i32 @"lambda.19"(ptr %v77)
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$called@$00$01$02@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %t0 = mul nsw i32 3, 3
  store i32 %t0, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = mul nsw i32 2, 3
  store i32 %t2, ptr %m4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %m4, i64 4, i1 false)
  %t3 = load i32, ptr %m3, align 4
  %t4 = mul nsw i32 1, 3
  store i32 %t4, ptr %m6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %m6, i64 4, i1 false)
  %t5 = load i32, ptr %m5, align 4
  %t6 = call i32 @"lambda.20"(ptr %m0, i32 %t5, i32 %t3, i32 %t1)
  ret i32 %t6
}

$"??$called@$00$01$02@@YAHXZ" = comdat any

define internal i32 @"lambda.26"(ptr %closure, i32 %a0) {
L0:
  %v75 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v66, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.27"(ptr %closure, i32 %a0) {
L0:
  %v76 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v76, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v66, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.28"(ptr %closure, i32 %a0) {
L0:
  %v77 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v77, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v66, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.25"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  %v331 = alloca ptr, align 8
  %v332 = alloca ptr, align 8
  %v333 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v75, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v76, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v77, align 8
  store ptr %a0, ptr %v331, align 8
  store ptr %a1, ptr %v332, align 8
  store ptr %a2, ptr %v333, align 8
  %t0 = load ptr, ptr %v331, align 8
  %t1 = load ptr, ptr %v75, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.26"(ptr %t0, i32 %t2)
  %t4 = load ptr, ptr %v332, align 8
  %t5 = load ptr, ptr %v76, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = call i32 @"lambda.27"(ptr %t4, i32 %t6)
  %t8 = load ptr, ptr %v333, align 8
  %t9 = load ptr, ptr %v77, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = call i32 @"lambda.28"(ptr %t8, i32 %t10)
  %t12 = add nsw i32 %t7, %t11
  %t13 = add nsw i32 %t3, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??$called_with@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  store i32 %a1, ptr %v76, align 4
  store i32 %a2, ptr %v77, align 4
  store ptr %v75, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v76, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v77, ptr %t1, align 8
  %t2 = load i32, ptr %v77, align 4
  store i32 %t2, ptr %m1, align 4
  %t3 = load i32, ptr %v76, align 4
  store i32 %t3, ptr %m2, align 4
  %t4 = load i32, ptr %v75, align 4
  store i32 %t4, ptr %m3, align 4
  %t5 = call i32 @"lambda.25"(ptr %m0, ptr %m3, ptr %m2, ptr %m1)
  ret i32 %t5
}

$"??$called_with@HHH@@YAHHHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

