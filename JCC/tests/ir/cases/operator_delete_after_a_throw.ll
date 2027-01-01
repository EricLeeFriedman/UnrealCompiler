target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?seen@@3IA" = comdat any

@"?seen@@3IA" = linkonce_odr dso_local global i32 1, comdat, align 4

define internal void @"lambda.0"(ptr %closure) {
L0:
  %t0 = call ptr @"??$?2W4align_val_t@std@@@Template@@SAPEAX_KW4align_val_t@std@@@Z"(i64 32, i64 32)
  %t1 = sub nsw i32 0, 1
  %t2 = call ptr @"??0Aligned@@QEAA@H@Z"(ptr %t0, i32 %t1)
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %t0 = call ptr @"??2Destroys@@SAPEAX_K@Z"(i64 4)
  %t1 = sub nsw i32 0, 1
  %t2 = call ptr @"??0Destroys@@QEAA@H@Z"(ptr %t0, i32 %t1)
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %t0 = sext i32 2 to i64
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0NoArray@@QEAA@H@Z"(ptr %t2, i32 1)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = sub nsw i32 0, 1
  %t6 = call ptr @"??0NoArray@@QEAA@H@Z"(ptr %t4, i32 %t5)
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = sext i32 2 to i64
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??$?_UUTag@@@Brought@@SAPEAX_KUTag@@@Z"(i64 8, i32 %t1)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0Brings@@QEAA@H@Z"(ptr %t2, i32 1)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = sub nsw i32 0, 1
  %t6 = call ptr @"??0Brings@@QEAA@H@Z"(ptr %t4, i32 %t5)
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call ptr @"??2Two@@SAPEAX_KUTag@@@Z"(i64 4, i32 %t0)
  %t2 = sub nsw i32 0, 1
  %t3 = call ptr @"??0Two@@QEAA@H@Z"(ptr %t1, i32 %t2)
  ret void
}

define internal void @"lambda.5"(ptr %closure) {
L0:
  %t0 = sext i32 2 to i64
  %t1 = call ptr @"??_UTold@@SAPEAX_K@Z"(i64 16)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0Told@@QEAA@H@Z"(ptr %t2, i32 1)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = sub nsw i32 0, 1
  %t6 = call ptr @"??0Told@@QEAA@H@Z"(ptr %t4, i32 %t5)
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 32, i64 32)
  %t1 = sub nsw i32 0, 1
  %t2 = call ptr @"??0NotTold@@QEAA@H@Z"(ptr %t0, i32 %t1)
  ret void
}

define internal void @"lambda.7"(ptr %closure) {
L0:
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64 32, i64 32)
  %t1 = sub nsw i32 0, 1
  %t2 = call ptr @"??0IsTold@@QEAA@H@Z"(ptr %t0, i32 %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
  %m15 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$run_one@V<lambda_1>@?1??run@@YAHXZ@@@YAXV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  call void @"??$run_one@V<lambda_2>@?1??run@@YAHXZ@@@YAXV<lambda_2>@?1??run@@YAHXZ@@Z"(i8 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t2 = load i8, ptr %m4, align 1
  call void @"??$run_one@V<lambda_3>@?1??run@@YAHXZ@@@YAXV<lambda_3>@?1??run@@YAHXZ@@Z"(i8 %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %m7, i64 1, i1 false)
  %t3 = load i8, ptr %m6, align 1
  call void @"??$run_one@V<lambda_4>@?1??run@@YAHXZ@@@YAXV<lambda_4>@?1??run@@YAHXZ@@Z"(i8 %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m8, ptr align 1 %m9, i64 1, i1 false)
  %t4 = load i8, ptr %m8, align 1
  call void @"??$run_one@V<lambda_5>@?1??run@@YAHXZ@@@YAXV<lambda_5>@?1??run@@YAHXZ@@Z"(i8 %t4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m10, ptr align 1 %m11, i64 1, i1 false)
  %t5 = load i8, ptr %m10, align 1
  call void @"??$run_one@V<lambda_6>@?1??run@@YAHXZ@@@YAXV<lambda_6>@?1??run@@YAHXZ@@Z"(i8 %t5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m12, ptr align 1 %m13, i64 1, i1 false)
  %t6 = load i8, ptr %m12, align 1
  call void @"??$run_one@V<lambda_7>@?1??run@@YAHXZ@@@YAXV<lambda_7>@?1??run@@YAHXZ@@Z"(i8 %t6)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m14, ptr align 1 %m15, i64 1, i1 false)
  %t7 = load i8, ptr %m14, align 1
  call void @"??$run_one@V<lambda_8>@?1??run@@YAHXZ@@@YAXV<lambda_8>@?1??run@@YAHXZ@@Z"(i8 %t7)
  %t8 = load i32, ptr @"?seen@@3IA", align 4
  %t9 = and i32 %t8, 2147483647
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??$?2W4align_val_t@std@@@Template@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v33 = alloca i64, align 8
  %v34 = alloca i64, align 8
  store i64 %a0, ptr %v33, align 8
  store i64 %a1, ptr %v34, align 8
  %t0 = load i64, ptr %v33, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 1, i64 %t0)
  ret ptr %t1
}

$"??$?2W4align_val_t@std@@@Template@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Aligned@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v47, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v47, align 4
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Aligned@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$run_one@V<lambda_1>@?1??run@@YAHXZ@@@YAXV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v138 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  store i8 %a0, ptr %v138, align 1
  invoke void @"lambda.0"(ptr %v138)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 77
  store i32 %t2, ptr @"?seen@@3IA", align 4
  catchret from %cp3 to label %L2
L2:
  ret void
}

$"??$run_one@V<lambda_1>@?1??run@@YAHXZ@@@YAXV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Destroys@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v51 = alloca i64, align 8
  store i64 %a0, ptr %v51, align 8
  %t0 = load i64, ptr %v51, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 4, i64 %t0)
  ret ptr %t1
}

$"??2Destroys@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Destroys@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v60, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v60, align 4
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Destroys@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$run_one@V<lambda_2>@?1??run@@YAHXZ@@@YAXV<lambda_2>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v138 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  store i8 %a0, ptr %v138, align 1
  invoke void @"lambda.1"(ptr %v138)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 77
  store i32 %t2, ptr @"?seen@@3IA", align 4
  catchret from %cp3 to label %L2
L2:
  ret void
}

$"??$run_one@V<lambda_2>@?1??run@@YAHXZ@@@YAXV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NoArray@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v73 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v73, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v73, align 4
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0NoArray@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$run_one@V<lambda_3>@?1??run@@YAHXZ@@@YAXV<lambda_3>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v138 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  store i8 %a0, ptr %v138, align 1
  invoke void @"lambda.2"(ptr %v138)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 77
  store i32 %t2, ptr @"?seen@@3IA", align 4
  catchret from %cp3 to label %L2
L2:
  ret void
}

$"??$run_one@V<lambda_3>@?1??run@@YAHXZ@@@YAXV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?_UUTag@@@Brought@@SAPEAX_KUTag@@@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v79 = alloca i64, align 8
  %v80 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v79, align 8
  store i32 %a1, ptr %v80, align 4
  %t0 = load i64, ptr %v79, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 11, i64 %t0)
  ret ptr %t1
}

$"??$?_UUTag@@@Brought@@SAPEAX_KUTag@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Brings@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v92 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v92, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v92, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v92, align 4
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Brings@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$run_one@V<lambda_4>@?1??run@@YAHXZ@@@YAXV<lambda_4>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v138 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  store i8 %a0, ptr %v138, align 1
  invoke void @"lambda.3"(ptr %v138)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 77
  store i32 %t2, ptr @"?seen@@3IA", align 4
  catchret from %cp3 to label %L2
L2:
  ret void
}

$"??$run_one@V<lambda_4>@?1??run@@YAHXZ@@@YAXV<lambda_4>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Two@@SAPEAX_KUTag@@@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v96 = alloca i64, align 8
  %v97 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v96, align 8
  store i32 %a1, ptr %v97, align 4
  %t0 = load i64, ptr %v96, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 13, i64 %t0)
  ret ptr %t1
}

$"??2Two@@SAPEAX_KUTag@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Two@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v108 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v108, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v108, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v108, align 4
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Two@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$run_one@V<lambda_5>@?1??run@@YAHXZ@@@YAXV<lambda_5>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v138 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  store i8 %a0, ptr %v138, align 1
  invoke void @"lambda.4"(ptr %v138)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 77
  store i32 %t2, ptr @"?seen@@3IA", align 4
  catchret from %cp3 to label %L2
L2:
  ret void
}

$"??$run_one@V<lambda_5>@?1??run@@YAHXZ@@@YAXV<lambda_5>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??_UTold@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v112 = alloca i64, align 8
  store i64 %a0, ptr %v112, align 8
  %t0 = load i64, ptr %v112, align 8
  %t1 = call ptr @"?got@@YAPEAXI_K@Z"(i32 16, i64 %t0)
  ret ptr %t1
}

$"??_UTold@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Told@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v118 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v118, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v118, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v118, align 4
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Told@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$run_one@V<lambda_6>@?1??run@@YAHXZ@@@YAXV<lambda_6>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v138 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  store i8 %a0, ptr %v138, align 1
  invoke void @"lambda.5"(ptr %v138)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 77
  store i32 %t2, ptr @"?seen@@3IA", align 4
  catchret from %cp3 to label %L2
L2:
  ret void
}

$"??$run_one@V<lambda_6>@?1??run@@YAHXZ@@@YAXV<lambda_6>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NotTold@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v127 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v127, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v127, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v127, align 4
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0NotTold@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$run_one@V<lambda_7>@?1??run@@YAHXZ@@@YAXV<lambda_7>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v138 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  store i8 %a0, ptr %v138, align 1
  invoke void @"lambda.6"(ptr %v138)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 77
  store i32 %t2, ptr @"?seen@@3IA", align 4
  catchret from %cp3 to label %L2
L2:
  ret void
}

$"??$run_one@V<lambda_7>@?1??run@@YAHXZ@@@YAXV<lambda_7>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0IsTold@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v135 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v135, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v135, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v135, align 4
  %t4 = icmp slt i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0IsTold@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$run_one@V<lambda_8>@?1??run@@YAHXZ@@@YAXV<lambda_8>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %v138 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  store i8 %a0, ptr %v138, align 1
  invoke void @"lambda.7"(ptr %v138)
          to label %L4 unwind label %L1
L4:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = add i32 %t1, 77
  store i32 %t2, ptr @"?seen@@3IA", align 4
  catchret from %cp3 to label %L2
L2:
  ret void
}

$"??$run_one@V<lambda_8>@?1??run@@YAHXZ@@@YAXV<lambda_8>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"?got@@YAPEAXI_K@Z"(i32 %a0, i64 %a1) comdat {
L0:
  %v23 = alloca i32, align 4
  %v24 = alloca i64, align 8
  store i32 %a0, ptr %v23, align 4
  store i64 %a1, ptr %v24, align 8
  %t0 = load i32, ptr @"?seen@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v23, align 4
  %t3 = mul i32 %t2, 1000
  %t4 = add i32 %t1, %t3
  %t5 = load i64, ptr %v24, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = add i32 %t4, %t6
  store i32 %t7, ptr @"?seen@@3IA", align 4
  %t8 = call ptr @"?room@@YAPEADXZ"()
  ret ptr %t8
}

$"?got@@YAPEAXI_K@Z" = comdat any

define linkonce_odr dso_local ptr @"?room@@YAPEADXZ"() comdat {
L0:
  %t0 = load i64, ptr @"?used@?1??room@@YAPEADXZ@4_KA", align 8
  %t1 = sext i32 512 to i64
  %t2 = add i64 %t0, %t1
  store i64 %t2, ptr @"?used@?1??room@@YAPEADXZ@4_KA", align 8
  %t3 = load i64, ptr @"?used@?1??room@@YAPEADXZ@4_KA", align 8
  %t4 = sext i32 4096 to i64
  %t5 = urem i64 %t3, %t4
  %t6 = getelementptr inbounds i8, ptr @"?all@?1??room@@YAPEADXZ@4PADA", i64 %t5
  ret ptr %t6
}

$"?room@@YAPEADXZ" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_KW4align_val_t@std@@@Z"(i64, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"?all@?1??room@@YAPEADXZ@4PADA" = comdat any

@"?all@?1??room@@YAPEADXZ@4PADA" = linkonce_odr dso_local global [8192 x i8] zeroinitializer, comdat, align 64

$"?used@?1??room@@YAPEADXZ@4_KA" = comdat any

@"?used@?1??room@@YAPEADXZ@4_KA" = linkonce_odr dso_local global i64 0, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

