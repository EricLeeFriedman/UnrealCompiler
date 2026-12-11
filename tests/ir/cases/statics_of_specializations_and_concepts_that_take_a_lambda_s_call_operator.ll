target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v75 = alloca ptr, align 8
  %v77 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = load ptr, ptr %v75, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v75 = alloca ptr, align 8
  %v79 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v75, align 8
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = load ptr, ptr %v75, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v75 = alloca i32, align 4
  %v76 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  store i32 3, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v76, ptr align 4 %m0, i64 4, i1 false)
  %t1 = load i32, ptr %v75, align 4
  store i32 %t1, ptr %m1, align 4
  %t2 = call ptr @"??$?0V<lambda_2>@?0??run@@YAHXZ@$0A@@Node@@QEAA@H$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %v78, i32 1, ptr %m1)
  %t3 = call ptr @"??$get@H@N@@YAAEBUDesc@@XZ"()
  %t4 = load i32, ptr %t3, align 4
  %t5 = call ptr @"??$get@M@N@@YAAEBUDesc@@XZ"()
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$build@_NAEAV<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$QF@_N@@AEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v76)
  store i32 %t9, ptr %m2, align 4
  %t10 = load i32, ptr %m2, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i32, ptr %v78, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_2>@?0??run@@YAHXZ@$0A@@Node@@QEAA@H$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  store ptr %a1, ptr %v71, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v70, align 4
  %t2 = load ptr, ptr %v71, align 8
  %t3 = call i32 @"??$build@_NV<lambda_2>@?0??run@@YAHXZ@@@YA?AU?$QF@_N@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %t2)
  store i32 %t3, ptr %m0, align 4
  %t4 = call ptr @"??0Node@@QEAA@HAEBU?$QF@_N@@@Z"(ptr %t0, i32 %t1, ptr %m0)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0V<lambda_2>@?0??run@@YAHXZ@$0A@@Node@@QEAA@H$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@H@N@@YAAEBUDesc@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$get@H@N@@YAAEBUDesc@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$get@H@N@@YAAEBUDesc@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$get@H@N@@YAAEBUDesc@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v19 = getelementptr inbounds i8, ptr @"?d@?1???$get@H@N@@YAAEBUDesc@@XZ@4U2@B", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  store i32 1, ptr %v19, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$get@H@N@@YAAEBUDesc@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?d@?1???$get@H@N@@YAAEBUDesc@@XZ@4U2@B"
}

$"??$get@H@N@@YAAEBUDesc@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@M@N@@YAAEBUDesc@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$get@M@N@@YAAEBUDesc@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$get@M@N@@YAAEBUDesc@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$get@M@N@@YAAEBUDesc@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v21 = getelementptr inbounds i8, ptr @"?d@?1???$get@M@N@@YAAEBUDesc@@XZ@4U2@B", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  store i32 2, ptr %v21, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$get@M@N@@YAAEBUDesc@@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?d@?1???$get@M@N@@YAAEBUDesc@@XZ@4U2@B"
}

$"??$get@M@N@@YAAEBUDesc@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$build@_NAEAV<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$QF@_N@@AEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0, i32 2)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"??$build@_NAEAV<lambda_1>@?0??run@@YAHXZ@@@YA?AU?$QF@_N@@AEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$build@_NV<lambda_2>@?0??run@@YAHXZ@@@YA?AU?$QF@_N@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call i32 @"lambda.1"(ptr %t0, i32 2)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"??$build@_NV<lambda_2>@?0??run@@YAHXZ@@@YA?AU?$QF@_N@@$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Node@@QEAA@HAEBU?$QF@_N@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  store ptr %a1, ptr %v66, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v65, align 4
  %t3 = load ptr, ptr %v66, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Node@@QEAA@HAEBU?$QF@_N@@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?d@?1???$get@H@N@@YAAEBUDesc@@XZ@4U2@B" = comdat any

@"?d@?1???$get@H@N@@YAAEBUDesc@@XZ@4U2@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???$get@H@N@@YAAEBUDesc@@XZ@4HA" = comdat any

@"?$TSS0@?1???$get@H@N@@YAAEBUDesc@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?d@?1???$get@M@N@@YAAEBUDesc@@XZ@4U2@B" = comdat any

@"?d@?1???$get@M@N@@YAAEBUDesc@@XZ@4U2@B" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1???$get@M@N@@YAAEBUDesc@@XZ@4HA" = comdat any

@"?$TSS0@?1???$get@M@N@@YAAEBUDesc@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

