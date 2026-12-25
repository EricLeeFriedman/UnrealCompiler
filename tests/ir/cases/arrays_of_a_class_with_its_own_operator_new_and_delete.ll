target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_log@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store i32 3, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = zext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = call ptr @"??_UPlain@@SAPEAX_K@Z"(i64 %t2)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %m0, align 8
  %t5 = icmp ult i64 %t4, %t1
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = getelementptr inbounds [4 x i8], ptr %t3, i64 %t4
  %t7 = call ptr @"??0Plain@@QEAA@XZ"(ptr %t6)
  %t8 = add i64 %t4, 1
  store i64 %t8, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t3, ptr %v43, align 8
  %t9 = load i32, ptr %v42, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = add i64 %t11, 8
  %t13 = icmp ugt i64 %t10, 4611686018427387901
  %t14 = select i1 %t13, i64 -1, i64 %t12
  %t15 = call ptr @"??_UCounted@@SAPEAX_K@Z"(i64 %t14)
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store i64 %t10, ptr %t15, align 8
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t17 = load i64, ptr %m1, align 8
  %t18 = icmp ult i64 %t17, %t10
  br i1 %t18, label %L5, label %L6
L5:
  %t19 = getelementptr inbounds [4 x i8], ptr %t16, i64 %t17
  %t20 = add i64 %t17, 1
  store i64 %t20, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t16, ptr %v44, align 8
  %t21 = load i32, ptr %v42, align 4
  %t22 = zext i32 %t21 to i64
  %t23 = mul i64 %t22, 1
  %t24 = add i64 %t23, 8
  %t25 = icmp ugt i64 %t22, 18446744073709551607
  %t26 = select i1 %t25, i64 -1, i64 %t24
  %t27 = call ptr @"??_UOnly@@SAPEAX_K@Z"(i64 %t26)
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  store i64 %t22, ptr %t27, align 8
  store i64 0, ptr %m2, align 8
  br label %L7
L7:
  %t29 = load i64, ptr %m2, align 8
  %t30 = icmp ult i64 %t29, %t22
  br i1 %t30, label %L8, label %L9
L8:
  %t31 = getelementptr inbounds [1 x i8], ptr %t28, i64 %t29
  %t32 = add i64 %t29, 1
  store i64 %t32, ptr %m2, align 8
  br label %L7
L9:
  store ptr %t28, ptr %v45, align 8
  %t33 = load ptr, ptr %v43, align 8
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  store i32 %t37, ptr %v46, align 4
  %t38 = load ptr, ptr %v43, align 8
  %t39 = icmp ne ptr %t38, null
  br i1 %t39, label %L10, label %L11
L10:
  call void @"??_VPlain@@SAXPEAX@Z"(ptr %t38)
  br label %L11
L11:
  %t40 = load ptr, ptr %v44, align 8
  %t41 = icmp ne ptr %t40, null
  br i1 %t41, label %L12, label %L13
L12:
  %t42 = getelementptr inbounds i8, ptr %t40, i64 -8
  %t43 = load i64, ptr %t42, align 8
  store i64 %t43, ptr %m3, align 8
  br label %L14
L14:
  %t44 = load i64, ptr %m3, align 8
  %t45 = icmp ne i64 %t44, 0
  br i1 %t45, label %L15, label %L16
L15:
  %t46 = sub i64 %t44, 1
  store i64 %t46, ptr %m3, align 8
  %t47 = getelementptr inbounds [4 x i8], ptr %t40, i64 %t46
  call void @"??1Counted@@QEAA@XZ"(ptr %t47)
  br label %L14
L16:
  %t48 = mul i64 %t43, 4
  %t49 = add i64 %t48, 8
  call void @"??_VCounted@@SAXPEAX@Z"(ptr %t42)
  br label %L13
L13:
  %t50 = load ptr, ptr %v45, align 8
  %t51 = icmp ne ptr %t50, null
  br i1 %t51, label %L17, label %L18
L17:
  %t52 = getelementptr inbounds i8, ptr %t50, i64 -8
  %t53 = load i64, ptr %t52, align 8
  store i64 %t53, ptr %m4, align 8
  br label %L19
L19:
  %t54 = load i64, ptr %m4, align 8
  %t55 = icmp ne i64 %t54, 0
  br i1 %t55, label %L20, label %L21
L20:
  %t56 = sub i64 %t54, 1
  store i64 %t56, ptr %m4, align 8
  %t57 = getelementptr inbounds [1 x i8], ptr %t50, i64 %t56
  call void @"??1Only@@QEAA@XZ"(ptr %t57)
  br label %L19
L21:
  %t58 = mul i64 %t53, 1
  %t59 = add i64 %t58, 8
  call void @"??_VOnly@@SAXPEAX_K@Z"(ptr %t52, i64 %t59)
  br label %L18
L18:
  %t60 = load i32, ptr %v46, align 4
  %t61 = load i32, ptr @"?g_log@@3HA", align 4
  %t62 = add nsw i32 %t60, %t61
  ret i32 %t62
}

define linkonce_odr dso_local ptr @"??_UPlain@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v21 = alloca i64, align 8
  store i64 %a0, ptr %v21, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?g_log@@3HA", align 4
  %t3 = load i64, ptr %v21, align 8
  %t4 = call ptr @"malloc"(i64 %t3)
  ret ptr %t4
}

$"??_UPlain@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_UCounted@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v29 = alloca i64, align 8
  store i64 %a0, ptr %v29, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 4
  store i32 %t2, ptr @"?g_log@@3HA", align 4
  %t3 = load i64, ptr %v29, align 8
  %t4 = call ptr @"malloc"(i64 %t3)
  ret ptr %t4
}

$"??_UCounted@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??_UOnly@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v36 = alloca i64, align 8
  store i64 %a0, ptr %v36, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 6
  store i32 %t2, ptr @"?g_log@@3HA", align 4
  %t3 = load i64, ptr %v36, align 8
  %t4 = call ptr @"malloc"(i64 %t3)
  ret ptr %t4
}

$"??_UOnly@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??_VPlain@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?g_log@@3HA", align 4
  %t3 = load ptr, ptr %v23, align 8
  call void @"free"(ptr %t3)
  ret void
}

$"??_VPlain@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??_VCounted@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr @"?g_log@@3HA", align 4
  %t3 = load ptr, ptr %v31, align 8
  call void @"free"(ptr %t3)
  ret void
}

$"??_VCounted@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"??1Only@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Only@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??_VOnly@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca i64, align 8
  store ptr %a0, ptr %v38, align 8
  store i64 %a1, ptr %v39, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  %t3 = load i64, ptr %v39, align 8
  %t4 = sext i32 3 to i64
  %t5 = mul i64 %t4, 1
  %t6 = sext i32 8 to i64
  %t7 = add i64 %t5, %t6
  %t8 = icmp eq i64 %t3, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t2, %t9
  store i32 %t10, ptr @"?g_log@@3HA", align 4
  %t11 = load ptr, ptr %v38, align 8
  call void @"free"(ptr %t11)
  ret void
}

$"??_VOnly@@SAXPEAX_K@Z" = comdat any

declare dso_local ptr @"malloc"(i64)

declare dso_local void @"free"(ptr)

