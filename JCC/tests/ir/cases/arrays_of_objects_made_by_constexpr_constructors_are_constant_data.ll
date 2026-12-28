target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?AllPoolDesc@@3QBUFPoolDesc@@B" = internal constant [24 x i8] c"@\00\00\00\E0\00\00\00`\00\00\00\90\00\00\00\80\00\00\00P\00\00\00", align 16

@"?Pairs@@3QBUPair@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"?Aggs@@3QBUAgg@@B" = internal constant [24 x i8] c"\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00\0A\00\00\00", align 16

define dso_local i32 @"?total@@YAIXZ"() {
L0:
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 0, ptr %v48, align 4
  store i32 0, ptr %v49, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v49, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v49, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr @"?AllPoolDesc@@3QBUFPoolDesc@@B", i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v49, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr @"?AllPoolDesc@@3QBUFPoolDesc@@B", i64 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul i32 %t6, %t12
  %t14 = load i32, ptr %v48, align 4
  %t15 = add i32 %t14, %t13
  store i32 %t15, ptr %v48, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v49, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v49, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v48, align 4
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?total@@YAIXZ"()
  %t1 = mul nsw i32 64, 224
  %t2 = mul nsw i32 96, 144
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 128, 80
  %t5 = add nsw i32 %t3, %t4
  %t6 = icmp ne i32 %t0, %t5
  br i1 %t6, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr @"?Pairs@@3QBUPair@@B", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr @"?Pairs@@3QBUPair@@B", i64 %t12
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t10, %t15
  %t17 = icmp ne i32 %t16, 5
  br i1 %t17, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 12
  %t20 = getelementptr inbounds i8, ptr @"?Aggs@@3QBUAgg@@B", i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 12
  %t26 = getelementptr inbounds i8, ptr @"?Aggs@@3QBUAgg@@B", i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t23, %t28
  %t30 = icmp eq i32 %t29, 16
  br i1 %t30, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t31 = phi i32 [ 0, %L5 ], [ 3, %L6 ]
  ret i32 %t31
}

