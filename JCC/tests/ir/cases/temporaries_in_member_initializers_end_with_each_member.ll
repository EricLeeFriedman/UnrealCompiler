target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [12 x i8], align 4
  %v56 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0M@@QEAA@H@Z"(ptr %v55, i32 7)
  %t1 = getelementptr inbounds i8, ptr %v55, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v55, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v55, align 4
  %t7 = add nsw i32 %t5, %t6
  call void @"?put@@YAXH@Z"(i32 %t7)
  %t8 = call ptr @"??0D@@QEAA@XZ"(ptr %v56)
  %t9 = getelementptr inbounds i8, ptr %v56, i64 4
  %t10 = load i32, ptr %t9, align 4
  call void @"?put@@YAXH@Z"(i32 %t10)
  call void @"?put@@YAXH@Z"(i32 999)
  %t11 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v46, align 4
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 %t1)
  %t3 = call i32 @"?val@@YAHAEBUT@@@Z"(ptr %m0)
  %t4 = call ptr @"??0B@@QEAA@H@Z"(ptr %t0, i32 %t3)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %v46, align 4
  %t8 = add nsw i32 %t7, 1
  %t9 = call ptr @"??0T@@QEAA@H@Z"(ptr %m1, i32 %t8)
  %t10 = call i32 @"?val@@YAHAEBUT@@@Z"(ptr %m1)
  store i32 %t10, ptr %t6, align 4
  call void @"??1T@@QEAA@XZ"(ptr %m1)
  %t11 = getelementptr inbounds i8, ptr %t5, i64 8
  %t12 = load i32, ptr %v46, align 4
  %t13 = add nsw i32 %t12, 2
  %t14 = call ptr @"??0T@@QEAA@H@Z"(ptr %m2, i32 %t13)
  %t15 = call i32 @"?val@@YAHAEBUT@@@Z"(ptr %m2)
  store i32 %t15, ptr %t11, align 4
  call void @"??1T@@QEAA@XZ"(ptr %m2)
  call void @"?put@@YAXH@Z"(i32 800)
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0M@@QEAA@H@Z" = comdat any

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

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 40)
  %t2 = call i32 @"?val@@YAHAEBUT@@@Z"(ptr %m0)
  %t3 = call ptr @"??0D@@QEAA@H@Z"(ptr %t0, i32 %t2)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  call void @"?put@@YAXH@Z"(i32 900)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@XZ" = comdat any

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

define internal i32 @"?val@@YAHAEBUT@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@@QEAA@H@Z" = comdat any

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

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v52, align 4
  %t3 = call ptr @"??0M@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@H@Z" = comdat any

