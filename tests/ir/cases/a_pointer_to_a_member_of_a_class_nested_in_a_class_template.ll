target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [72 x i8], align 8
  %t0 = call ptr @"??0In@?$Q@H@@QEAA@H@Z"(ptr %v38, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v38, i64 16
  %t2 = call ptr @"??0In@?$Q@H@@QEAA@H@Z"(ptr %t1, i32 4)
  %t3 = getelementptr inbounds i8, ptr %v38, i64 32
  %t4 = call ptr @"??0In@?$Q@H@@QEAA@H@Z"(ptr %t3, i32 9)
  call void @"?fill@?$Q@H@@QEAAXXZ"(ptr %v38)
  %t5 = call i32 @"?find@?$Q@H@@QEBAHH@Z"(ptr %v38, i32 0)
  %t6 = call i32 @"?find@?$Q@H@@QEBAHH@Z"(ptr %v38, i32 3)
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?find@?$Q@H@@QEBAHH@Z"(ptr %v38, i32 10)
  %t10 = mul nsw i32 %t9, 16
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0In@?$Q@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v26, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0In@?$Q@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"?fill@?$Q@H@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 48
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store ptr %t0, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 16
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 48
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  store ptr %t7, ptr %t12, align 8
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 32
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 48
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 8
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  store ptr %t14, ptr %t19, align 8
  ret void
}

$"?fill@?$Q@H@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?find@?$Q@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  %t2 = load i32, ptr %v35, align 4
  %t3 = call i32 @"??$lb@QEAUIn@?$Q@H@@PEQ12@H@@YAHPEBQEAUIn@?$Q@H@@HHPEQ01@H@Z"(ptr %t1, i32 3, i32 %t2, i32 8)
  ret i32 %t3
}

$"?find@?$Q@H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lb@QEAUIn@?$Q@H@@PEQ12@H@@YAHPEBQEAUIn@?$Q@H@@HHPEQ01@H@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v13, align 8
  store i32 %a1, ptr %v14, align 4
  store i32 %a2, ptr %v15, align 4
  store i32 %a3, ptr %v16, align 4
  store i32 0, ptr %v19, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v19, align 4
  %t1 = load i32, ptr %v14, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v13, align 8
  %t4 = load i32, ptr %v19, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %v16, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = load i32, ptr %v15, align 4
  %t14 = icmp sge i32 %t12, %t13
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = load i32, ptr %v19, align 4
  ret i32 %t15
L6:
  br label %L3
L3:
  %t16 = load i32, ptr %v19, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v19, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v14, align 4
  ret i32 %t18
}

$"??$lb@QEAUIn@?$Q@H@@PEQ12@H@@YAHPEBQEAUIn@?$Q@H@@HHPEQ01@H@Z" = comdat any

