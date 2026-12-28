target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUDerived@@H@Z"(ptr sret([32 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %v45 = alloca [24 x i8], align 8
  %v46 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0Base@@QEAA@XZ"(ptr %v45)
  call void @"?make@@YA?AUDerived@@H@Z"(ptr sret([32 x i8]) align 8 %m0, i32 7)
  %t1 = call ptr @"??4S@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v45, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v45, i64 16
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = call ptr @"??0Base@@QEAA@XZ"(ptr %v46)
  %t6 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %m1, i32 3)
  %t7 = call ptr @"??4S@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v46, ptr %m1)
  %t8 = getelementptr inbounds i8, ptr %v46, i64 16
  %t9 = getelementptr inbounds i8, ptr %m1, i64 16
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  %t11 = getelementptr inbounds i8, ptr %v45, i64 16
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = getelementptr inbounds i8, ptr %v46, i64 16
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v45, align 4
  %t18 = icmp sge i32 %t17, 1000
  br i1 %t18, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t19 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  %t4 = load i32, ptr %v40, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load i32, ptr %v40, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 16
  store i32 %t5, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Derived@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0S@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Base@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4S@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %v20, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store ptr %t6, ptr %t8, align 8
  %t9 = load ptr, ptr %v20, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store ptr null, ptr %t10, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??4S@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr null, ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@XZ" = comdat any

