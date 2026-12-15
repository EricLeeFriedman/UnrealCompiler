target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?compare_noexcept@@YAHAEAHAEAW4Small@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t0
}

define dso_local i32 @"??8@YAHFW4Odd@@@Z"(i16 %a0, i16 %a1) {
L0:
  %v43 = alloca i16, align 2
  %v44 = alloca i16, align 2
  store i16 %a0, ptr %v43, align 2
  store i16 %a1, ptr %v44, align 2
  ret i32 7
}

define dso_local i32 @"?compare_enums@@YAHW4Small@@W4Odd@@@Z"(i16 %a0, i16 %a1) {
L0:
  %v46 = alloca i16, align 2
  %v47 = alloca i16, align 2
  store i16 %a0, ptr %v46, align 2
  store i16 %a1, ptr %v47, align 2
  %t0 = load i16, ptr %v46, align 2
  %t1 = load i16, ptr %v47, align 2
  %t2 = call i32 @"??8@YAHFW4Odd@@@Z"(i16 %t0, i16 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i16, align 2
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 10, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 20, ptr %v51, align 4
  store i16 1, ptr %v52, align 2
  store i32 1, ptr %v53, align 4
  %t0 = call i32 @"??E?$iter@Uin_tag@@@test@@QEAAHH@Z"(ptr %v50, i32 0)
  %t1 = call i32 @"??E?$iter@Ufwd_tag@@@test@@QEAAHH@Z"(ptr %v51, i32 0)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$depth@Uin_tag@@@test@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$depth@Ufwd_tag@@@test@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v54, align 4
  %t9 = load i32, ptr %v54, align 4
  %t10 = call i32 @"?compare_noexcept@@YAHAEAHAEAW4Small@@@Z"(ptr %v53, ptr %v52)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i16, ptr %v52, align 2
  %t14 = call i32 @"?compare_enums@@YAHW4Small@@W4Odd@@@Z"(i16 %t13, i16 1)
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??E?$iter@Uin_tag@@@test@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??E?$iter@Uin_tag@@@test@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??E?$iter@Ufwd_tag@@@test@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

$"??E?$iter@Ufwd_tag@@@test@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$depth@Uin_tag@@@test@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$depth@Uin_tag@@@test@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$depth@Ufwd_tag@@@test@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$depth@Ufwd_tag@@@test@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

