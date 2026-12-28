target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHU?$Arr@H@@@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call i32 @"?sum@?$Arr@H@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [12 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [36 x i8], align 4
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [12 x i8], align 4
  %m15 = alloca [16 x i8], align 8
  %v67 = alloca [36 x i8], align 4
  %v68 = alloca [36 x i8], align 4
  %v69 = alloca [72 x i8], align 8
  %v70 = alloca [36 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca i32, align 4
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
  %t4 = call ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v67, ptr %m2)
  store i32 4, ptr %m4, align 4
  %t5 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 5, ptr %t5, align 4
  store ptr %m4, ptr %m3, align 8
  %t6 = getelementptr inbounds i8, ptr %m3, i64 8
  %t7 = getelementptr inbounds i8, ptr %m4, i64 8
  store ptr %t7, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t8 = call ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v68, ptr %m5)
  %t9 = sext i32 7 to i64
  store i64 %t9, ptr %m7, align 8
  %t10 = getelementptr inbounds i8, ptr %m7, i64 8
  %t11 = sext i32 8 to i64
  store i64 %t11, ptr %t10, align 8
  store ptr %m7, ptr %m6, align 8
  %t12 = getelementptr inbounds i8, ptr %m6, i64 8
  %t13 = getelementptr inbounds i8, ptr %m7, i64 16
  store ptr %t13, ptr %t12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t14 = call ptr @"??0?$Arr@_J@@QEAA@V?$initializer_list@_J@std@@@Z"(ptr %v69, ptr %m8)
  %t15 = call ptr @"??0?$Arr@H@@QEAA@HH@Z"(ptr %v70, i32 2, i32 9)
  %t16 = call ptr @"??0Item@@QEAA@H@Z"(ptr %v71, i32 1)
  %t17 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %m10, ptr %v71)
  %t18 = getelementptr inbounds i8, ptr %m10, i64 4
  %t19 = call ptr @"??0Item@@QEAA@H@Z"(ptr %t18, i32 2)
  %t20 = getelementptr inbounds i8, ptr %m10, i64 8
  %t21 = call ptr @"??0Item@@QEAA@H@Z"(ptr %t20, i32 3)
  store ptr %m10, ptr %m9, align 8
  %t22 = getelementptr inbounds i8, ptr %m9, i64 8
  %t23 = getelementptr inbounds i8, ptr %m10, i64 12
  store ptr %t23, ptr %t22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t24 = call ptr @"??0Bag@@QEAA@V?$initializer_list@UItem@@@std@@@Z"(ptr %v72, ptr %m11)
  %t25 = getelementptr inbounds i8, ptr %m10, i64 8
  call void @"??1Item@@QEAA@XZ"(ptr %t25)
  %t26 = getelementptr inbounds i8, ptr %m10, i64 4
  call void @"??1Item@@QEAA@XZ"(ptr %t26)
  call void @"??1Item@@QEAA@XZ"(ptr %m10)
  %t27 = call i32 @"?sum@?$Arr@H@@QEBAHXZ"(ptr %v67)
  %t28 = call i32 @"?sum@?$Arr@H@@QEBAHXZ"(ptr %v68)
  %t29 = mul nsw i32 %t28, 100
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"?sum@?$Arr@_J@@QEBAHXZ"(ptr %v69)
  %t32 = mul nsw i32 %t31, 1000
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"?sum@?$Arr@H@@QEBAHXZ"(ptr %v70)
  %t35 = add nsw i32 %t33, %t34
  store i32 6, ptr %m14, align 4
  %t36 = getelementptr inbounds i8, ptr %m14, i64 4
  store i32 7, ptr %t36, align 4
  %t37 = getelementptr inbounds i8, ptr %m14, i64 8
  store i32 8, ptr %t37, align 4
  store ptr %m14, ptr %m13, align 8
  %t38 = getelementptr inbounds i8, ptr %m13, i64 8
  %t39 = getelementptr inbounds i8, ptr %m14, i64 12
  store ptr %t39, ptr %t38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m13, i64 16, i1 false)
  %t40 = call ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m12, ptr %m15)
  %t41 = call i32 @"?take@@YAHU?$Arr@H@@@Z"(ptr %m12)
  %t42 = add nsw i32 %t35, %t41
  %t43 = call i32 @"??$all@HHH@@YAHHHH@Z"(i32 1, i32 1, i32 2)
  %t44 = add nsw i32 %t42, %t43
  %t45 = load i32, ptr %v72, align 4
  %t46 = mul nsw i32 %t45, 7
  %t47 = add nsw i32 %t44, %t46
  %t48 = getelementptr inbounds i8, ptr %v72, i64 4
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t47, %t49
  store i32 %t50, ptr %v73, align 4
  %t51 = load i32, ptr %v73, align 4
  %t52 = mul nsw i32 %t51, 10
  %t53 = call ptr @"?ended@@YAAEAHXZ"()
  %t54 = load i32, ptr %t53, align 4
  %t55 = add nsw i32 %t52, %t54
  call void @"??1Item@@QEAA@XZ"(ptr %v71)
  ret i32 %t55
}

define linkonce_odr dso_local i32 @"?sum@?$Arr@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v50, align 4
  store i32 0, ptr %v51, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v51, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v50, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v51, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t6, %t12
  store i32 %t13, ptr %v50, align 4
  br label %L3
L3:
  %t14 = load i32, ptr %v51, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v51, align 4
  br label %L1
L4:
  %t16 = load i32, ptr %v50, align 4
  ret i32 %t16
}

$"?sum@?$Arr@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v42, align 8
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t4, ptr %v48, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v48, align 8
  %t6 = load ptr, ptr %v42, align 8
  %t7 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t6)
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v48, align 8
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
  %t19 = load ptr, ptr %v48, align 8
  %t20 = mul i64 1, 4
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v48, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@_J@@QEAA@V?$initializer_list@_J@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v42, align 8
  %t4 = call ptr @"?begin@?$initializer_list@_J@std@@QEBAPEB_JXZ"(ptr %t3)
  store ptr %t4, ptr %v48, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v48, align 8
  %t6 = load ptr, ptr %v42, align 8
  %t7 = call ptr @"?end@?$initializer_list@_J@std@@QEBAPEB_JXZ"(ptr %t6)
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %v48, align 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 64
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  %t16 = sext i32 %t14 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t11, i64 %t17
  store i64 %t10, ptr %t18, align 8
  br label %L3
L3:
  %t19 = load ptr, ptr %v48, align 8
  %t20 = mul i64 1, 8
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  store ptr %t21, ptr %v48, align 8
  br label %L1
L4:
  %t22 = load ptr, ptr %this.addr, align 8
  ret ptr %t22
}

$"??0?$Arr@_J@@QEAA@V?$initializer_list@_J@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@H@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load i32, ptr %v44, align 4
  store i32 %t3, ptr %t2, align 4
  store i32 0, ptr %v49, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v49, align 4
  %t5 = load i32, ptr %v44, align 4
  %t6 = icmp slt i32 %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load i32, ptr %v45, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %v49, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  store i32 %t7, ptr %t12, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v49, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v49, align 4
  br label %L1
L4:
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0?$Arr@H@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Item@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Item@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Bag@@QEAA@V?$initializer_list@UItem@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v56, align 8
  %t4 = call i64 @"?size@?$initializer_list@UItem@@@std@@QEBA_KXZ"(ptr %t3)
  %t5 = trunc i64 %t4 to i32
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %v56, align 8
  %t7 = call ptr @"?begin@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ"(ptr %t6)
  store ptr %t7, ptr %m0, align 8
  %t8 = call ptr @"?end@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ"(ptr %t6)
  store ptr %t8, ptr %m1, align 8
  br label %L1
L1:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = load ptr, ptr %m1, align 8
  %t11 = icmp ne ptr %t9, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %m0, align 8
  store ptr %t12, ptr %v58, align 8
  %t13 = load ptr, ptr %v58, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, %t14
  store i32 %t17, ptr %t15, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  store ptr %t19, ptr %m0, align 8
  br label %L1
L4:
  %t20 = load ptr, ptr %this.addr, align 8
  ret ptr %t20
}

$"??0Bag@@QEAA@V?$initializer_list@UItem@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Item@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"?ended@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Item@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$Arr@_J@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v50, align 4
  store i32 0, ptr %v51, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v51, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v50, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v51, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load i64, ptr %t11, align 8
  %t13 = sext i32 %t6 to i64
  %t14 = add nsw i64 %t13, %t12
  %t15 = trunc i64 %t14 to i32
  store i32 %t15, ptr %v50, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v51, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v51, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v50, align 4
  ret i32 %t18
}

$"?sum@?$Arr@_J@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v75 = alloca i32, align 4
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %v65 = alloca [36 x i8], align 4
  store i32 %a0, ptr %v75, align 4
  store i32 %a1, ptr %v76, align 4
  store i32 %a2, ptr %v77, align 4
  %t0 = load i32, ptr %v75, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load i32, ptr %v76, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = load i32, ptr %v77, align 4
  store i32 %t4, ptr %t3, align 4
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t7 = call ptr @"??0?$Arr@H@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v65, ptr %m2)
  %t8 = call i32 @"?sum@?$Arr@H@@QEBAHXZ"(ptr %v65)
  ret i32 %t8
}

$"??$all@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?ended@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??ended@@YAAEAHXZ@4HA"
}

$"?ended@@YAAEAHXZ" = comdat any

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

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@_J@std@@QEBAPEB_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@_J@std@@QEBAPEB_JXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@_J@std@@QEBAPEB_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@_J@std@@QEBAPEB_JXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UItem@@@std@@QEBA_KXZ"(ptr %this) comdat {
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

$"?size@?$initializer_list@UItem@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UItem@@@std@@QEBAPEBUItem@@XZ" = comdat any

$"?n@?1??ended@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??ended@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

