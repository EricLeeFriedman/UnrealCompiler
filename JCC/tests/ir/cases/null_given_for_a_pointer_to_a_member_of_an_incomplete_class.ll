target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [8 x i8], align 8
  %v36 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 1, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 8, i1 false)
  store ptr %v34, ptr %v35, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 8, i1 false)
  store ptr null, ptr %v36, align 8
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %m0, align 4
  %t0 = call zeroext i1 @"??8?$TObjectPtr@UE@@@@QEBA_NPEQFIncomplete@Private@Core@UE@@H@Z"(ptr %v35, ptr %m0)
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %m1, align 4
  %t1 = call zeroext i1 @"??8?$TObjectPtr@UE@@@@QEBA_NPEQFIncomplete@Private@Core@UE@@H@Z"(ptr %v36, ptr %m1)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %m2, align 4
  %t6 = call zeroext i1 @"??9?$TObjectPtr@UE@@@@QEBA_NPEQFIncomplete@Private@Core@UE@@H@Z"(ptr %v35, ptr %m2)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %m3, align 4
  %t10 = call zeroext i1 @"??8@YA_NPEQFIncomplete@Private@Core@UE@@HAEBU?$TObjectPtr@UE@@@@@Z"(ptr %m3, ptr %v36)
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = add nsw i32 %t9, %t12
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %m4, align 4
  %t14 = call zeroext i1 @"??8?$TObjectPtr@UE@@@@QEBA_NPEQFIncomplete@Private@Core@UE@@H@Z"(ptr %v36, ptr %m4)
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 16
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define linkonce_odr dso_local zeroext i1 @"??8?$TObjectPtr@UE@@@@QEBA_NPEQFIncomplete@Private@Core@UE@@H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  ret i1 %t2
}

$"??8?$TObjectPtr@UE@@@@QEBA_NPEQFIncomplete@Private@Core@UE@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9?$TObjectPtr@UE@@@@QEBA_NPEQFIncomplete@Private@Core@UE@@H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??9?$TObjectPtr@UE@@@@QEBA_NPEQFIncomplete@Private@Core@UE@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NPEQFIncomplete@Private@Core@UE@@HAEBU?$TObjectPtr@UE@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  ret i1 %t2
}

$"??8@YA_NPEQFIncomplete@Private@Core@UE@@HAEBU?$TObjectPtr@UE@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

