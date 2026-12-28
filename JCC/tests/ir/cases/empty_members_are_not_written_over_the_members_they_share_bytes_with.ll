target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Optional@@QEAA@XZ"(ptr %v32)
  %t1 = call ptr @"??0Optional@@QEAA@I@Z"(ptr %v33, i32 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %v32, i64 4, i1 false)
  %t2 = call zeroext i1 @"?IsSet@Optional@@QEBA_NXZ"(ptr %v32)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = call zeroext i1 @"?IsSet@Optional@@QEBA_NXZ"(ptr %v33)
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 0, %L4 ], [ 2, %L5 ]
  %t6 = add nsw i32 %t3, %t5
  %t7 = call zeroext i1 @"?IsSet@Optional@@QEBA_NXZ"(ptr %v34)
  br i1 %t7, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t8 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t9 = add nsw i32 %t6, %t8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v32, i64 4, i1 false)
  %t10 = load i32, ptr %m0, align 4
  call void @"?Pick@@YA?AUId@@UOptional@@I@Z"(ptr sret([4 x i8]) align 4 %m1, i32 %t10, i32 9)
  %t11 = load i32, ptr %m1, align 4
  %t12 = icmp eq i32 %t11, 9
  br i1 %t12, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t13 = phi i32 [ 0, %L10 ], [ 8, %L11 ]
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0Optional@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = xor i32 0, -1
  %t4 = call ptr @"??0Id@@QEAA@I@Z"(ptr %t2, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Optional@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Optional@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v25, align 4
  %t4 = call ptr @"??0Id@@QEAA@I@Z"(ptr %t2, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Optional@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsSet@Optional@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = xor i32 0, -1
  %t3 = icmp ne i32 %t1, %t2
  ret i1 %t3
}

$"?IsSet@Optional@@QEBA_NXZ" = comdat any

define internal void @"?Pick@@YA?AUId@@UOptional@@I@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = call zeroext i1 @"?IsSet@Optional@@QEBA_NXZ"(ptr %v28)
  br i1 %t0, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v28, i64 4, i1 false)
  br label %L3
L2:
  %t1 = load i32, ptr %v29, align 4
  %t2 = call ptr @"??0Id@@QEAA@I@Z"(ptr %ret, i32 %t1)
  br label %L3
L3:
  ret void
}

define linkonce_odr dso_local ptr @"??0Id@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Id@@QEAA@I@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

