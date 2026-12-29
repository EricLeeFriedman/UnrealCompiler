target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v101 = alloca [1 x i8], align 1
  %v102 = alloca [1 x i8], align 1
  %t0 = call i32 @"?at@M@@QEAAHH@Z"(ptr %v101, i32 1)
  %t1 = call i32 @"?at@M@@QEAAHH@Z"(ptr %v101, i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?at@M@@QEBAHH@Z"(ptr %v102, i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?at@M@@QEBAHH@Z"(ptr %v102, i32 2)
  %t6 = mul nsw i32 3, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = sub nsw i32 %t7, 100
  %t9 = sub nsw i32 %t8, 200
  %t10 = call i32 @"?u@M@@QEAAHJ@Z"(ptr %v101, i32 1)
  %t11 = add nsw i32 %t9, %t10
  store i8 99, ptr %m0, align 1
  call void @"??$find@D@?$base@HUless@@@@QEAA?AUIt@prov@@AEBD@Z"(ptr %v101, ptr sret([4 x i8]) align 4 %m1, ptr %m0)
  %t12 = load i32, ptr %m1, align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?at@M@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v94 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v94, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?find@?$base@HUless@@@@QEAA?AUIt@prov@@AEBH@Z"(ptr %t0, ptr sret([4 x i8]) align 4 %m0, ptr %v94)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"?at@M@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?at@M@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v96 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v96, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?find@?$base@HUless@@@@QEBA?AUIt@cprov@@AEBH@Z"(ptr %t0, ptr sret([4 x i8]) align 4 %m0, ptr %v96)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"?at@M@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?u@M@@QEAAHJ@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v98 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v98, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"??$find@J@?$base@HUless@@@@QEAA?AUIt@prov@@AEBJ@Z"(ptr %t0, ptr sret([4 x i8]) align 4 %m0, ptr %v98)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"?u@M@@QEAAHJ@Z" = comdat any

define linkonce_odr dso_local void @"??$find@D@?$base@HUless@@@@QEAA?AUIt@prov@@AEBD@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v73, align 8
  call void @"??$F@U?$base@HUless@@@@D@?$base@HUless@@@@CA?A_P_VAEAU0@AEBD@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t0, ptr %t1)
  ret void
}

$"??$find@D@?$base@HUless@@@@QEAA?AUIt@prov@@AEBD@Z" = comdat any

define linkonce_odr dso_local void @"?find@?$base@HUless@@@@QEAA?AUIt@prov@@AEBH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v68, align 8
  call void @"??$F@U?$base@HUless@@@@H@?$base@HUless@@@@CA?A_P_VAEAU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t0, ptr %t1)
  ret void
}

$"?find@?$base@HUless@@@@QEAA?AUIt@prov@@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"?find@?$base@HUless@@@@QEBA?AUIt@cprov@@AEBH@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v70, align 8
  call void @"??$F@$$CBU?$base@HUless@@@@H@?$base@HUless@@@@CA?A_P_VAEBU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t0, ptr %t1)
  ret void
}

$"?find@?$base@HUless@@@@QEBA?AUIt@cprov@@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$find@J@?$base@HUless@@@@QEAA?AUIt@prov@@AEBJ@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v73, align 8
  call void @"??$F@U?$base@HUless@@@@J@?$base@HUless@@@@CA?A_P_VAEAU0@AEBJ@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t0, ptr %t1)
  ret void
}

$"??$find@J@?$base@HUless@@@@QEAA?AUIt@prov@@AEBJ@Z" = comdat any

define linkonce_odr dso_local void @"??$F@U?$base@HUless@@@@D@?$base@HUless@@@@CA?A_P_VAEAU0@AEBD@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  store ptr %a1, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v82, align 8
  store i32 3, ptr %m0, align 4
  call void @"??$from@U?$base@HUless@@@@@?$base@HUless@@@@CA?AUIt@prov@@_VAEAU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t4, ptr %m0)
  ret void
L2:
  %t5 = load ptr, ptr %v82, align 8
  call void @"?end@?$base@HUless@@@@QEAA?AUIt@prov@@XZ"(ptr %t5, ptr sret([4 x i8]) align 4 %ret)
  ret void
L3:
  unreachable
}

$"??$F@U?$base@HUless@@@@D@?$base@HUless@@@@CA?A_P_VAEAU0@AEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$F@U?$base@HUless@@@@H@?$base@HUless@@@@CA?A_P_VAEAU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  store ptr %a1, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v82, align 8
  store i32 3, ptr %m0, align 4
  call void @"??$from@U?$base@HUless@@@@@?$base@HUless@@@@CA?AUIt@prov@@_VAEAU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t3, ptr %m0)
  ret void
L2:
  %t4 = load ptr, ptr %v82, align 8
  call void @"?end@?$base@HUless@@@@QEAA?AUIt@prov@@XZ"(ptr %t4, ptr sret([4 x i8]) align 4 %ret)
  ret void
L3:
  unreachable
}

$"??$F@U?$base@HUless@@@@H@?$base@HUless@@@@CA?A_P_VAEAU0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$F@$$CBU?$base@HUless@@@@H@?$base@HUless@@@@CA?A_P_VAEBU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  store ptr %a1, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v82, align 8
  store i32 3, ptr %m0, align 4
  call void @"??$from@$$CBU?$base@HUless@@@@@?$base@HUless@@@@CA?AUIt@cprov@@_VAEBU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t3, ptr %m0)
  ret void
L2:
  %t4 = load ptr, ptr %v82, align 8
  call void @"?end@?$base@HUless@@@@QEBA?AUIt@cprov@@XZ"(ptr %t4, ptr sret([4 x i8]) align 4 %ret)
  ret void
L3:
  unreachable
}

$"??$F@$$CBU?$base@HUless@@@@H@?$base@HUless@@@@CA?A_P_VAEBU0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$F@U?$base@HUless@@@@J@?$base@HUless@@@@CA?A_P_VAEAU0@AEBJ@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  store ptr %a1, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v82, align 8
  store i32 3, ptr %m0, align 4
  call void @"??$from@U?$base@HUless@@@@@?$base@HUless@@@@CA?AUIt@prov@@_VAEAU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %t3, ptr %m0)
  ret void
L2:
  %t4 = load ptr, ptr %v82, align 8
  call void @"?end@?$base@HUless@@@@QEAA?AUIt@prov@@XZ"(ptr %t4, ptr sret([4 x i8]) align 4 %ret)
  ret void
L3:
  unreachable
}

$"??$F@U?$base@HUless@@@@J@?$base@HUless@@@@CA?A_P_VAEAU0@AEBJ@Z" = comdat any

define linkonce_odr dso_local void @"??$from@U?$base@HUless@@@@@?$base@HUless@@@@CA?AUIt@prov@@_VAEAU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v91 = alloca i64, align 8
  store ptr %a0, ptr %v87, align 8
  store ptr %a1, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  store i64 %t2, ptr %v91, align 8
  %t3 = load ptr, ptr %v87, align 8
  call void @"?begin@?$base@HUless@@@@QEAA?AUIt@prov@@XZ"(ptr %t3, ptr sret([4 x i8]) align 4 %m0)
  %t4 = load i64, ptr %v91, align 8
  call void @"??HIt@prov@@QEBA?AU01@_J@Z"(ptr %m0, ptr sret([4 x i8]) align 4 %ret, i64 %t4)
  ret void
}

$"??$from@U?$base@HUless@@@@@?$base@HUless@@@@CA?AUIt@prov@@_VAEAU0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"?end@?$base@HUless@@@@QEAA?AUIt@prov@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0It@prov@@QEAA@HH@Z"(ptr %ret, i32 0, i32 0)
  ret void
}

$"?end@?$base@HUless@@@@QEAA?AUIt@prov@@XZ" = comdat any

define linkonce_odr dso_local void @"??$from@$$CBU?$base@HUless@@@@@?$base@HUless@@@@CA?AUIt@cprov@@_VAEBU0@AEBH@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v91 = alloca i64, align 8
  store ptr %a0, ptr %v87, align 8
  store ptr %a1, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  store i64 %t2, ptr %v91, align 8
  %t3 = load ptr, ptr %v87, align 8
  call void @"?begin@?$base@HUless@@@@QEBA?AUIt@cprov@@XZ"(ptr %t3, ptr sret([4 x i8]) align 4 %m0)
  %t4 = load i64, ptr %v91, align 8
  call void @"??HIt@cprov@@QEBA?AU01@_J@Z"(ptr %m0, ptr sret([4 x i8]) align 4 %ret, i64 %t4)
  ret void
}

$"??$from@$$CBU?$base@HUless@@@@@?$base@HUless@@@@CA?AUIt@cprov@@_VAEBU0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"?end@?$base@HUless@@@@QEBA?AUIt@cprov@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0It@cprov@@QEAA@HH@Z"(ptr %ret, i32 0, i32 0)
  ret void
}

$"?end@?$base@HUless@@@@QEBA?AUIt@cprov@@XZ" = comdat any

define linkonce_odr dso_local void @"?begin@?$base@HUless@@@@QEAA?AUIt@prov@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0It@prov@@QEAA@HH@Z"(ptr %ret, i32 1, i32 2)
  ret void
}

$"?begin@?$base@HUless@@@@QEAA?AUIt@prov@@XZ" = comdat any

define linkonce_odr dso_local void @"??HIt@prov@@QEBA?AU01@_J@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i64, align 8
  %v38 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v38, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i64, ptr %v36, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load i32, ptr %v38, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v38, align 4
  ret void
}

$"??HIt@prov@@QEBA?AU01@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0It@prov@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = load i32, ptr %v34, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0It@prov@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"?begin@?$base@HUless@@@@QEBA?AUIt@cprov@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0It@cprov@@QEAA@HH@Z"(ptr %ret, i32 1, i32 2)
  ret void
}

$"?begin@?$base@HUless@@@@QEBA?AUIt@cprov@@XZ" = comdat any

define linkonce_odr dso_local void @"??HIt@cprov@@QEBA?AU01@_J@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i64, align 8
  %v49 = getelementptr inbounds i8, ptr %ret, i64 0
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v49, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i64, ptr %v47, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load i32, ptr %v49, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v49, align 4
  ret void
}

$"??HIt@cprov@@QEBA?AU01@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0It@cprov@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v44, align 4
  %t3 = load i32, ptr %v45, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0It@cprov@@QEAA@HH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

