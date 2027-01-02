target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v46 = alloca [40 x i8], align 8
  %v47 = alloca [40 x i8], align 8
  %v48 = alloca [40 x i8], align 8
  %t0 = call ptr @"??0Buf@@QEAA@XZ"(ptr %v46)
  %t1 = getelementptr inbounds i8, ptr %v46, i64 16
  %t2 = call ptr @"??0Buf@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v46, i64 32
  store i32 0, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v46, i64 36
  store i32 0, ptr %t4, align 4
  %t5 = call ptr @"??0Buf@@QEAA@H@Z"(ptr %m0, i32 3)
  %t6 = getelementptr inbounds i8, ptr %v46, i64 16
  %t7 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t6, ptr %m0)
  call void @"??1Buf@@QEAA@XZ"(ptr %m0)
  %t8 = call ptr @"??0Buf@@QEAA@H@Z"(ptr %m1, i32 5)
  %t9 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v46, ptr %m1)
  call void @"??1Buf@@QEAA@XZ"(ptr %m1)
  %t10 = getelementptr inbounds i8, ptr %v46, i64 36
  store i32 7, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v46, i64 32
  store i32 10, ptr %t11, align 4
  %t12 = call ptr @"??0Buf@@QEAA@XZ"(ptr %v47)
  %t13 = getelementptr inbounds i8, ptr %v47, i64 16
  %t14 = call ptr @"??0Buf@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %v47, i64 32
  store i32 0, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v47, i64 36
  store i32 0, ptr %t16, align 4
  %t17 = call ptr @"??4Holder@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v47, ptr %v46)
  %t18 = call ptr @"??0Buf@@QEAA@XZ"(ptr %v48)
  %t19 = getelementptr inbounds i8, ptr %v48, i64 16
  %t20 = call ptr @"??0Buf@@QEAA@XZ"(ptr %t19)
  %t21 = getelementptr inbounds i8, ptr %v48, i64 32
  store i32 0, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %v48, i64 36
  store i32 0, ptr %t22, align 4
  %t23 = call ptr @"??4Holder@@QEAAAEAU0@AEBU0@@Z"(ptr %v48, ptr %v47)
  %t24 = getelementptr inbounds i8, ptr %v47, i64 16
  %t25 = getelementptr inbounds i8, ptr %t24, i64 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v47, i64 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t26, %t29
  %t31 = getelementptr inbounds i8, ptr %v46, i64 16
  %t32 = getelementptr inbounds i8, ptr %t31, i64 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 100
  %t35 = add nsw i32 %t30, %t34
  %t36 = getelementptr inbounds i8, ptr %v47, i64 32
  %t37 = load i32, ptr %t36, align 4
  %t38 = mul nsw i32 %t37, 1000
  %t39 = add nsw i32 %t35, %t38
  %t40 = getelementptr inbounds i8, ptr %v47, i64 36
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 100000
  %t43 = add nsw i32 %t39, %t42
  %t44 = call ptr @"?moves@@YAAEAHXZ"()
  %t45 = load i32, ptr %t44, align 4
  %t46 = mul nsw i32 %t45, 1000000
  %t47 = add nsw i32 %t43, %t46
  %t48 = call ptr @"?copies@@YAAEAHXZ"()
  %t49 = load i32, ptr %t48, align 4
  %t50 = mul nsw i32 %t49, 10000000
  %t51 = add nsw i32 %t47, %t50
  %t52 = getelementptr inbounds i8, ptr %v48, i64 16
  %t53 = getelementptr inbounds i8, ptr %t52, i64 8
  %t54 = load i32, ptr %t53, align 4
  %t55 = mul nsw i32 %t54, 100000000
  %t56 = add nsw i32 %t51, %t55
  %t57 = getelementptr inbounds i8, ptr %v48, i64 16
  call void @"??1Buf@@QEAA@XZ"(ptr %t57)
  call void @"??1Buf@@QEAA@XZ"(ptr %v48)
  %t58 = getelementptr inbounds i8, ptr %v47, i64 16
  call void @"??1Buf@@QEAA@XZ"(ptr %t58)
  call void @"??1Buf@@QEAA@XZ"(ptr %v47)
  %t59 = getelementptr inbounds i8, ptr %v46, i64 16
  call void @"??1Buf@@QEAA@XZ"(ptr %t59)
  call void @"??1Buf@@QEAA@XZ"(ptr %v46)
  ret i32 %t56
}

define linkonce_odr dso_local ptr @"??4Holder@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  %t2 = getelementptr inbounds i8, ptr %other, i64 16
  %t3 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 32
  %t5 = getelementptr inbounds i8, ptr %other, i64 32
  %t6 = call ptr @"??4OnlyCopy@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 36
  %t8 = getelementptr inbounds i8, ptr %other, i64 36
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  ret ptr %this
}

$"??4Holder@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Holder@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4Buf@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  %t2 = getelementptr inbounds i8, ptr %other, i64 16
  %t3 = call ptr @"??4Buf@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 32
  %t5 = getelementptr inbounds i8, ptr %other, i64 32
  %t6 = call ptr @"??4OnlyCopy@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 36
  %t8 = getelementptr inbounds i8, ptr %other, i64 36
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  ret ptr %this
}

$"??4Holder@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Buf@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Buf@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Buf@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v20, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = icmp ugt i64 %t3, 4611686018427387903
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  store ptr %t7, ptr %t1, align 8
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = load i32, ptr %v20, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Buf@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t1)
  br label %L2
L2:
  %t3 = load ptr, ptr %v24, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %t5, align 8
  %t6 = load ptr, ptr %v24, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 %t8, ptr %t10, align 4
  %t11 = load ptr, ptr %v24, align 8
  store ptr null, ptr %t11, align 8
  %t12 = load ptr, ptr %v24, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store i32 0, ptr %t13, align 4
  %t14 = call ptr @"?moves@@YAAEAHXZ"()
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %t14, align 4
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??4Buf@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Buf@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??_V@YAXPEAX@Z"(ptr %t1)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Buf@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?moves@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??moves@@YAAEAHXZ@4HA"
}

$"?moves@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?copies@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??copies@@YAAEAHXZ@4HA"
}

$"?copies@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??4OnlyCopy@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4OnlyCopy@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Buf@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t1)
  br label %L2
L2:
  %t3 = load ptr, ptr %v22, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = icmp ugt i64 %t6, 4611686018427387903
  %t9 = select i1 %t8, i64 -1, i64 %t7
  %t10 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t9)
  %t11 = load ptr, ptr %this.addr, align 8
  store ptr %t10, ptr %t11, align 8
  %t12 = load ptr, ptr %v22, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store i32 %t14, ptr %t16, align 4
  %t17 = call ptr @"?copies@@YAAEAHXZ"()
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %t17, align 4
  %t20 = load ptr, ptr %this.addr, align 8
  ret ptr %t20
}

$"??4Buf@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

$"?n@?1??moves@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??moves@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1??copies@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??copies@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

