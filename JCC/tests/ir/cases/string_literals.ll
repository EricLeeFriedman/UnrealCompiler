target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?length@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %v13, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = icmp ne i8 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v13, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v13, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v13, align 4
  ret i32 %t8
}

define dso_local i32 @"?checksum@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v14, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %v16, align 4
  br label %L3
L3:
  %t9 = load ptr, ptr %v14, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 1
  store ptr %t10, ptr %v14, align 8
  br label %L1
L4:
  %t11 = load i32, ptr %v16, align 4
  ret i32 %t11
}

define dso_local ptr @"?name@@YAPEBDH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v17, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t4 = phi ptr [ @.str.1, %L4 ], [ @.str.2, %L5 ]
  br label %L3
L3:
  %t5 = phi ptr [ @.str.0, %L1 ], [ %t4, %L6 ]
  ret ptr %t5
}

define dso_local ptr @"?escapes@@YAPEBDXZ"() {
L0:
  ret ptr @.str.3
}

define dso_local i32 @"?at@@YAHH@Z"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @.str.4, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = trunc i64 6 to i32
  %t5 = sext i8 %t3 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca ptr, align 8
  %t0 = call ptr @"?escapes@@YAPEBDXZ"()
  store ptr %t0, ptr %v23, align 8
  %t1 = call i32 @"?length@@YAHPEBD@Z"(ptr @.str.5)
  %t2 = call i32 @"?length@@YAHPEBD@Z"(ptr @.str.6)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call ptr @"?name@@YAPEBDH@Z"(i32 0)
  %t5 = call i32 @"?checksum@@YAHPEBD@Z"(ptr %t4)
  %t6 = srem i32 %t5, 1000
  %t7 = add nsw i32 %t3, %t6
  %t8 = call ptr @"?name@@YAPEBDH@Z"(i32 1)
  %t9 = call i32 @"?checksum@@YAHPEBD@Z"(ptr %t8)
  %t10 = srem i32 %t9, 1000
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"?name@@YAPEBDH@Z"(i32 5)
  %t13 = call i32 @"?checksum@@YAHPEBD@Z"(ptr %t12)
  %t14 = srem i32 %t13, 1000
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr %v23, align 8
  %t17 = call i32 @"?length@@YAHPEBD@Z"(ptr %t16)
  %t18 = add nsw i32 %t15, %t17
  %t19 = load ptr, ptr %v23, align 8
  %t20 = sext i32 1 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t18, %t23
  %t25 = load ptr, ptr %v23, align 8
  %t26 = sext i32 10 to i64
  %t27 = getelementptr inbounds i8, ptr %t25, i64 %t26
  %t28 = load i8, ptr %t27, align 1
  %t29 = sext i8 %t28 to i32
  %t30 = add nsw i32 %t24, %t29
  %t31 = load ptr, ptr %v23, align 8
  %t32 = sext i32 12 to i64
  %t33 = getelementptr inbounds i8, ptr %t31, i64 %t32
  %t34 = call i32 @"?checksum@@YAHPEBD@Z"(ptr %t33)
  %t35 = srem i32 %t34, 1000
  %t36 = add nsw i32 %t30, %t35
  %t37 = call i32 @"?at@@YAHH@Z"(i32 1)
  %t38 = add nsw i32 %t36, %t37
  ret i32 %t38
}

@.str.0 = private unnamed_addr constant [5 x i8] c"zero\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"many\00", align 1

@.str.3 = private unnamed_addr constant [31 x i8] c"a\09b\0A\22q\22\5C AA\00tailjoinedraw\5Cn\22x\22\00", align 1

@.str.4 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.5 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

