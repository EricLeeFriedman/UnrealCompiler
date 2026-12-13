target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?chosen@@3P6A?AUQ@@AEBU1@@ZEA" = dso_local global <{ ptr }> <{ ptr @"?byY@@YA?AUQ@@AEBU1@@Z" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v30, i8 0, i64 1, i1 false)
  store ptr @"?byX@@YA?AUQ@@AEBU1@@Z", ptr %v31, align 8
  %t0 = call i32 @"?calc@?$Ev@H@@QEBAHH@Z"(ptr %v30, i32 0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?calc@?$Ev@H@@QEBAHH@Z"(ptr %v30, i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %m0, align 4
  %t7 = getelementptr inbounds i8, ptr %m0, i64 4
  %t8 = sitofp i32 1 to float
  store float %t8, ptr %t7, align 4
  %t9 = call i64 %t5(ptr %m0)
  store i64 %t9, ptr %m1, align 4
  %t10 = load float, ptr %m1, align 4
  %t11 = fptosi float %t10 to i32
  %t12 = add nsw i32 %t4, %t11
  %t13 = load ptr, ptr @"?chosen@@3P6A?AUQ@@AEBU1@@ZEA", align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t14 = sitofp i32 1 to float
  store float %t14, ptr %m2, align 4
  %t15 = getelementptr inbounds i8, ptr %m2, i64 4
  %t16 = sitofp i32 1 to float
  store float %t16, ptr %t15, align 4
  %t17 = call i64 %t13(ptr %m2)
  store i64 %t17, ptr %m3, align 4
  %t18 = load float, ptr %m3, align 4
  %t19 = fptosi float %t18 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t12, %t20
  ret i32 %t21
}

define internal i64 @"?byY@@YA?AUQ@@AEBU1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = sitofp i32 2 to float
  %t3 = fmul float %t1, %t2
  store float %t3, ptr %m0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = load ptr, ptr %v17, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load float, ptr %t6, align 4
  store float %t7, ptr %t4, align 4
  %t8 = load i64, ptr %m0, align 4
  ret i64 %t8
}

define internal i64 @"?byX@@YA?AUQ@@AEBU1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load float, ptr %t0, align 4
  store float %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v15, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load float, ptr %t4, align 4
  store float %t5, ptr %t2, align 4
  %t6 = load i64, ptr %m0, align 4
  ret i64 %t6
}

define linkonce_odr dso_local i32 @"?calc@?$Ev@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v28 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 3 to float
  store float %t0, ptr %v28, align 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 4
  %t2 = sitofp i32 1 to float
  store float %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr @"?sep@?1??calc@?$Ev@H@@QEBAHH@Z@4QBQ6A?AUQ@@AEBU3@@ZB", i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i64 %t7(ptr %v28)
  store i64 %t8, ptr %m0, align 4
  %t9 = load float, ptr %m0, align 4
  %t10 = fptosi float %t9 to i32
  ret i32 %t10
}

$"?calc@?$Ev@H@@QEBAHH@Z" = comdat any

$"?sep@?1??calc@?$Ev@H@@QEBAHH@Z@4QBQ6A?AUQ@@AEBU3@@ZB" = comdat any

@"?sep@?1??calc@?$Ev@H@@QEBAHH@Z@4QBQ6A?AUQ@@AEBU3@@ZB" = linkonce_odr dso_local constant <{ ptr, ptr }> <{ ptr @"?byX@@YA?AUQ@@AEBU1@@Z", ptr @"?byY@@YA?AUQ@@AEBU1@@Z" }>, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

