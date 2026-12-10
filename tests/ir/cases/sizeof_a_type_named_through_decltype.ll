target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i16 @"?local@@YAGXZ"() {
L0:
  %v34 = alloca [16 x i8], align 8
  %v35 = alloca i16, align 2
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 16, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = add i64 %t0, 4
  %t2 = trunc i64 %t1 to i16
  store i16 %t2, ptr %v35, align 2
  %t3 = load i16, ptr %v35, align 2
  ret i16 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 16, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v38, align 8
  call void @"?Enable@FMask@@QEAAXH@Z"(ptr %v38, i32 3)
  %t1 = call i16 @"?get@Out@@QEBAGXZ"(ptr %v37)
  %t2 = zext i16 %t1 to i32
  %t3 = add i32 8, %t2
  %t4 = call i16 @"?local@@YAGXZ"()
  %t5 = zext i16 %t4 to i32
  %t6 = add i32 %t3, %t5
  %t7 = load i64, ptr %v38, align 8
  %t8 = trunc i64 %t7 to i32
  %t9 = add i32 %t6, %t8
  %t10 = add i32 %t9, 63
  ret i32 %t10
}

define linkonce_odr dso_local void @"?Enable@FMask@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = icmp sle i32 %t0, 63
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v31, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = shl i64 1, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = or i64 %t6, %t4
  store i64 %t7, ptr %t5, align 8
  br label %L2
L2:
  ret void
}

$"?Enable@FMask@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i16 @"?get@Out@@QEBAGXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 2 to i64
  %t1 = add i64 %t0, 4
  %t2 = trunc i64 %t1 to i16
  ret i16 %t2
}

$"?get@Out@@QEBAGXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

