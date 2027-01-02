target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v27 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0V@@QEAA@V?$initializer_list@$$BY01H@std@@@Z"(ptr %v27, ptr %m2)
  %t3 = load i32, ptr %v27, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v29 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0V@@QEAA@V?$initializer_list@$$BY01H@std@@@Z"(ptr %v29, ptr %m2)
  %t5 = load i32, ptr %v29, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v31 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0V@@QEAA@V?$initializer_list@$$BY01H@std@@@Z"(ptr %v31, ptr %m2)
  %t5 = load i32, ptr %v31, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v33 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0V@@QEAA@V?$initializer_list@$$BY01H@std@@@Z"(ptr %v33, ptr %m2)
  %t5 = load i32, ptr %v33, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??0V@@QEAA@V?$initializer_list@$$BY01H@std@@@Z"(ptr %m0, ptr %m3)
  %t5 = load i32, ptr %m0, align 4
  %t6 = call i32 @"?f@@YAHUV@@@Z"(i32 %t5)
  ret i32 %t6
}

define dso_local i32 @"?f@@YAHUV@@@Z"(i32 %a0) {
L0:
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v49 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0W@@QEAA@V?$initializer_list@$$BY01H@std@@H@Z"(ptr %v49, ptr %m2, i32 3)
  %t5 = load i32, ptr %v49, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %v51 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0W@@QEAA@HH@Z"(ptr %v51, i32 1, i32 2)
  %t1 = load i32, ptr %v51, align 4
  ret i32 %t1
}

define dso_local i32 @"?g@@YAHV?$initializer_list@$$BY01H@std@@@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  ret i32 1
}

define dso_local i32 @"?g@@YAHV?$initializer_list@$$BY02H@std@@@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  ret i32 2
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  %t4 = call i32 @"?g@@YAHV?$initializer_list@$$BY02H@std@@@Z"(ptr %m0)
  ret i32 %t4
}

define dso_local i32 @"?h@@YAHV?$initializer_list@$$BY01H@std@@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  ret i32 1
}

define dso_local i32 @"?h@@YAHH@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 2
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  %t2 = call i32 @"?h@@YAHV?$initializer_list@$$BY01H@std@@@Z"(ptr %m0)
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"?h@@YAHH@Z"(i32 1)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 6, ptr %t4, align 4
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t5, align 8
  %t6 = call i32 @"??$k@H$01@@YAHV?$initializer_list@$$BY01H@std@@@Z"(ptr %m0)
  ret i32 %t6
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v73 = alloca i32, align 4
  %v74 = alloca ptr, align 8
  store i32 0, ptr %v73, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 4, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  %t4 = call ptr @"?begin@?$initializer_list@$$BY02H@std@@QEBAPEAY02$$CBHXZ"(ptr %m0)
  store ptr %t4, ptr %m2, align 8
  %t5 = call ptr @"?end@?$initializer_list@$$BY02H@std@@QEBAPEAY02$$CBHXZ"(ptr %m0)
  store ptr %t5, ptr %m3, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m2, align 8
  %t7 = load ptr, ptr %m3, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m2, align 8
  store ptr %t9, ptr %v74, align 8
  %t10 = load i32, ptr %v73, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v74, align 8
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t11, %t16
  %t18 = load ptr, ptr %v74, align 8
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t17, %t22
  store i32 %t23, ptr %v73, align 4
  br label %L3
L3:
  %t24 = load ptr, ptr %m2, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 12
  store ptr %t25, ptr %m2, align 8
  br label %L1
L4:
  %t26 = load i32, ptr %v73, align 4
  ret i32 %t26
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca i32, align 4
  store i32 0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v76, align 4
  %t4 = load i32, ptr %v76, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v76, align 4
  %t8 = load i32, ptr %v76, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v76, align 4
  %t12 = load i32, ptr %v76, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v76, align 4
  %t16 = load i32, ptr %v76, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v76, align 4
  %t20 = load i32, ptr %v76, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v76, align 4
  %t24 = load i32, ptr %v76, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v76, align 4
  %t28 = load i32, ptr %v76, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v76, align 4
  %t32 = load i32, ptr %v76, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v76, align 4
  %t36 = load i32, ptr %v76, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v76, align 4
  %t40 = load i32, ptr %v76, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_12@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v76, align 4
  %t44 = load i32, ptr %v76, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@V?$initializer_list@$$BY01H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = call i64 @"?size@?$initializer_list@$$BY01H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = load ptr, ptr %v24, align 8
  %t6 = call ptr @"?begin@?$initializer_list@$$BY01H@std@@QEBAPEAY01$$CBHXZ"(ptr %t5)
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t4, %t10
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0V@@QEAA@V?$initializer_list@$$BY01H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@V?$initializer_list@$$BY01H@std@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  store i32 %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call i64 @"?size@?$initializer_list@$$BY01H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = load i32, ptr %v43, align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0W@@QEAA@V?$initializer_list@$$BY01H@std@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0W@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H$01@@YAHV?$initializer_list@$$BY01H@std@@@Z"(ptr %a0) comdat {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call i64 @"?size@?$initializer_list@$$BY01H@std@@QEBA_KXZ"(ptr %t0)
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 2, %t3
  ret i32 %t4
}

$"??$k@H$01@@YAHV?$initializer_list@$$BY01H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@$$BY02H@std@@QEBAPEAY02$$CBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@$$BY02H@std@@QEBAPEAY02$$CBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@$$BY02H@std@@QEBAPEAY02$$CBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 12
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@$$BY02H@std@@QEBAPEAY02$$CBHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@$$BY01H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@$$BY01H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@$$BY01H@std@@QEBAPEAY01$$CBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@$$BY01H@std@@QEBAPEAY01$$CBHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

