target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_pool@@3PADA" = dso_local global [1024 x i8] zeroinitializer, align 32

@"?g_log@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store i32 3, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = zext i32 %t0 to i64
  %t2 = mul i64 %t1, 32
  %t3 = add i64 %t2, 32
  %t4 = icmp ugt i64 %t1, 576460752303423486
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = call ptr @"??_UBoth@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %t5, i64 32)
  %t7 = getelementptr inbounds i8, ptr %t6, i64 32
  store i64 %t1, ptr %t6, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t8 = load i64, ptr %m0, align 8
  %t9 = icmp ult i64 %t8, %t1
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = getelementptr inbounds [32 x i8], ptr %t7, i64 %t8
  %t11 = call ptr @"??0Both@@QEAA@XZ"(ptr %t10)
  %t12 = add i64 %t8, 1
  store i64 %t12, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t7, ptr %v39, align 8
  %t13 = load i32, ptr %v38, align 4
  %t14 = zext i32 %t13 to i64
  %t15 = mul i64 %t14, 32
  %t16 = call ptr @"??_UPlain@@SAPEAX_K@Z"(i64 %t15)
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t17 = load i64, ptr %m1, align 8
  %t18 = icmp ult i64 %t17, %t14
  br i1 %t18, label %L5, label %L6
L5:
  %t19 = getelementptr inbounds [32 x i8], ptr %t16, i64 %t17
  %t20 = call ptr @"??0Plain@@QEAA@XZ"(ptr %t19)
  %t21 = add i64 %t17, 1
  store i64 %t21, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t16, ptr %v40, align 8
  %t22 = load ptr, ptr %v39, align 8
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 32
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = load ptr, ptr %v40, align 8
  %t28 = sext i32 0 to i64
  %t29 = mul i64 %t28, 32
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t26, %t31
  store i32 %t32, ptr %v41, align 4
  %t33 = load ptr, ptr %v39, align 8
  %t34 = icmp ne ptr %t33, null
  br i1 %t34, label %L7, label %L8
L7:
  %t35 = getelementptr inbounds i8, ptr %t33, i64 -32
  %t36 = load i64, ptr %t35, align 8
  store i64 %t36, ptr %m2, align 8
  br label %L9
L9:
  %t37 = load i64, ptr %m2, align 8
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %L10, label %L11
L10:
  %t39 = sub i64 %t37, 1
  store i64 %t39, ptr %m2, align 8
  %t40 = getelementptr inbounds [32 x i8], ptr %t33, i64 %t39
  call void @"??1Both@@QEAA@XZ"(ptr %t40)
  br label %L9
L11:
  %t41 = mul i64 %t36, 32
  %t42 = add i64 %t41, 32
  call void @"??_VBoth@@SAXPEAXW4align_val_t@std@@@Z"(ptr %t35, i64 32)
  br label %L8
L8:
  %t43 = load ptr, ptr %v40, align 8
  %t44 = icmp ne ptr %t43, null
  br i1 %t44, label %L12, label %L13
L12:
  call void @"??_VPlain@@SAXPEAX@Z"(ptr %t43)
  br label %L13
L13:
  %t45 = load i32, ptr %v41, align 4
  %t46 = load i32, ptr @"?g_log@@3HA", align 4
  %t47 = add nsw i32 %t45, %t46
  ret i32 %t47
}

define linkonce_odr dso_local ptr @"??_UBoth@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v23 = alloca i64, align 8
  %v24 = alloca i64, align 8
  store i64 %a0, ptr %v23, align 8
  store i64 %a1, ptr %v24, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  %t3 = load i64, ptr %v24, align 8
  %t4 = sext i32 32 to i64
  %t5 = icmp eq i64 %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t2, %t6
  store i32 %t7, ptr @"?g_log@@3HA", align 4
  ret ptr @"?g_pool@@3PADA"
}

$"??_UBoth@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Both@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_UPlain@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v33 = alloca i64, align 8
  store i64 %a0, ptr %v33, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 6
  store i32 %t2, ptr @"?g_log@@3HA", align 4
  %t3 = sext i32 512 to i64
  %t4 = getelementptr inbounds i8, ptr @"?g_pool@@3PADA", i64 %t3
  ret ptr %t4
}

$"??_UPlain@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Both@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Both@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??_VBoth@@SAXPEAXW4align_val_t@std@@@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i64, align 8
  store ptr %a0, ptr %v26, align 8
  store i64 %a1, ptr %v27, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 4
  %t3 = load i64, ptr %v27, align 8
  %t4 = sext i32 32 to i64
  %t5 = icmp eq i64 %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t2, %t6
  store i32 %t7, ptr @"?g_log@@3HA", align 4
  ret void
}

$"??_VBoth@@SAXPEAXW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??_VPlain@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load i32, ptr @"?g_log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?g_log@@3HA", align 4
  ret void
}

$"??_VPlain@@SAXPEAX@Z" = comdat any

