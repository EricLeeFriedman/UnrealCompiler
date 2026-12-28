target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?info@@3UInfo@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?zero@@3UCounted@@B" = internal constant [4 x i8] c"\00\00\00\00", align 4

define dso_local ptr @"?construct@@YAPEAUE@@W4Phase@@@Z"(i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  ret ptr null
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca i32, align 4
  store i32 0, ptr %v38, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 32
  %t2 = getelementptr inbounds i8, ptr @"?table@Statics@@2QBUReg@@B", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t3, @"?construct@@YAPEAUE@@W4Phase@@@Z"
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 32
  %t7 = getelementptr inbounds i8, ptr @"?table@Statics@@2QBUReg@@B", i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load ptr, ptr %t8, align 8
  %t10 = icmp eq ptr %t9, @"?info@@3UInfo@@A"
  br label %L2
L2:
  %t11 = phi i1 [ false, %L0 ], [ %t10, %L1 ]
  br i1 %t11, label %L3, label %L4
L3:
  %t12 = load i32, ptr %v38, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v38, align 4
  br label %L4
L4:
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 32
  %t16 = getelementptr inbounds i8, ptr @"?table@Statics@@2QBUReg@@B", i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 2
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i16, ptr %t21, align 2
  %t23 = zext i16 %t22 to i32
  %t24 = zext i16 76 to i32
  %t25 = icmp eq i32 %t23, %t24
  br i1 %t25, label %L5, label %L6
L5:
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 32
  %t28 = getelementptr inbounds i8, ptr @"?table@Statics@@2QBUReg@@B", i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 28
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp eq i32 %t30, 0
  br label %L6
L6:
  %t32 = phi i1 [ false, %L4 ], [ %t31, %L5 ]
  br i1 %t32, label %L7, label %L8
L7:
  %t33 = load i32, ptr %v38, align 4
  %t34 = add nsw i32 %t33, 2
  store i32 %t34, ptr %v38, align 4
  br label %L8
L8:
  %t35 = load i32, ptr @"?zero@@3UCounted@@B", align 4
  %t36 = icmp eq i32 %t35, 0
  br i1 %t36, label %L9, label %L10
L9:
  %t37 = load i32, ptr %v38, align 4
  %t38 = add nsw i32 %t37, 4
  store i32 %t38, ptr %v38, align 4
  br label %L10
L10:
  %t39 = load i32, ptr %v38, align 4
  ret i32 %t39
}

@.str.0 = private unnamed_addr constant [19 x i16] [i16 69, i16 76, i16 105, i16 102, i16 101, i16 116, i16 105, i16 109, i16 101, i16 67, i16 111, i16 110, i16 100, i16 105, i16 116, i16 105, i16 111, i16 110, i16 0], align 2

$"?table@Statics@@2QBUReg@@B" = comdat any

@"?table@Statics@@2QBUReg@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, [8 x i8] }> <{ ptr @"?construct@@YAPEAUE@@W4Phase@@@Z", ptr @.str.0, ptr @"?info@@3UInfo@@A", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, comdat, align 16

