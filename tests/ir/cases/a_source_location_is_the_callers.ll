target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @"?current@source_location@std@@SA?AV12@PEBU__impl@12@@Z"(ptr sret([8 x i8]) align 8 @"?global@@3Vsource_location@std@@A", ptr @.srcloc.0)
  ret void
}

@"?global@@3Vsource_location@std@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?where@@YAIVsource_location@std@@@Z"(i64 %a0) {
L0:
  %v28 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v28, align 8
  %t0 = call i32 @"?line@source_location@std@@QEBAIXZ"(ptr %v28)
  %t1 = mul i32 %t0, 1000
  %t2 = call i32 @"?column@source_location@std@@QEBAIXZ"(ptr %v28)
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?length@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 0, ptr %v37, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %v37, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v37, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v37, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v37, align 4
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca i32, align 4
  %v40 = alloca [8 x i8], align 8
  %v41 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  call void @"?current@source_location@std@@SA?AV12@PEBU__impl@12@@Z"(ptr sret([8 x i8]) align 8 %m0, ptr @.srcloc.1)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"?where@@YAIVsource_location@std@@@Z"(i64 %t0)
  store i32 %t1, ptr %v39, align 4
  call void @"?current@source_location@std@@SA?AV12@PEBU__impl@12@@Z"(ptr sret([8 x i8]) align 8 %v40, ptr @.srcloc.2)
  %t2 = call ptr @"??0A@@QEAA@XZ"(ptr %v41)
  %t3 = load i32, ptr %v39, align 4
  %t4 = mul i32 %t3, 31
  %t5 = call i32 @"?line@source_location@std@@QEBAIXZ"(ptr %v40)
  %t6 = mul i32 %t5, 100
  %t7 = add i32 %t4, %t6
  %t8 = call i32 @"?column@source_location@std@@QEBAIXZ"(ptr %v40)
  %t9 = add i32 %t7, %t8
  store i32 %t9, ptr %v39, align 4
  %t10 = load i32, ptr %v39, align 4
  %t11 = mul i32 %t10, 31
  %t12 = call i32 @"?line@source_location@std@@QEBAIXZ"(ptr @"?global@@3Vsource_location@std@@A")
  %t13 = mul i32 %t12, 100
  %t14 = add i32 %t11, %t13
  %t15 = call i32 @"?column@source_location@std@@QEBAIXZ"(ptr @"?global@@3Vsource_location@std@@A")
  %t16 = add i32 %t14, %t15
  store i32 %t16, ptr %v39, align 4
  %t17 = load i32, ptr %v39, align 4
  %t18 = mul i32 %t17, 31
  %t19 = call i32 @"?line@source_location@std@@QEBAIXZ"(ptr %v41)
  %t20 = mul i32 %t19, 100
  %t21 = add i32 %t18, %t20
  %t22 = call i32 @"?column@source_location@std@@QEBAIXZ"(ptr %v41)
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v39, align 4
  store ptr @.str.6, ptr %v42, align 8
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t24 = load i32, ptr %v43, align 4
  %t25 = load ptr, ptr %v42, align 8
  %t26 = call i32 @"?length@@YAHPEBD@Z"(ptr %t25)
  %t27 = icmp slt i32 %t24, %t26
  br i1 %t27, label %L2, label %L4
L2:
  %t28 = load ptr, ptr %v42, align 8
  %t29 = load i32, ptr %v43, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t32 to i32
  %t34 = sext i8 47 to i32
  %t35 = icmp eq i32 %t33, %t34
  br i1 %t35, label %L6, label %L5
L5:
  %t36 = load ptr, ptr %v42, align 8
  %t37 = load i32, ptr %v43, align 4
  %t38 = sext i32 %t37 to i64
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i8, ptr %t39, align 1
  %t41 = sext i8 %t40 to i32
  %t42 = sext i8 92 to i32
  %t43 = icmp eq i32 %t41, %t42
  br label %L6
L6:
  %t44 = phi i1 [ true, %L2 ], [ %t43, %L5 ]
  br i1 %t44, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t45 = phi i32 [ 1000, %L7 ], [ 0, %L8 ]
  %t46 = load i32, ptr %v39, align 4
  %t47 = add i32 %t46, %t45
  store i32 %t47, ptr %v39, align 4
  br label %L3
L3:
  %t48 = load i32, ptr %v43, align 4
  %t49 = add nsw i32 %t48, 1
  store i32 %t49, ptr %v43, align 4
  br label %L1
L4:
  %t50 = load i32, ptr %v39, align 4
  %t51 = urem i32 %t50, 1000000
  ret i32 %t51
}

define linkonce_odr dso_local void @"?current@source_location@std@@SA?AV12@PEBU__impl@12@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v26 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %a0, ptr %v15, align 8
  store ptr null, ptr %v26, align 8
  %t0 = load ptr, ptr %v15, align 8
  store ptr %t0, ptr %v26, align 8
  ret void
}

$"?current@source_location@std@@SA?AV12@PEBU__impl@12@@Z" = comdat any

define linkonce_odr dso_local i32 @"?line@source_location@std@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"?line@source_location@std@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?column@source_location@std@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 20
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"?column@source_location@std@@QEBAIXZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?current@source_location@std@@SA?AV12@PEBU__impl@12@@Z"(ptr sret([8 x i8]) align 8 %t1, ptr @.srcloc.3)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0A@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.1 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.3 = private unnamed_addr constant [10 x i8] c"int run()\00", align 1

@.str.4 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.5 = private unnamed_addr constant [10 x i8] c"int run()\00", align 1

@.str.6 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.7 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.8 = private unnamed_addr constant [7 x i8] c"A::A()\00", align 1

@.srcloc.0 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.0, ptr @.str.1, i32 18, i32 13 }

@.srcloc.1 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.2, ptr @.str.3, i32 23, i32 18 }

@.srcloc.2 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.4, ptr @.str.5, i32 24, i32 15 }

@.srcloc.3 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.7, ptr @.str.8, i32 19, i32 35 }

