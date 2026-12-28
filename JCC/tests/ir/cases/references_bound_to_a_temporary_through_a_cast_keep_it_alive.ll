target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 11)
  store ptr %m0, ptr %v38, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 100, %t2
  call void @"?put@@YAXH@Z"(i32 %t3)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  call void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %m1, i32 12)
  store ptr %m1, ptr %v39, align 8
  %t4 = load ptr, ptr %v39, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 100, %t5
  call void @"?put@@YAXH@Z"(i32 %t6)
  call void @"??1T@@QEAA@XZ"(ptr %m1)
  %t7 = call ptr @"??0T@@QEAA@H@Z"(ptr %m2, i32 13)
  store ptr %m2, ptr %v40, align 8
  %t8 = load ptr, ptr %v40, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 100, %t9
  call void @"?put@@YAXH@Z"(i32 %t10)
  call void @"??1T@@QEAA@XZ"(ptr %m2)
  %t11 = call ptr @"??0T@@QEAA@H@Z"(ptr %v41, i32 14)
  store ptr %v41, ptr %v42, align 8
  %t12 = load ptr, ptr %v42, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 100, %t13
  call void @"?put@@YAXH@Z"(i32 %t14)
  call void @"??1T@@QEAA@XZ"(ptr %v41)
  call void @"?put@@YAXH@Z"(i32 999)
  %t15 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v21, align 4
  call void @"?put@@YAXH@Z"(i32 %t3)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@H@Z" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  call void @"?put@@YAXH@Z"(i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define internal void @"?make@@YA?AUT@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

