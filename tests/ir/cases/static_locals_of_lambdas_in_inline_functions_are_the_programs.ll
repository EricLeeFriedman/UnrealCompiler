target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  %t0 = call i32 @"?Counter@@YAHXZ"()
  store i32 %t0, ptr %v29, align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = mul nsw i32 %t1, 31
  %t3 = call i32 @"?Counter@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v29, align 4
  %t5 = load i32, ptr %v29, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = call i32 @"??$PerType@H@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$PerType@D@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$PerType@H@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v29, align 4
  store i32 3, ptr %v30, align 4
  %t14 = load i32, ptr %v29, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = call i32 @"?Bump@Holder@@QEAAHXZ"(ptr %v30)
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"?Bump@Holder@@QEAAHXZ"(ptr %v30)
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v29, align 4
  %t20 = load i32, ptr %v29, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"?Own@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  %t24 = call i32 @"?Own@@YAHXZ"()
  %t25 = add nsw i32 %t23, %t24
  ret i32 %t25
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v15 = getelementptr inbounds i8, ptr @"?inner@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", i64 0
  %t6 = call i32 @"?slow@@YAHH@Z"(i32 9)
  store i32 %t6, ptr %v15, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA")
  br label %L3
L3:
  %t7 = load i32, ptr @"?inner@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"?inner@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  %t9 = load i32, ptr @"?inner@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?Counter@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"lambda.0"(ptr @"?f@?1??Counter@@YAHXZ@4V<lambda_1>@?0??1@YAHXZ@A")
  ret i32 %t0
}

$"?Counter@@YAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_1>@?0???$PerType@H@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???R<lambda_1>@?0???$PerType@H@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???R<lambda_1>@?0???$PerType@H@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$PerType@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v19)
  ret i32 %t0
}

$"??$PerType@H@@YAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"?n@?1???R<lambda_1>@?0???$PerType@D@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1???R<lambda_1>@?0???$PerType@D@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1???R<lambda_1>@?0???$PerType@D@@YAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$PerType@D@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.2"(ptr %v19)
  ret i32 %t0
}

$"??$PerType@D@@YAHXZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?w@?1???R<lambda_1>@?0??Bump@Holder@@QEAAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?w@?1???R<lambda_1>@?0??Bump@Holder@@QEAAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  %t4 = load i32, ptr @"?w@?1???R<lambda_1>@?0??Bump@Holder@@QEAAHXZ@QEBA?A?<auto>@@XZ@4HA", align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?Bump@Holder@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.3"(ptr %m0)
  ret i32 %t1
}

$"?Bump@Holder@@QEAAHXZ" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"static.27.5", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.27.5", align 4
  %t2 = load i32, ptr @"static.27.5", align 4
  ret i32 %t2
}

define internal i32 @"?Own@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?slow@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?slow@@YAHH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?inner@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" = comdat any

@"?inner@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$TSS0@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" = comdat any

@"?$TSS0@?1???R<lambda_1>@?0??Counter@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?f@?1??Counter@@YAHXZ@4V<lambda_1>@?0??1@YAHXZ@A" = comdat any

@"?f@?1??Counter@@YAHXZ@4V<lambda_1>@?0??1@YAHXZ@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?n@?1???R<lambda_1>@?0???$PerType@H@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" = comdat any

@"?n@?1???R<lambda_1>@?0???$PerType@H@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?n@?1???R<lambda_1>@?0???$PerType@D@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" = comdat any

@"?n@?1???R<lambda_1>@?0???$PerType@D@@YAHXZ@QEBA?A?<auto>@@XZ@4HA" = linkonce_odr dso_local global i32 1, comdat, align 4

$"?w@?1???R<lambda_1>@?0??Bump@Holder@@QEAAHXZ@QEBA?A?<auto>@@XZ@4HA" = comdat any

@"?w@?1???R<lambda_1>@?0??Bump@Holder@@QEAAHXZ@QEBA?A?<auto>@@XZ@4HA" = linkonce_odr dso_local global i32 50, comdat, align 4

@"static.27.5" = internal global i32 7, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

