target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 2
  %v75 = alloca [8 x i8], align 4
  %v76 = alloca i16, align 2
  %v77 = alloca i16, align 2
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 8, i1 false)
  store i32 0, ptr %v75, align 4
  %t0 = getelementptr inbounds i8, ptr %v75, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = trunc i32 0 to i16
  store i16 %t1, ptr %v76, align 2
  %t2 = trunc i32 0 to i16
  store i16 %t2, ptr %v77, align 2
  br label %L1
L1:
  %t3 = load i16, ptr %v76, align 2
  %t4 = zext i16 %t3 to i32
  %t5 = icmp slt i32 %t4, 3
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = call ptr @"??$?0AEAGAEAG@?$Pair@$$CBGG@@QEAA@AEAG0@Z"(ptr %m0, ptr %v76, ptr %v77)
  call void @"?insert@Map@@QEAAX$$QEAU?$Pair@$$CBGG@@@Z"(ptr %v75, ptr %m0)
  %t7 = load i16, ptr %v77, align 2
  %t8 = add i16 %t7, 1
  store i16 %t8, ptr %v77, align 2
  br label %L3
L3:
  %t9 = load i16, ptr %v76, align 2
  %t10 = add i16 %t9, 1
  store i16 %t10, ptr %v76, align 2
  br label %L1
L4:
  %t11 = load i32, ptr %v75, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = getelementptr inbounds i8, ptr %v75, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$?0AEAGAEAG@?$Pair@$$CBGG@@QEAA@AEAG0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v50, align 8
  %t3 = load i16, ptr %t2, align 2
  store i16 %t3, ptr %t1, align 2
  %t4 = getelementptr inbounds i8, ptr %t1, i64 2
  %t5 = load ptr, ptr %v51, align 8
  %t6 = load i16, ptr %t5, align 2
  store i16 %t6, ptr %t4, align 2
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0AEAGAEAG@?$Pair@$$CBGG@@QEAA@AEAG0@Z" = comdat any

define linkonce_odr dso_local void @"?insert@Map@@QEAAX$$QEAU?$Pair@$$CBGG@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v68, align 8
  %t4 = load i16, ptr %t3, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr %v68, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 2
  %t9 = load i16, ptr %t8, align 2
  %t10 = zext i16 %t9 to i32
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, %t11
  store i32 %t15, ptr %t13, align 4
  ret void
}

$"?insert@Map@@QEAAX$$QEAU?$Pair@$$CBGG@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

