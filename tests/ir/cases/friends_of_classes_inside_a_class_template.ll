target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 0, ptr %v43, align 4
  %t0 = getelementptr inbounds i8, ptr %v44, i64 8
  %t1 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 7, ptr %t1, align 4
  %t2 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAUVert@?$Data@F@@@Z"(ptr %v43, ptr %v44)
  %t3 = getelementptr inbounds i8, ptr %v44, i64 8
  %t4 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAUEdge@?$Data@F@@@Z"(ptr %v43, ptr %t3)
  %t5 = call ptr @"??$all@UVert@?$Data@F@@@@YAAEAUAr@@AEAU0@AEAUVert@?$Data@F@@@Z"(ptr %v43, ptr %v44)
  %t6 = load i32, ptr %v43, align 4
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAUVert@?$Data@F@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load ptr, ptr %v26, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAH@Z"(ptr %t3, ptr %t5)
  ret ptr %t6
}

$"??6@YAAEAUAr@@AEAU0@AEAUVert@?$Data@F@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAUEdge@?$Data@F@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v32, align 8
  ret ptr %t3
}

$"??6@YAAEAUAr@@AEAU0@AEAUEdge@?$Data@F@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$all@UVert@?$Data@F@@@@YAAEAUAr@@AEAU0@AEAUVert@?$Data@F@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = call ptr @"??6@YAAEAUAr@@AEAU0@AEAUVert@?$Data@F@@@Z"(ptr %t0, ptr %t1)
  ret ptr %t2
}

$"??$all@UVert@?$Data@F@@@@YAAEAUAr@@AEAU0@AEAUVert@?$Data@F@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6@YAAEAUAr@@AEAU0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v14, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v14, align 8
  ret ptr %t5
}

$"??6@YAAEAUAr@@AEAU0@AEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

