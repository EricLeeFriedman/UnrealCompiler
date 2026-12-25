target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?c_f@@YAHAEBUS@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [16 x i8], align 8
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca [16 x i8], align 8
  %t0 = call i32 @"??BC3@@QECAHXZ"(ptr %v41)
  store i32 %t0, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??0S@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  store ptr %m0, ptr %v42, align 8
  %t4 = call i32 @"??BC3@@QECAHXZ"(ptr %v41)
  store i32 %t4, ptr %m6, align 4
  store ptr %m6, ptr %m5, align 8
  %t5 = getelementptr inbounds i8, ptr %m5, i64 8
  %t6 = getelementptr inbounds i8, ptr %m6, i64 4
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t7 = call ptr @"??0S@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m4, ptr %m7)
  store ptr %m4, ptr %v43, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 16, i1 false)
  %t8 = call i32 @"??BC3@@QECAHXZ"(ptr %v41)
  store i32 %t8, ptr %m10, align 4
  store ptr %m10, ptr %m9, align 8
  %t9 = getelementptr inbounds i8, ptr %m9, i64 8
  %t10 = getelementptr inbounds i8, ptr %m10, i64 4
  store ptr %t10, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t11 = call ptr @"??0S@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m8, ptr %m11)
  store ptr %m8, ptr %v44, align 8
  %t12 = getelementptr inbounds i8, ptr %v44, i64 8
  store i32 2, ptr %t12, align 4
  %t13 = load ptr, ptr %v42, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load ptr, ptr %v43, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v44, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 49
  %t22 = add nsw i32 %t18, %t21
  %t23 = call i32 @"??BC3@@QECAHXZ"(ptr %v41)
  store i32 %t23, ptr %m14, align 4
  store ptr %m14, ptr %m13, align 8
  %t24 = getelementptr inbounds i8, ptr %m13, i64 8
  %t25 = getelementptr inbounds i8, ptr %m14, i64 4
  store ptr %t25, ptr %t24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m13, i64 16, i1 false)
  %t26 = call ptr @"??0S@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m12, ptr %m15)
  %t27 = call i32 @"?c_f@@YAHAEBUS@@@Z"(ptr %m12)
  %t28 = mul nsw i32 %t27, 343
  %t29 = add nsw i32 %t22, %t28
  %t30 = mul nsw i32 %t29, 100
  %t31 = getelementptr inbounds i8, ptr %v44, i64 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  %t34 = mul nsw i32 %t33, 100000
  %t35 = load i32, ptr @"?n@@3HA", align 4
  %t36 = add nsw i32 %t34, %t35
  ret i32 %t36
}

define linkonce_odr dso_local i32 @"??BC3@@QECAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?n@@3HA", align 4
  ret i32 3
}

$"??BC3@@QECAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0S@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

