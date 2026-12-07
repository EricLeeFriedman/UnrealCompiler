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
  %t5 = getelementptr inbounds i8, ptr %v46, i64 16
  %t6 = call ptr @"??0Buf@@QEAA@H@Z"(ptr %m0, i32 3)
  %t7 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t5, ptr %m0)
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
  %t17 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v47, ptr %v46)
  %t18 = getelementptr inbounds i8, ptr %v47, i64 16
  %t19 = getelementptr inbounds i8, ptr %v46, i64 16
  %t20 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t18, ptr %t19)
  %t21 = getelementptr inbounds i8, ptr %v47, i64 32
  %t22 = getelementptr inbounds i8, ptr %v46, i64 32
  %t23 = call ptr @"??4OnlyCopy@@QEAAAEAU0@AEBU0@@Z"(ptr %t21, ptr %t22)
  %t24 = getelementptr inbounds i8, ptr %v47, i64 36
  %t25 = getelementptr inbounds i8, ptr %v46, i64 36
  %t26 = load i32, ptr %t25, align 4
  store i32 %t26, ptr %t24, align 4
  %t27 = call ptr @"??0Buf@@QEAA@XZ"(ptr %v48)
  %t28 = getelementptr inbounds i8, ptr %v48, i64 16
  %t29 = call ptr @"??0Buf@@QEAA@XZ"(ptr %t28)
  %t30 = getelementptr inbounds i8, ptr %v48, i64 32
  store i32 0, ptr %t30, align 4
  %t31 = getelementptr inbounds i8, ptr %v48, i64 36
  store i32 0, ptr %t31, align 4
  %t32 = call ptr @"??4Buf@@QEAAAEAU0@AEBU0@@Z"(ptr %v48, ptr %v47)
  %t33 = getelementptr inbounds i8, ptr %v48, i64 16
  %t34 = getelementptr inbounds i8, ptr %v47, i64 16
  %t35 = call ptr @"??4Buf@@QEAAAEAU0@AEBU0@@Z"(ptr %t33, ptr %t34)
  %t36 = getelementptr inbounds i8, ptr %v48, i64 32
  %t37 = getelementptr inbounds i8, ptr %v47, i64 32
  %t38 = call ptr @"??4OnlyCopy@@QEAAAEAU0@AEBU0@@Z"(ptr %t36, ptr %t37)
  %t39 = getelementptr inbounds i8, ptr %v48, i64 36
  %t40 = getelementptr inbounds i8, ptr %v47, i64 36
  %t41 = load i32, ptr %t40, align 4
  store i32 %t41, ptr %t39, align 4
  %t42 = getelementptr inbounds i8, ptr %v47, i64 16
  %t43 = getelementptr inbounds i8, ptr %t42, i64 8
  %t44 = load i32, ptr %t43, align 4
  %t45 = getelementptr inbounds i8, ptr %v47, i64 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = mul nsw i32 %t46, 10
  %t48 = add nsw i32 %t44, %t47
  %t49 = getelementptr inbounds i8, ptr %v46, i64 16
  %t50 = getelementptr inbounds i8, ptr %t49, i64 8
  %t51 = load i32, ptr %t50, align 4
  %t52 = mul nsw i32 %t51, 100
  %t53 = add nsw i32 %t48, %t52
  %t54 = getelementptr inbounds i8, ptr %v47, i64 32
  %t55 = load i32, ptr %t54, align 4
  %t56 = mul nsw i32 %t55, 1000
  %t57 = add nsw i32 %t53, %t56
  %t58 = getelementptr inbounds i8, ptr %v47, i64 36
  %t59 = load i32, ptr %t58, align 4
  %t60 = mul nsw i32 %t59, 100000
  %t61 = add nsw i32 %t57, %t60
  %t62 = call ptr @"?moves@@YAAEAHXZ"()
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 1000000
  %t65 = add nsw i32 %t61, %t64
  %t66 = call ptr @"?copies@@YAAEAHXZ"()
  %t67 = load i32, ptr %t66, align 4
  %t68 = mul nsw i32 %t67, 10000000
  %t69 = add nsw i32 %t65, %t68
  %t70 = getelementptr inbounds i8, ptr %v48, i64 16
  %t71 = getelementptr inbounds i8, ptr %t70, i64 8
  %t72 = load i32, ptr %t71, align 4
  %t73 = mul nsw i32 %t72, 100000000
  %t74 = add nsw i32 %t69, %t73
  %t75 = getelementptr inbounds i8, ptr %v48, i64 16
  call void @"??1Buf@@QEAA@XZ"(ptr %t75)
  call void @"??1Buf@@QEAA@XZ"(ptr %v48)
  %t76 = getelementptr inbounds i8, ptr %v47, i64 16
  call void @"??1Buf@@QEAA@XZ"(ptr %t76)
  call void @"??1Buf@@QEAA@XZ"(ptr %v47)
  %t77 = getelementptr inbounds i8, ptr %v46, i64 16
  call void @"??1Buf@@QEAA@XZ"(ptr %t77)
  call void @"??1Buf@@QEAA@XZ"(ptr %v46)
  ret i32 %t74
}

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
  %t5 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t4)
  store ptr %t5, ptr %t1, align 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = load i32, ptr %v20, align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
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
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  %t9 = load ptr, ptr %this.addr, align 8
  store ptr %t8, ptr %t9, align 8
  %t10 = load ptr, ptr %v22, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  store i32 %t12, ptr %t14, align 4
  %t15 = call ptr @"?copies@@YAAEAHXZ"()
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %t15, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??4Buf@@QEAAAEAU0@AEBU0@@Z" = comdat any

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

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

$"?n@?1??moves@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??moves@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1??copies@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??copies@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

