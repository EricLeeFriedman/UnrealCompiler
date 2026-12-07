target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca i32, align 4
  store i32 0, ptr %v81, align 4
  store i32 100000, ptr %m0, align 4
  call void @"??$Set@UAny@@@Out@@QEAAXHAEBH@Z"(ptr %v81, i32 5, ptr %m0)
  %t0 = load i32, ptr %v81, align 4
  store i32 %t0, ptr %v82, align 4
  store i32 200000, ptr %m1, align 4
  call void @"??$Set@UAny@@@Out@@QEAAXHAEBH@Z"(ptr %v81, i32 3, ptr %m1)
  %t1 = load i32, ptr %v82, align 4
  %t2 = load i32, ptr %v81, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$Set@UAny@@@Out@@QEAAXHAEBH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  store ptr %a1, ptr %v71, align 8
  %t0 = load i32, ptr %v70, align 4
  %t1 = load ptr, ptr %v71, align 8
  store ptr %t1, ptr %m1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@US3@@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %t0, ptr %m0)
  ret void
}

$"??$Set@UAny@@@Out@@QEAAXHAEBH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@US3@@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  store i32 %a0, ptr %v50, align 4
  store ptr %a1, ptr %v51, align 8
  %t0 = load i32, ptr %v50, align 4
  %t1 = load ptr, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t1, i64 16, i1 false)
  %t2 = call zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Single@US3@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %t0, ptr %m0)
  br i1 %t2, label %L1, label %L2
L1:
  ret i1 true
L2:
  %t3 = load i32, ptr %v50, align 4
  %t4 = load ptr, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t4, i64 16, i1 false)
  %t5 = call zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %t3, ptr %m1)
  ret i1 %t5
}

$"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@US3@@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z" = comdat any

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v76 = alloca [3 x i8], align 1
  %v77 = alloca [3 x i8], align 1
  %v79 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v71, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v76, i8 0, i64 3, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr %v76, i64 %t0
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %t1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v77, ptr align 1 %v76, i64 3, i1 false)
  %t3 = load ptr, ptr %v74, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v79, ptr align 8 %t3, i64 8, i1 false)
  store ptr @"??_7?$Single@US3@@@@6B@", ptr %v79, align 8
  %t4 = call ptr @"??$Forward@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %v76)
  %t5 = call i32 @"??$Take@US3@@@@YAH$$QEAUS3@@@Z"(ptr %t4)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = call i32 @"?Get@S3@@QEBAHXZ"(ptr %v77)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v79, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %v79)
  %t14 = add nsw i32 %t9, %t13
  %t15 = load ptr, ptr %v71, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = load ptr, ptr %this.addr, align 8
  store i32 %t17, ptr %t18, align 4
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Single@US3@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v29, align 4
  store ptr %a1, ptr %v30, align 8
  %t0 = load i32, ptr %v29, align 4
  %t1 = trunc i64 3 to i32
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  store ptr @"??_7IPolicy@@6B@", ptr %v33, align 8
  store ptr @"??_7?$Single@US3@@@@6B@", ptr %v33, align 8
  %t3 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v33, i64 8, i1 false)
  store ptr @"??_7?$Single@US3@@@@6B@", ptr %m0, align 8
  call void @"lambda.1"(ptr %t3, ptr %m0)
  ret i1 true
L2:
  ret i1 false
}

$"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Single@US3@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v50 = alloca i32, align 4
  %v51 = alloca ptr, align 8
  store i32 %a0, ptr %v50, align 4
  store ptr %a1, ptr %v51, align 8
  %t0 = load i32, ptr %v50, align 4
  %t1 = load ptr, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t1, i64 16, i1 false)
  %t2 = call zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Single@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %t0, ptr %m0)
  br i1 %t2, label %L1, label %L2
L1:
  ret i1 true
L2:
  %t3 = load i32, ptr %v50, align 4
  %t4 = load ptr, ptr %v51, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %t4, i64 16, i1 false)
  %t5 = call zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@$$V@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %t3, ptr %m1)
  ret i1 %t5
}

$"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@US3@@@@YA$$QEAUS3@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Forward@US3@@@@YA$$QEAUS3@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Take@US3@@@@YAH$$QEAUS3@@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 @"?Get@S3@@QEBAHXZ"(ptr %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$Take@US3@@@@YAH$$QEAUS3@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@S3@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t4, 30
  ret i32 %t5
}

$"?Get@S3@@QEBAHXZ" = comdat any

define internal void @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v76 = alloca [5 x i8], align 1
  %v77 = alloca [5 x i8], align 1
  %v79 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v71, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v76, i8 0, i64 5, i1 false)
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr %v76, i64 %t0
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %t1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v77, ptr align 1 %v76, i64 5, i1 false)
  %t3 = load ptr, ptr %v74, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v79, ptr align 8 %t3, i64 8, i1 false)
  store ptr @"??_7?$Single@US5@@@@6B@", ptr %v79, align 8
  %t4 = call ptr @"??$Forward@US5@@@@YA$$QEAUS5@@AEAU0@@Z"(ptr %v76)
  %t5 = call i32 @"??$Take@US5@@@@YAH$$QEAUS5@@@Z"(ptr %t4)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = call i32 @"?Get@S5@@QEBAHXZ"(ptr %v77)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v79, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %v79)
  %t14 = add nsw i32 %t9, %t13
  %t15 = load ptr, ptr %v71, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = load ptr, ptr %this.addr, align 8
  store i32 %t17, ptr %t18, align 4
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Single@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v29, align 4
  store ptr %a1, ptr %v30, align 8
  %t0 = load i32, ptr %v29, align 4
  %t1 = trunc i64 5 to i32
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  store ptr @"??_7IPolicy@@6B@", ptr %v33, align 8
  store ptr @"??_7?$Single@US5@@@@6B@", ptr %v33, align 8
  %t3 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v33, i64 8, i1 false)
  store ptr @"??_7?$Single@US5@@@@6B@", ptr %m0, align 8
  call void @"lambda.2"(ptr %t3, ptr %m0)
  ret i1 true
L2:
  ret i1 false
}

$"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Single@US5@@@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@$$V@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  store i32 %a0, ptr %v40, align 4
  store ptr %a1, ptr %v41, align 8
  ret i1 false
}

$"??$Visit@V<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@?$Multi@$$V@@SA_NHV<lambda_1>@?0???$Set@UAny@@@Out@@QEAAXHAEBH@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@US5@@@@YA$$QEAUS5@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Forward@US5@@@@YA$$QEAUS5@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Take@US5@@@@YAH$$QEAUS5@@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call i32 @"?Get@S5@@QEBAHXZ"(ptr %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$Take@US5@@@@YAH$$QEAUS5@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@S5@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t4, 50
  ret i32 %t5
}

$"?Get@S5@@QEBAHXZ" = comdat any

@"??_7IPolicy@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7IPolicy@@6B@" = comdat any

@"??_7?$Single@US3@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Size@?$Single@US3@@@@UEBAHXZ"], comdat, align 8

$"??_7?$Single@US3@@@@6B@" = comdat any

@"??_7?$Single@US5@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Size@?$Single@US5@@@@UEBAHXZ"], comdat, align 8

$"??_7?$Single@US5@@@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?Size@?$Single@US3@@@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"?Size@?$Single@US3@@@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Size@?$Single@US5@@@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 5 to i32
  ret i32 %t0
}

$"?Size@?$Single@US5@@@@UEBAHXZ" = comdat any

declare dso_local void @_purecall()

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

