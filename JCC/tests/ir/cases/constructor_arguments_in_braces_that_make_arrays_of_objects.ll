target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 7, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 8, ptr %t2, align 4
  %t3 = call ptr @"??0?$FD@$$A6AXHD@Z@@QEAA@IIIU?$ar@UP@?$FD@$$A6AXHD@Z@@$01@@@Z"(ptr @"?k@@3U?$SD@$$A6AXHD@Z@@B", i32 1, i32 2, i32 3, ptr %m0)
  ret void
}

@"?k@@3U?$SD@$$A6AXHD@Z@@B" = internal global [28 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [28 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = load i64, ptr %m0, align 4
  %t2 = call ptr @"??0A@@QEAA@HUS1@@@Z"(ptr %v75, i32 1, i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 5, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 7, ptr %t3, align 4
  %t4 = load i64, ptr %m1, align 4
  %t5 = call ptr @"??0A@@QEAA@HUS1@@@Z"(ptr %v76, i32 1, i64 %t4)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 5, ptr %m2, align 4
  %t6 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = load i64, ptr %m2, align 4
  %t8 = call ptr @"??0A@@QEAA@HUS1@@@Z"(ptr %v77, i32 1, i64 %t7)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 1, ptr %m3, align 4
  %t9 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 8, i1 false)
  store i32 3, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store i32 4, ptr %t11, align 4
  %t12 = call ptr @"??0B@@QEAA@HU?$ar@UP0@@$01@@@Z"(ptr %v78, i32 1, ptr %m3)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 3, ptr %m4, align 4
  %t13 = getelementptr inbounds i8, ptr %m4, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t13, i8 0, i64 4, i1 false)
  store i32 4, ptr %t13, align 4
  %t14 = load i64, ptr %m4, align 4
  %t15 = call ptr @"??0C@@QEAA@HUN2@@@Z"(ptr %v79, i32 1, i64 %t14)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 8, i1 false)
  store i32 1, ptr %m5, align 4
  %t16 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 2, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %m5, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t17, i8 0, i64 8, i1 false)
  store i32 3, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store i32 4, ptr %t18, align 4
  %t19 = call ptr @"??0?$FD@$$A6AXHD@Z@@QEAA@IIIU?$ar@UP@?$FD@$$A6AXHD@Z@@$01@@@Z"(ptr %v80, i32 1, i32 2, i32 3, ptr %m5)
  %t20 = load i32, ptr %v75, align 4
  %t21 = load i32, ptr %v76, align 4
  %t22 = add nsw i32 %t20, %t21
  %t23 = load i32, ptr %v77, align 4
  %t24 = add nsw i32 %t22, %t23
  %t25 = load i32, ptr %v78, align 4
  %t26 = mul nsw i32 %t25, 3
  %t27 = add nsw i32 %t24, %t26
  %t28 = load i32, ptr %v79, align 4
  %t29 = mul nsw i32 %t28, 7
  %t30 = add nsw i32 %t27, %t29
  %t31 = getelementptr inbounds i8, ptr %v80, i64 12
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul i32 %t35, 5
  %t37 = add i32 %t30, %t36
  %t38 = getelementptr inbounds i8, ptr %v80, i64 12
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul i32 %t42, 11
  %t44 = add i32 %t37, %t43
  ret i32 %t44
}

define linkonce_odr dso_local ptr @"??0?$FD@$$A6AXHD@Z@@QEAA@IIIU?$ar@UP@?$FD@$$A6AXHD@Z@@$01@@@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2, ptr %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v63 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  store i32 %a1, ptr %v61, align 4
  store i32 %a2, ptr %v62, align 4
  store ptr %a3, ptr %v63, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  %t2 = load i32, ptr %v60, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v61, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load i32, ptr %v62, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 16, i1 false)
  store i32 0, ptr %v65, align 4
  br label %L1
L1:
  %t8 = load i32, ptr %v65, align 4
  %t9 = zext i32 %t8 to i64
  %t10 = icmp ult i64 %t9, 2
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %v63, align 8
  %t12 = load i32, ptr %v65, align 4
  %t13 = zext i32 %t12 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t11, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul i32 %t16, 10
  %t18 = load ptr, ptr %v63, align 8
  %t19 = load i32, ptr %v65, align 4
  %t20 = zext i32 %t19 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t18, i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = add i32 %t17, %t24
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 12
  %t28 = load i32, ptr %v65, align 4
  %t29 = zext i32 %t28 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t27, i64 %t30
  store i32 %t25, ptr %t31, align 4
  br label %L3
L3:
  %t32 = load i32, ptr %v65, align 4
  %t33 = add i32 %t32, 1
  store i32 %t33, ptr %v65, align 4
  br label %L1
L4:
  %t34 = load ptr, ptr %this.addr, align 8
  ret ptr %t34
}

$"??0?$FD@$$A6AXHD@Z@@QEAA@IIIU?$ar@UP@?$FD@$$A6AXHD@Z@@$01@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@HUS1@@@Z"(ptr %this, i32 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v31 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  store i64 %a1, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %v31, i64 %t3
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0A@@QEAA@HUS1@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@HU?$ar@UP0@@$01@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store ptr %a1, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul i32 %t6, 100
  %t8 = load ptr, ptr %v37, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = add i32 %t7, %t13
  store i32 %t14, ptr %t1, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0B@@QEAA@HU?$ar@UP0@@$01@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@HUN2@@@Z"(ptr %this, i32 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  store i64 %a1, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v43, i64 %t3
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v43, i64 %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t9, %t16
  store i32 %t17, ptr %t1, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??0C@@QEAA@HUN2@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

