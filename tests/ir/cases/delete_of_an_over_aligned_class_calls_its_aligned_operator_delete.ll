target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"??2Own@@SAPEAX_K@Z"(i64 4)
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??_GOwn@@UEAAPEAXI@Z"(ptr %t0, i32 1)
  br label %L2
L2:
  %t3 = call ptr @"??2Own@@SAPEAX_KW4align_val_t@std@@@Z"(i64 32, i64 32)
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call ptr @"??_GOwnA@@UEAAPEAXI@Z"(ptr %t3, i32 1)
  br label %L4
L4:
  %t6 = call ptr @"??2SA@@SAPEAX_K@Z"(i64 4)
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = call ptr @"??_GSA@@UEAAPEAXI@Z"(ptr %t6, i32 1)
  br label %L6
L6:
  %t9 = call ptr @"??2SA@@SAPEAX_KW4align_val_t@std@@@Z"(i64 32, i64 32)
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L7, label %L8
L7:
  %t11 = call ptr @"??_GSAA@@UEAAPEAXI@Z"(ptr %t9, i32 1)
  br label %L8
L8:
  %t12 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??_GOwn@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Own@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GOwn@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GOwnA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Own@@SAXPEAXW4align_val_t@std@@@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GOwnA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GSA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3SA@@SAXPEAX_K@Z"(ptr %this, i64 4)
  br label %L2
L2:
  ret ptr %this
}

$"??_GSA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GSAA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3SA@@SAXPEAX_KW4align_val_t@std@@@Z"(ptr %this, i64 32, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GSAA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Own@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v28 = alloca i64, align 8
  store i64 %a0, ptr %v28, align 8
  %t0 = load i64, ptr %v28, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

$"??2Own@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Own@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v22 = alloca i64, align 8
  %v23 = alloca i64, align 8
  store i64 %a0, ptr %v22, align 8
  store i64 %a1, ptr %v23, align 8
  %t0 = load i64, ptr %v22, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

$"??2Own@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2SA@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v44 = alloca i64, align 8
  store i64 %a0, ptr %v44, align 8
  %t0 = load i64, ptr %v44, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

$"??2SA@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??2SA@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v46 = alloca i64, align 8
  %v47 = alloca i64, align 8
  store i64 %a0, ptr %v46, align 8
  store i64 %a1, ptr %v47, align 8
  %t0 = load i64, ptr %v46, align 8
  %t1 = call ptr @"malloc"(i64 %t0)
  ret ptr %t1
}

$"??2SA@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??3Own@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?seen@@3HA", align 4
  %t3 = load ptr, ptr %v30, align 8
  call void @"free"(ptr %t3)
  ret void
}

$"??3Own@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"??3Own@@SAXPEAXW4align_val_t@std@@@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i64, align 8
  store ptr %a0, ptr %v25, align 8
  store i64 %a1, ptr %v26, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i64, ptr %v26, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load ptr, ptr %v25, align 8
  call void @"free"(ptr %t5)
  ret void
}

$"??3Own@@SAXPEAXW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??3SA@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca i64, align 8
  store ptr %a0, ptr %v41, align 8
  store i64 %a1, ptr %v42, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i64, ptr %v42, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load ptr, ptr %v41, align 8
  call void @"free"(ptr %t5)
  ret void
}

$"??3SA@@SAXPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??3SA@@SAXPEAX_KW4align_val_t@std@@@Z"(ptr %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i64, align 8
  %v39 = alloca i64, align 8
  store ptr %a0, ptr %v37, align 8
  store i64 %a1, ptr %v38, align 8
  store i64 %a2, ptr %v39, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i64, ptr %v38, align 8
  %t3 = load i64, ptr %v39, align 8
  %t4 = add i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = add nsw i32 %t1, %t5
  store i32 %t6, ptr @"?seen@@3HA", align 4
  %t7 = load ptr, ptr %v37, align 8
  call void @"free"(ptr %t7)
  ret void
}

$"??3SA@@SAXPEAX_KW4align_val_t@std@@@Z" = comdat any

declare dso_local ptr @"malloc"(i64)

declare dso_local void @"free"(ptr)

