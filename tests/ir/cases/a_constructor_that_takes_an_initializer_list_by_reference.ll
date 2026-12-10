target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [2 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [2 x i8], align 1
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [12 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca [8 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  store i8 0, ptr %m1, align 1
  %t0 = getelementptr inbounds i8, ptr %m1, i64 1
  store i8 0, ptr %t0, align 1
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  %t2 = call ptr @"??0FTypes@@QEAA@AEBV?$initializer_list@W4EType@@@std@@@Z"(ptr %v44, ptr %m0)
  store i8 1, ptr %m3, align 1
  %t3 = getelementptr inbounds i8, ptr %m3, i64 1
  store i8 2, ptr %t3, align 1
  store ptr %m3, ptr %m2, align 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t4, align 8
  %t5 = call ptr @"??0FTypes@@QEAA@AEBV?$initializer_list@W4EType@@@std@@@Z"(ptr %v45, ptr %m2)
  store i32 1, ptr %m5, align 4
  %t6 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %m5, i64 8
  store i32 3, ptr %t7, align 4
  store ptr %m5, ptr %m4, align 8
  %t8 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 3, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t9 = call ptr @"??0FByValue@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v46, ptr %m6)
  %t10 = call i32 @"?Num@FTypes@@QEBAHXZ"(ptr %v44)
  %t11 = call i32 @"?Num@FTypes@@QEBAHXZ"(ptr %v45)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = sext i32 1 to i64
  %t15 = getelementptr inbounds i8, ptr %v45, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = zext i8 %t16 to i32
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t13, %t18
  %t20 = load i32, ptr %v46, align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0FTypes@@QEAA@AEBV?$initializer_list@W4EType@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 2, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v31, align 8
  %t4 = call ptr @"?begin@?$initializer_list@W4EType@@@std@@QEBAPEBW4EType@@XZ"(ptr %t3)
  store ptr %t4, ptr %v36, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v36, align 8
  %t6 = load ptr, ptr %v31, align 8
  %t7 = call ptr @"?begin@?$initializer_list@W4EType@@@std@@QEBAPEBW4EType@@XZ"(ptr %t6)
  %t8 = load ptr, ptr %v31, align 8
  %t9 = call i64 @"?size@?$initializer_list@W4EType@@@std@@QEBA_KXZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = icmp ne ptr %t5, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v36, align 8
  %t13 = load i8, ptr %t12, align 1
  %t14 = zext i8 %t13 to i32
  %t15 = zext i8 0 to i32
  %t16 = icmp ne i32 %t14, %t15
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = load ptr, ptr %v36, align 8
  %t18 = load i8, ptr %t17, align 1
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = load ptr, ptr %this.addr, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %t21, align 4
  %t24 = sext i32 %t22 to i64
  %t25 = getelementptr inbounds i8, ptr %t19, i64 %t24
  store i8 %t18, ptr %t25, align 1
  br label %L6
L6:
  br label %L3
L3:
  %t26 = load ptr, ptr %v36, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 1
  store ptr %t27, ptr %v36, align 8
  br label %L1
L4:
  %t28 = load ptr, ptr %this.addr, align 8
  ret ptr %t28
}

$"??0FTypes@@QEAA@AEBV?$initializer_list@W4EType@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FByValue@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v42 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = sext i32 0 to i64
  store i64 %t2, ptr %v42, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %v42, align 8
  %t4 = load ptr, ptr %v40, align 8
  %t5 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t4)
  %t6 = icmp ult i64 %t3, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %v40, align 8
  %t8 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t7)
  %t9 = load i64, ptr %v42, align 8
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, %t12
  store i32 %t15, ptr %t13, align 4
  br label %L3
L3:
  %t16 = load i64, ptr %v42, align 8
  %t17 = add i64 %t16, 1
  store i64 %t17, ptr %v42, align 8
  br label %L1
L4:
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??0FByValue@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Num@FTypes@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Num@FTypes@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@W4EType@@@std@@QEBAPEBW4EType@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@W4EType@@@std@@QEBAPEBW4EType@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@W4EType@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@W4EType@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

