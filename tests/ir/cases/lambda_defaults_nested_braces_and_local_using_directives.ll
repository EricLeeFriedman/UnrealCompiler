target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, ptr %a0, ptr %a1, i1 zeroext %a2, i32 %a3) {
L0:
  %v21 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i8, align 1
  %v26 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v21, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v25, align 1
  store i32 %a3, ptr %v26, align 4
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call i64 @"?size@?$initializer_list@E@std@@QEBA_KXZ"(ptr %t1)
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v26, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i8, ptr %v25, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v21, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  ret void
}

define dso_local i32 @"?lam@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [2 x i8], align 1
  %v21 = alloca i32, align 4
  %v22 = alloca [8 x i8], align 8
  store i32 0, ptr %v21, align 4
  store ptr %v21, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 %m0, i64 8, i1 false)
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr null, ptr %t0, align 8
  call void @"lambda.0"(ptr %v22, ptr @.str.0, ptr %m1, i1 zeroext false, i32 7)
  %t1 = trunc i32 1 to i8
  store i8 %t1, ptr %m3, align 1
  %t2 = getelementptr inbounds i8, ptr %m3, i64 1
  %t3 = trunc i32 2 to i8
  store i8 %t3, ptr %t2, align 1
  store ptr %m3, ptr %m2, align 8
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  %t5 = getelementptr inbounds i8, ptr %m3, i64 2
  store ptr %t5, ptr %t4, align 8
  call void @"lambda.0"(ptr %v22, ptr @.str.1, ptr %m2, i1 zeroext true, i32 3)
  %t6 = load i32, ptr %v21, align 4
  ret i32 %t6
}

define dso_local i32 @"?store@@YAHAEAUCache@@AEBUStr@@AEAUVal@@@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [24 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  %v78 = alloca i32, align 4
  store ptr %a0, ptr %v74, align 8
  store ptr %a1, ptr %v75, align 8
  store ptr %a2, ptr %v76, align 8
  store i32 2, ptr %v78, align 4
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call ptr @"??0Done@@QEAA@XZ"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 24, i1 false)
  %t2 = load ptr, ptr %v75, align 8
  %t3 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %m3, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  %t6 = load ptr, ptr %v76, align 8
  %t7 = call ptr @"??0Val@@QEAA@$$QEAU0@@Z"(ptr %t5, ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %m3, i64 12
  store i32 1, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %m3, i64 16
  %t10 = sext i32 0 to i64
  store i64 %t10, ptr %t9, align 8
  store ptr %m3, ptr %m2, align 8
  %t11 = getelementptr inbounds i8, ptr %m2, i64 8
  %t12 = getelementptr inbounds i8, ptr %m3, i64 24
  store ptr %t12, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t13 = call ptr @"??0?$View@UReq@@@@QEAA@V?$initializer_list@UReq@@@std@@@Z"(ptr %m1, ptr %m4)
  %t14 = load ptr, ptr %t0, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 0
  %t16 = load ptr, ptr %t15, align 8
  %t17 = call i32 %t16(ptr %t0, ptr %m1, ptr %v78, ptr %m0)
  %t18 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @"??1Val@@QEAA@XZ"(ptr %t18)
  call void @"??1Str@@QEAA@XZ"(ptr %m3)
  ret i32 %t17
}

define dso_local i32 @"?store2@@YAHAEAUCache@@AEBUStr@@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [48 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %a0, ptr %v79, align 8
  store ptr %a1, ptr %v80, align 8
  store i32 3, ptr %v82, align 4
  %t0 = load ptr, ptr %v79, align 8
  %t1 = call ptr @"??0Done@@QEAA@XZ"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 24, i1 false)
  %t2 = load ptr, ptr %v80, align 8
  %t3 = call ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %m3, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  %t6 = call ptr @"??0Val@@QEAA@H@Z"(ptr %t5, i32 4)
  %t7 = getelementptr inbounds i8, ptr %m3, i64 12
  store i32 0, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %m3, i64 16
  %t9 = sext i32 0 to i64
  store i64 %t9, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %m3, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t10, i8 0, i64 24, i1 false)
  %t11 = call ptr @"??0Str@@QEAA@H@Z"(ptr %t10, i32 6)
  %t12 = getelementptr inbounds i8, ptr %t10, i64 4
  store i32 2, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 8
  %t14 = call ptr @"??0Val@@QEAA@H@Z"(ptr %t13, i32 5)
  %t15 = getelementptr inbounds i8, ptr %t10, i64 12
  store i32 1, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %t10, i64 16
  %t17 = sext i32 9 to i64
  store i64 %t17, ptr %t16, align 8
  store ptr %m3, ptr %m2, align 8
  %t18 = getelementptr inbounds i8, ptr %m2, i64 8
  %t19 = getelementptr inbounds i8, ptr %m3, i64 48
  store ptr %t19, ptr %t18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t20 = call ptr @"??0?$View@UReq@@@@QEAA@V?$initializer_list@UReq@@@std@@@Z"(ptr %m1, ptr %m4)
  %t21 = load ptr, ptr %t0, align 8
  %t22 = getelementptr inbounds ptr, ptr %t21, i64 0
  %t23 = load ptr, ptr %t22, align 8
  %t24 = call i32 %t23(ptr %t0, ptr %m1, ptr %v82, ptr %m0)
  %t25 = getelementptr inbounds i8, ptr %m3, i64 24
  %t26 = getelementptr inbounds i8, ptr %t25, i64 8
  call void @"??1Val@@QEAA@XZ"(ptr %t26)
  call void @"??1Str@@QEAA@XZ"(ptr %t25)
  %t27 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @"??1Val@@QEAA@XZ"(ptr %t27)
  call void @"??1Str@@QEAA@XZ"(ptr %m3)
  ret i32 %t24
}

define dso_local i32 @"?GetSize@BulkData@UE@@YAHXZ"() {
L0:
  ret i32 100
}

define dso_local i64 @"?Store@Mip@@QEAA_JXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v101, i8 0, i64 4, i1 false)
  store i32 3, ptr %v101, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i64 @"?GetBulkDataSize@Bulk@@QEBA_JXZ"(ptr %t0)
  %t2 = load i32, ptr %v101, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = add nsw i64 %t1, %t3
  ret i64 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v103 = alloca [8 x i8], align 8
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca [4 x i8], align 4
  %v106 = alloca [8 x i8], align 8
  store ptr @"??_7Cache@@6B@", ptr %v103, align 8
  %t0 = call ptr @"??0Str@@QEAA@H@Z"(ptr %v104, i32 8)
  %t1 = call ptr @"??0Val@@QEAA@H@Z"(ptr %v105, i32 7)
  call void @llvm.memset.p0.i64(ptr align 8 %v106, i8 0, i64 8, i1 false)
  %t2 = sext i32 4 to i64
  store i64 %t2, ptr %v106, align 8
  %t3 = call i32 @"?lam@@YAHXZ"()
  %t4 = call i32 @"?store@@YAHAEAUCache@@AEBUStr@@AEAUVal@@@Z"(ptr %v103, ptr %v104, ptr %v105)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?store2@@YAHAEAUCache@@AEBUStr@@@Z"(ptr %v103, ptr %v104)
  %t7 = mul nsw i32 %t6, 3
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i64 @"?Store@Mip@@QEAA_JXZ"(ptr %v106)
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t8, %t11
  call void @"??1Val@@QEAA@XZ"(ptr %v105)
  call void @"??1Str@@QEAA@XZ"(ptr %v104)
  ret i32 %t12
}

define linkonce_odr dso_local i64 @"?size@?$initializer_list@E@std@@QEBA_KXZ"(ptr %this) comdat {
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
  ret i64 %t7
}

$"?size@?$initializer_list@E@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Done@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Done@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Str@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Val@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v40, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Val@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@UReq@@@@QEAA@V?$initializer_list@UReq@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v62, align 8
  %t3 = call ptr @"?begin@?$initializer_list@UReq@@@std@@QEBAPEBUReq@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v62, align 8
  %t6 = call i64 @"?size@?$initializer_list@UReq@@@std@@QEBA_KXZ"(ptr %t5)
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$View@UReq@@@@QEAA@V?$initializer_list@UReq@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Val@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Val@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Val@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Val@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Str@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Str@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i64 @"?GetBulkDataSize@Bulk@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"?GetBulkDataSize@Bulk@@QEBA_JXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UReq@@@std@@QEBAPEBUReq@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UReq@@@std@@QEBAPEBUReq@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UReq@@@std@@QEBA_KXZ"(ptr %this) comdat {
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
  %t8 = sdiv exact i64 %t7, 24
  ret i64 %t8
}

$"?size@?$initializer_list@UReq@@@std@@QEBA_KXZ" = comdat any

@"??_7Cache@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?put@Cache@@UEAAHU?$View@UReq@@@@AEAH$$QEAUDone@@@Z"], comdat, align 8

$"??_7Cache@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?put@Cache@@UEAAHU?$View@UReq@@@@AEAH$$QEAUDone@@@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  store ptr %a1, ptr %v71, align 8
  store ptr %a2, ptr %v72, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %v70, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 24
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t3, %t10
  %t12 = load ptr, ptr %v72, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v70, align 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 24
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = getelementptr inbounds i8, ptr %t19, i64 16
  %t21 = load i64, ptr %t20, align 8
  %t22 = trunc i64 %t21 to i32
  %t23 = add nsw i32 %t14, %t22
  %t24 = load ptr, ptr %v71, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = load ptr, ptr %v70, align 8
  %t28 = load ptr, ptr %t27, align 8
  %t29 = load ptr, ptr %v70, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = sub nsw i32 %t31, 1
  %t33 = sext i32 %t32 to i64
  %t34 = mul i64 %t33, 24
  %t35 = getelementptr inbounds i8, ptr %t28, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t26, %t36
  ret i32 %t37
}

$"?put@Cache@@UEAAHU?$View@UReq@@@@AEAH$$QEAUDone@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

