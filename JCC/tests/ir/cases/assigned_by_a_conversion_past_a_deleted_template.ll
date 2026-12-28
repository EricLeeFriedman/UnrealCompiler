target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v54 = alloca [8 x i8], align 8
  %v55 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %v54, ptr @.str.0)
  %t1 = call ptr @"??0Ref@@QEAA@XZ"(ptr %v55)
  %t2 = call ptr @"??0Ref@@QEAA@AEBUStr@@@Z"(ptr %m0, ptr %v54)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v55, ptr align 8 %m0, i64 8, i1 false)
  %t3 = load ptr, ptr %v55, align 8
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  br i1 true, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t8 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t9 = add nsw i32 %t7, %t8
  br i1 false, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t10 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t11 = add nsw i32 %t9, %t10
  br i1 true, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t12 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t13 = add nsw i32 %t11, %t12
  br i1 false, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t14 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t15 = add nsw i32 %t13, %t14
  br i1 true, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t16 = phi i32 [ 32, %L16 ], [ 0, %L17 ]
  %t17 = add nsw i32 %t15, %t16
  br i1 false, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t18 = phi i32 [ 64, %L19 ], [ 0, %L20 ]
  %t19 = add nsw i32 %t17, %t18
  %t20 = mul nsw i32 1000, %t19
  %t21 = sext i8 %t6 to i32
  %t22 = add nsw i32 %t21, %t20
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Ref@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Ref@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ref@@QEAA@AEBUStr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Ref@@QEAA@AEBUStr@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

