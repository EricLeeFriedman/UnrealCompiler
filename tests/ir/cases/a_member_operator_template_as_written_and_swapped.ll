target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v40 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  call void @"?get@Path@@QEBA?AUCV@@XZ"(ptr %t0, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call zeroext i1 @"??$?8$00@?$TV@$00@@QEBA_NAEBU0@@Z"(ptr %m0, ptr %t1)
  ret i1 %t2
}

define dso_local zeroext i1 @"?contains@@YA_NUCV@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v40, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v40, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call zeroext i1 @"??$any@V<lambda_1>@?0??contains@@YA_NUCV@@@Z@@@YA_NV<lambda_1>@?0??contains@@YA_NUCV@@@Z@@Z"(i32 %t0)
  ret i1 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0CV@@QEAA@H@Z"(ptr %m0, i32 3)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call zeroext i1 @"?contains@@YA_NUCV@@@Z"(i32 %t1)
  %t3 = call ptr @"??0CV@@QEAA@H@Z"(ptr %m1, i32 4)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call zeroext i1 @"?contains@@YA_NUCV@@@Z"(i32 %t4)
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 2
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  ret i32 %t9
}

define linkonce_odr dso_local void @"?get@Path@@QEBA?AUCV@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0CV@@QEAA@H@Z"(ptr %ret, i32 3)
  ret void
}

$"?get@Path@@QEBA?AUCV@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8$00@?$TV@$00@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??$?8$00@?$TV@$00@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$any@V<lambda_1>@?0??contains@@YA_NUCV@@@Z@@@YA_NV<lambda_1>@?0??contains@@YA_NUCV@@@Z@@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca [4 x i8], align 4
  %v39 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v36, align 4
  %t0 = call zeroext i1 @"lambda.0"(ptr %v36, ptr %v39)
  ret i1 %t0
}

$"??$any@V<lambda_1>@?0??contains@@YA_NUCV@@@Z@@@YA_NV<lambda_1>@?0??contains@@YA_NUCV@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0CV@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v30, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0CV@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

