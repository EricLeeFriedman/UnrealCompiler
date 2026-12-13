target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 2
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 2
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [4 x i8], align 2
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [1 x i8], align 1
  %t0 = trunc i32 0 to i16
  store i16 %t0, ptr %m3, align 2
  %t1 = getelementptr inbounds i8, ptr %m3, i64 2
  %t2 = trunc i32 0 to i16
  store i16 %t2, ptr %t1, align 2
  %t3 = getelementptr inbounds i8, ptr %m3, i64 4
  %t4 = trunc i32 1 to i16
  store i16 %t4, ptr %t3, align 2
  %t5 = getelementptr inbounds i8, ptr %m3, i64 6
  %t6 = trunc i32 4 to i16
  store i16 %t6, ptr %t5, align 2
  store ptr %m3, ptr %m2, align 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 8
  %t8 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %t8, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t9 = call ptr @"??0?$Alloc@G@@QEAA@XZ"(ptr %m5)
  %t10 = call ptr @"??0?$Vec@GU?$Alloc@G@@@@QEAA@V?$initializer_list@G@std@@AEBU?$Alloc@G@@@Z"(ptr %m1, ptr %m4, ptr %m5)
  %t11 = getelementptr inbounds i8, ptr %m1, i64 8
  %t12 = trunc i32 2 to i16
  store i16 %t12, ptr %m7, align 2
  %t13 = getelementptr inbounds i8, ptr %m7, i64 2
  %t14 = trunc i32 2 to i16
  store i16 %t14, ptr %t13, align 2
  store ptr %m7, ptr %m6, align 8
  %t15 = getelementptr inbounds i8, ptr %m6, i64 8
  %t16 = getelementptr inbounds i8, ptr %m7, i64 4
  store ptr %t16, ptr %t15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t17 = call ptr @"??0?$Alloc@G@@QEAA@XZ"(ptr %m9)
  %t18 = call ptr @"??0?$Vec@GU?$Alloc@G@@@@QEAA@V?$initializer_list@G@std@@AEBU?$Alloc@G@@@Z"(ptr %t11, ptr %m8, ptr %m9)
  %t19 = getelementptr inbounds i8, ptr %m1, i64 16
  %t20 = trunc i32 9 to i16
  store i16 %t20, ptr %m11, align 2
  %t21 = getelementptr inbounds i8, ptr %m11, i64 2
  %t22 = trunc i32 1 to i16
  store i16 %t22, ptr %t21, align 2
  store ptr %m11, ptr %m10, align 8
  %t23 = getelementptr inbounds i8, ptr %m10, i64 8
  %t24 = getelementptr inbounds i8, ptr %m11, i64 4
  store ptr %t24, ptr %t23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m10, i64 16, i1 false)
  %t25 = call ptr @"??0?$Alloc@G@@QEAA@XZ"(ptr %m13)
  %t26 = call ptr @"??0?$Vec@GU?$Alloc@G@@@@QEAA@V?$initializer_list@G@std@@AEBU?$Alloc@G@@@Z"(ptr %t19, ptr %m12, ptr %m13)
  store ptr %m1, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %m0, i64 8
  %t28 = getelementptr inbounds i8, ptr %m1, i64 24
  store ptr %t28, ptr %t27, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m0, i64 16, i1 false)
  %t29 = call ptr @"??0?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@QEAA@XZ"(ptr %m15)
  %t30 = call ptr @"??0?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@QEAA@V?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@AEBU?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@Z"(ptr @"?h@D@@2U?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@B", ptr %m14, ptr %m15)
  ret void
}

@"?h@D@@2U?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@B" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 2
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [2 x i8], align 2
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [2 x i8], align 2
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [1 x i8], align 1
  %t0 = trunc i32 15 to i16
  store i16 %t0, ptr %m3, align 2
  %t1 = getelementptr inbounds i8, ptr %m3, i64 2
  %t2 = trunc i32 6 to i16
  store i16 %t2, ptr %t1, align 2
  store ptr %m3, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  %t4 = getelementptr inbounds i8, ptr %m3, i64 4
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t5 = call ptr @"??0?$Alloc@G@@QEAA@XZ"(ptr %m5)
  %t6 = call ptr @"??0?$Vec@GU?$Alloc@G@@@@QEAA@V?$initializer_list@G@std@@AEBU?$Alloc@G@@@Z"(ptr %m1, ptr %m4, ptr %m5)
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  %t8 = trunc i32 6 to i16
  store i16 %t8, ptr %m7, align 2
  store ptr %m7, ptr %m6, align 8
  %t9 = getelementptr inbounds i8, ptr %m6, i64 8
  %t10 = getelementptr inbounds i8, ptr %m7, i64 2
  store ptr %t10, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t11 = call ptr @"??0?$Alloc@G@@QEAA@XZ"(ptr %m9)
  %t12 = call ptr @"??0?$Vec@GU?$Alloc@G@@@@QEAA@V?$initializer_list@G@std@@AEBU?$Alloc@G@@@Z"(ptr %t7, ptr %m8, ptr %m9)
  %t13 = getelementptr inbounds i8, ptr %m1, i64 16
  %t14 = trunc i32 15 to i16
  store i16 %t14, ptr %m11, align 2
  store ptr %m11, ptr %m10, align 8
  %t15 = getelementptr inbounds i8, ptr %m10, i64 8
  %t16 = getelementptr inbounds i8, ptr %m11, i64 2
  store ptr %t16, ptr %t15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m10, i64 16, i1 false)
  %t17 = call ptr @"??0?$Alloc@G@@QEAA@XZ"(ptr %m13)
  %t18 = call ptr @"??0?$Vec@GU?$Alloc@G@@@@QEAA@V?$initializer_list@G@std@@AEBU?$Alloc@G@@@Z"(ptr %t13, ptr %m12, ptr %m13)
  store ptr %m1, ptr %m0, align 8
  %t19 = getelementptr inbounds i8, ptr %m0, i64 8
  %t20 = getelementptr inbounds i8, ptr %m1, i64 24
  store ptr %t20, ptr %t19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m0, i64 16, i1 false)
  %t21 = call ptr @"??0?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@QEAA@XZ"(ptr %m15)
  %t22 = call ptr @"??0?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@QEAA@V?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@AEBU?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@Z"(ptr @"?lods@@3U?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@B", ptr %m14, ptr %m15)
  ret void
}

@"?lods@@3U?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@B" = internal global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?weight@?$Vec@GU?$Alloc@G@@@@SAHAEBG@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = zext i16 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?weight@?$Vec@HU?$Alloc@H@@@@SAHAEBH@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [1 x i8], align 1
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 4
  store i32 7, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0?$Alloc@H@@QEAA@XZ"(ptr %m3)
  %t3 = call ptr @"??0?$Vec@HU?$Alloc@H@@@@QEAA@V?$initializer_list@H@std@@AEBU?$Alloc@H@@@Z"(ptr %v72, ptr %m2, ptr %m3)
  store i32 1, ptr %m7, align 4
  %t4 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 2, ptr %t4, align 4
  store ptr %m7, ptr %m6, align 8
  %t5 = getelementptr inbounds i8, ptr %m6, i64 8
  %t6 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t7 = call ptr @"??0?$Alloc@H@@QEAA@XZ"(ptr %m9)
  %t8 = call ptr @"??0?$Vec@HU?$Alloc@H@@@@QEAA@V?$initializer_list@H@std@@AEBU?$Alloc@H@@@Z"(ptr %m5, ptr %m8, ptr %m9)
  store ptr %m5, ptr %m4, align 8
  %t9 = getelementptr inbounds i8, ptr %m4, i64 8
  %t10 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr %t10, ptr %t9, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m4, i64 16, i1 false)
  %t11 = call ptr @"??0?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@QEAA@XZ"(ptr %m11)
  %t12 = call ptr @"??0?$Vec@U?$Vec@HU?$Alloc@H@@@@U?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@@QEAA@V?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@AEBU?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@Z"(ptr %v73, ptr %m10, ptr %m11)
  %t13 = load i32, ptr @"?h@D@@2U?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@B", align 4
  %t14 = getelementptr inbounds i8, ptr @"?h@D@@2U?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@B", i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = srem i32 %t15, 100
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t13, %t17
  %t19 = load i32, ptr @"?lods@@3U?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@B", align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t18, %t20
  %t22 = load i32, ptr %v72, align 4
  %t23 = mul nsw i32 %t22, 10000
  %t24 = add nsw i32 %t21, %t23
  %t25 = getelementptr inbounds i8, ptr %v72, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t24, %t27
  %t29 = load i32, ptr %v73, align 4
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = add nsw i32 %t28, %t30
  %t32 = getelementptr inbounds i8, ptr @"?lods@@3U?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@B", i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = getelementptr inbounds i8, ptr %v73, i64 4
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t33, %t35
  %t37 = srem i32 %t36, 100
  %t38 = mul nsw i32 %t37, 10000000
  %t39 = add nsw i32 %t31, %t38
  ret i32 %t39
}

define linkonce_odr dso_local ptr @"??0?$Alloc@G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Alloc@G@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@GU?$Alloc@G@@@@QEAA@V?$initializer_list@G@std@@AEBU?$Alloc@G@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call i64 @"?size@?$initializer_list@G@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %v42, align 8
  %t7 = call ptr @"?begin@?$initializer_list@G@std@@QEBAPEBGXZ"(ptr %t6)
  store ptr %t7, ptr %v54, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %v54, align 8
  %t9 = load ptr, ptr %v42, align 8
  %t10 = call ptr @"?end@?$initializer_list@G@std@@QEBAPEBGXZ"(ptr %t9)
  %t11 = icmp ne ptr %t8, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v54, align 8
  %t13 = call i32 @"?weight@?$Vec@GU?$Alloc@G@@@@SAHAEBG@Z"(ptr %t12)
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, %t13
  store i32 %t17, ptr %t15, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %v54, align 8
  %t19 = mul i64 1, 2
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v54, align 8
  br label %L1
L4:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0?$Vec@GU?$Alloc@G@@@@QEAA@V?$initializer_list@G@std@@AEBU?$Alloc@G@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@QEAA@V?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@AEBU?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call i64 @"?size@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %v42, align 8
  %t7 = call ptr @"?begin@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBAPEBU?$Vec@GU?$Alloc@G@@@@XZ"(ptr %t6)
  store ptr %t7, ptr %v54, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %v54, align 8
  %t9 = load ptr, ptr %v42, align 8
  %t10 = call ptr @"?end@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBAPEBU?$Vec@GU?$Alloc@G@@@@XZ"(ptr %t9)
  %t11 = icmp ne ptr %t8, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v54, align 8
  %t13 = call i32 @"?weight@?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@SAHAEBU?$Vec@GU?$Alloc@G@@@@@Z"(ptr %t12)
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, %t13
  store i32 %t17, ptr %t15, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %v54, align 8
  %t19 = mul i64 1, 8
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v54, align 8
  br label %L1
L4:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@QEAA@V?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@AEBU?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Alloc@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Alloc@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@HU?$Alloc@H@@@@QEAA@V?$initializer_list@H@std@@AEBU?$Alloc@H@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %v42, align 8
  %t7 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t6)
  store ptr %t7, ptr %v54, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %v54, align 8
  %t9 = load ptr, ptr %v42, align 8
  %t10 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t9)
  %t11 = icmp ne ptr %t8, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v54, align 8
  %t13 = call i32 @"?weight@?$Vec@HU?$Alloc@H@@@@SAHAEBH@Z"(ptr %t12)
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, %t13
  store i32 %t17, ptr %t15, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %v54, align 8
  %t19 = mul i64 1, 4
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v54, align 8
  br label %L1
L4:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0?$Vec@HU?$Alloc@H@@@@QEAA@V?$initializer_list@H@std@@AEBU?$Alloc@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@U?$Vec@HU?$Alloc@H@@@@U?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@@QEAA@V?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@AEBU?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call i64 @"?size@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t5, align 4
  %t6 = load ptr, ptr %v42, align 8
  %t7 = call ptr @"?begin@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBAPEBU?$Vec@HU?$Alloc@H@@@@XZ"(ptr %t6)
  store ptr %t7, ptr %v54, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %v54, align 8
  %t9 = load ptr, ptr %v42, align 8
  %t10 = call ptr @"?end@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBAPEBU?$Vec@HU?$Alloc@H@@@@XZ"(ptr %t9)
  %t11 = icmp ne ptr %t8, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %v54, align 8
  %t13 = call i32 @"?weight@?$Vec@U?$Vec@HU?$Alloc@H@@@@U?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@@SAHAEBU?$Vec@HU?$Alloc@H@@@@@Z"(ptr %t12)
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, %t13
  store i32 %t17, ptr %t15, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %v54, align 8
  %t19 = mul i64 1, 8
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  store ptr %t20, ptr %v54, align 8
  br label %L1
L4:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0?$Vec@U?$Vec@HU?$Alloc@H@@@@U?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@@QEAA@V?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@AEBU?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@G@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 2
  ret i64 %t8
}

$"?size@?$initializer_list@G@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@G@std@@QEBAPEBGXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@G@std@@QEBAPEBGXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@G@std@@QEBAPEBGXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@G@std@@QEBAPEBGXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBAPEBU?$Vec@GU?$Alloc@G@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBAPEBU?$Vec@GU?$Alloc@G@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBAPEBU?$Vec@GU?$Alloc@G@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@U?$Vec@GU?$Alloc@G@@@@@std@@QEBAPEBU?$Vec@GU?$Alloc@G@@@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?weight@?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@SAHAEBU?$Vec@GU?$Alloc@G@@@@@Z"(ptr %a0) comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v57, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"?weight@?$Vec@U?$Vec@GU?$Alloc@G@@@@U?$Alloc@U?$Vec@GU?$Alloc@G@@@@@@@@SAHAEBU?$Vec@GU?$Alloc@G@@@@@Z" = comdat any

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

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 8
  ret i64 %t8
}

$"?size@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBAPEBU?$Vec@HU?$Alloc@H@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBAPEBU?$Vec@HU?$Alloc@H@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBAPEBU?$Vec@HU?$Alloc@H@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@U?$Vec@HU?$Alloc@H@@@@@std@@QEBAPEBU?$Vec@HU?$Alloc@H@@@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?weight@?$Vec@U?$Vec@HU?$Alloc@H@@@@U?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@@SAHAEBU?$Vec@HU?$Alloc@H@@@@@Z"(ptr %a0) comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v57, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"?weight@?$Vec@U?$Vec@HU?$Alloc@H@@@@U?$Alloc@U?$Vec@HU?$Alloc@H@@@@@@@@SAHAEBU?$Vec@HU?$Alloc@H@@@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

