target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [8 x i8], align 8
  %v25 = alloca [3 x [1 x i8]], align 1
  %v26 = alloca ptr, align 8
  %v27 = alloca [70 x [1 x i8]], align 1
  %t0 = call ptr @"??0G@@QEAA@H@Z"(ptr %m0, i32 4)
  %t1 = call ptr @"??0W@@QEAA@AEBUG@@@Z"(ptr %v25, ptr %m0)
  call void @"??1G@@QEAA@XZ"(ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v25, i64 1
  %t3 = call ptr @"??0G@@QEAA@H@Z"(ptr %m1, i32 4)
  %t4 = call ptr @"??0W@@QEAA@AEBUG@@@Z"(ptr %t2, ptr %m1)
  call void @"??1G@@QEAA@XZ"(ptr %m1)
  %t5 = getelementptr inbounds i8, ptr %v25, i64 2
  %t6 = call ptr @"??0G@@QEAA@H@Z"(ptr %m2, i32 4)
  %t7 = call ptr @"??0W@@QEAA@AEBUG@@@Z"(ptr %t5, ptr %m2)
  call void @"??1G@@QEAA@XZ"(ptr %m2)
  %t8 = call i32 (ptr, ...) @"printf"(ptr @.str.0)
  %t9 = sext i32 2 to i64
  %t10 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 10)
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store i64 2, ptr %t10, align 8
  store i64 0, ptr %m3, align 8
  br label %L1
L1:
  %t12 = load i64, ptr %m3, align 8
  %t13 = icmp ult i64 %t12, 2
  br i1 %t13, label %L2, label %L3
L2:
  %t14 = getelementptr inbounds [1 x i8], ptr %t11, i64 %t12
  %t15 = call ptr @"??0G@@QEAA@H@Z"(ptr %m4, i32 4)
  %t16 = call ptr @"??0W@@QEAA@AEBUG@@@Z"(ptr %t14, ptr %m4)
  call void @"??1G@@QEAA@XZ"(ptr %m4)
  %t17 = add i64 %t12, 1
  store i64 %t17, ptr %m3, align 8
  br label %L1
L3:
  store ptr %t11, ptr %v26, align 8
  %t18 = load ptr, ptr %v26, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L4, label %L5
L4:
  %t20 = getelementptr inbounds i8, ptr %t18, i64 -8
  %t21 = load i64, ptr %t20, align 8
  store i64 %t21, ptr %m5, align 8
  br label %L6
L6:
  %t22 = load i64, ptr %m5, align 8
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %L7, label %L8
L7:
  %t24 = sub i64 %t22, 1
  store i64 %t24, ptr %m5, align 8
  %t25 = getelementptr inbounds [1 x i8], ptr %t18, i64 %t24
  call void @"??1W@@QEAA@XZ"(ptr %t25)
  br label %L6
L8:
  %t26 = mul i64 %t21, 1
  %t27 = add i64 %t26, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t20, i64 %t27)
  br label %L5
L5:
  %t28 = call i32 (ptr, ...) @"printf"(ptr @.str.1)
  store i64 0, ptr %m6, align 8
  br label %L9
L9:
  %t29 = load i64, ptr %m6, align 8
  %t30 = icmp ult i64 %t29, 70
  br i1 %t30, label %L10, label %L11
L10:
  %t31 = getelementptr inbounds [1 x i8], ptr %v27, i64 %t29
  %t32 = call ptr @"??0G@@QEAA@H@Z"(ptr %m7, i32 4)
  %t33 = call ptr @"??0W@@QEAA@AEBUG@@@Z"(ptr %t31, ptr %m7)
  call void @"??1G@@QEAA@XZ"(ptr %m7)
  %t34 = add i64 %t29, 1
  store i64 %t34, ptr %m6, align 8
  br label %L9
L11:
  store i64 70, ptr %m8, align 8
  br label %L12
L12:
  %t35 = load i64, ptr %m8, align 8
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %L13, label %L14
L13:
  %t37 = sub i64 %t35, 1
  store i64 %t37, ptr %m8, align 8
  %t38 = mul i64 %t37, 1
  %t39 = getelementptr inbounds i8, ptr %v27, i64 %t38
  call void @"??1W@@QEAA@XZ"(ptr %t39)
  br label %L12
L14:
  %t40 = getelementptr inbounds i8, ptr %v25, i64 2
  call void @"??1W@@QEAA@XZ"(ptr %t40)
  %t41 = getelementptr inbounds i8, ptr %v25, i64 1
  call void @"??1W@@QEAA@XZ"(ptr %t41)
  call void @"??1W@@QEAA@XZ"(ptr %v25)
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v16, align 4
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0G@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@AEBUG@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0W@@QEAA@AEBUG@@@Z" = comdat any

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1W@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.5)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1W@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"| \00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"| \00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"G%d \00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"W%d \00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"~%d \00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"~W \00", align 1

declare dso_local i32 @"printf"(ptr, ...)

