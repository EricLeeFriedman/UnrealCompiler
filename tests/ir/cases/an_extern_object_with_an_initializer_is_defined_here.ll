target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?NAME_Parens@@3UName@@B", ptr @.str.0)
  ret void
}

@"?NAME_Parens@@3UName@@B" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?NAME_Equals@@3UName@@B", ptr @.str.1)
  ret void
}

@"?NAME_Equals@@3UName@@B" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?NAME_Braces@@3UName@@B", ptr @.str.2)
  ret void
}

@"?NAME_Braces@@3UName@@B" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?NAME_Mutable@@3UName@@A", ptr @.str.3)
  ret void
}

@"?NAME_Mutable@@3UName@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr @"?NAME_Later@@3UName@@B", ptr @.str.4)
  ret void
}

@"?NAME_Later@@3UName@@B" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?NAME_Parens@@3UName@@B", align 4
  %t1 = sext i8 85 to i32
  %t2 = mul nsw i32 %t1, 100
  %t3 = sub nsw i32 %t0, %t2
  %t4 = sext i8 110 to i32
  %t5 = sub nsw i32 %t3, %t4
  %t6 = load i32, ptr @"?NAME_Equals@@3UName@@B", align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = sext i8 101 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = sub nsw i32 %t7, %t9
  %t11 = sext i8 113 to i32
  %t12 = sub nsw i32 %t10, %t11
  %t13 = load i32, ptr @"?NAME_Braces@@3UName@@B", align 4
  %t14 = add nsw i32 %t12, %t13
  %t15 = sext i8 98 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = sub nsw i32 %t14, %t16
  %t18 = sext i8 114 to i32
  %t19 = sub nsw i32 %t17, %t18
  %t20 = load i32, ptr @"?NAME_Mutable@@3UName@@A", align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = sext i8 109 to i32
  %t23 = mul nsw i32 %t22, 100
  %t24 = sub nsw i32 %t21, %t23
  %t25 = sext i8 117 to i32
  %t26 = sub nsw i32 %t24, %t25
  %t27 = load i32, ptr @"?NAME_Later@@3UName@@B", align 4
  %t28 = add nsw i32 %t26, %t27
  %t29 = sext i8 108 to i32
  %t30 = mul nsw i32 %t29, 100
  %t31 = sub nsw i32 %t28, %t30
  %t32 = sext i8 97 to i32
  %t33 = sub nsw i32 %t31, %t32
  %t34 = add nsw i32 %t33, 7
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v14, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = load ptr, ptr %v14, align 8
  %t9 = sext i32 1 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t7, %t12
  store i32 %t13, ptr %t1, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0Name@@QEAA@PEBD@Z" = comdat any

@llvm.global_ctors = appending global [5 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.2", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.3", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.4", ptr null }]

@.str.0 = private unnamed_addr constant [27 x i8] c"UniqueObjectNameForCooking\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"eq\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"br\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"mu\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"la\00", align 1

