target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [3 x i8], align 1
  %m3 = alloca [16 x i8], align 8
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [12 x i8], align 4
  %v54 = alloca [12 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Text@@QEAA@PEBD@Z"(ptr %v52, ptr @.str.0)
  %t1 = call ptr @"??0Error@@QEAA@AEBUText@@H@Z"(ptr %v53, ptr %v52, i32 1)
  %t2 = call ptr @"??0Text@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.1)
  %t3 = call ptr @"??0Error@@QEAA@$$QEAUText@@H@Z"(ptr %v54, ptr %m0, i32 2)
  store i8 120, ptr %m2, align 1
  %t4 = getelementptr inbounds i8, ptr %m2, i64 1
  store i8 121, ptr %t4, align 1
  %t5 = getelementptr inbounds i8, ptr %m2, i64 2
  store i8 122, ptr %t5, align 1
  store ptr %m2, ptr %m1, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 3
  store ptr %t7, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t8 = call ptr @"??0Text@@QEAA@V?$initializer_list@D@std@@@Z"(ptr %v55, ptr %m3)
  %t9 = load i32, ptr %v53, align 4
  %t10 = mul nsw i32 %t9, 100000
  %t11 = getelementptr inbounds i8, ptr %v53, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr %v54, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t14, %t16
  %t18 = getelementptr inbounds i8, ptr %v54, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t17, %t20
  %t22 = load i32, ptr %v55, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t21, %t23
  %t25 = getelementptr inbounds i8, ptr %v55, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = icmp ne i8 %t9, 0
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %t12, align 4
  br label %L1
L3:
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0Text@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Error@@QEAA@AEBUText@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  store i32 %a1, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load i32, ptr %v44, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Error@@QEAA@AEBUText@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Error@@QEAA@$$QEAUText@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  store i32 %a1, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = call ptr @"??$move_it@UText@@@@YA$$QEAUText@@AEAU0@@Z"(ptr %t2)
  %t4 = call ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load i32, ptr %v47, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Error@@QEAA@$$QEAUText@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@V?$initializer_list@D@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v35, align 8
  %t4 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %t3)
  %t5 = trunc i64 %t4 to i32
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Text@@QEAA@V?$initializer_list@D@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v37, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Text@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move_it@UText@@@@YA$$QEAUText@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$move_it@UText@@@@YA$$QEAUText@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v39, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Text@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %this) comdat {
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

$"?size@?$initializer_list@D@std@@QEBA_KXZ" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

