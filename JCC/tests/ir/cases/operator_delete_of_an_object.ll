target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?seen@@3IA" = comdat any

@"?seen@@3IA" = linkonce_odr dso_local global i32 1, comdat, align 4

define dso_local void @"?whole@@YAXPEAUDies@@PEAUWide@@PEAURows@@@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v79, align 8
  store ptr %a1, ptr %v80, align 8
  store ptr %a2, ptr %v81, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr %t4(ptr %t0, i32 0)
  call void @"??3@YAXPEAX_K@Z"(ptr %t5, i64 16)
  br label %L2
L2:
  %t6 = load ptr, ptr %v80, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load ptr, ptr %t6, align 8
  %t9 = getelementptr inbounds ptr, ptr %t8, i64 0
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call ptr %t10(ptr %t6, i32 0)
  call void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr %t11, i64 32, i64 32)
  br label %L4
L4:
  %t12 = load ptr, ptr %v81, align 8
  %t13 = icmp ne ptr %t12, null
  br i1 %t13, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX_K@Z"(ptr %t12, i64 4)
  br label %L6
L6:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca ptr, align 8
  %t0 = sext i32 2 to i64
  %t1 = call ptr @"??_URows@@SAPEAX_K@Z"(i64 24)
  store ptr %t1, ptr %v84, align 8
  %t2 = load ptr, ptr %v84, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  call void @"??_VRows@@SAXPEAX_K@Z"(ptr %t2, i64 4)
  br label %L2
L2:
  %t4 = call ptr @"??2Destroyed@@SAPEAX_K@Z"(i64 32)
  %t5 = call ptr @"??0Derived@@QEAA@XZ"(ptr %t4, i32 1)
  %t6 = icmp ne ptr %t4, null
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load ptr, ptr %t4, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t4, i64 %t10
  %t12 = load ptr, ptr %t11, align 8
  %t13 = getelementptr inbounds ptr, ptr %t12, i64 0
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call ptr %t14(ptr %t11, i32 1)
  br label %L4
L4:
  %t16 = call ptr @"??2Several@@SAPEAX_K@Z"(i64 4)
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L5, label %L6
L5:
  %t18 = call ptr @"??_GSeveral@@UEAAPEAXI@Z"(ptr %t16, i32 1)
  br label %L6
L6:
  %t19 = call ptr @"??2Apart@@SAPEAX_K@Z"(i64 64)
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L7, label %L8
L7:
  %t21 = call ptr @"??_GApart@@UEAAPEAXI@Z"(ptr %t19, i32 1)
  br label %L8
L8:
  %t22 = load i32, ptr @"?seen@@3IA", align 4
  %t23 = and i32 %t22, 2147483647
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Derived@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Destroyed@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 5, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7Derived@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 6, ptr %t7, align 4
  ret ptr %this
}

$"??0Derived@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??_GSeveral@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Several@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GSeveral@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GApart@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Apart@@SAXPEAX_KW4align_val_t@std@@@Z"(ptr %this, i64 64, i64 64)
  br label %L2
L2:
  ret ptr %this
}

$"??_GApart@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_URows@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v29 = alloca i64, align 8
  store i64 %a0, ptr %v29, align 8
  %t0 = load i64, ptr %v29, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 1, i64 %t0)
  ret ptr %t1
}

$"??_URows@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??_VRows@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i64, align 8
  store ptr %a0, ptr %v31, align 8
  store i64 %a1, ptr %v32, align 8
  %t0 = sext i32 0 to i64
  %t1 = load i64, ptr %v32, align 8
  call void @"?gone@@YAXI_K0@Z"(i32 2, i64 %t1, i64 %t0)
  ret void
}

$"??_VRows@@SAXPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Destroyed@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v37 = alloca i64, align 8
  store i64 %a0, ptr %v37, align 8
  %t0 = load i64, ptr %v37, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 3, i64 %t0)
  ret ptr %t1
}

$"??2Destroyed@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Several@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v49 = alloca i64, align 8
  store i64 %a0, ptr %v49, align 8
  %t0 = load i64, ptr %v49, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 5, i64 %t0)
  ret ptr %t1
}

$"??2Several@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Apart@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v62 = alloca i64, align 8
  store i64 %a0, ptr %v62, align 8
  %t0 = load i64, ptr %v62, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 9, i64 %t0)
  ret ptr %t1
}

$"??2Apart@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local void @"??3Several@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = sext i32 0 to i64
  %t1 = sext i32 0 to i64
  call void @"?gone@@YAXI_K0@Z"(i32 7, i64 %t1, i64 %t0)
  ret void
}

$"??3Several@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"??3Apart@@SAXPEAX_KW4align_val_t@std@@@Z"(ptr %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca i64, align 8
  %v69 = alloca i64, align 8
  store ptr %a0, ptr %v67, align 8
  store i64 %a1, ptr %v68, align 8
  store i64 %a2, ptr %v69, align 8
  %t0 = load i64, ptr %v69, align 8
  %t1 = load i64, ptr %v68, align 8
  call void @"?gone@@YAXI_K0@Z"(i32 11, i64 %t1, i64 %t0)
  ret void
}

$"??3Apart@@SAXPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?got@@YAPEAXI_K@Z"(i32 %a0, i64 %a1) comdat {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i64, align 8
  store i32 %a0, ptr %v17, align 4
  store i64 %a1, ptr %v18, align 8
  %t0 = load i64, ptr @"?used@?1??got@@YAPEAXI_K@Z@4_KA", align 8
  %t1 = sext i32 512 to i64
  %t2 = add i64 %t0, %t1
  store i64 %t2, ptr @"?used@?1??got@@YAPEAXI_K@Z@4_KA", align 8
  %t3 = load i32, ptr @"?seen@@3IA", align 4
  %t4 = mul i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = mul i32 %t5, 1000
  %t7 = add i32 %t4, %t6
  %t8 = load i64, ptr %v18, align 8
  %t9 = trunc i64 %t8 to i32
  %t10 = add i32 %t7, %t9
  store i32 %t10, ptr @"?seen@@3IA", align 4
  %t11 = load i64, ptr @"?used@?1??got@@YAPEAXI_K@Z@4_KA", align 8
  %t12 = sext i32 4096 to i64
  %t13 = urem i64 %t11, %t12
  %t14 = getelementptr inbounds i8, ptr @"?all@?1??got@@YAPEAXI_K@Z@4PADA", i64 %t13
  ret ptr %t14
}

$"?got@@YAPEAXI_K@Z" = comdat any

define linkonce_odr dso_local void @"?gone@@YAXI_K0@Z"(i32 %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca i64, align 8
  %v24 = alloca i64, align 8
  store i32 %a0, ptr %v22, align 4
  store i64 %a1, ptr %v23, align 8
  store i64 %a2, ptr %v24, align 8
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v22, align 4
  %t3 = mul i32 %t2, 1000
  %t4 = add i32 %t1, %t3
  %t5 = load i64, ptr %v23, align 8
  %t6 = load i64, ptr %v24, align 8
  %t7 = sext i32 100 to i64
  %t8 = mul i64 %t6, %t7
  %t9 = add i64 %t5, %t8
  %t10 = trunc i64 %t9 to i32
  %t11 = add i32 %t4, %t10
  store i32 %t11, ptr @"?seen@@3IA", align 4
  ret void
}

$"?gone@@YAXI_K0@Z" = comdat any

@"??_7Destroyed@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDestroyed@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Destroyed@@6B@" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDerived@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GDestroyed@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L2:
  call void @"??1Destroyed@@UEAA@XZ"(ptr %this)
  ret ptr %this
L1:
  call void @"??3Destroyed@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %this, i8 undef)
  ret ptr %this
}

$"??_GDestroyed@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -16
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L2:
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1Destroyed@@UEAA@XZ"(ptr %t0)
  ret ptr %start
L1:
  %t1 = load ptr, ptr %start, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %start, i64 %t4
  call void @"??3Destroyed@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %t5, i8 undef)
  ret ptr %start
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1Destroyed@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Destroyed@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Destroyed@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3Destroyed@@SAXPEAU0@Udestroying_delete_t@std@@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v39, align 8
  store i8 %a1, ptr %v40, align 1
  %t0 = sext i32 0 to i64
  %t1 = load ptr, ptr %v39, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  call void @"?gone@@YAXI_K0@Z"(i32 4, i64 %t4, i64 %t0)
  ret void
}

$"??3Destroyed@@SAXPEAU0@Udestroying_delete_t@std@@@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local void @"??3@YAXPEAX_KW4align_val_t@std@@@Z"(ptr, i64, i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

$"??_8Derived@@7B@" = comdat any

@"??_8Derived@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"?all@?1??got@@YAPEAXI_K@Z@4PADA" = comdat any

@"?all@?1??got@@YAPEAXI_K@Z@4PADA" = linkonce_odr dso_local global [8192 x i8] zeroinitializer, comdat, align 64

$"?used@?1??got@@YAPEAXI_K@Z@4_KA" = comdat any

@"?used@?1??got@@YAPEAXI_K@Z@4_KA" = linkonce_odr dso_local global i64 0, comdat, align 8

