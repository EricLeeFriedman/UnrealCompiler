target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?local_test@@YAXAEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = call i64 @"?current@SL@@SA?AU1@PEBD@Z"(ptr @.str.1)
  store i64 %t0, ptr %m0, align 8
  %t1 = load ptr, ptr %m0, align 8
  %t2 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t1, ptr @.str.0)
  %t3 = load ptr, ptr %v19, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = call i32 @"?same@@YAHPEBD0@Z"(ptr @.str.3, ptr @.str.2)
  %t7 = mul nsw i32 2, %t6
  %t8 = load ptr, ptr %v19, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v22 = alloca i32, align 4
  store i32 0, ptr %v22, align 4
  call void @"?local_test@@YAXAEAH@Z"(ptr %v22)
  %t0 = load i32, ptr %v22, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i64 @"?current@SL@@SA?AU1@PEBD@Z"(ptr @.str.5)
  store i64 %t2, ptr %m0, align 8
  %t3 = load ptr, ptr %m0, align 8
  %t4 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t3, ptr @.str.4)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i64 @"?current@SL@@SA?AU1@PEBD@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?current@SL@@SA?AU1@PEBD@Z" = comdat any

define internal i32 @"?same@@YAHPEBD0@Z"(ptr %a0, ptr %a1) {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L4, label %L5
L4:
  %t4 = load ptr, ptr %v16, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = load ptr, ptr %v17, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t5 to i32
  %t9 = sext i8 %t7 to i32
  %t10 = icmp eq i32 %t8, %t9
  br label %L5
L5:
  %t11 = phi i1 [ false, %L1 ], [ %t10, %L4 ]
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %v16, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 1
  store ptr %t13, ptr %v16, align 8
  %t14 = load ptr, ptr %v17, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  store ptr %t15, ptr %v17, align 8
  br label %L1
L3:
  %t16 = load ptr, ptr %v16, align 8
  %t17 = load i8, ptr %t16, align 1
  %t18 = load ptr, ptr %v17, align 8
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t17 to i32
  %t21 = sext i8 %t19 to i32
  %t22 = icmp eq i32 %t20, %t21
  %t23 = zext i1 %t22 to i32
  ret i32 %t23
}

@.str.0 = private unnamed_addr constant [31 x i8] c"void __cdecl local_test(int &)\00", align 1

@.str.1 = private unnamed_addr constant [31 x i8] c"void __cdecl local_test(int &)\00", align 1

@.str.2 = private unnamed_addr constant [31 x i8] c"void __cdecl local_test(int &)\00", align 1

@.str.3 = private unnamed_addr constant [31 x i8] c"void __cdecl local_test(int &)\00", align 1

@.str.4 = private unnamed_addr constant [22 x i8] c"int __cdecl run(void)\00", align 1

@.str.5 = private unnamed_addr constant [22 x i8] c"int __cdecl run(void)\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

