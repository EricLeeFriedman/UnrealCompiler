target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  ret i1 true
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = mul nsw i32 %t0, 6
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [8 x i8], align 8
  store ptr @"??_7I@@6B@", ptr %v33, align 8
  store ptr @"??_7J@@6B@", ptr %v33, align 8
  %t0 = call i32 @"?Call@I@@QEAAHXZ"(ptr %v33)
  %t1 = call zeroext i1 @"lambda.0"(ptr @"?Def@I@@2V<lambda_1>@01@B", ptr null)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"lambda.1"(ptr @"?L@S@N@@2V<lambda_1>@012@B", i32 2)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?Call@I@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0, i32 1, ptr @"lambda.0.invoke")
  ret i32 %t4
}

$"?Call@I@@QEAAHXZ" = comdat any

@"??_7I@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"_purecall"], comdat, align 8

$"??_7I@@6B@" = comdat any

@"??_7J@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Get@J@@UEAAHHP6A_NPEBUC@@@Z@Z"], comdat, align 8

$"??_7J@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?Get@J@@UEAAHHP6A_NPEBUC@@@Z@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call zeroext i1 %t0(ptr null)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v23, align 4
  %t3 = add nsw i32 %t2, 1
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 0, %L2 ]
  ret i32 %t4
}

$"?Get@J@@UEAAHHP6A_NPEBUC@@@Z@Z" = comdat any

declare dso_local void @_purecall()

@"?Def@I@@2V<lambda_1>@01@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?Def@I@@2V<lambda_1>@01@B" = comdat any

@"?L@S@N@@2V<lambda_1>@012@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?L@S@N@@2V<lambda_1>@012@B" = comdat any

define internal zeroext i1 @"lambda.0.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.0"(ptr null, ptr %a0)
  ret i1 %r
}

