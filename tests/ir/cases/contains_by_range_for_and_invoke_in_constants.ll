target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v76 = alloca [20 x i8], align 4
  %v77 = alloca [20 x i8], align 4
  %v78 = alloca i8, align 1
  %v79 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 20, i1 false)
  store i32 1, ptr %v76, align 4
  %t0 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v76, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v76, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v76, i64 16
  store i32 5, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 20, i1 false)
  store i32 4, ptr %v77, align 4
  %t4 = getelementptr inbounds i8, ptr %v77, i64 4
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v77, i64 8
  store i32 6, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v77, i64 12
  store i32 7, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v77, i64 16
  store i32 1, ptr %t7, align 4
  store i32 3, ptr %m0, align 4
  %t8 = call zeroext i1 @"??$Contains@AEBU?$Arr@H$04@@H@@YA_NAEBU?$Arr@H$04@@AEBH@Z"(ptr %v76, ptr %m0)
  %t9 = zext i1 %t8 to i8
  store i8 %t9, ptr %v78, align 1
  store i32 3, ptr %m1, align 4
  %t10 = call zeroext i1 @"??$Contains@AEBU?$Arr@H$04@@H@@YA_NAEBU?$Arr@H$04@@AEBH@Z"(ptr %v77, ptr %m1)
  %t11 = zext i1 %t10 to i8
  store i8 %t11, ptr %v79, align 1
  %t12 = call i32 @"??$value@$02@@YAHXZ"()
  %t13 = load i8, ptr %v78, align 1
  %t14 = trunc i8 %t13 to i1
  br i1 %t14, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t15 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t16 = add nsw i32 %t12, %t15
  %t17 = load i8, ptr %v79, align 1
  %t18 = trunc i8 %t17 to i1
  br i1 %t18, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t19 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

define linkonce_odr dso_local zeroext i1 @"??$Contains@AEBU?$Arr@H$04@@H@@YA_NAEBU?$Arr@H$04@@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call ptr @"??$Forward@AEBU?$Arr@H$04@@@@YAAEBU?$Arr@H$04@@AEBU0@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v52, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t3 = load i8, ptr %m0, align 1
  %t4 = call ptr @"??$FindBy@AEBU?$Arr@H$04@@HUIdentity@@@@YA?A_PAEBU?$Arr@H$04@@AEBHUIdentity@@@Z"(ptr %t1, ptr %t2, i8 %t3)
  %t5 = icmp ne ptr %t4, null
  %t6 = xor i1 %t5, true
  %t7 = xor i1 %t6, true
  ret i1 %t7
}

$"??$Contains@AEBU?$Arr@H$04@@H@@YA_NAEBU?$Arr@H$04@@AEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$value@$02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$value@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@AEBU?$Arr@H$04@@@@YAAEBU?$Arr@H$04@@AEBU0@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  ret ptr %t0
}

$"??$Forward@AEBU?$Arr@H$04@@@@YAAEBU?$Arr@H$04@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$FindBy@AEBU?$Arr@H$04@@HUIdentity@@@@YA?A_PAEBU?$Arr@H$04@@AEBHUIdentity@@@Z"(ptr %a0, ptr %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca [1 x i8], align 1
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  store i8 %a2, ptr %v45, align 1
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call ptr @"??$Forward@AEBU?$Arr@H$04@@@@YAAEBU?$Arr@H$04@@AEBU0@@Z"(ptr %t0)
  %t2 = call ptr @"?begin@?$Arr@H$04@@QEBAPEBHXZ"(ptr %t1)
  store ptr %t2, ptr %m0, align 8
  %t3 = call ptr @"?end@?$Arr@H$04@@QEBAPEBHXZ"(ptr %t1)
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr %v48, align 8
  %t8 = load ptr, ptr %v48, align 8
  %t9 = call ptr @"??$Invoke@AEAUIdentity@@AEBH@@YAAEBHAEAUIdentity@@AEBH@Z"(ptr %v45, ptr %t8)
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %v44, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp eq i32 %t10, %t12
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = load ptr, ptr %v48, align 8
  ret ptr %t14
L6:
  br label %L3
L3:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store ptr %t16, ptr %m0, align 8
  br label %L1
L4:
  ret ptr null
}

$"??$FindBy@AEBU?$Arr@H$04@@HUIdentity@@@@YA?A_PAEBU?$Arr@H$04@@AEBHUIdentity@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$Arr@H$04@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@?$Arr@H$04@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$Arr@H$04@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = zext i32 5 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@?$Arr@H$04@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Invoke@AEAUIdentity@@AEBH@@YAAEBHAEAUIdentity@@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v81, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v81, align 8
  %t2 = call ptr @"??$?RAEBH@Identity@@QEBAAEBHAEBH@Z"(ptr %t0, ptr %t1)
  ret ptr %t2
}

$"??$Invoke@AEAUIdentity@@AEBH@@YAAEBHAEAUIdentity@@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?RAEBH@Identity@@QEBAAEBHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  ret ptr %t0
}

$"??$?RAEBH@Identity@@QEBAAEBHAEBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

