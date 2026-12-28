target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?t@C1@@3UT@A1@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?v@A2@@3HA" = dso_local global i32 5, align 4

@"?k@N2@N1@@3HA" = dso_local global i32 1, align 4

@"?k@@3HA" = dso_local global i32 9, align 4

@"?gl@Hid@@3HA" = dso_local global i32 0, align 4

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?f@A1@@YAHUT@1@@Z"(i8 %a0) {
L0:
  %v14 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v14, align 1
  ret i32 1
}

define dso_local i32 @"?g@C1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?f@A1@@YAHUT@1@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?v2@D2@C2@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@A2@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?dup@X@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  ret i32 1
}

define dso_local i32 @"?same@@YAHXZ"() {
L0:
  %t0 = call i32 @"?dup@X@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?stat@S1@@YAHH@Z"(i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  ret i32 7
}

define dso_local i32 @"?st@@YAHXZ"() {
L0:
  %t0 = call i32 @"?stat@S1@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?c@S2@@YAHXZ"() {
L0:
  %v51 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 3, ptr %v51, align 4
  %t0 = call i32 @"?stat@S1@@YAHH@Z"(i32 1)
  %t1 = load i32, ptr %v51, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"??$tf@H@TT@@YAHH@Z"(i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  ret i32 2
}

define dso_local i32 @"?c@TU@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tf@H@TT@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$tf@N@TT@@YAHN@Z"(double 0x3FF0000000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?ho@@YAHXZ"() {
L0:
  %v73 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 4, i1 false)
  store i32 4, ptr %v73, align 4
  %t0 = call i32 @"?hf@@YAHAEBU?$H@H@@@Z"(ptr %v73)
  %t1 = call i32 @"??D@YAHAEBU?$H@H@@H@Z"(ptr %v73, i32 3)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?size_of@Late@@YAHAEAUK@1@@Z"(ptr %a0) {
L0:
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  ret i32 3
}

define dso_local i32 @"?c@Late@@YAHXZ"() {
L0:
  %v84 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$sz@UK@Late@@@Late@@YAHAEAUK@0@@Z"(ptr %v84)
  ret i32 %t0
}

define dso_local i32 @"?sw@@YAHXZ"() {
L0:
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v103, i8 0, i64 4, i1 false)
  store i32 1, ptr %v103, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v104, i8 0, i64 4, i1 false)
  store i32 2, ptr %v104, align 4
  call void @"??$swp@H@__1@V9@@YAXAEAU?$vec@H@01@0@Z"(ptr %v103, ptr %v104)
  %t0 = call i32 @"??$beg@H@V9@@YAHAEAU?$vec@H@__1@0@@Z"(ptr %v103)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$beg@H@V9@@YAHAEAU?$vec@H@__1@0@@Z"(ptr %v104)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?h2@W2@W1@@YAHW4E@W3@12@@Z"(i32 %a0) {
L0:
  %v112 = alloca i32, align 4
  store i32 %a0, ptr %v112, align 4
  %t0 = load i32, ptr %v112, align 4
  ret i32 %t0
}

define dso_local i32 @"?h1@W1@@YAHW4E@W3@W2@1@@Z"(i32 %a0) {
L0:
  %v114 = alloca i32, align 4
  store i32 %a0, ptr %v114, align 4
  %t0 = load i32, ptr %v114, align 4
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

define dso_local i32 @"??SW1@@YAHW4E@W3@W2@0@@Z"(i32 %a0) {
L0:
  %v116 = alloca i32, align 4
  store i32 %a0, ptr %v116, align 4
  ret i32 77
}

define dso_local i32 @"?m@N1@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?k@N2@N1@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?kk@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?k@N2@N1@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?cpp@@YAHXZ"() {
L0:
  %v139 = alloca [4 x i8], align 4
  store i32 2, ptr %v139, align 4
  %t0 = call i32 @"??$cp@UP@Fw@@@@YAHAEAUP@Fw@@@Z"(ptr %v139)
  ret i32 %t0
}

define dso_local i32 @"?gl@@YAHUGlob@@@Z"(i8 %a0) {
L0:
  %v142 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v142, align 1
  ret i32 1
}

define dso_local i32 @"?gl@InG@@YAHH@Z"(i32 %a0) {
L0:
  %v145 = alloca i32, align 4
  store i32 %a0, ptr %v145, align 4
  ret i32 2
}

define dso_local i32 @"?c@InG@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?gl@@YAHUGlob@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?d@InG@@YAHXZ"() {
L0:
  %t0 = call i32 @"?gl@InG@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define dso_local i32 @"?c@Hid@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?gl@@YAHUGlob@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local zeroext i1 @"??8OpA@@YA_NUM@0@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v162 = alloca [4 x i8], align 4
  %v163 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v162, align 4
  store i32 %a1, ptr %v163, align 4
  %t0 = load i32, ptr %v162, align 4
  %t1 = load i32, ptr %v163, align 4
  %t2 = icmp eq i32 %t0, %t1
  ret i1 %t2
}

define dso_local zeroext i1 @"??8OpB@@YA_NPEAHUGlob@@@Z"(ptr %a0, i8 %a1) {
L0:
  %v166 = alloca ptr, align 8
  %v167 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v166, align 8
  store i8 %a1, ptr %v167, align 1
  ret i1 true
}

define dso_local i32 @"?c@OpB@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  %t2 = call zeroext i1 @"??8OpA@@YA_NUM@0@0@Z"(i32 %t1, i32 %t0)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$tf@N@TT@@YAHN@Z"(double %a0) comdat {
L0:
  %v54 = alloca double, align 8
  store double %a0, ptr %v54, align 8
  ret i32 1
}

$"??$tf@N@TT@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?hf@@YAHAEBU?$H@H@@@Z"(ptr %a0) comdat {
L0:
  %v67 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?hf@@YAHAEBU?$H@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??D@YAHAEBU?$H@H@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v69 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr %a0, ptr %v69, align 8
  store i32 %a1, ptr %v70, align 4
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v70, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??D@YAHAEBU?$H@H@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sz@UK@Late@@@Late@@YAHAEAUK@0@@Z"(ptr %a0) comdat {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = call i32 @"?size_of@Late@@YAHAEAUK@1@@Z"(ptr %t0)
  ret i32 %t1
}

$"??$sz@UK@Late@@@Late@@YAHAEAUK@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$swp@H@__1@V9@@YAXAEAU?$vec@H@01@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v97 = alloca i32, align 4
  store ptr %a0, ptr %v93, align 8
  store ptr %a1, ptr %v94, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v97, align 4
  %t2 = load ptr, ptr %v94, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v93, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v97, align 4
  %t6 = load ptr, ptr %v94, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"??$swp@H@__1@V9@@YAXAEAU?$vec@H@01@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$beg@H@V9@@YAHAEAU?$vec@H@__1@0@@Z"(ptr %a0) comdat {
L0:
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$beg@H@V9@@YAHAEAU?$vec@H@__1@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cp@UP@Fw@@@@YAHAEAUP@Fw@@@Z"(ptr %a0) comdat {
L0:
  %v135 = alloca ptr, align 8
  store ptr %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = call i32 @"?pf@Fw@@YAHAEAUP@1@@Z"(ptr %t0)
  ret i32 %t1
}

$"??$cp@UP@Fw@@@@YAHAEAUP@Fw@@@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?g@C1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?v2@D2@C2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?same@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?st@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?c@S2@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?c@TU@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?ho@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?c@Late@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?sw@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"?h2@W2@W1@@YAHW4E@W3@12@@Z"(i32 3)
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"?h1@W1@@YAHW4E@W3@W2@1@@Z"(i32 3)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??SW1@@YAHW4E@W3@W2@0@@Z"(i32 3)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"?m@N1@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"?kk@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"?cpp@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"?c@InG@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"?d@InG@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"?c@Hid@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = load i8, ptr %m0, align 1
  %t19 = call i32 @"??$seq@UT@A1@@@@YAHUT@A1@@@Z"(i8 %t18)
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"?c@OpB@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  ret void
}

define linkonce_odr dso_local i32 @"?pf@Fw@@YAHAEAUP@1@@Z"(ptr %a0) comdat {
L0:
  %v132 = alloca ptr, align 8
  store ptr %a0, ptr %v132, align 8
  %t0 = load ptr, ptr %v132, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?pf@Fw@@YAHAEAUP@1@@Z" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v171 = alloca i32, align 4
  store i32 %a0, ptr %v171, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v171, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$seq@UT@A1@@@@YAHUT@A1@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v153 = alloca [1 x i8], align 1
  %v156 = alloca i32, align 4
  store i8 %a0, ptr %v153, align 1
  store i32 0, ptr %v156, align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?f@A1@@YAHUT@1@@Z"(i8 %t0)
  %t2 = load i32, ptr %v156, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v156, align 4
  %t4 = load i32, ptr %v156, align 4
  ret i32 %t4
}

$"??$seq@UT@A1@@@@YAHUT@A1@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

