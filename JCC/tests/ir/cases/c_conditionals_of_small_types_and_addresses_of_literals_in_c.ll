target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"kb" = dso_local global i8 1, align 1

@"kc" = dso_local global i8 97, align 1

@"ks" = dso_local global i16 3, align 2

@"uc" = dso_local global i8 200, align 1

@"us" = dso_local global i16 7, align 2

@.compoundliteral.0 = internal global [4 x i8] c"\0C\00\00\00", align 4

@"gp" = dso_local global <{ ptr }> <{ ptr @.compoundliteral.0 }>, align 8

define dso_local i32 @"t0"() {
L0:
  %t0 = sext i32 1000 to i64
  %t1 = mul i64 4, %t0
  %t2 = sext i32 100 to i64
  %t3 = mul i64 4, %t2
  %t4 = add i64 %t1, %t3
  %t5 = sext i32 10 to i64
  %t6 = mul i64 4, %t5
  %t7 = add i64 %t4, %t6
  %t8 = add i64 %t7, 4
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

define dso_local i32 @"t1"() {
L0:
  ret i32 1
}

define dso_local i32 @"t2"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v19 = alloca ptr, align 8
  store i32 5, ptr %m0, align 4
  store ptr %m0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v19, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"t3"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v25 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v25, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v25, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"t4"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %v27 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m0, ptr %v27, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = sext i32 2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define dso_local i32 @"t5"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 9, ptr %m0, align 4
  %t0 = call i32 @"f"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"t6"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  store i32 0, ptr %v32, align 4
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v33, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %m0, align 4
  store ptr %m0, ptr %v34, align 8
  %t3 = load ptr, ptr %v34, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v32, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v32, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v33, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v33, align 4
  br label %L1
L4:
  %t9 = load i32, ptr %v32, align 4
  ret i32 %t9
}

define dso_local i32 @"t7"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  store ptr @.str.0, ptr %m0, align 8
  store ptr %m0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"t8"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  store i32 4, ptr %v38, align 4
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = load i32, ptr %v38, align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr %v38, align 4
  store i32 2, ptr %m1, align 4
  %t3 = load i32, ptr %v38, align 4
  ret i32 %t3
}

define dso_local i32 @"t9"() {
L0:
  %t0 = mul nsw i32 1, 10
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"t10"() {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

define dso_local i32 @"t11"() {
L0:
  %t0 = load ptr, ptr @"gp", align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local float @"t12f"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v44 = alloca ptr, align 8
  store float 0x3FF8000000000000, ptr %m0, align 4
  store ptr %m0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

define dso_local i32 @"t12"() {
L0:
  %t0 = call float @"t12f"()
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"run"() {
L0:
  %t0 = call i32 @"t0"()
  %t1 = icmp ne i32 %t0, 4444
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"t1"()
  %t3 = icmp ne i32 %t2, 1
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"t2"()
  %t5 = icmp ne i32 %t4, 7
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"t3"()
  %t7 = icmp ne i32 %t6, 12
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"t4"()
  %t9 = icmp ne i32 %t8, 3
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"t5"()
  %t11 = icmp ne i32 %t10, 9
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"t6"()
  %t13 = icmp ne i32 %t12, 3
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"t7"()
  %t15 = icmp ne i32 %t14, 98
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"t8"()
  %t17 = icmp ne i32 %t16, 7
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"t9"()
  %t19 = icmp ne i32 %t18, 11
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"t10"()
  %t21 = icmp ne i32 %t20, 4
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"t11"()
  %t23 = icmp ne i32 %t22, 12
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"t12"()
  %t25 = icmp ne i32 %t24, 3
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  ret i32 0
}

define internal i32 @"f"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

