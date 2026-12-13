target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?G@@3USV@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0WV@@QEAA@PEB_WH@Z"(ptr @"?W@@3UWV@@B", ptr @.str.1, i32 4)
  ret void
}

@"?W@@3UWV@@B" = internal global [16 x i8] zeroinitializer, align 8

@"?P@@3UPair@@B" = internal constant <{ ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @.str.2, [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @.str.3, [16 x i8] c"\03\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Null@?$K@D@@2USV@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr @"?Null@?$K@D@@2USV@@B", align 8
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  %t9 = getelementptr inbounds i8, ptr @"?G@@3USV@@B", i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  %t12 = load ptr, ptr @"?G@@3USV@@B", align 8
  %t13 = sext i32 2 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  %t18 = load ptr, ptr @"?Tail@?$K@D@@2USV@@B", align 8
  %t19 = sext i32 0 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  %t23 = add nsw i32 %t17, %t22
  %t24 = getelementptr inbounds i8, ptr @"?Tail@?$K@D@@2USV@@B", i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 1000
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr @"?W@@3UWV@@B", align 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 2
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load i16, ptr %t31, align 2
  %t33 = zext i16 %t32 to i32
  %t34 = add nsw i32 %t27, %t33
  %t35 = getelementptr inbounds i8, ptr @"?W@@3UWV@@B", i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 10000
  %t38 = add nsw i32 %t34, %t37
  %t39 = load ptr, ptr @"?P@@3UPair@@B", align 8
  %t40 = sext i32 0 to i64
  %t41 = getelementptr inbounds i8, ptr %t39, i64 %t40
  %t42 = load i8, ptr %t41, align 1
  %t43 = sext i8 %t42 to i32
  %t44 = add nsw i32 %t38, %t43
  %t45 = getelementptr inbounds i8, ptr @"?P@@3UPair@@B", i64 16
  %t46 = load ptr, ptr %t45, align 8
  %t47 = sext i32 2 to i64
  %t48 = getelementptr inbounds i8, ptr %t46, i64 %t47
  %t49 = load i8, ptr %t48, align 1
  %t50 = sext i8 %t49 to i32
  %t51 = add nsw i32 %t44, %t50
  %t52 = getelementptr inbounds i8, ptr @"?P@@3UPair@@B", i64 32
  %t53 = load i32, ptr %t52, align 4
  %t54 = mul nsw i32 %t53, 100000
  %t55 = add nsw i32 %t51, %t54
  ret i32 %t55
}

define linkonce_odr dso_local ptr @"??0WV@@QEAA@PEB_WH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v25, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0WV@@QEAA@PEB_WH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0SV@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v18, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0SV@@QEAA@PEBDH@Z" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Tail@?$K@D@@2USV@@B@@YAXXZ", ptr @"?Tail@?$K@D@@2USV@@B" }]

@.str.0 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

@.str.1 = private unnamed_addr constant [5 x i16] [i16 119, i16 105, i16 100, i16 101, i16 0], align 2

@.str.2 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"two\00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"null\00", align 1

@.str.5 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

$"?Null@?$K@D@@2USV@@B" = comdat any

@"?Null@?$K@D@@2USV@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @.str.4, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, comdat, align 8

define linkonce_odr dso_local void @"??__E?Tail@?$K@D@@2USV@@B@@YAXXZ"() comdat {
L0:
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.5, i64 %t0
  %t2 = call ptr @"??0SV@@QEAA@PEBDH@Z"(ptr @"?Tail@?$K@D@@2USV@@B", ptr %t1, i32 3)
  ret void
}

$"??__E?Tail@?$K@D@@2USV@@B@@YAXXZ" = comdat any

$"?Tail@?$K@D@@2USV@@B" = comdat any

@"?Tail@?$K@D@@2USV@@B" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

