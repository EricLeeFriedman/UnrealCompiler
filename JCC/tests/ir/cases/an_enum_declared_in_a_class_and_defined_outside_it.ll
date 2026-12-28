target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [8 x i8], align 8
  %v32 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 8, i1 false)
  %t0 = sext i32 60 to i64
  %t1 = shl i64 2, %t0
  store i64 %t1, ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  %t2 = sext i32 60 to i64
  %t3 = shl i64 1, %t2
  store i64 %t3, ptr %v32, align 8
  %t4 = call zeroext i1 @"?q1@Owner@@QEBA_NXZ"(ptr %v31)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = call zeroext i1 @"?q2@Owner@@QEBA_NXZ"(ptr %v32)
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  %t10 = call zeroext i1 @"?q2@Owner@@QEBA_NXZ"(ptr %v31)
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local zeroext i1 @"?q1@Owner@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = call i8 @"?Get@Owner@@CA?AW4EF@1@_K@Z"(i64 %t1)
  %t3 = call zeroext i1 @"??$Any@W4EF@Owner@@@@YA_NW4EF@Owner@@0@Z"(i8 %t2, i8 2)
  ret i1 %t3
}

$"?q1@Owner@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?q2@Owner@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = call i8 @"?Get@Owner@@CA?AW4EF@1@_K@Z"(i64 %t1)
  store i8 %t2, ptr %v29, align 1
  %t3 = load i8, ptr %v29, align 1
  %t4 = zext i8 %t3 to i32
  %t5 = zext i8 1 to i32
  %t6 = icmp eq i32 %t4, %t5
  ret i1 %t6
}

$"?q2@Owner@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i8 @"?Get@Owner@@CA?AW4EF@1@_K@Z"(i64 %a0) comdat {
L0:
  %v19 = alloca i64, align 8
  store i64 %a0, ptr %v19, align 8
  %t0 = load i64, ptr %v19, align 8
  %t1 = sext i32 60 to i64
  %t2 = lshr i64 %t0, %t1
  %t3 = trunc i64 %t2 to i8
  ret i8 %t3
}

$"?Get@Owner@@CA?AW4EF@1@_K@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Any@W4EF@Owner@@@@YA_NW4EF@Owner@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v12 = alloca i8, align 1
  %v13 = alloca i8, align 1
  store i8 %a0, ptr %v12, align 1
  store i8 %a1, ptr %v13, align 1
  %t0 = load i8, ptr %v12, align 1
  %t1 = load i8, ptr %v13, align 1
  %t2 = zext i8 %t0 to i32
  %t3 = zext i8 %t1 to i32
  %t4 = and i32 %t2, %t3
  %t5 = icmp ne i32 %t4, 0
  ret i1 %t5
}

$"??$Any@W4EF@Owner@@@@YA_NW4EF@Owner@@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

