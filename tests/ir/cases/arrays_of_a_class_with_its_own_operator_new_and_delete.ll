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
  %t4 = call ptr @"??_UPlain@@SAPEAX_K@Z"(i64 %t2)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t5 = load i64, ptr %m0, align 8
  %t6 = icmp ult i64 %t5, %t1
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = getelementptr inbounds [4 x i8], ptr %t4, i64 %t5
  %t8 = call ptr @"??0Plain@@QEAA@XZ"(ptr %t7)
  %t9 = add i64 %t5, 1
  store i64 %t9, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t4, ptr %v43, align 8
  %t10 = load i32, ptr %v42, align 4
  %t11 = zext i32 %t10 to i64
  %t12 = mul i64 %t11, 4
  %t13 = add i64 %t12, 8
  %t15 = call ptr @"??_UCounted@@SAPEAX_K@Z"(i64 %t13)
  store i64 %t11, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t17 = load i64, ptr %m1, align 8
  %t18 = icmp ult i64 %t17, %t11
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
  %t26 = call ptr @"??_UOnly@@SAPEAX_K@Z"(i64 %t24)
  store i64 %t22, ptr %t26, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  store i64 0, ptr %m2, align 8
  br label %L7
L7:
  %t28 = load i64, ptr %m2, align 8
  %t29 = icmp ult i64 %t28, %t22
  br i1 %t29, label %L8, label %L9
L8:
  %t30 = getelementptr inbounds [1 x i8], ptr %t27, i64 %t28
  %t31 = add i64 %t28, 1
  store i64 %t31, ptr %m2, align 8
  br label %L7
L9:
  store ptr %t27, ptr %v45, align 8
  %t32 = load ptr, ptr %v43, align 8
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  store i32 %t36, ptr %v46, align 4
  %t37 = load ptr, ptr %v43, align 8
  %t38 = icmp ne ptr %t37, null
  br i1 %t38, label %L10, label %L11
L10:
  call void @"??_VPlain@@SAXPEAX@Z"(ptr %t37)
  br label %L11
L11:
  %t39 = load ptr, ptr %v44, align 8
  %t40 = icmp ne ptr %t39, null
  br i1 %t40, label %L12, label %L13
L12:
  %t41 = getelementptr inbounds i8, ptr %t39, i64 -8
  %t42 = load i64, ptr %t41, align 8
  store i64 %t42, ptr %m3, align 8
  br label %L14
L14:
  %t43 = load i64, ptr %m3, align 8
  %t44 = icmp ne i64 %t43, 0
  br i1 %t44, label %L15, label %L16
L15:
  %t45 = sub i64 %t43, 1
  store i64 %t45, ptr %m3, align 8
  %t46 = getelementptr inbounds [4 x i8], ptr %t39, i64 %t45
  call void @"??1Counted@@QEAA@XZ"(ptr %t46)
  br label %L14
L16:
  %t47 = mul i64 %t42, 4
  %t48 = add i64 %t47, 8
  call void @"??_VCounted@@SAXPEAX@Z"(ptr %t41)
  br label %L13
L13:
  %t49 = load ptr, ptr %v45, align 8
  %t50 = icmp ne ptr %t49, null
  br i1 %t50, label %L17, label %L18
L17:
  %t51 = getelementptr inbounds i8, ptr %t49, i64 -8
  %t52 = load i64, ptr %t51, align 8
  store i64 %t52, ptr %m4, align 8
  br label %L19
L19:
  %t53 = load i64, ptr %m4, align 8
  %t54 = icmp ne i64 %t53, 0
  br i1 %t54, label %L20, label %L21
L20:
  %t55 = sub i64 %t53, 1
  store i64 %t55, ptr %m4, align 8
  %t56 = getelementptr inbounds [1 x i8], ptr %t49, i64 %t55
  call void @"??1Only@@QEAA@XZ"(ptr %t56)
  br label %L19
L21:
  %t57 = mul i64 %t52, 1
  %t58 = add i64 %t57, 8
  call void @"??_VOnly@@SAXPEAX_K@Z"(ptr %t51, i64 %t58)
  br label %L18
L18:
  %t59 = load i32, ptr %v46, align 4
  %t60 = load i32, ptr @"?g_log@@3HA", align 4
  %t61 = add nsw i32 %t59, %t60
  ret i32 %t61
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

