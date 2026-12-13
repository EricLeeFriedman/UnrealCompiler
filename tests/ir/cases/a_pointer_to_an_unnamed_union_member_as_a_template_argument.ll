target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [48 x i8], align 8
  %v36 = alloca [48 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 16, i1 false)
  %t0 = call ptr @"?get@?$Link@UFProp@@$0CA@@@SAPEAPEAUFProp@@AEAU2@@Z"(ptr %v35)
  store ptr %v36, ptr %t0, align 8
  %t1 = call ptr @"?get@?$Link@UFProp@@$0CI@@@SAPEAPEAUFProp@@AEAU2@@Z"(ptr %v35)
  store ptr %v35, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v35, i64 32
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t3, %v36
  %t5 = getelementptr inbounds i8, ptr %v35, i64 40
  %t6 = load ptr, ptr %t5, align 8
  %t7 = icmp eq ptr %t6, %v35
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 %t4 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = call ptr @"?get@?$Link@UFProp@@$0CI@@@SAPEAPEAUFProp@@AEAU2@@Z"(ptr %v35)
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = ptrtoint ptr %v35 to i64
  %t15 = sub i64 %t13, %t14
  %t16 = trunc i64 %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"?get@?$Link@UFProp@@$0CA@@@SAPEAPEAUFProp@@AEAU2@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = sext i32 32 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?get@?$Link@UFProp@@$0CA@@@SAPEAPEAUFProp@@AEAU2@@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Link@UFProp@@$0CI@@@SAPEAPEAUFProp@@AEAU2@@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = sext i32 40 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?get@?$Link@UFProp@@$0CI@@@SAPEAPEAUFProp@@AEAU2@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

