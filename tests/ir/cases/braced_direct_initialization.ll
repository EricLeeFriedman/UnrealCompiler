target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [12 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca i32, align 4
  %t0 = call ptr @"??0C@@QEAA@XZ"(ptr %v39)
  %t1 = call ptr @"??0C@@QEAA@HH@Z"(ptr %v40, i32 1, i32 2)
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %v40, align 4
  %t3 = getelementptr inbounds i8, ptr %v40, i64 4
  %t4 = getelementptr inbounds i8, ptr %v40, i64 4
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  store i32 1, ptr %m1, align 4
  %t6 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t6, align 4
  store ptr %m1, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t8, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t9 = call ptr @"??0B@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v41, ptr %m2)
  %t10 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 7, ptr %t10, align 4
  store i32 3, ptr %m4, align 4
  store ptr %m4, ptr %m3, align 8
  %t11 = getelementptr inbounds i8, ptr %m3, i64 8
  %t12 = getelementptr inbounds i8, ptr %m4, i64 4
  store ptr %t12, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t13 = call ptr @"??0B@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v42, ptr %m5)
  %t14 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 7, ptr %t14, align 4
  store i32 1, ptr %m7, align 4
  %t15 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %m7, i64 8
  store i32 3, ptr %t16, align 4
  store ptr %m7, ptr %m6, align 8
  %t17 = getelementptr inbounds i8, ptr %m6, i64 8
  %t18 = getelementptr inbounds i8, ptr %m7, i64 12
  store ptr %t18, ptr %t17, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t19 = call ptr @"??0B@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %v43, ptr %m8)
  %t20 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 7, ptr %t20, align 4
  %t21 = load i32, ptr %v39, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = getelementptr inbounds i8, ptr %v39, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t22, %t25
  %t27 = load i32, ptr %v40, align 4
  %t28 = add nsw i32 %t26, %t27
  %t29 = getelementptr inbounds i8, ptr %v40, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 1000
  %t32 = add nsw i32 %t28, %t31
  store i32 %t32, ptr %v44, align 4
  %t33 = load i32, ptr %v44, align 4
  %t34 = mul nsw i32 %t33, 1000
  %t35 = load i32, ptr %v41, align 4
  %t36 = mul nsw i32 %t35, 100
  %t37 = add nsw i32 %t34, %t36
  %t38 = getelementptr inbounds i8, ptr %v41, i64 4
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t37, %t39
  %t41 = load i32, ptr %v42, align 4
  %t42 = add nsw i32 %t40, %t41
  %t43 = getelementptr inbounds i8, ptr %v42, i64 4
  %t44 = load i32, ptr %t43, align 4
  %t45 = mul nsw i32 %t44, 10
  %t46 = add nsw i32 %t42, %t45
  %t47 = load i32, ptr %v43, align 4
  %t48 = add nsw i32 %t46, %t47
  ret i32 %t48
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load i32, ptr %v25, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

