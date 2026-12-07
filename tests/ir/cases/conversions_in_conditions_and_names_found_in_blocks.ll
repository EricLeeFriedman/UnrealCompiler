target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r1@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v27 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call i32 @"?find@B@A@@YA?AURef@12@PEBX@Z"(ptr %t0)
  store i32 %t1, ptr %v27, align 4
  %t2 = load i32, ptr %v27, align 4
  %t3 = call i32 @"?twice@B@A@@YAHH@Z"(i32 4)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?r3@@YAHH@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call i32 @"?only@C@@YAH_J@Z"(i64 %t1)
  store i32 %t2, ptr %v28, align 4
  %t3 = load i32, ptr %v28, align 4
  ret i32 %t3
}

define dso_local i32 @"?cond@@YAHAEBU?$Ptr@UObj@@@@_N@Z"(ptr %a0, i1 zeroext %a1) {
L0:
  %v88 = alloca ptr, align 8
  %v89 = alloca i8, align 1
  store ptr %a0, ptr %v88, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v89, align 1
  %t1 = load ptr, ptr %v88, align 8
  %t2 = call zeroext i1 @"??B?$Ptr@UObj@@@@QEBA_NXZ"(ptr %t1)
  br i1 %t2, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t3 = load i8, ptr %v89, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load ptr, ptr %v88, align 8
  %t6 = call zeroext i1 @"??B?$Ptr@UObj@@@@QEBA_NXZ"(ptr %t5)
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t8 = phi i32 [ 2, %L5 ], [ 3, %L6 ]
  ret i32 %t8
}

define dso_local ptr @"?raw@@YAPEAUObj@@AEBU?$Ptr@UObj@@@@@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  %t1 = call ptr @"??B?$Ptr@UObj@@@@QEBAPEAUObj@@XZ"(ptr %t0)
  ret ptr %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v94 = alloca i32, align 4
  %v95 = alloca [4 x i8], align 4
  %v96 = alloca [8 x i8], align 8
  %v97 = alloca [8 x i8], align 8
  %v98 = alloca [8 x i8], align 8
  %v99 = alloca [8 x i8], align 8
  %v100 = alloca [8 x i8], align 8
  %v101 = alloca [8 x i8], align 4
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v104 = alloca i8, align 1
  %v105 = alloca ptr, align 8
  store i32 0, ptr %v94, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v95, i8 0, i64 4, i1 false)
  store i32 5, ptr %v95, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v96, i8 0, i64 8, i1 false)
  store ptr %v95, ptr %v96, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v97, i8 0, i64 8, i1 false)
  store ptr null, ptr %v97, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v98, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v98, i8 0, i64 8, i1 false)
  store ptr %v94, ptr %v98, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v99, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v99, i8 0, i64 8, i1 false)
  store ptr %v94, ptr %v99, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v100, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v100, i8 0, i64 8, i1 false)
  store ptr null, ptr %v100, align 8
  store i32 1, ptr %v101, align 4
  store ptr %v95, ptr %v102, align 8
  store ptr %v101, ptr %v103, align 8
  %t0 = load i32, ptr %v94, align 4
  %t1 = icmp eq i32 %t0, 0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v104, align 1
  %t3 = load i8, ptr %v104, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v102, align 8
  br label %L3
L2:
  %t6 = load ptr, ptr %v103, align 8
  br label %L3
L3:
  %t7 = phi ptr [ %t5, %L1 ], [ %t6, %L2 ]
  store ptr %t7, ptr %v105, align 8
  %t8 = call i32 @"?r1@@YAHPEBX@Z"(ptr %v94)
  %t9 = call i32 @"?r3@@YAHH@Z"(i32 1)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?cond@@YAHAEBU?$Ptr@UObj@@@@_N@Z"(ptr %v96, i1 zeroext true)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"?cond@@YAHAEBU?$Ptr@UObj@@@@_N@Z"(ptr %v97, i1 zeroext true)
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t14, %t16
  %t18 = call ptr @"?raw@@YAPEAUObj@@AEBU?$Ptr@UObj@@@@@Z"(ptr %v96)
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100000
  %t21 = add nsw i32 %t17, %t20
  %t22 = call zeroext i1 @"?same@In@N@@QEBA_NAEBU12@@Z"(ptr %v98, ptr %v99)
  br i1 %t22, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t23 = phi i32 [ 1000000, %L4 ], [ 0, %L5 ]
  %t24 = add nsw i32 %t21, %t23
  %t25 = call zeroext i1 @"?same@In@N@@QEBA_NAEBU12@@Z"(ptr %v98, ptr %v100)
  br i1 %t25, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t26 = phi i32 [ 2000000, %L7 ], [ 0, %L8 ]
  %t27 = add nsw i32 %t24, %t26
  %t28 = load ptr, ptr %v105, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 10000000
  %t31 = add nsw i32 %t27, %t30
  ret i32 %t31
}

define linkonce_odr dso_local i32 @"?find@B@A@@YA?AURef@12@PEBX@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v16 = alloca ptr, align 8
  %v18 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v16, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v16, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 7, %L1 ], [ 0, %L2 ]
  store i32 %t2, ptr %v18, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v18, i64 4, i1 false)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"?find@B@A@@YA?AURef@12@PEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"?twice@B@A@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?twice@B@A@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?only@C@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v22 = alloca i64, align 8
  store i64 %a0, ptr %v22, align 8
  %t0 = load i64, ptr %v22, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?only@C@@YAH_J@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$Ptr@UObj@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??B?$Ptr@UObj@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Ptr@UObj@@@@QEBAPEAUObj@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Ptr@UObj@@@@QEBAPEAUObj@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?same@In@N@@QEBA_NAEBU12@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v75, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v75, align 8
  %t2 = call zeroext i1 @"??$?8UHandle@@U0@@@YA_NAEBUHandle@@0@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

$"?same@In@N@@QEBA_NAEBU12@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8UHandle@@U0@@@YA_NAEBUHandle@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load ptr, ptr %v49, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t1, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call zeroext i1 @"?eq@Handle@@QEBA_NU1@@Z"(ptr %t0, i64 %t2)
  ret i1 %t3
}

$"??$?8UHandle@@U0@@@YA_NAEBUHandle@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?eq@Handle@@QEBA_NU1@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = icmp eq ptr %t1, %t2
  ret i1 %t3
}

$"?eq@Handle@@QEBA_NU1@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

