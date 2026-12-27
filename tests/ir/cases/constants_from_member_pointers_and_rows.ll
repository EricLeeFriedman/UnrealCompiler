target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_derived@@3UDerived@@A" = dso_local global [12 x i8] c"\05\00\00\00\0C\00\00\00\07\00\00\00", align 4

@"?g_only@@3UOnly@@A" = dso_local global [8 x i8] c"\05\00\00\00\0C\00\00\00", align 4

@"?kOnly@@3UOnly@@B" = internal constant [8 x i8] c"\01\00\00\00\04\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?members@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 19098
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"?rows@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 234566
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t5 = load i32, ptr @"?g_derived@@3UDerived@@A", align 4
  %t6 = icmp ne i32 %t5, 5
  br i1 %t6, label %L6, label %L5
L5:
  %t7 = getelementptr inbounds i8, ptr @"?g_derived@@3UDerived@@A", i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp ne i32 %t8, 12
  br label %L6
L6:
  %t10 = phi i1 [ true, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L8, label %L7
L7:
  %t11 = getelementptr inbounds i8, ptr @"?g_derived@@3UDerived@@A", i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp ne i32 %t12, 7
  br label %L8
L8:
  %t14 = phi i1 [ true, %L6 ], [ %t13, %L7 ]
  br i1 %t14, label %L9, label %L10
L9:
  ret i32 2
L10:
  %t15 = load i32, ptr @"?g_only@@3UOnly@@A", align 4
  %t16 = icmp eq i32 %t15, 5
  br i1 %t16, label %L11, label %L12
L11:
  %t17 = getelementptr inbounds i8, ptr @"?g_only@@3UOnly@@A", i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp eq i32 %t18, 12
  br label %L12
L12:
  %t20 = phi i1 [ false, %L10 ], [ %t19, %L11 ]
  br i1 %t20, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t21 = phi i32 [ 0, %L13 ], [ 3, %L14 ]
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"?members@@YAHXZ"() comdat {
L0:
  %v19 = alloca [8 x i8], align 4
  %v20 = alloca i32, align 4
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v24 = alloca [2 x ptr], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 8, i1 false)
  store i32 3, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 4, ptr %t0, align 4
  store i32 4, ptr %v20, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %v19, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 10
  store i32 %t5, ptr %t3, align 4
  store ptr %v19, ptr %v21, align 8
  store i32 0, ptr %v20, align 4
  %t6 = load ptr, ptr %v21, align 8
  %t7 = load i32, ptr %v20, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store i32 5, ptr %t9, align 4
  store ptr @"?sum@Point@@QEBAHXZ", ptr %v22, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 16, i1 false)
  store ptr @"?times@Point@@QEAAHH@Z", ptr %v24, align 8
  %t10 = getelementptr inbounds i8, ptr %v24, i64 8
  store ptr null, ptr %t10, align 8
  %t11 = load ptr, ptr %v22, align 8
  %t12 = call i32 %t11(ptr %v19)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = load ptr, ptr %v21, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %v24, i64 %t16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call i32 %t18(ptr %t14, i32 2)
  %t20 = add nsw i32 %t13, %t19
  ret i32 %t20
}

$"?members@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?rows@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v26 = alloca [2 x [3 x i32]], align 4
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 12, i1 false)
  store i32 1, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v26, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 5, ptr %t3, align 4
  store i32 0, ptr %v27, align 4
  store ptr %v26, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %v26, i64 24
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v28, align 8
  %t9 = load ptr, ptr %v28, align 8
  store ptr %t9, ptr %m2, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 12
  store ptr %t10, ptr %m3, align 8
  br label %L5
L5:
  %t11 = load ptr, ptr %m2, align 8
  %t12 = load ptr, ptr %m3, align 8
  %t13 = icmp ne ptr %t11, %t12
  br i1 %t13, label %L6, label %L8
L6:
  %t14 = load ptr, ptr %m2, align 8
  store ptr %t14, ptr %v29, align 8
  %t15 = load i32, ptr %v27, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = load ptr, ptr %v29, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %t17, align 4
  %t20 = load i32, ptr %t17, align 4
  %t21 = add nsw i32 %t16, %t20
  store i32 %t21, ptr %v27, align 4
  br label %L7
L7:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store ptr %t23, ptr %m2, align 8
  br label %L5
L8:
  br label %L3
L3:
  %t24 = load ptr, ptr %m0, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 12
  store ptr %t25, ptr %m0, align 8
  br label %L1
L4:
  store ptr %v26, ptr %m4, align 8
  %t26 = getelementptr inbounds i8, ptr %v26, i64 24
  store ptr %t26, ptr %m5, align 8
  br label %L9
L9:
  %t27 = load ptr, ptr %m4, align 8
  %t28 = load ptr, ptr %m5, align 8
  %t29 = icmp ne ptr %t27, %t28
  br i1 %t29, label %L10, label %L12
L10:
  %t30 = load ptr, ptr %m4, align 8
  store ptr %t30, ptr %v30, align 8
  %t31 = load ptr, ptr %v30, align 8
  %t32 = sext i32 2 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = load i32, ptr %v27, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v27, align 4
  br label %L11
L11:
  %t38 = load ptr, ptr %m4, align 8
  %t39 = getelementptr inbounds i8, ptr %t38, i64 12
  store ptr %t39, ptr %m4, align 8
  br label %L9
L12:
  %t40 = load i32, ptr %v27, align 4
  ret i32 %t40
}

$"?rows@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@Point@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?sum@Point@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?times@Point@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t4, %t7
  ret i32 %t8
}

$"?times@Point@@QEAAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

