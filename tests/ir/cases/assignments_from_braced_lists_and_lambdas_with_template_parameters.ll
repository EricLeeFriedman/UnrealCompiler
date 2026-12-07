target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?assign_lists@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v40 = alloca [36 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 36, i1 false)
  store i32 4, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 6, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t3, ptr %t2, align 8
  %t4 = call ptr @"??4Arr@@QEAAAEAU0@V?$initializer_list@H@std@@@Z"(ptr %v40, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 7, ptr %m2, align 4
  %t5 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 8, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %m2, i64 8, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v40, i64 32
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v40, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t8, %t13
  %t15 = getelementptr inbounds i8, ptr %v41, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?template_lambda@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v60 = alloca ptr, align 8
  %v62 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v60, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v62, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr %v60, align 8
  %t1 = call i32 @"lambda.1"(ptr %v62, ptr %t0)
  %t2 = load ptr, ptr %v60, align 8
  %t3 = call i32 @"lambda.3"(ptr %m1, ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v68 = alloca [4 x i32], align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [24 x i8], align 8
  %v71 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 16, i1 false)
  store i32 1, ptr %v68, align 4
  %t0 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v68, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v68, i64 12
  store i32 4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 4, i1 false)
  store i32 4, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 24, i1 false)
  store ptr %v68, ptr %v70, align 8
  %t3 = getelementptr inbounds i8, ptr %v70, i64 8
  store ptr %v69, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v70, i64 16
  store i32 1, ptr %t4, align 4
  store i32 10, ptr %v71, align 4
  %t5 = call i32 @"?assign_lists@@YAHXZ"()
  %t6 = call ptr @"??$Get@H@Ref@@QEBAPEAHXZ"(ptr %v70)
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  %t10 = call i32 @"?template_lambda@@YAHPEAH@Z"(ptr %v71)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??4Arr@@QEAAAEAU0@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %v24, align 8
  %t3 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t2)
  store ptr %t3, ptr %v26, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %v26, align 8
  %t5 = load ptr, ptr %v24, align 8
  %t6 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t5)
  %t7 = load ptr, ptr %v24, align 8
  %t8 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t7)
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = icmp ne ptr %t4, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v26, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 32
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %t16, align 4
  %t19 = sext i32 %t17 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t14, i64 %t20
  store i32 %t13, ptr %t21, align 4
  br label %L3
L3:
  %t22 = load ptr, ptr %v26, align 8
  %t23 = mul i64 1, 4
  %t24 = getelementptr inbounds i8, ptr %t22, i64 %t23
  store ptr %t24, ptr %v26, align 8
  br label %L1
L4:
  %t25 = load ptr, ptr %this.addr, align 8
  ret ptr %t25
}

$"??4Arr@@QEAAAEAU0@V?$initializer_list@H@std@@@Z" = comdat any

define internal ptr @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = call ptr @"??$Ptr@H@Prop@@QEBAPEAHPEAXH@Z"(ptr %t0, ptr %t2, i32 %t5)
  ret ptr %t6
}

define linkonce_odr dso_local ptr @"??$Get@H@Ref@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call ptr @"lambda.5"(ptr %m0, ptr %t3)
  ret ptr %t4
}

$"??$Get@H@Ref@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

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

define linkonce_odr dso_local ptr @"??$Ptr@H@Prop@@QEBAPEAHPEAXH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  store i32 %a1, ptr %v47, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %v47, align 4
  %t6 = trunc i64 4 to i32
  %t7 = mul nsw i32 %t5, %t6
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  ret ptr %t9
}

$"??$Ptr@H@Prop@@QEBAPEAHPEAXH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

