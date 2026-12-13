target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [12 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca [3 x [20 x i8]], align 4
  %v37 = alloca [20 x i8], align 4
  store i32 1, ptr %v34, align 4
  store i32 2, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 60, i1 false)
  %t0 = load i32, ptr %v34, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load i32, ptr %v35, align 4
  store i32 %t2, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0S@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v36, ptr %m2)
  %t6 = getelementptr inbounds i8, ptr %v36, i64 20
  store i32 1, ptr %m4, align 4
  %t7 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 2, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %m4, i64 8
  store i32 3, ptr %t8, align 4
  store ptr %m4, ptr %m3, align 8
  %t9 = getelementptr inbounds i8, ptr %m3, i64 8
  %t10 = getelementptr inbounds i8, ptr %m4, i64 12
  store ptr %t10, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t11 = call ptr @"??0S@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t6, ptr %m5)
  %t12 = getelementptr inbounds i8, ptr %v36, i64 40
  store ptr null, ptr %m6, align 8
  %t13 = getelementptr inbounds i8, ptr %m6, i64 8
  store ptr null, ptr %t13, align 8
  %t14 = call ptr @"??0S@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t12, ptr %m6)
  store i32 4, ptr %m8, align 4
  %t15 = getelementptr inbounds i8, ptr %m8, i64 4
  store i32 5, ptr %t15, align 4
  store ptr %m8, ptr %m7, align 8
  %t16 = getelementptr inbounds i8, ptr %m7, i64 8
  %t17 = getelementptr inbounds i8, ptr %m8, i64 8
  store ptr %t17, ptr %t16, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m7, i64 16, i1 false)
  %t18 = call ptr @"??0S@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v37, ptr %m9)
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 20
  %t21 = getelementptr inbounds i8, ptr %v36, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 20
  %t26 = getelementptr inbounds i8, ptr %v36, i64 %t25
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = sext i32 2 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %t27, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 10
  %t33 = add nsw i32 %t23, %t32
  %t34 = sext i32 2 to i64
  %t35 = mul i64 %t34, 20
  %t36 = getelementptr inbounds i8, ptr %v36, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t33, %t37
  %t39 = getelementptr inbounds i8, ptr %v37, i64 4
  %t40 = sext i32 1 to i64
  %t41 = mul i64 %t40, 4
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t38, %t43
  ret i32 %t44
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  store i32 0, ptr %v31, align 4
  %t5 = load ptr, ptr %v29, align 8
  %t6 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t5)
  store ptr %t6, ptr %m0, align 8
  %t7 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t5)
  store ptr %t7, ptr %m1, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load ptr, ptr %m1, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %v32, align 4
  %t13 = load i32, ptr %v32, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %v31, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v31, align 4
  %t18 = sext i32 %t16 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t15, i64 %t19
  store i32 %t13, ptr %t20, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  store ptr %t22, ptr %m0, align 8
  br label %L1
L4:
  br label %L5
L5:
  %t23 = load i32, ptr %v31, align 4
  %t24 = icmp slt i32 %t23, 4
  br i1 %t24, label %L6, label %L7
L6:
  %t25 = load ptr, ptr %this.addr, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  %t27 = load i32, ptr %v31, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v31, align 4
  %t29 = sext i32 %t27 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t26, i64 %t30
  store i32 0, ptr %t31, align 4
  br label %L5
L7:
  %t32 = load ptr, ptr %this.addr, align 8
  ret ptr %t32
}

$"??0S@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

