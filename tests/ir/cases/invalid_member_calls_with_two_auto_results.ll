target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$k@U?$Z@UA@@@@@@YAHXZ"()
  %t1 = call i32 @"??$k@$$CBU?$Z@UA@@@@@@YAHXZ"()
  %t2 = mul nsw i32 2, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$k@U?$Z@UA@@U1@@@@@YAHXZ"()
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$k@U?$Z@H@@@@YAHXZ"()
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?size@?$Z@UA@@@@QEAA@XZ"(ptr %m0)
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$k@U?$Z@UA@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$k@U?$Z@UA@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$CBU?$Z@UA@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$k@$$CBU?$Z@UA@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$Z@UA@@U1@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$k@U?$Z@UA@@U1@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$Z@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$k@U?$Z@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Z@UA@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$ap@V<lambda_1>@?1??size@?$Z@UA@@@@QEAA@XZ@@@YAHV<lambda_1>@?1??size@?$Z@UA@@@@QEAA@XZ@@Z"(i8 %t0)
  ret i32 %t1
}

$"?size@?$Z@UA@@@@QEAA@XZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = load i32, ptr %v40, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$ap@V<lambda_1>@?1??size@?$Z@UA@@@@QEAA@XZ@@@YAHV<lambda_1>@?1??size@?$Z@UA@@@@QEAA@XZ@@Z"(i8 %a0) comdat {
L0:
  %v19 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v19, align 1
  %t0 = call i32 @"lambda.1"(ptr %v19, i32 1, i32 2)
  ret i32 %t0
}

$"??$ap@V<lambda_1>@?1??size@?$Z@UA@@@@QEAA@XZ@@@YAHV<lambda_1>@?1??size@?$Z@UA@@@@QEAA@XZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

