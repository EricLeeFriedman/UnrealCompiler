target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

@"?found@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$value@UMaker@@@@YA_NUMaker@@@Z"(i8 %t0)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call zeroext i1 @"??$reference@UFinder@@@@YA_NUFinder@@@Z"(i8 %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 10, %t4
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = load i32, ptr @"?ended@@3HA", align 4
  %t9 = mul nsw i32 100, %t8
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?found@@3HA", align 4
  %t12 = mul nsw i32 1000, %t11
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca [4 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v37, align 8
  call void @"??RMaker@@QEBA?AUMade@@AEBH@Z"(ptr %t0, ptr sret([4 x i8]) align 4 %v38, ptr %t1)
  %t2 = load i32, ptr %v38, align 4
  %t3 = icmp ne i32 %t2, 0
  call void @"??1Made@@QEAA@XZ"(ptr %v38)
  ret i1 %t3
}

define linkonce_odr dso_local zeroext i1 @"??$value@UMaker@@@@YA_NUMaker@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v39 = alloca i32, align 4
  store i8 %a0, ptr %v32, align 1
  %t0 = call ptr @"??$moved@UMaker@@@@YA$$QEAUMaker@@AEAU0@@Z"(ptr %v32)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %m0, i64 1, i1 false)
  store i32 4, ptr %v39, align 4
  %t1 = call zeroext i1 @"lambda.0"(ptr %v35, ptr %v39)
  ret i1 %t1
}

$"??$value@UMaker@@@@YA_NUMaker@@@Z" = comdat any

define internal zeroext i1 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v45, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v46, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %v47, align 4
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = call ptr @"??RFinder@@QEBAAEAHH@Z"(ptr %t0, i32 %t4)
  store ptr %t5, ptr %v48, align 8
  %t6 = load i32, ptr @"?found@@3HA", align 4
  %t7 = icmp eq i32 %t6, 7
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %v49, align 1
  %t9 = load ptr, ptr %v48, align 8
  store i32 3, ptr %t9, align 4
  %t10 = load i8, ptr %v49, align 1
  %t11 = trunc i8 %t10 to i1
  ret i1 %t11
}

define linkonce_odr dso_local zeroext i1 @"??$reference@UFinder@@@@YA_NUFinder@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v41 = alloca [1 x i8], align 1
  %v44 = alloca [8 x i8], align 4
  store i8 %a0, ptr %v41, align 1
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %m0, i64 8, i1 false)
  %t1 = call zeroext i1 @"lambda.1"(ptr %v44, i32 5)
  ret i1 %t1
}

$"??$reference@UFinder@@@@YA_NUFinder@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$moved@UMaker@@@@YA$$QEAUMaker@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

$"??$moved@UMaker@@@@YA$$QEAUMaker@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??RMaker@@QEBA?AUMade@@AEBH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0Made@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??RMaker@@QEBA?AUMade@@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??1Made@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Made@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??RFinder@@QEBAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  store i32 %t0, ptr @"?found@@3HA", align 4
  ret ptr @"?found@@3HA"
}

$"??RFinder@@QEBAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Made@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

