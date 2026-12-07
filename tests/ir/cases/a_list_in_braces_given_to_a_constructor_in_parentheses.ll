target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f1@@YA?AUDesc@@HH@Z"(ptr sret([16 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = load i32, ptr %v54, align 4
  %t2 = call ptr @"??0Point@@QEAA@HH@Z"(ptr %m0, i32 %t0, i32 %t1)
  %t3 = load i64, ptr %m0, align 4
  %t4 = call ptr @"??0Desc@@QEAA@HUPoint@@H@Z"(ptr %ret, i32 3, i64 %t3, i32 7)
  ret void
}

define dso_local i32 @"?f2@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v57 = alloca [36 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v57, ptr %m2)
  %t5 = getelementptr inbounds i8, ptr %v57, i64 32
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = sext i32 2 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v57, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [16 x i8], align 4
  call void @"?f1@@YA?AUDesc@@HH@Z"(ptr sret([16 x i8]) align 4 %v59, i32 4, i32 5)
  %t0 = load i32, ptr %v59, align 4
  %t1 = getelementptr inbounds i8, ptr %v59, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = getelementptr inbounds i8, ptr %v59, i64 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t4, %t8
  %t10 = getelementptr inbounds i8, ptr %v59, i64 12
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = call i32 @"?f2@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??0Point@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v29, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Point@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Desc@@QEAA@HUPoint@@H@Z"(ptr %this, i32 %a0, i64 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i64 %a1, ptr %v37, align 4
  store i32 %a2, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %v37, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 12
  %t5 = load i32, ptr %v38, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Desc@@QEAA@HUPoint@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v47, align 8
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t4, ptr %v51, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v51, align 8
  %t6 = load ptr, ptr %v47, align 8
  %t7 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t6)
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v51, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 32
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  %t16 = sext i32 %t14 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t11, i64 %t17
  store i32 %t10, ptr %t18, align 4
  br label %L3
L3:
  %t19 = load ptr, ptr %v51, align 8
  %t20 = mul i64 1, 4
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v51, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

