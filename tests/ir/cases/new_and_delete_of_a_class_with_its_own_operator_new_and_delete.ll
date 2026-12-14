target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_news@@3HA" = dso_local global i32 0, align 4

@"?g_pool@@3PAEA" = dso_local global [64 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %t0 = call ptr @"??2E@@SAPEAX_K@Z"(i64 4)
  %t1 = call ptr @"??0E@@QEAA@H@Z"(ptr %t0, i32 5)
  store ptr %t0, ptr %v24, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr @"?g_news@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v25, align 4
  %t7 = load ptr, ptr %v24, align 8
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = call ptr @"??_GE@@UEAAPEAXI@Z"(ptr %t7, i32 1)
  br label %L2
L2:
  %t10 = load i32, ptr %v25, align 4
  %t11 = load i32, ptr @"?g_news@@3HA", align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??_GE@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1E@@QEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3E@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GE@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??2E@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v16 = alloca i64, align 8
  store i64 %a0, ptr %v16, align 8
  %t0 = load i32, ptr @"?g_news@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?g_news@@3HA", align 4
  ret ptr @"?g_pool@@3PAEA"
}

$"??2E@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0E@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?g_news@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?g_news@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3E@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load i32, ptr @"?g_news@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?g_news@@3HA", align 4
  ret void
}

$"??3E@@SAXPEAX@Z" = comdat any

