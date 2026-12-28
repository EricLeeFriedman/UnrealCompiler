target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [16 x i8], align 4
  %v22 = alloca [16 x i8], align 4
  %v23 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v21, i64 4
  %t1 = trunc i32 5 to i8
  %t2 = load i8, ptr %t0, align 1
  %t3 = and i8 %t2, -128
  %t4 = and i8 %t1, 127
  %t5 = shl i8 %t4, 0
  %t6 = or i8 %t3, %t5
  store i8 %t6, ptr %t0, align 1
  %t7 = getelementptr inbounds i8, ptr %v22, i64 4
  %t8 = trunc i32 5 to i8
  %t9 = load i8, ptr %t7, align 1
  %t10 = and i8 %t9, -128
  %t11 = and i8 %t8, 127
  %t12 = shl i8 %t11, 0
  %t13 = or i8 %t10, %t12
  store i8 %t13, ptr %t7, align 1
  %t14 = call zeroext i1 @"??8B@@QEBA_NAEBU0@@Z"(ptr %v21, ptr %v22)
  br i1 %t14, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t15 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t15, ptr %v23, align 4
  %t16 = getelementptr inbounds i8, ptr %v22, i64 12
  %t17 = trunc i32 1 to i8
  %t18 = load i8, ptr %t16, align 1
  %t19 = and i8 %t18, -4
  %t20 = and i8 %t17, 3
  %t21 = shl i8 %t20, 0
  %t22 = or i8 %t19, %t21
  store i8 %t22, ptr %t16, align 1
  %t23 = call zeroext i1 @"??8B@@QEBA_NAEBU0@@Z"(ptr %v21, ptr %v22)
  br i1 %t23, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t24 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t25 = load i32, ptr %v23, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v23, align 4
  %t27 = load i32, ptr %v23, align 4
  ret i32 %t27
}

define linkonce_odr dso_local zeroext i1 @"??8B@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i32
  %t4 = load i8, ptr %t0, align 1
  %t5 = zext i8 %t4 to i32
  %t6 = icmp eq i32 %t3, %t5
  br i1 %t6, label %L2, label %L1
L2:
  %t7 = getelementptr inbounds i8, ptr %t1, i64 4
  %t8 = getelementptr inbounds i8, ptr %t0, i64 4
  %t9 = load i8, ptr %t7, align 1
  %t10 = trunc i8 %t9 to i7
  %t11 = zext i7 %t10 to i32
  %t12 = load i8, ptr %t8, align 1
  %t13 = trunc i8 %t12 to i7
  %t14 = zext i7 %t13 to i32
  %t15 = icmp eq i32 %t11, %t14
  br i1 %t15, label %L3, label %L1
L3:
  %t16 = getelementptr inbounds i8, ptr %t1, i64 12
  %t17 = getelementptr inbounds i8, ptr %t0, i64 12
  %t18 = load i8, ptr %t16, align 1
  %t19 = trunc i8 %t18 to i2
  %t20 = zext i2 %t19 to i32
  %t21 = load i8, ptr %t17, align 1
  %t22 = trunc i8 %t21 to i2
  %t23 = zext i2 %t22 to i32
  %t24 = icmp eq i32 %t20, %t23
  br i1 %t24, label %L4, label %L1
L4:
  ret i1 true
L1:
  ret i1 false
}

$"??8B@@QEBA_NAEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

