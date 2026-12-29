target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?number@@3HA" = dso_local global i32 4, align 4

@"?object@@3UB@@A" = dso_local global [4 x i8] c"\05\00\00\00", align 4

@"?news@@3QBHB" = internal constant [9 x i32] [i32 1, i32 1, i32 11, i32 11, i32 11, i32 11, i32 11, i32 11, i32 0], align 16

@"?casts@@3QBHB" = internal constant [11 x i32] [i32 1, i32 1, i32 1, i32 1, i32 1, i32 3, i32 3, i32 1, i32 3, i32 3, i32 3], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v70 = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store i32 0, ptr %v67, align 4
  store ptr @"?news@@3QBHB", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?news@@3QBHB", i64 36
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v68, align 4
  %t6 = load i32, ptr %v67, align 4
  %t7 = mul i32 %t6, 31
  %t8 = load i32, ptr %v68, align 4
  %t9 = add i32 %t7, %t8
  store i32 %t9, ptr %v67, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  store ptr @"?casts@@3QBHB", ptr %m2, align 8
  %t12 = getelementptr inbounds i8, ptr @"?casts@@3QBHB", i64 44
  store ptr %t12, ptr %m3, align 8
  br label %L5
L5:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = load ptr, ptr %m3, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L6, label %L8
L6:
  %t16 = load ptr, ptr %m2, align 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %v69, align 4
  %t18 = load i32, ptr %v67, align 4
  %t19 = mul i32 %t18, 31
  %t20 = load i32, ptr %v69, align 4
  %t21 = add i32 %t19, %t20
  store i32 %t21, ptr %v67, align 4
  br label %L7
L7:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store ptr %t23, ptr %m2, align 8
  br label %L5
L8:
  %t24 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  call void @"??BExplicit@@QEBA?AUB@@XZ"(ptr %m4, ptr sret([4 x i8]) align 4 %t24)
  store ptr %t24, ptr %v70, align 8
  %t25 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t26 = call i32 @"??BEnumerator@@QEBA?AW4E@@XZ"(ptr %m5)
  store i32 %t26, ptr %t25, align 4
  store ptr %t25, ptr %v71, align 8
  %t27 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  %t28 = call ptr @"??$?BH@Pointer@@QEBAPEAHXZ"(ptr %m6)
  store ptr %t28, ptr %t27, align 8
  store ptr %t27, ptr %v72, align 8
  %t29 = load i32, ptr %v67, align 4
  %t30 = mul i32 %t29, 31
  %t31 = load ptr, ptr %v70, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 16
  %t34 = add i32 %t30, %t33
  %t35 = load ptr, ptr %v71, align 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 8
  %t38 = add i32 %t34, %t37
  %t39 = load ptr, ptr %v72, align 8
  %t40 = load ptr, ptr %t39, align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = add i32 %t38, %t41
  %t43 = and i32 %t42, 2147483647
  ret i32 %t43
}

define linkonce_odr dso_local void @"??BExplicit@@QEBA?AUB@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 3, ptr %ret, align 4
  ret void
}

$"??BExplicit@@QEBA?AUB@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BEnumerator@@QEBA?AW4E@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BEnumerator@@QEBA?AW4E@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@Pointer@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?number@@3HA"
}

$"??$?BH@Pointer@@QEBAPEAHXZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

