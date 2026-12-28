target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?calls@@3HA" = dso_local global i32 0, align 4

@"?pool@@3PADA" = dso_local global [256 x i8] zeroinitializer, align 64

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %t0 = call ptr @"??2?$Linear@UData@@@@SAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  %t1 = call ptr @"??0Data@@QEAA@H@Z"(ptr %t0, i32 5)
  store ptr %t0, ptr %v44, align 8
  %t2 = call ptr @"??2?$Linear@USmall@@@@SAPEAX_K@Z"(i64 4)
  %t3 = call ptr @"??0Small@@QEAA@H@Z"(ptr %t2, i32 7)
  store ptr %t2, ptr %v45, align 8
  %t4 = load ptr, ptr %v44, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v45, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i32, ptr @"?calls@@3HA", align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = load ptr, ptr %v44, align 8
  %t14 = sext i32 64 to i64
  %t15 = getelementptr inbounds i8, ptr @"?pool@@3PADA", i64 %t14
  %t16 = icmp eq ptr %t13, %t15
  br i1 %t16, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 10000, %L1 ], [ 0, %L2 ]
  %t18 = add nsw i32 %t12, %t17
  %t19 = load ptr, ptr %v45, align 8
  %t20 = icmp eq ptr %t19, @"?pool@@3PADA"
  br i1 %t20, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t21 = phi i32 [ 100000, %L4 ], [ 0, %L5 ]
  %t22 = add nsw i32 %t18, %t21
  store i32 %t22, ptr %v46, align 4
  %t23 = load i32, ptr %v46, align 4
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??2?$Linear@UData@@@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v28 = alloca i64, align 8
  %v29 = alloca i64, align 8
  store i64 %a0, ptr %v28, align 8
  store i64 %a1, ptr %v29, align 8
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?calls@@3HA", align 4
  %t2 = sext i32 64 to i64
  %t3 = getelementptr inbounds i8, ptr @"?pool@@3PADA", i64 %t2
  ret ptr %t3
}

$"??2?$Linear@UData@@@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Data@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Data@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??2?$Linear@USmall@@@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v26 = alloca i64, align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = load i32, ptr @"?calls@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@@3HA", align 4
  ret ptr @"?pool@@3PADA"
}

$"??2?$Linear@USmall@@@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Small@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Small@@QEAA@H@Z" = comdat any

