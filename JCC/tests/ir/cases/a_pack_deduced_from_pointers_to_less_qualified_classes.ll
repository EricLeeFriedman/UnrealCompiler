target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  store i32 0, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 1, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 2, ptr %v35, align 4
  call void @"??$SetMut@UA@@@R@@QEAAXPEAUA@@@Z"(ptr %v33, ptr %v34)
  call void @"??$SetConst@UB@@@R@@QEAAXPEBUB@@@Z"(ptr %v33, ptr %v35)
  call void @"??$SetConst@UA@@UB@@@R@@QEAAXPEBUA@@PEBUB@@@Z"(ptr %v33, ptr %v34, ptr %v35)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 4, ptr %v36, align 4
  call void @"??$SetConst@UA@@@R@@QEAAXPEBUA@@@Z"(ptr %v33, ptr %v36)
  %t0 = load i32, ptr %v33, align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$SetMut@UA@@@R@@QEAAXPEAUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = call i32 @"?Id@A@@SAHXZ"()
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$SetMut@UA@@@R@@QEAAXPEAUA@@@Z" = comdat any

define linkonce_odr dso_local void @"??$SetConst@UB@@@R@@QEAAXPEBUB@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = call i32 @"?Id@B@@SAHXZ"()
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$SetConst@UB@@@R@@QEAAXPEBUB@@@Z" = comdat any

define linkonce_odr dso_local void @"??$SetConst@UA@@UB@@@R@@QEAAXPEBUA@@PEBUB@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = call i32 @"?Id@A@@SAHXZ"()
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = call i32 @"?Id@B@@SAHXZ"()
  %t8 = load ptr, ptr %v39, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  ret void
}

$"??$SetConst@UA@@UB@@@R@@QEAAXPEBUA@@PEBUB@@@Z" = comdat any

define linkonce_odr dso_local void @"??$SetConst@UA@@@R@@QEAAXPEBUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = call i32 @"?Id@A@@SAHXZ"()
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$SetConst@UA@@@R@@QEAAXPEBUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Id@A@@SAHXZ"() comdat {
L0:
  ret i32 3
}

$"?Id@A@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Id@B@@SAHXZ"() comdat {
L0:
  ret i32 5
}

$"?Id@B@@SAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

