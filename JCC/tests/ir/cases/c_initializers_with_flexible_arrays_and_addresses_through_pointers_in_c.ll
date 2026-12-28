target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"items" = dso_local global <{ [8 x i8], ptr, [8 x i8], ptr, [16 x i8] }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.0, [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @.str.1, [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 16

@"second_id" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"items", i64 16) }>, align 8

@"first_id" = dso_local global <{ ptr }> <{ ptr @"items" }>, align 8

@"last_name" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"items", i64 24) }>, align 8

@"counts" = dso_local global [16 x i8] c"\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"named" = dso_local global [4 x i8] c"owx\00", align 1

@"empty" = dso_local global [8 x i8] c"\00\00\00\00(\00\00\00", align 4

define dso_local i32 @"run"() {
L0:
  %t0 = load ptr, ptr @"second_id", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 2
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load ptr, ptr @"first_id", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 1
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  call void @"abort"()
  br label %L4
L4:
  %t7 = getelementptr inbounds i8, ptr @"named", i64 1
  %t8 = sext i32 1 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = getelementptr inbounds i8, ptr @"counts", i64 4
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = call i32 @"add"(i32 %t16, i32 %t11)
  %t18 = getelementptr inbounds i8, ptr @"empty", i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  %t21 = load ptr, ptr @"last_name", align 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = sext i32 0 to i64
  %t24 = getelementptr inbounds i8, ptr %t22, i64 %t23
  %t25 = load i8, ptr %t24, align 1
  %t26 = sext i8 %t25 to i32
  %t27 = add nsw i32 %t20, %t26
  ret i32 %t27
}

define dso_local i32 @"add"(i32 %a0, i32 %a1) {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = load i32, ptr %v43, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

@.str.0 = private unnamed_addr constant [2 x i8] c"1\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"2\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"wx\00", align 1

declare dso_local void @"abort"()

