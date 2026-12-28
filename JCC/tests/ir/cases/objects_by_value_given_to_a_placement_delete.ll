target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?memory@@3PADA" = dso_local global [1024 x i8] zeroinitializer, align 64

@"?log@@3IA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr @"?log@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v16, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?log@@3IA", align 4
  ret void
}

define dso_local ptr @"??2@YAPEAX_KUSmall@@@Z"(i64 %a0, i32 %a1) {
L0:
  %v32 = alloca i64, align 8
  %v33 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  call void @"?note@@YAXH@Z"(i32 3)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??3@YAXPEAXUSmall@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  call void @"?note@@YAXH@Z"(i32 %t0)
  ret void
}

define dso_local ptr @"??2@YAPEAX_KW4align_val_t@std@@USmall@@@Z"(i64 %a0, i64 %a1, i32 %a2) {
L0:
  %v38 = alloca i64, align 8
  %v39 = alloca i64, align 8
  %v40 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v38, align 8
  store i64 %a1, ptr %v39, align 8
  store i32 %a2, ptr %v40, align 4
  call void @"?note@@YAXH@Z"(i32 5)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??3@YAXPEAXW4align_val_t@std@@USmall@@@Z"(ptr %a0, i64 %a1, i32 %a2) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca i64, align 8
  %v44 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v42, align 8
  store i64 %a1, ptr %v43, align 8
  store i32 %a2, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = load i64, ptr %v43, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  call void @"?note@@YAXH@Z"(i32 %t3)
  ret void
}

define dso_local ptr @"??_U@YAPEAX_KUSmall@@@Z"(i64 %a0, i32 %a1) {
L0:
  %v46 = alloca i64, align 8
  %v47 = alloca [4 x i8], align 4
  store i64 %a0, ptr %v46, align 8
  store i32 %a1, ptr %v47, align 4
  call void @"?note@@YAXH@Z"(i32 6)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??_V@YAXPEAXUSmall@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v49, align 8
  store i32 %a1, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = mul nsw i32 %t0, 2
  call void @"?note@@YAXH@Z"(i32 %t1)
  ret void
}

define dso_local ptr @"??2@YAPEAX_KULarge@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v52 = alloca i64, align 8
  %v53 = alloca ptr, align 8
  store i64 %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  call void @"?note@@YAXH@Z"(i32 3)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??3@YAXPEAXULarge@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v55 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = sext i32 7 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  ret void
}

define dso_local ptr @"??2@YAPEAX_KW4align_val_t@std@@ULarge@@@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v58 = alloca i64, align 8
  %v59 = alloca i64, align 8
  %v60 = alloca ptr, align 8
  store i64 %a0, ptr %v58, align 8
  store i64 %a1, ptr %v59, align 8
  store ptr %a2, ptr %v60, align 8
  call void @"?note@@YAXH@Z"(i32 5)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??3@YAXPEAXW4align_val_t@std@@ULarge@@@Z"(ptr %a0, i64 %a1, ptr %a2) {
L0:
  %v62 = alloca ptr, align 8
  %v63 = alloca i64, align 8
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  store i64 %a1, ptr %v63, align 8
  store ptr %a2, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = sext i32 7 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i64, ptr %v63, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  call void @"?note@@YAXH@Z"(i32 %t7)
  ret void
}

define dso_local ptr @"??_U@YAPEAX_KULarge@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v66 = alloca i64, align 8
  %v67 = alloca ptr, align 8
  store i64 %a0, ptr %v66, align 8
  store ptr %a1, ptr %v67, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??_V@YAXPEAXULarge@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  store ptr %a1, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = sext i32 7 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  call void @"?note@@YAXH@Z"(i32 %t5)
  ret void
}

define dso_local ptr @"??2@YAPEAX_KUCounted@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v72 = alloca i64, align 8
  %v73 = alloca ptr, align 8
  store i64 %a0, ptr %v72, align 8
  store ptr %a1, ptr %v73, align 8
  call void @"?note@@YAXH@Z"(i32 3)
  call void @"??1Counted@@QEAA@XZ"(ptr %a1)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??3@YAXPEAXUCounted@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  store ptr %a1, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  call void @"??1Counted@@QEAA@XZ"(ptr %a1)
  ret void
}

define dso_local ptr @"??2@YAPEAX_KW4align_val_t@std@@UCounted@@@Z"(i64 %a0, i64 %a1, ptr %a2) {
L0:
  %v78 = alloca i64, align 8
  %v79 = alloca i64, align 8
  %v80 = alloca ptr, align 8
  store i64 %a0, ptr %v78, align 8
  store i64 %a1, ptr %v79, align 8
  store ptr %a2, ptr %v80, align 8
  call void @"?note@@YAXH@Z"(i32 5)
  call void @"??1Counted@@QEAA@XZ"(ptr %a2)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??3@YAXPEAXW4align_val_t@std@@UCounted@@@Z"(ptr %a0, i64 %a1, ptr %a2) {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i64, align 8
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  store i64 %a1, ptr %v83, align 8
  store ptr %a2, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i64, ptr %v83, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  call void @"?note@@YAXH@Z"(i32 %t4)
  call void @"??1Counted@@QEAA@XZ"(ptr %a2)
  ret void
}

define dso_local ptr @"??_U@YAPEAX_KUCounted@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v86 = alloca i64, align 8
  %v87 = alloca ptr, align 8
  store i64 %a0, ptr %v86, align 8
  store ptr %a1, ptr %v87, align 8
  call void @"?note@@YAXH@Z"(i32 6)
  call void @"??1Counted@@QEAA@XZ"(ptr %a1)
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??_V@YAXPEAXUCounted@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v89 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  store ptr %a1, ptr %v90, align 8
  %t0 = load ptr, ptr %v90, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  call void @"?note@@YAXH@Z"(i32 %t2)
  call void @"??1Counted@@QEAA@XZ"(ptr %a1)
  ret void
}

define dso_local ptr @"??2@YAPEAX_KUSmall@@ULarge@@@Z"(i64 %a0, i32 %a1, ptr %a2) {
L0:
  %v92 = alloca i64, align 8
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca ptr, align 8
  store i64 %a0, ptr %v92, align 8
  store i32 %a1, ptr %v93, align 4
  store ptr %a2, ptr %v94, align 8
  ret ptr @"?memory@@3PADA"
}

define dso_local void @"??3@YAXPEAXUSmall@@ULarge@@@Z"(ptr %a0, i32 %a1, ptr %a2) {
L0:
  %v96 = alloca ptr, align 8
  %v97 = alloca [4 x i8], align 4
  %v98 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  store i32 %a1, ptr %v97, align 4
  store ptr %a2, ptr %v98, align 8
  %t0 = load i32, ptr %v97, align 4
  %t1 = load ptr, ptr %v98, align 8
  %t2 = sext i32 7 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t0, %t5
  call void @"?note@@YAXH@Z"(i32 %t6)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  store i32 0, ptr %v139, align 4
  %t0 = call i32 @"??$all@UThrows@@@@YAIXZ"()
  %t1 = icmp ne i32 %t0, 1504507117
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v139, align 4
  %t3 = or i32 %t2, 1
  store i32 %t3, ptr %v139, align 4
  br label %L2
L2:
  %t4 = call i32 @"??$all@UAligned@@@@YAIXZ"()
  %t5 = icmp ne i32 %t4, 2065171439
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v139, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v139, align 4
  br label %L4
L4:
  store i32 0, ptr @"?log@@3IA", align 4
  %t8 = invoke ptr @"??0Counted@@QEAA@H@Z"(ptr %m0, i32 6)
          to label %L10 unwind label %L5
L10:
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t9 = load i32, ptr %m1, align 4
  %t10 = invoke ptr @"??2Own@@SAPEAX_KUSmall@@UCounted@@@Z"(i64 1, i32 %t9, ptr %m0)
          to label %L11 unwind label %L5
L11:
  %t11 = invoke ptr @"??0Own@@QEAA@H@Z"(ptr %t10, i32 1)
          to label %L12 unwind label %L5
L12:
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 11) [ "funclet"(token %cp7) ]
  catchret from %cp7 to label %L6
L6:
  %t12 = load i32, ptr @"?log@@3IA", align 4
  %t13 = icmp ne i32 %t12, 76953
  br i1 %t13, label %L8, label %L9
L8:
  %t14 = load i32, ptr %v139, align 4
  %t15 = or i32 %t14, 4
  store i32 %t15, ptr %v139, align 4
  br label %L9
L9:
  %t16 = load i32, ptr %v139, align 4
  ret i32 %t16
}

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@UThrows@@@@YAIXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [32 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [32 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v134 = alloca [4 x i8], align 4
  %v135 = alloca [32 x i8], align 4
  %v136 = alloca i32, align 4
  %v137 = alloca i32, align 4
  store i32 0, ptr @"?log@@3IA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v134, i8 0, i64 4, i1 false)
  store i32 5, ptr %v134, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v135, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v135, i8 0, i64 32, i1 false)
  store i32 1, ptr %v135, align 4
  %t0 = getelementptr inbounds i8, ptr %v135, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v135, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v135, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v135, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v135, i64 20
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v135, i64 24
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v135, i64 28
  store i32 8, ptr %t6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v134, i64 4, i1 false)
  %t7 = load i32, ptr %m0, align 4
  call void @"??$attempt@UThrows@@USmall@@@@YAXUSmall@@@Z"(i32 %t7)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v135, i64 32, i1 false)
  call void @"??$attempt@UThrows@@ULarge@@@@YAXULarge@@@Z"(ptr %m1)
  %t8 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m2, i32 10)
  call void @"??$attempt@UThrows@@UCounted@@@@YAXUCounted@@@Z"(ptr %m2)
  %t9 = invoke ptr @"??0Counted@@QEAA@H@Z"(ptr %m3, i32 4)
          to label %L7 unwind label %L1
L7:
  %t10 = invoke ptr @"??2@YAPEAX_KUCounted@@@Z"(i64 4, ptr %m3)
          to label %L8 unwind label %L1
L8:
  %t11 = invoke ptr @"??0Throws@@QEAA@H@Z"(ptr %t10, i32 3)
          to label %L9 unwind label %L1
L9:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 9) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v135, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v134, i64 4, i1 false)
  %t12 = load i32, ptr %m5, align 4
  %t13 = invoke ptr @"??2@YAPEAX_KUSmall@@ULarge@@@Z"(i64 4, i32 %t12, ptr %m4)
          to label %L10 unwind label %L4
L10:
  %t14 = invoke ptr @"??0Throws@@QEAA@H@Z"(ptr %t13, i32 3)
          to label %L11 unwind label %L4
L11:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L6] unwind to caller
L6:
  %cp6 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 10) [ "funclet"(token %cp6) ]
  catchret from %cp6 to label %L5
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v134, i64 4, i1 false)
  %t15 = load i32, ptr %m6, align 4
  %t16 = call ptr @"??2@YAPEAX_KUSmall@@@Z"(i64 4, i32 %t15)
  %t17 = call ptr @"??0Throws@@QEAA@H@Z"(ptr %t16, i32 2)
  %t18 = load i32, ptr @"?log@@3IA", align 4
  ret i32 %t18
}

$"??$all@UThrows@@@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$all@UAligned@@@@YAIXZ"() comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [32 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [32 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v134 = alloca [4 x i8], align 4
  %v135 = alloca [32 x i8], align 4
  %v136 = alloca i32, align 4
  %v137 = alloca i32, align 4
  store i32 0, ptr @"?log@@3IA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v134, i8 0, i64 4, i1 false)
  store i32 5, ptr %v134, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v135, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v135, i8 0, i64 32, i1 false)
  store i32 1, ptr %v135, align 4
  %t0 = getelementptr inbounds i8, ptr %v135, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v135, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v135, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v135, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v135, i64 20
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v135, i64 24
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v135, i64 28
  store i32 8, ptr %t6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v134, i64 4, i1 false)
  %t7 = load i32, ptr %m0, align 4
  call void @"??$attempt@UAligned@@USmall@@@@YAXUSmall@@@Z"(i32 %t7)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v135, i64 32, i1 false)
  call void @"??$attempt@UAligned@@ULarge@@@@YAXULarge@@@Z"(ptr %m1)
  %t8 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %m2, i32 10)
  call void @"??$attempt@UAligned@@UCounted@@@@YAXUCounted@@@Z"(ptr %m2)
  %t9 = invoke ptr @"??0Counted@@QEAA@H@Z"(ptr %m3, i32 4)
          to label %L7 unwind label %L1
L7:
  %t10 = invoke ptr @"??2@YAPEAX_KW4align_val_t@std@@UCounted@@@Z"(i64 64, i64 64, ptr %m3)
          to label %L8 unwind label %L1
L8:
  %t11 = invoke ptr @"??0Aligned@@QEAA@H@Z"(ptr %t10, i32 3)
          to label %L9 unwind label %L1
L9:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 9) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v135, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v134, i64 4, i1 false)
  %t12 = load i32, ptr %m5, align 4
  %t13 = invoke ptr @"??2@YAPEAX_KUSmall@@ULarge@@@Z"(i64 64, i32 %t12, ptr %m4)
          to label %L10 unwind label %L4
L10:
  %t14 = invoke ptr @"??0Aligned@@QEAA@H@Z"(ptr %t13, i32 3)
          to label %L11 unwind label %L4
L11:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L6] unwind to caller
L6:
  %cp6 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 10) [ "funclet"(token %cp6) ]
  catchret from %cp6 to label %L5
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v134, i64 4, i1 false)
  %t15 = load i32, ptr %m6, align 4
  %t16 = call ptr @"??2@YAPEAX_KW4align_val_t@std@@USmall@@@Z"(i64 64, i64 64, i32 %t15)
  %t17 = call ptr @"??0Aligned@@QEAA@H@Z"(ptr %t16, i32 2)
  %t18 = load i32, ptr @"?log@@3IA", align 4
  ret i32 %t18
}

$"??$all@UAligned@@@@YAIXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Own@@SAPEAX_KUSmall@@UCounted@@@Z"(i64 %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v116 = alloca i64, align 8
  %v117 = alloca [4 x i8], align 4
  %v118 = alloca ptr, align 8
  store i64 %a0, ptr %v116, align 8
  store i32 %a1, ptr %v117, align 4
  store ptr %a2, ptr %v118, align 8
  call void @"??1Counted@@QEAA@XZ"(ptr %a2)
  ret ptr @"?memory@@3PADA"
}

$"??2Own@@SAPEAX_KUSmall@@UCounted@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Own@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v114 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v114, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
}

$"??0Own@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$attempt@UThrows@@USmall@@@@YAXUSmall@@@Z"(i32 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v142 = alloca [4 x i8], align 4
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store i32 %a0, ptr %v142, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v142, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = invoke ptr @"??2@YAPEAX_KUSmall@@@Z"(i64 4, i32 %t0)
          to label %L10 unwind label %L1
L10:
  %t2 = invoke ptr @"??0Throws@@QEAA@H@Z"(ptr %t1, i32 3)
          to label %L11 unwind label %L1
L11:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 7) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  %t3 = sext i32 2 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v142, i64 4, i1 false)
  %t4 = load i32, ptr %m1, align 4
  %t5 = invoke ptr @"??_U@YAPEAX_KUSmall@@@Z"(i64 8, i32 %t4)
          to label %L12 unwind label %L4
L12:
  store i64 0, ptr %m2, align 8
  br label %L6
L6:
  %t6 = load i64, ptr %m2, align 8
  %t7 = icmp ult i64 %t6, 2
  br i1 %t7, label %L7, label %L8
L7:
  %t8 = getelementptr inbounds [4 x i8], ptr %t5, i64 %t6
  %t9 = invoke ptr @"??0Throws@@QEAA@XZ"(ptr %t8)
          to label %L13 unwind label %L4
L13:
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m2, align 8
  br label %L6
L8:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 8) [ "funclet"(token %cp9) ]
  catchret from %cp9 to label %L5
L5:
  ret void
}

$"??$attempt@UThrows@@USmall@@@@YAXUSmall@@@Z" = comdat any

define linkonce_odr dso_local void @"??$attempt@UThrows@@ULarge@@@@YAXULarge@@@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [32 x i8], align 4
  %m1 = alloca [32 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v142 = alloca ptr, align 8
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 32, i1 false)
  %t1 = invoke ptr @"??2@YAPEAX_KULarge@@@Z"(i64 4, ptr %m0)
          to label %L10 unwind label %L1
L10:
  %t2 = invoke ptr @"??0Throws@@QEAA@H@Z"(ptr %t1, i32 3)
          to label %L11 unwind label %L1
L11:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 7) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  %t3 = sext i32 2 to i64
  %t4 = load ptr, ptr %v142, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t4, i64 32, i1 false)
  %t5 = invoke ptr @"??_U@YAPEAX_KULarge@@@Z"(i64 8, ptr %m1)
          to label %L12 unwind label %L4
L12:
  store i64 0, ptr %m2, align 8
  br label %L6
L6:
  %t6 = load i64, ptr %m2, align 8
  %t7 = icmp ult i64 %t6, 2
  br i1 %t7, label %L7, label %L8
L7:
  %t8 = getelementptr inbounds [4 x i8], ptr %t5, i64 %t6
  %t9 = invoke ptr @"??0Throws@@QEAA@XZ"(ptr %t8)
          to label %L13 unwind label %L4
L13:
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m2, align 8
  br label %L6
L8:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 8) [ "funclet"(token %cp9) ]
  catchret from %cp9 to label %L5
L5:
  ret void
}

$"??$attempt@UThrows@@ULarge@@@@YAXULarge@@@Z" = comdat any

define linkonce_odr dso_local void @"??$attempt@UThrows@@UCounted@@@@YAXUCounted@@@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v142 = alloca ptr, align 8
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = invoke ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
          to label %L10 unwind label %L1
L10:
  %t2 = invoke ptr @"??2@YAPEAX_KUCounted@@@Z"(i64 4, ptr %m0)
          to label %L11 unwind label %L1
L11:
  %t3 = invoke ptr @"??0Throws@@QEAA@H@Z"(ptr %t2, i32 3)
          to label %L12 unwind label %L1
L12:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 7) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  %t4 = sext i32 2 to i64
  %t5 = load ptr, ptr %v142, align 8
  %t6 = invoke ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t5)
          to label %L13 unwind label %L4
L13:
  %t7 = invoke ptr @"??_U@YAPEAX_KUCounted@@@Z"(i64 8, ptr %m1)
          to label %L14 unwind label %L4
L14:
  store i64 0, ptr %m2, align 8
  br label %L6
L6:
  %t8 = load i64, ptr %m2, align 8
  %t9 = icmp ult i64 %t8, 2
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = getelementptr inbounds [4 x i8], ptr %t7, i64 %t8
  %t11 = invoke ptr @"??0Throws@@QEAA@XZ"(ptr %t10)
          to label %L15 unwind label %L4
L15:
  %t12 = add i64 %t8, 1
  store i64 %t12, ptr %m2, align 8
  br label %L6
L8:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 8) [ "funclet"(token %cp9) ]
  catchret from %cp9 to label %L5
L5:
  call void @"??1Counted@@QEAA@XZ"(ptr %a0)
  ret void
}

$"??$attempt@UThrows@@UCounted@@@@YAXUCounted@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Throws@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v104 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v104, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v104, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v104, align 4
  %t4 = icmp eq i32 %t3, 3
  br i1 %t4, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Throws@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$attempt@UAligned@@USmall@@@@YAXUSmall@@@Z"(i32 %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v142 = alloca [4 x i8], align 4
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store i32 %a0, ptr %v142, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v142, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = invoke ptr @"??2@YAPEAX_KW4align_val_t@std@@USmall@@@Z"(i64 64, i64 64, i32 %t0)
          to label %L10 unwind label %L1
L10:
  %t2 = invoke ptr @"??0Aligned@@QEAA@H@Z"(ptr %t1, i32 3)
          to label %L11 unwind label %L1
L11:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 7) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  %t3 = sext i32 2 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v142, i64 4, i1 false)
  %t4 = load i32, ptr %m1, align 4
  %t5 = invoke ptr @"??_U@YAPEAX_KUSmall@@@Z"(i64 128, i32 %t4)
          to label %L12 unwind label %L4
L12:
  store i64 0, ptr %m2, align 8
  br label %L6
L6:
  %t6 = load i64, ptr %m2, align 8
  %t7 = icmp ult i64 %t6, 2
  br i1 %t7, label %L7, label %L8
L7:
  %t8 = getelementptr inbounds [64 x i8], ptr %t5, i64 %t6
  %t9 = invoke ptr @"??0Aligned@@QEAA@XZ"(ptr %t8)
          to label %L13 unwind label %L4
L13:
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m2, align 8
  br label %L6
L8:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 8) [ "funclet"(token %cp9) ]
  catchret from %cp9 to label %L5
L5:
  ret void
}

$"??$attempt@UAligned@@USmall@@@@YAXUSmall@@@Z" = comdat any

define linkonce_odr dso_local void @"??$attempt@UAligned@@ULarge@@@@YAXULarge@@@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [32 x i8], align 4
  %m1 = alloca [32 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v142 = alloca ptr, align 8
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 32, i1 false)
  %t1 = invoke ptr @"??2@YAPEAX_KW4align_val_t@std@@ULarge@@@Z"(i64 64, i64 64, ptr %m0)
          to label %L10 unwind label %L1
L10:
  %t2 = invoke ptr @"??0Aligned@@QEAA@H@Z"(ptr %t1, i32 3)
          to label %L11 unwind label %L1
L11:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 7) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  %t3 = sext i32 2 to i64
  %t4 = load ptr, ptr %v142, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t4, i64 32, i1 false)
  %t5 = invoke ptr @"??_U@YAPEAX_KULarge@@@Z"(i64 128, ptr %m1)
          to label %L12 unwind label %L4
L12:
  store i64 0, ptr %m2, align 8
  br label %L6
L6:
  %t6 = load i64, ptr %m2, align 8
  %t7 = icmp ult i64 %t6, 2
  br i1 %t7, label %L7, label %L8
L7:
  %t8 = getelementptr inbounds [64 x i8], ptr %t5, i64 %t6
  %t9 = invoke ptr @"??0Aligned@@QEAA@XZ"(ptr %t8)
          to label %L13 unwind label %L4
L13:
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m2, align 8
  br label %L6
L8:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 8) [ "funclet"(token %cp9) ]
  catchret from %cp9 to label %L5
L5:
  ret void
}

$"??$attempt@UAligned@@ULarge@@@@YAXULarge@@@Z" = comdat any

define linkonce_odr dso_local void @"??$attempt@UAligned@@UCounted@@@@YAXUCounted@@@Z"(ptr %a0) comdat personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v142 = alloca ptr, align 8
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = invoke ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
          to label %L10 unwind label %L1
L10:
  %t2 = invoke ptr @"??2@YAPEAX_KW4align_val_t@std@@UCounted@@@Z"(i64 64, i64 64, ptr %m0)
          to label %L11 unwind label %L1
L11:
  %t3 = invoke ptr @"??0Aligned@@QEAA@H@Z"(ptr %t2, i32 3)
          to label %L12 unwind label %L1
L12:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L3] unwind to caller
L3:
  %cp3 = catchpad within %cs1 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 7) [ "funclet"(token %cp3) ]
  catchret from %cp3 to label %L2
L2:
  %t4 = sext i32 2 to i64
  %t5 = load ptr, ptr %v142, align 8
  %t6 = invoke ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t5)
          to label %L13 unwind label %L4
L13:
  %t7 = invoke ptr @"??_U@YAPEAX_KUCounted@@@Z"(i64 128, ptr %m1)
          to label %L14 unwind label %L4
L14:
  store i64 0, ptr %m2, align 8
  br label %L6
L6:
  %t8 = load i64, ptr %m2, align 8
  %t9 = icmp ult i64 %t8, 2
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = getelementptr inbounds [64 x i8], ptr %t7, i64 %t8
  %t11 = invoke ptr @"??0Aligned@@QEAA@XZ"(ptr %t10)
          to label %L15 unwind label %L4
L15:
  %t12 = add i64 %t8, 1
  store i64 %t12, ptr %m2, align 8
  br label %L6
L8:
  br label %L5
L4:
  %cs4 = catchswitch within none [label %L9] unwind to caller
L9:
  %cp9 = catchpad within %cs4 [ptr @"??_R0H@8", i32 0, ptr null]
  call void @"?note@@YAXH@Z"(i32 8) [ "funclet"(token %cp9) ]
  catchret from %cp9 to label %L5
L5:
  call void @"??1Counted@@QEAA@XZ"(ptr %a0)
  ret void
}

$"??$attempt@UAligned@@UCounted@@@@YAXUCounted@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Aligned@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v110 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v110, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v110, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v110, align 4
  %t4 = icmp eq i32 %t3, 3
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

define linkonce_odr dso_local ptr @"??0Throws@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
}

$"??0Throws@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 1)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Aligned@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
}

$"??0Aligned@@QEAA@XZ" = comdat any

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

