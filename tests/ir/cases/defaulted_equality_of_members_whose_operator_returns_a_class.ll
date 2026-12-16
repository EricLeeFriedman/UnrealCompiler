target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@@3HA" = dso_local global i32 0, align 4

@"?y@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [16 x i8], align 8
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca [16 x i8], align 8
  %v32 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 8, i1 false)
  store ptr @"?x@@3HA", ptr %v29, align 8
  %t0 = getelementptr inbounds i8, ptr %v29, i64 8
  store i32 1, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 8, i1 false)
  store ptr @"?x@@3HA", ptr %v30, align 8
  %t1 = getelementptr inbounds i8, ptr %v30, i64 8
  store i32 1, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 8, i1 false)
  store ptr @"?y@@3HA", ptr %v31, align 8
  %t2 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 1, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  store ptr @"?x@@3HA", ptr %v32, align 8
  %t3 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = call zeroext i1 @"??8Box@@QEBA_NAEBU0@@Z"(ptr %v29, ptr %v30)
  %t5 = call zeroext i1 @"??8Box@@QEBA_NAEBU0@@Z"(ptr %v29, ptr %v31)
  %t6 = xor i1 %t5, true
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 2, %t7
  %t9 = zext i1 %t4 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = call zeroext i1 @"??8Box@@QEBA_NAEBU0@@Z"(ptr %v29, ptr %v32)
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 4, %t12
  %t14 = add nsw i32 %t10, %t13
  %t15 = call zeroext i1 @"??8Box@@QEBA_NAEBU0@@Z"(ptr %v29, ptr %v32)
  %t16 = xor i1 %t15, true
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 8, %t17
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define linkonce_odr dso_local zeroext i1 @"??8Box@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??8It@@QEBA?AUboolish@@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t2 = call zeroext i1 @"??Bboolish@@QEBA_NXZ"(ptr %m0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = load i32, ptr %t3, align 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L3, label %L1
L3:
  ret i1 true
L1:
  ret i1 false
}

$"??8Box@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??8It@@QEBA?AUboolish@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %ret, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  %t5 = zext i1 %t4 to i8
  store i8 %t5, ptr %ret, align 1
  ret void
}

$"??8It@@QEBA?AUboolish@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??Bboolish@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

$"??Bboolish@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

