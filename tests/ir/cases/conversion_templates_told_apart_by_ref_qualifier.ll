target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  store i32 0, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 0, ptr %v48, align 4
  call void @"??$?BD@A@@QEGBA?AU?$M@D@@XZ"(ptr %v47, ptr sret([4 x i8]) align 4 %v49)
  call void @"??$?BD@B@@QEHAA?AU?$M@D@@XZ"(ptr %v48, ptr sret([4 x i8]) align 4 %v50)
  %t0 = call i32 @"??$named@UA@@@@YAHAEAUA@@@Z"(ptr %v47)
  %t1 = call i32 @"??$named@UB@@@@YAHAEAUB@@@Z"(ptr %v48)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v49, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v50, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local void @"??$?BD@A@@QEGBA?AU?$M@D@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0?$M@D@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$?BD@A@@QEGBA?AU?$M@D@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BD@B@@QEHAA?AU?$M@D@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  %t3 = call ptr @"??0?$M@D@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$?BD@B@@QEHAA?AU?$M@D@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$named@UA@@@@YAHAEAUA@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  store ptr %t0, ptr %v45, align 8
  %t1 = load ptr, ptr %v42, align 8
  call void @"??$?BH@A@@QEGBA?AU?$M@H@@XZ"(ptr %t1, ptr sret([4 x i8]) align 4 %m0)
  %t2 = load i32, ptr %m0, align 4
  %t3 = load ptr, ptr %v45, align 8
  call void @"??$?BH@A@@QEGBA?AU?$M@H@@XZ"(ptr %t3, ptr sret([4 x i8]) align 4 %m1)
  %t4 = load i32, ptr %m1, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v42, align 8
  call void @"??$?BH@A@@QEHAA?AU?$M@H@@XZ"(ptr %t7, ptr sret([4 x i8]) align 4 %m2)
  %t8 = load i32, ptr %m2, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"??$named@UA@@@@YAHAEAUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$named@UB@@@@YAHAEAUB@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v42 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  store ptr %t0, ptr %v45, align 8
  %t1 = load ptr, ptr %v42, align 8
  call void @"??$?BH@B@@QEGBA?AU?$M@H@@XZ"(ptr %t1, ptr sret([4 x i8]) align 4 %m0)
  %t2 = load i32, ptr %m0, align 4
  %t3 = load ptr, ptr %v45, align 8
  call void @"??$?BH@B@@QEGBA?AU?$M@H@@XZ"(ptr %t3, ptr sret([4 x i8]) align 4 %m1)
  %t4 = load i32, ptr %m1, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v42, align 8
  call void @"??$?BH@B@@QEHAA?AU?$M@H@@XZ"(ptr %t7, ptr sret([4 x i8]) align 4 %m2)
  %t8 = load i32, ptr %m2, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"??$named@UB@@@@YAHAEAUB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$M@D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0?$M@D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$?BH@A@@QEGBA?AU?$M@H@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = call ptr @"??0?$M@H@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$?BH@A@@QEGBA?AU?$M@H@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BH@A@@QEHAA?AU?$M@H@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  %t3 = call ptr @"??0?$M@H@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$?BH@A@@QEHAA?AU?$M@H@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BH@B@@QEGBA?AU?$M@H@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  %t3 = call ptr @"??0?$M@H@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$?BH@B@@QEGBA?AU?$M@H@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BH@B@@QEHAA?AU?$M@H@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 4
  %t3 = call ptr @"??0?$M@H@@QEAA@H@Z"(ptr %ret, i32 %t2)
  ret void
}

$"??$?BH@B@@QEHAA?AU?$M@H@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$M@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0?$M@H@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

