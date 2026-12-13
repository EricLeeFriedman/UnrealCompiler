target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

@"?moves@@3HA" = dso_local global i32 0, align 4

@"?ends@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v34 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  store i32 0, ptr %v33, align 4
  %t0 = call ptr @"??0Box@@QEAA@H@Z"(ptr %v34, i32 3)
  %t1 = call ptr @"??0Box@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v34)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v35, ptr align 4 %m0, i64 4, i1 false)
  call void @"??$Proj@AEAV<lambda_1>@?0??run@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m2, ptr %v35)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 4, i1 false)
  %t2 = call i32 @"??$use@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m1)
  store i32 %t2, ptr %v33, align 4
  call void @"??$Proj@V<lambda_1>@?0??run@@YAHXZ@@@YA?A_P$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m4, ptr %v35)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 4, i1 false)
  %t3 = call i32 @"??$use@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m3)
  %t4 = load i32, ptr %v33, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v33, align 4
  call void @"??1Box@@QEAA@XZ"(ptr %v35)
  call void @"??1Box@@QEAA@XZ"(ptr %v34)
  %t6 = load i32, ptr %v33, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = load i32, ptr @"?copies@@3HA", align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?moves@@3HA", align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr @"?ends@@3HA", align 4
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Box@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Box@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Box@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Box@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$Proj@AEAV<lambda_1>@?0??run@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??0Box@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$Proj@AEAV<lambda_1>@?0??run@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$use@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 4)
  call void @"??1Box@@QEAA@XZ"(ptr %a0)
  ret i32 %t1
}

$"??$use@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$Proj@V<lambda_1>@?0??run@@YAHXZ@@@YA?A_P$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??0Box@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$Proj@V<lambda_1>@?0??run@@YAHXZ@@@YA?A_P$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Box@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ends@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ends@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Box@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Box@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?moves@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?moves@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Box@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

