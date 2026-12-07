target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?plain@@YAHH@Z"(i32 %a0) {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = call i32 @"?f@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v85 = alloca [16 x i8], align 8
  %v86 = alloca [16 x i8], align 8
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [16 x i8], align 8
  %v89 = alloca [16 x i8], align 8
  %v90 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v85, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %v85, align 8
  %t0 = getelementptr inbounds i8, ptr %v85, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = call ptr @"??0?$View@D@@QEAA@PEBDH@Z"(ptr %v86, ptr @.str.1, i32 2)
  call void @llvm.memset.p0.i64(ptr align 4 %v87, i8 0, i64 4, i1 false)
  store i32 0, ptr %v87, align 4
  %t2 = call ptr @"??$Append@AEAUText@@@?$Builder@D@@QEAAAEAU0@AEAUText@@@Z"(ptr %v87, ptr %v85)
  %t3 = call ptr @"??$Append@AEAU?$View@D@@@?$Builder@D@@QEAAAEAU0@AEAU?$View@D@@@Z"(ptr %t2, ptr %v86)
  %t4 = call ptr @"??$?0UText@@@?$View@D@@QEAA@AEBUText@@@Z"(ptr %v88, ptr %v85)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v89, ptr align 8 %v86, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 4, i1 false)
  store i32 4, ptr %v90, align 4
  %t5 = load i32, ptr %v87, align 4
  %t6 = getelementptr inbounds i8, ptr %v88, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr %v89, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  call void @"??$MakeV@UText@@@@YA?AU?$View@D@@AEBUText@@@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %v85)
  %t14 = call i32 @"?Len@?$View@D@@QEBAHXZ"(ptr %m0)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?plain@@YAHH@Z"(i32 2)
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?get@S@@QEBAHXZ"(ptr %v90)
  %t21 = mul nsw i32 %t20, 100000
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?twice@S@@QEAAHXZ"(ptr %v90)
  %t24 = mul nsw i32 %t23, 1000000
  %t25 = add nsw i32 %t22, %t24
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0?$View@D@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v37, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$View@D@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Append@AEAUText@@@?$Builder@D@@QEAAAEAU0@AEAUText@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v74 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  call void @"??$MakeV@UText@@@@YA?AU?$View@D@@AEBUText@@@Z"(ptr sret([16 x i8]) align 8 %v74, ptr %t0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"?GetData@?$View@D@@QEBAPEBDXZ"(ptr %v74)
  %t3 = call i32 @"?Len@?$View@D@@QEBAHXZ"(ptr %v74)
  %t4 = call ptr @"??$Append@D@?$Builder@D@@QEAAAEAU0@PEBDH@Z"(ptr %t1, ptr %t2, i32 %t3)
  ret ptr %t4
}

$"??$Append@AEAUText@@@?$Builder@D@@QEAAAEAU0@AEAUText@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Append@AEAU?$View@D@@@?$Builder@D@@QEAAAEAU0@AEAU?$View@D@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v74 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  call void @"??$MakeV@U?$View@D@@@@YA?AU?$View@D@@AEBU0@@Z"(ptr sret([16 x i8]) align 8 %v74, ptr %t0)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"?GetData@?$View@D@@QEBAPEBDXZ"(ptr %v74)
  %t3 = call i32 @"?Len@?$View@D@@QEBAHXZ"(ptr %v74)
  %t4 = call ptr @"??$Append@D@?$Builder@D@@QEAAAEAU0@PEBDH@Z"(ptr %t1, ptr %t2, i32 %t3)
  ret ptr %t4
}

$"??$Append@AEAU?$View@D@@@?$Builder@D@@QEAAAEAU0@AEAU?$View@D@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UText@@@?$View@D@@QEAA@AEBUText@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = call ptr @"?GetData@Text@@QEBAPEBDXZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v40, align 8
  %t6 = call i32 @"?Len@Text@@QEBAHXZ"(ptr %t5)
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0UText@@@?$View@D@@QEAA@AEBUText@@@Z" = comdat any

define linkonce_odr dso_local void @"??$MakeV@UText@@@@YA?AU?$View@D@@AEBUText@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call ptr @"??$?0UText@@@?$View@D@@QEAA@AEBUText@@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$MakeV@UText@@@@YA?AU?$View@D@@AEBUText@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Len@?$View@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Len@?$View@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@S@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?twice@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?GetData@?$View@D@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?GetData@?$View@D@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Append@D@?$Builder@D@@QEAAAEAU0@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v66, align 8
  store i32 %a1, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = load ptr, ptr %v66, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = sext i8 97 to i32
  %t7 = icmp eq i32 %t5, %t6
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t0, %t8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, %t9
  store i32 %t12, ptr %t10, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??$Append@D@?$Builder@D@@QEAAAEAU0@PEBDH@Z" = comdat any

define linkonce_odr dso_local void @"??$MakeV@U?$View@D@@@@YA?AU?$View@D@@AEBU0@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t0, i64 16, i1 false)
  ret void
}

$"??$MakeV@U?$View@D@@@@YA?AU?$View@D@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?GetData@Text@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?GetData@Text@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local i32 @"?Len@Text@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Len@Text@@QEBAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

