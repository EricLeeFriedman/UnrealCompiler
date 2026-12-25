target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v85 = alloca [16 x i8], align 8
  %v86 = alloca [16 x i8], align 8
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0FType@@QEAA@W4V@@@Z"(ptr %v85, i8 1)
  %t1 = call ptr @"??0FType@@QEAA@W4V@@@Z"(ptr %v86, i8 2)
  call void @llvm.memset.p0.i64(ptr align 4 %v87, i8 0, i64 4, i1 false)
  store i32 1, ptr %v87, align 4
  %t2 = call ptr @"??0FType@@QEAA@PEBUStructT@@@Z"(ptr %v88, ptr %v87)
  %t3 = call zeroext i1 @"??8@YA_NAEBUFType@@0@Z"(ptr %v85, ptr %v86)
  store i8 1, ptr %m0, align 1
  %t4 = call zeroext i1 @"??8@YA_NAEBUFType@@AEBW4V@@@Z"(ptr %v85, ptr %m0)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 2, %t5
  %t7 = zext i1 %t3 to i32
  %t8 = add nsw i32 %t7, %t6
  store i8 2, ptr %m1, align 1
  %t9 = call zeroext i1 @"??8@YA_NAEBW4V@@AEBUFType@@@Z"(ptr %m1, ptr %v86)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 4, %t10
  %t12 = add nsw i32 %t8, %t11
  store i8 1, ptr %m2, align 1
  %t13 = call zeroext i1 @"??9@YA_NAEBUFType@@AEBW4V@@@Z"(ptr %v85, ptr %m2)
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 8, %t14
  %t16 = add nsw i32 %t12, %t15
  store i8 3, ptr %m3, align 1
  %t17 = call zeroext i1 @"??8@YA_NAEBUFType@@AEBW4V@@@Z"(ptr %v88, ptr %m3)
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 16, %t18
  %t20 = add nsw i32 %t16, %t19
  %t21 = call zeroext i1 @"??9@YA_NAEBUFType@@0@Z"(ptr %v88, ptr %v86)
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 32, %t22
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0FType@@QEAA@W4V@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v53, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = call ptr @"??0Name@@QEAA@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 12
  %t5 = load i8, ptr %v53, align 1
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0FType@@QEAA@W4V@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0FType@@QEAA@PEBUStructT@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = call ptr @"??0Name@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 12
  %t6 = load ptr, ptr %v55, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t8 = phi i8 [ 3, %L1 ], [ 0, %L2 ]
  store i8 %t8, ptr %t5, align 1
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0FType@@QEAA@PEBUStructT@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUFType@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  store ptr %a1, ptr %v67, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i8, ptr %t1, align 1
  %t3 = load ptr, ptr %v67, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  %t5 = load i8, ptr %t4, align 1
  %t6 = zext i8 %t2 to i32
  %t7 = zext i8 %t5 to i32
  %t8 = icmp ne i32 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  ret i1 false
L2:
  %t9 = load ptr, ptr %v66, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 12
  %t11 = load i8, ptr %t10, align 1
  %t12 = zext i8 %t11 to i32
  %t13 = zext i8 4 to i32
  %t14 = icmp eq i32 %t12, %t13
  br i1 %t14, label %L3, label %L4
L3:
  %t15 = load ptr, ptr %v66, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load ptr, ptr %v67, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t18, i64 4, i1 false)
  %t19 = load i32, ptr %m0, align 4
  %t20 = call zeroext i1 @"??9Name@@QEBA_NU0@@Z"(ptr %t16, i32 %t19)
  br label %L4
L4:
  %t21 = phi i1 [ false, %L2 ], [ %t20, %L3 ]
  br i1 %t21, label %L5, label %L6
L5:
  ret i1 false
L6:
  %t22 = load ptr, ptr %v66, align 8
  %t23 = load ptr, ptr %t22, align 8
  %t24 = load ptr, ptr %v67, align 8
  %t25 = load ptr, ptr %t24, align 8
  %t26 = icmp eq ptr %t23, %t25
  ret i1 %t26
}

$"??8@YA_NAEBUFType@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUFType@@AEBW4V@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v72 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  store ptr %a1, ptr %v73, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = call zeroext i1 @"?IsStruct@FType@@QEBA_NXZ"(ptr %t0)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v72, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 12
  %t5 = load i8, ptr %t4, align 1
  %t6 = load ptr, ptr %v73, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t5 to i32
  %t9 = zext i8 %t7 to i32
  %t10 = icmp eq i32 %t8, %t9
  br label %L2
L2:
  %t11 = phi i1 [ false, %L0 ], [ %t10, %L1 ]
  ret i1 %t11
}

$"??8@YA_NAEBUFType@@AEBW4V@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBW4V@@AEBUFType@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  store ptr %a1, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = call zeroext i1 @"?IsStruct@FType@@QEBA_NXZ"(ptr %t0)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v78, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr %v79, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 12
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t4 to i32
  %t9 = zext i8 %t7 to i32
  %t10 = icmp eq i32 %t8, %t9
  br label %L2
L2:
  %t11 = phi i1 [ false, %L0 ], [ %t10, %L1 ]
  ret i1 %t11
}

$"??8@YA_NAEBW4V@@AEBUFType@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9@YA_NAEBUFType@@AEBW4V@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  store ptr %a1, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load ptr, ptr %v75, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUFType@@AEBW4V@@@Z"(ptr %t1, ptr %t0)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??9@YA_NAEBUFType@@AEBW4V@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9@YA_NAEBUFType@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  store ptr %a1, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load ptr, ptr %v69, align 8
  %t2 = call zeroext i1 @"??8@YA_NAEBUFType@@0@Z"(ptr %t1, ptr %t0)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??9@YA_NAEBUFType@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Name@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9Name@@QEBA_NU0@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v47, align 4
  %t3 = icmp ne i32 %t1, %t2
  ret i1 %t3
}

$"??9Name@@QEBA_NU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsStruct@FType@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i32
  %t4 = zext i8 3 to i32
  %t5 = icmp eq i32 %t3, %t4
  ret i1 %t5
}

$"?IsStruct@FType@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

