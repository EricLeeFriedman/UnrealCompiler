target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = load atomic i32, ptr @"static.35.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.35.0.guard")
  %t4 = load atomic i32, ptr @"static.35.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v35 = getelementptr inbounds i8, ptr @"static.35.0", i64 0
  %t6 = call ptr @"??0?$Stat@UFS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@@@QEAA@XZ"(ptr %v35)
  call void @_Init_thread_footer(ptr @"static.35.0.guard")
  br label %L3
L3:
  %t7 = call i32 @"?Get@?$Inner@UFS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@$00@@QEAAHXZ"(ptr @"static.35.0")
  ret i32 %t7
}

define dso_local i32 @"?f@A@@QEAAHXZ"(ptr %this) {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@A@@QEAAHXZ"(ptr %v37)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0?$Stat@UFS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?Get@?$Inner@UFS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@$00@@QEAAHXZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Stat@UFS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Inner@UFS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@$00@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = call ptr @"?Name@FS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@SAPEBDXZ"()
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = sext i8 %t7 to i32
  store i32 %t9, ptr %t8, align 4
  br label %L2
L2:
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  ret i32 %t11
}

$"?Get@?$Inner@UFS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@$00@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Name@FS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@SAPEBDXZ"() comdat {
L0:
  ret ptr @.str.0
}

$"?Name@FS@?1???R<lambda_1>@?0??f@A@@QEAAHXZ@QEBA?A?<auto>@@XZ@SAPEBDXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@"static.35.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.35.0.guard" = internal global i32 0, align 4

