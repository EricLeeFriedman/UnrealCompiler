target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  %t1 = call ptr @"??0Wide@@QEAA@H@Z"(ptr %t0, i32 5)
  store ptr %t0, ptr %v25, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = sext i32 64 to i64
  %t5 = urem i64 %t3, %t4
  %t6 = sext i32 0 to i64
  %t7 = icmp eq i64 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t8, ptr %v26, align 4
  %t9 = load ptr, ptr %v25, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load i32, ptr %v26, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v27, align 4
  %t14 = load ptr, ptr %v25, align 8
  %t15 = icmp ne ptr %t14, null
  br i1 %t15, label %L4, label %L5
L4:
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t14, i64 64, i64 64)
  br label %L5
L5:
  %t16 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 32, i64 32)
  call void @llvm.memset.p0.i64(ptr align 32 %t16, i8 0, i64 32, i1 false)
  store ptr @"??_7VWide@@6B@", ptr %t16, align 8
  store ptr @"??_7VD@@6B@", ptr %t16, align 8
  store ptr %t16, ptr %v28, align 8
  %t17 = load ptr, ptr %v28, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  store i32 3, ptr %t18, align 4
  %t19 = load ptr, ptr %v28, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = load ptr, ptr %v28, align 8
  %t24 = ptrtoint ptr %t23 to i64
  %t25 = sext i32 32 to i64
  %t26 = urem i64 %t24, %t25
  %t27 = sext i32 0 to i64
  %t28 = icmp eq i64 %t26, %t27
  br i1 %t28, label %L6, label %L7
L6:
  br label %L8
L7:
  br label %L8
L8:
  %t29 = phi i32 [ 1000, %L6 ], [ 0, %L7 ]
  %t30 = add nsw i32 %t22, %t29
  %t31 = load i32, ptr %v27, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v27, align 4
  %t33 = load ptr, ptr %v28, align 8
  %t34 = icmp ne ptr %t33, null
  br i1 %t34, label %L9, label %L10
L9:
  %t35 = load ptr, ptr %t33, align 8
  %t36 = getelementptr inbounds ptr, ptr %t35, i64 0
  %t37 = load ptr, ptr %t36, align 8
  %t38 = call ptr %t37(ptr %t33, i32 1)
  br label %L10
L10:
  %t39 = load i32, ptr %v27, align 4
  ret i32 %t39
}

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Wide@@QEAA@H@Z" = comdat any

@"??_7VWide@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GVWide@@UEAAPEAXI@Z"], comdat, align 8

$"??_7VWide@@6B@" = comdat any

@"??_7VD@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GVD@@UEAAPEAXI@Z"], comdat, align 8

$"??_7VD@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GVWide@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1VWide@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %this, i64 32, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVWide@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GVD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1VWide@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %this, i64 32, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1VWide@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7VWide@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1VWide@@UEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64, i64)

declare dso_local void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr, i64, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

