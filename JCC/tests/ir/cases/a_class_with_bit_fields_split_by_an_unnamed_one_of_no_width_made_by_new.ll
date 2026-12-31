target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca [24 x i8], align 8
  %v30 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t1 = call ptr @"??0Info@@QEAA@HH@Z"(ptr %t0, i32 1, i32 0)
  store ptr %t0, ptr %v28, align 8
  %t2 = load ptr, ptr %v28, align 8
  store ptr @"??_7Base@@6B@", ptr %v29, align 8
  %t3 = getelementptr inbounds i8, ptr %v29, i64 8
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  store ptr @"??_7Info@@6B@", ptr %v29, align 8
  %t6 = getelementptr inbounds i8, ptr %v29, i64 16
  %t7 = getelementptr inbounds i8, ptr %t2, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t6, ptr align 8 %t7, i64 8, i1 false)
  %t8 = load ptr, ptr %v28, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 16
  %t10 = load i8, ptr %t9, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t12 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t13 = load ptr, ptr %v28, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  %t15 = load i8, ptr %t14, align 1
  %t16 = lshr i8 %t15, 1
  %t17 = trunc i8 %t16 to i1
  br i1 %t17, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t18 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t19 = add nsw i32 %t12, %t18
  %t20 = getelementptr inbounds i8, ptr %v29, i64 17
  %t21 = load i8, ptr %t20, align 1
  %t22 = trunc i8 %t21 to i1
  br i1 %t22, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t23 = phi i32 [ 10, %L7 ], [ 0, %L8 ]
  %t24 = add nsw i32 %t19, %t23
  %t25 = getelementptr inbounds i8, ptr %v29, i64 17
  %t26 = load i8, ptr %t25, align 1
  %t27 = lshr i8 %t26, 1
  %t28 = trunc i8 %t27 to i1
  br i1 %t28, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t29 = phi i32 [ 5, %L10 ], [ 0, %L11 ]
  %t30 = add nsw i32 %t24, %t29
  %t31 = getelementptr inbounds i8, ptr %v29, i64 20
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  %t34 = trunc i64 24 to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v30, align 4
  %t36 = load ptr, ptr %v28, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L13, label %L14
L13:
  %t38 = load ptr, ptr %t36, align 8
  %t39 = getelementptr inbounds ptr, ptr %t38, i64 0
  %t40 = load ptr, ptr %t39, align 8
  %t41 = call ptr %t40(ptr %t36, i32 1)
  br label %L14
L14:
  %t42 = load i32, ptr %v30, align 4
  call void @"??1Base@@UEAA@XZ"(ptr %v29)
  ret i32 %t42
}

define linkonce_odr dso_local ptr @"??0Info@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  store ptr @"??_7Info@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %v17, align 4
  %t4 = icmp ne i32 %t3, 0
  %t5 = zext i1 %t4 to i8
  %t6 = load i8, ptr %t2, align 1
  %t7 = and i8 %t6, -2
  %t8 = and i8 %t5, 1
  %t9 = shl i8 %t8, 0
  %t10 = or i8 %t7, %t9
  store i8 %t10, ptr %t2, align 1
  %t11 = getelementptr inbounds i8, ptr %t1, i64 16
  %t12 = load i32, ptr %v18, align 4
  %t13 = icmp ne i32 %t12, 0
  %t14 = zext i1 %t13 to i8
  %t15 = load i8, ptr %t11, align 1
  %t16 = and i8 %t15, -3
  %t17 = and i8 %t14, 1
  %t18 = shl i8 %t17, 1
  %t19 = or i8 %t16, %t18
  store i8 %t19, ptr %t11, align 1
  %t20 = getelementptr inbounds i8, ptr %t1, i64 17
  %t21 = zext i1 true to i8
  %t22 = load i8, ptr %t20, align 1
  %t23 = and i8 %t22, -2
  %t24 = and i8 %t21, 1
  %t25 = shl i8 %t24, 0
  %t26 = or i8 %t23, %t25
  store i8 %t26, ptr %t20, align 1
  %t27 = getelementptr inbounds i8, ptr %t1, i64 17
  %t28 = zext i1 false to i8
  %t29 = load i8, ptr %t27, align 1
  %t30 = and i8 %t29, -3
  %t31 = and i8 %t28, 1
  %t32 = shl i8 %t31, 1
  %t33 = or i8 %t30, %t32
  store i8 %t33, ptr %t27, align 1
  %t34 = getelementptr inbounds i8, ptr %t1, i64 20
  %t35 = load i32, ptr %v17, align 4
  %t36 = load i32, ptr %v18, align 4
  %t37 = add nsw i32 %t35, %t36
  store i32 %t37, ptr %t34, align 4
  %t38 = load ptr, ptr %this.addr, align 8
  ret ptr %t38
}

$"??0Info@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Info@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GInfo@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Info@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GInfo@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GInfo@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

