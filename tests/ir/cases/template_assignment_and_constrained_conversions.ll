target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v46 = alloca [3 x i32], align 4
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca [8 x i8], align 8
  %v49 = alloca [8 x i8], align 8
  %v50 = alloca i8, align 1
  %v51 = alloca i8, align 1
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 12, i1 false)
  store i32 1, ptr %v46, align 4
  %t0 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v46, i64 %t3
  %t5 = call ptr @"??0?$It@$00@@QEAA@PEAH@Z"(ptr %v47, ptr %t4)
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v46, i64 %t7
  %t9 = call ptr @"??0?$It@$0A@@@QEAA@PEAH@Z"(ptr %v48, ptr %t8)
  %t10 = call ptr @"??0?$It@$0A@@@QEAA@PEAH@Z"(ptr %v49, ptr %v46)
  %t11 = zext i1 true to i8
  store i8 %t11, ptr %v50, align 1
  %t12 = zext i1 false to i8
  store i8 %t12, ptr %v51, align 1
  %t13 = call ptr @"??0MoveOnly@@QEAA@H@Z"(ptr %m0, i32 7)
  %t14 = call ptr @"??0?$Counted@UMoveOnly@@@@QEAA@UMoveOnly@@H@Z"(ptr %v52, ptr %m0, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %v52, i64 8, i1 false)
  %t15 = call zeroext i1 @"??8@YA_NAEBU?$It@$00@@0@Z"(ptr %v47, ptr %v48)
  br i1 %t15, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t16 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t17 = call zeroext i1 @"??8@YA_NAEBU?$It@$00@@0@Z"(ptr %v47, ptr %v49)
  %t18 = xor i1 %t17, true
  br i1 %t18, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t19 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t20 = add nsw i32 %t16, %t19
  %t21 = call zeroext i1 @"??8@YA_NAEBU?$It@$00@@0@Z"(ptr %v48, ptr %v47)
  %t22 = xor i1 %t21, true
  br i1 %t22, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t23 = phi i32 [ 0, %L7 ], [ 4, %L8 ]
  %t24 = add nsw i32 %t20, %t23
  %t25 = load i8, ptr %v50, align 1
  %t26 = trunc i8 %t25 to i1
  br i1 %t26, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t27 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t28 = add nsw i32 %t24, %t27
  %t29 = load i8, ptr %v51, align 1
  %t30 = trunc i8 %t29 to i1
  br i1 %t30, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t31 = phi i32 [ 16, %L13 ], [ 0, %L14 ]
  %t32 = add nsw i32 %t28, %t31
  %t33 = load i32, ptr %v53, align 4
  %t34 = mul nsw i32 %t33, 32
  %t35 = add nsw i32 %t32, %t34
  ret i32 %t35
}

define linkonce_odr dso_local ptr @"??0?$It@$00@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$It@$00@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$It@$0A@@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$It@$0A@@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0MoveOnly@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0MoveOnly@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Counted@UMoveOnly@@@@QEAA@UMoveOnly@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v27, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Counted@UMoveOnly@@@@QEAA@UMoveOnly@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBU?$It@$00@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  ret i1 %t4
}

$"??8@YA_NAEBU?$It@$00@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

