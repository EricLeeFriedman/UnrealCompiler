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
  %t10 = mul i64 %t9, 1
  %t11 = add i64 %t10, 8
  %t12 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t11)
  store i64 %t9, ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store i64 0, ptr %m3, align 8
  br label %L1
L1:
  %t14 = load i64, ptr %m3, align 8
  %t15 = icmp ult i64 %t14, %t9
  br i1 %t15, label %L2, label %L3
L2:
  %t16 = getelementptr inbounds [1 x i8], ptr %t13, i64 %t14
  %t17 = call ptr @"??0G@@QEAA@H@Z"(ptr %m4, i32 4)
  %t18 = call ptr @"??0W@@QEAA@AEBUG@@@Z"(ptr %t16, ptr %m4)
  call void @"??1G@@QEAA@XZ"(ptr %m4)
  %t19 = add i64 %t14, 1
  store i64 %t19, ptr %m3, align 8
  br label %L1
L3:
  store ptr %t13, ptr %v26, align 8
  %t20 = load ptr, ptr %v26, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L4, label %L5
L4:
  %t22 = getelementptr inbounds i8, ptr %t20, i64 -8
  %t23 = load i64, ptr %t22, align 8
  store i64 %t23, ptr %m5, align 8
  br label %L6
L6:
  %t24 = load i64, ptr %m5, align 8
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %L7, label %L8
L7:
  %t26 = sub i64 %t24, 1
  store i64 %t26, ptr %m5, align 8
  %t27 = getelementptr inbounds [1 x i8], ptr %t20, i64 %t26
  call void @"??1W@@QEAA@XZ"(ptr %t27)
  br label %L6
L8:
  %t28 = mul i64 %t23, 1
  %t29 = add i64 %t28, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t22, i64 %t29)
  br label %L5
L5:
  %t30 = call i32 (ptr, ...) @"printf"(ptr @.str.1)
  store i64 0, ptr %m6, align 8
  br label %L9
L9:
  %t31 = load i64, ptr %m6, align 8
  %t32 = icmp ult i64 %t31, 70
  br i1 %t32, label %L10, label %L11
L10:
  %t33 = getelementptr inbounds [1 x i8], ptr %v27, i64 %t31
  %t34 = call ptr @"??0G@@QEAA@H@Z"(ptr %m7, i32 4)
  %t35 = call ptr @"??0W@@QEAA@AEBUG@@@Z"(ptr %t33, ptr %m7)
  call void @"??1G@@QEAA@XZ"(ptr %m7)
  %t36 = add i64 %t31, 1
  store i64 %t36, ptr %m6, align 8
  br label %L9
L11:
  store i64 70, ptr %m8, align 8
  br label %L12
L12:
  %t37 = load i64, ptr %m8, align 8
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %L13, label %L14
L13:
  %t39 = sub i64 %t37, 1
  store i64 %t39, ptr %m8, align 8
  %t40 = mul i64 %t39, 1
  %t41 = getelementptr inbounds i8, ptr %v27, i64 %t40
  call void @"??1W@@QEAA@XZ"(ptr %t41)
  br label %L12
L14:
  %t42 = getelementptr inbounds i8, ptr %v25, i64 2
  call void @"??1W@@QEAA@XZ"(ptr %t42)
  %t43 = getelementptr inbounds i8, ptr %v25, i64 1
  call void @"??1W@@QEAA@XZ"(ptr %t43)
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

