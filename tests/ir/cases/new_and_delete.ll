target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?numbers@@YAHXZ"() {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr %t0, ptr %v38, align 8
  %t1 = load ptr, ptr %v38, align 8
  store i32 5, ptr %t1, align 4
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 7, ptr %t2, align 4
  store ptr %t2, ptr %v39, align 8
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i32 0, ptr %t3, align 4
  store ptr %t3, ptr %v40, align 8
  %t4 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  store double 0x4004000000000000, ptr %t4, align 8
  store ptr %t4, ptr %v41, align 8
  %t5 = load ptr, ptr %v38, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v39, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v40, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v41, align 8
  %t16 = load double, ptr %t15, align 8
  %t17 = sitofp i32 1000 to double
  %t18 = fmul double %t16, %t17
  %t19 = fptosi double %t18 to i32
  %t20 = add nsw i32 %t14, %t19
  store i32 %t20, ptr %v42, align 4
  %t21 = load ptr, ptr %v38, align 8
  %t22 = icmp ne ptr %t21, null
  br i1 %t22, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t21, i64 4)
  br label %L2
L2:
  %t23 = load ptr, ptr %v39, align 8
  %t24 = icmp ne ptr %t23, null
  br i1 %t24, label %L3, label %L4
L3:
  call void @"??3@YAXPEAX_K@Z"(ptr %t23, i64 4)
  br label %L4
L4:
  %t25 = load ptr, ptr %v40, align 8
  %t26 = icmp ne ptr %t25, null
  br i1 %t26, label %L5, label %L6
L5:
  call void @"??3@YAXPEAX_K@Z"(ptr %t25, i64 4)
  br label %L6
L6:
  %t27 = load ptr, ptr %v41, align 8
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L7, label %L8
L7:
  call void @"??3@YAXPEAX_K@Z"(ptr %t27, i64 8)
  br label %L8
L8:
  store ptr null, ptr %v43, align 8
  %t29 = load ptr, ptr %v43, align 8
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L9, label %L10
L9:
  call void @"??3@YAXPEAX_K@Z"(ptr %t29, i64 4)
  br label %L10
L10:
  %t31 = load i32, ptr %v42, align 4
  ret i32 %t31
}

define dso_local i32 @"?objects@@YAHXZ"() {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 4, ptr %t1, align 4
  store ptr %t0, ptr %v45, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store ptr %t2, ptr %v46, align 8
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  store i32 4, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 5, ptr %t4, align 4
  store ptr %t3, ptr %v47, align 8
  %t5 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t6 = call ptr @"??0Tracked@@QEAA@H@Z"(ptr %t5, i32 9)
  store ptr %t5, ptr %v48, align 8
  %t7 = load ptr, ptr %v45, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %v45, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr %v46, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr %v46, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v47, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t20, %t23
  %t25 = load ptr, ptr %v47, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t24, %t28
  %t30 = load ptr, ptr %v48, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 10000
  %t33 = add nsw i32 %t29, %t32
  store i32 %t33, ptr %v49, align 4
  %t34 = load ptr, ptr %v45, align 8
  %t35 = icmp ne ptr %t34, null
  br i1 %t35, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t34, i64 8)
  br label %L2
L2:
  %t36 = load ptr, ptr %v46, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L3, label %L4
L3:
  call void @"??3@YAXPEAX_K@Z"(ptr %t36, i64 8)
  br label %L4
L4:
  %t38 = load ptr, ptr %v47, align 8
  %t39 = icmp ne ptr %t38, null
  br i1 %t39, label %L5, label %L6
L5:
  call void @"??3@YAXPEAX_K@Z"(ptr %t38, i64 8)
  br label %L6
L6:
  %t40 = load ptr, ptr %v48, align 8
  %t41 = icmp ne ptr %t40, null
  br i1 %t41, label %L7, label %L8
L7:
  call void @"??1Tracked@@QEAA@XZ"(ptr %t40)
  call void @"??3@YAXPEAX_K@Z"(ptr %t40, i64 4)
  br label %L8
L8:
  %t42 = load i32, ptr %v49, align 4
  %t43 = load i32, ptr @"?ended@@3HA", align 4
  %t44 = mul nsw i32 %t43, 100000
  %t45 = add nsw i32 %t42, %t44
  ret i32 %t45
}

define dso_local i32 @"?arrays@@YAHI@Z"(i32 %a0) {
L0:
  %v50 = alloca i32, align 4
  %v52 = alloca [16 x i8], align 8
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = call ptr @"??0Table@@QEAA@I@Z"(ptr %v52, i32 %t0)
  store i32 0, ptr %v53, align 4
  store i32 0, ptr %v54, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v54, align 4
  %t3 = getelementptr inbounds i8, ptr %v52, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ult i32 %t2, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %v52, align 8
  %t7 = load i32, ptr %v54, align 4
  %t8 = zext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v53, align 4
  %t13 = add i32 %t12, %t11
  store i32 %t13, ptr %v53, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v54, align 4
  %t15 = add i32 %t14, 1
  store i32 %t15, ptr %v54, align 4
  br label %L1
L4:
  call void @"?Free@Table@@QEAAXXZ"(ptr %v52)
  call void @"?Free@Table@@QEAAXXZ"(ptr %v52)
  %t16 = sext i32 16 to i64
  %t17 = mul i64 %t16, 1
  %t18 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t17)
  call void @llvm.memset.p0.i64(ptr align 1 %t18, i8 0, i64 %t17, i1 false)
  store ptr %t18, ptr %v55, align 8
  %t19 = sext i32 4 to i64
  %t20 = mul i64 %t19, 8
  %t21 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t20)
  store ptr %t21, ptr %v56, align 8
  %t22 = load ptr, ptr %v56, align 8
  %t23 = sext i32 3 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  store i32 6, ptr %t25, align 4
  %t26 = load i32, ptr %v53, align 4
  %t27 = load ptr, ptr %v55, align 8
  %t28 = sext i32 15 to i64
  %t29 = getelementptr inbounds i8, ptr %t27, i64 %t28
  %t30 = load i8, ptr %t29, align 1
  %t31 = sext i8 %t30 to i32
  %t32 = add nsw i32 %t26, %t31
  %t33 = load ptr, ptr %v56, align 8
  %t34 = sext i32 3 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t32, %t37
  store i32 %t38, ptr %v57, align 4
  %t39 = load ptr, ptr %v55, align 8
  %t40 = icmp ne ptr %t39, null
  br i1 %t40, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t39)
  br label %L6
L6:
  %t41 = load ptr, ptr %v56, align 8
  %t42 = icmp ne ptr %t41, null
  br i1 %t42, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t41)
  br label %L8
L8:
  %t43 = load i32, ptr %v57, align 4
  ret i32 %t43
}

define dso_local i32 @"?in_place@@YAHXZ"() {
L0:
  %v59 = alloca [32 x i8], align 1
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 8, i1 false)
  store i32 8, ptr %v59, align 4
  %t0 = getelementptr inbounds i8, ptr %v59, i64 4
  store i32 9, ptr %t0, align 4
  store ptr %v59, ptr %v60, align 8
  %t1 = sext i32 16 to i64
  %t2 = getelementptr inbounds i8, ptr %v59, i64 %t1
  %t3 = call ptr @"??0Tracked@@QEAA@H@Z"(ptr %t2, i32 2)
  store ptr %t2, ptr %v61, align 8
  %t4 = sext i32 24 to i64
  %t5 = getelementptr inbounds i8, ptr %v59, i64 %t4
  store i32 11, ptr %t5, align 4
  store ptr %t5, ptr %v62, align 8
  %t6 = load ptr, ptr %v60, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v60, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t7, %t11
  %t13 = load ptr, ptr %v61, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr %v62, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v60, align 8
  %t22 = icmp eq ptr %t21, %v59
  br i1 %t22, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t23 = phi i32 [ 100000, %L1 ], [ 0, %L2 ]
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?numbers@@YAHXZ"()
  %t1 = call i32 @"?objects@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?arrays@@YAHI@Z"(i32 5)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?in_place@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0Tracked@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Tracked@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Tracked@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Tracked@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Table@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = zext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  store ptr %t5, ptr %t1, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load i32, ptr %v33, align 4
  store i32 %t7, ptr %t6, align 4
  store i32 0, ptr %v36, align 4
  br label %L1
L1:
  %t8 = load i32, ptr %v36, align 4
  %t9 = load i32, ptr %v33, align 4
  %t10 = icmp ult i32 %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load i32, ptr %v36, align 4
  %t12 = mul i32 %t11, 3
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load i32, ptr %v36, align 4
  %t16 = zext i32 %t15 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t14, i64 %t17
  store i32 %t12, ptr %t18, align 4
  br label %L3
L3:
  %t19 = load i32, ptr %v36, align 4
  %t20 = add i32 %t19, 1
  store i32 %t20, ptr %v36, align 4
  br label %L1
L4:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0Table@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local void @"?Free@Table@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t5)
  br label %L4
L4:
  %t7 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t7, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 0, ptr %t9, align 4
  br label %L2
L2:
  ret void
}

$"?Free@Table@@QEAAXXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

