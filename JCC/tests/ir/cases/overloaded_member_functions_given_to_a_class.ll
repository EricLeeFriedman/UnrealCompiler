target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr @"?$RT1@gl@@3AEBUL@@EB", ptr @"??$ft@H@@YAHH@Z")
  store ptr @"?$RT1@gl@@3AEBUL@@EB", ptr @"?gl@@3AEBUL@@EB", align 8
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?$RT1@gl@@3AEBUL@@EB" = internal global [8 x i8] zeroinitializer, align 8

@"?gl@@3AEBUL@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?fo@@YAHN@Z"(double %a0) {
L0:
  %v36 = alloca double, align 8
  store double %a0, ptr %v36, align 8
  ret i32 1
}

define dso_local i32 @"?rk@@YAHAEBUK@@@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  %v78 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v76, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v78, i8 0, i64 4, i1 false)
  store i32 3, ptr %v78, align 4
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(ptr %v78, i32 5)
  ret i32 %t2
}

define dso_local i32 @"?mk@@YAH$$QEAUK@@@Z"(ptr %a0) {
L0:
  %v79 = alloca ptr, align 8
  %v81 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v79, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 4, i1 false)
  store i32 4, ptr %v81, align 4
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(ptr %v81, i32 5)
  ret i32 %t2
}

define dso_local i32 @"?rl@@YAHAEBUL@@@Z"(ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 3)
  ret i32 %t2
}

define dso_local i32 @"?ml@@YAH$$QEAUL@@@Z"(ptr %a0) {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 4)
  ret i32 %t2
}

define dso_local i32 @"?rr@@YAHAEBUR@@@Z"(ptr %a0) {
L0:
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 4)
  ret i32 %t2
}

define dso_local i32 @"?rc@@YAHAEBUC@@@Z"(ptr %a0) {
L0:
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m0, ptr @"?o@Mem@@QEAAHH@Z")
  %t1 = call i32 @"?rk@@YAHAEBUK@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m0, ptr @"??$t@H@Mem@@QEAAHH@Z")
  %t1 = call i32 @"?rk@@YAHAEBUK@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?s@Mem@@SAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$st@H@Mem@@SAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m0, ptr @"?o@Mem@@QEAAHH@Z")
  %t1 = call i32 @"?mk@@YAH$$QEAUK@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?ml@@YAH$$QEAUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v115 = alloca ptr, align 8
  %t0 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m0, ptr @"??$t@H@Mem@@QEAAHH@Z")
  store ptr %m0, ptr %v115, align 8
  %t1 = load ptr, ptr %v115, align 8
  %t2 = call i32 @"?rk@@YAHAEBUK@@@Z"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v117 = alloca ptr, align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  store ptr %m0, ptr %v117, align 8
  %t1 = load ptr, ptr %v117, align 8
  %t2 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %t1)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = load ptr, ptr %m0, align 8
  %t2 = call i32 %t1(i32 1)
  ret i32 %t2
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = load ptr, ptr %m0, align 8
  %t2 = call i32 %t1(i32 1)
  ret i32 %t2
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = load ptr, ptr %m0, align 8
  %t2 = call i32 %t1(i32 1)
  ret i32 %t2
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0R@@QEAA@A6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rr@@YAHAEBUR@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_18@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0R@@QEAA@A6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call i32 @"?rr@@YAHAEBUR@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_19@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0R@@QEAA@A6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rr@@YAHAEBUR@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_20@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0$$V@C@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rc@@YAHAEBUC@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_21@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0$$V@C@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call i32 @"?rc@@YAHAEBUC@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_22@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0$$V@C@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$st@H@Mem@@SAHH@Z")
  %t1 = call i32 @"?rc@@YAHAEBUC@@@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_23@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v130 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m1, ptr @"??$t@H@Mem@@QEAAHH@Z")
  %t1 = call i32 @"?rk@@YAHAEBUK@@@Z"(ptr %m1)
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m0, ptr @"?o@Mem@@QEAAHH@Z")
  br label %L3
L2:
  %t4 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m0, ptr @"??$t@H@Mem@@QEAAHH@Z")
  br label %L3
L3:
  %t5 = call ptr @"??0H@@QEAA@AEBUK@@@Z"(ptr %v130, ptr %m0)
  %t6 = load i32, ptr %v130, align 4
  ret i32 %t6
}

define dso_local i32 @"?c_24@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v132 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0H@@QEAA@AEBUL@@H@Z"(ptr %v132, ptr %m0, i32 0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  %t2 = load i32, ptr %v132, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_25@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v134 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0H@@QEAA@AEBUL@@H@Z"(ptr %v134, ptr %m0, i32 0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m1, ptr @"??$t@H@Mem@@QEAAHH@Z")
  %t3 = call i32 @"??RH@@QEAAHAEBUK@@@Z"(ptr %v134, ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?c_26@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v136 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0H@@QEAA@AEBUL@@H@Z"(ptr %v136, ptr %m0, i32 0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"??$ft@H@@YAHH@Z")
  %t3 = call i32 @"??AH@@QEAAHAEBUL@@@Z"(ptr %v136, ptr %m1)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?c_27@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v138 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0H@@QEAA@AEBUL@@H@Z"(ptr %v138, ptr %m0, i32 0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"?fo@@YAHH@Z")
  %t3 = call i32 @"??HH@@QEAAHAEBUL@@@Z"(ptr %v138, ptr %m1)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?c_28@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v140 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0H@@QEAA@AEBUL@@H@Z"(ptr %v140, ptr %m0, i32 0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"??$ft@H@@YAHH@Z")
  %t3 = call i32 @"??HH@@QEAAHAEBUL@@@Z"(ptr %v140, ptr %m1)
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?c_29@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v142 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0H@@QEAA@AEBUL@@H@Z"(ptr %v142, ptr %m0, i32 0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %m1, ptr @"?o@Mem@@QEAAHH@Z")
  %t3 = call i32 @"??RH@@QEAAHAEBUK@@@Z"(ptr %v142, ptr %m1)
  ret i32 %t3
}

define dso_local i32 @"?c_30@@YAHXZ"() {
L0:
  %v144 = alloca [2 x [8 x i8]], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v144, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %v144, ptr @"??$ft@H@@YAHH@Z")
  %t1 = getelementptr inbounds i8, ptr %v144, i64 8
  %t2 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %t1, ptr @"?fo@@YAHH@Z")
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %v144, i64 %t4
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(i32 1)
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %v144, i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call i32 %t11(i32 1)
  %t13 = add nsw i32 %t7, %t12
  %t14 = getelementptr inbounds i8, ptr %v144, i64 8
  call void @"??1L@@QEAA@XZ"(ptr %t14)
  call void @"??1L@@QEAA@XZ"(ptr %v144)
  ret i32 %t13
}

define dso_local i32 @"?c_31@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?gl@@3AEBUL@@EB", align 8
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_32@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_33@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_34@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?s@Mem@@SAHH@Z")
  %t1 = call i32 @"?ml@@YAH$$QEAUL@@@Z"(ptr %m0)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_35@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

define dso_local i32 @"?c_36@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v152 = alloca ptr, align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  store ptr %m0, ptr %v152, align 8
  %t1 = load ptr, ptr %v152, align 8
  %t2 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %t1)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v154 = alloca i32, align 4
  store i32 0, ptr %v154, align 4
  %t0 = load i32, ptr %v154, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v154, align 4
  %t4 = load i32, ptr %v154, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v154, align 4
  %t8 = load i32, ptr %v154, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v154, align 4
  %t12 = load i32, ptr %v154, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v154, align 4
  %t16 = load i32, ptr %v154, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v154, align 4
  %t20 = load i32, ptr %v154, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v154, align 4
  %t24 = load i32, ptr %v154, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v154, align 4
  %t28 = load i32, ptr %v154, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v154, align 4
  %t32 = load i32, ptr %v154, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v154, align 4
  %t36 = load i32, ptr %v154, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v154, align 4
  %t40 = load i32, ptr %v154, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v154, align 4
  %t44 = load i32, ptr %v154, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v154, align 4
  %t48 = load i32, ptr %v154, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v154, align 4
  %t52 = load i32, ptr %v154, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v154, align 4
  %t56 = load i32, ptr %v154, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v154, align 4
  %t60 = load i32, ptr %v154, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v154, align 4
  %t64 = load i32, ptr %v154, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v154, align 4
  %t68 = load i32, ptr %v154, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_17@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v154, align 4
  %t72 = load i32, ptr %v154, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?c_18@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v154, align 4
  %t76 = load i32, ptr %v154, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?c_19@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v154, align 4
  %t80 = load i32, ptr %v154, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?c_20@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v154, align 4
  %t84 = load i32, ptr %v154, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?c_21@@YAHXZ"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v154, align 4
  %t88 = load i32, ptr %v154, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?c_22@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v154, align 4
  %t92 = load i32, ptr %v154, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?c_23@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v154, align 4
  %t96 = load i32, ptr %v154, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?c_24@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v154, align 4
  %t100 = load i32, ptr %v154, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?c_25@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v154, align 4
  %t104 = load i32, ptr %v154, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?c_26@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v154, align 4
  %t108 = load i32, ptr %v154, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"?c_27@@YAHXZ"()
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v154, align 4
  %t112 = load i32, ptr %v154, align 4
  %t113 = mul i32 %t112, 31
  %t114 = call i32 @"?c_28@@YAHXZ"()
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v154, align 4
  %t116 = load i32, ptr %v154, align 4
  %t117 = mul i32 %t116, 31
  %t118 = call i32 @"?c_29@@YAHXZ"()
  %t119 = add i32 %t117, %t118
  store i32 %t119, ptr %v154, align 4
  %t120 = load i32, ptr %v154, align 4
  %t121 = mul i32 %t120, 31
  %t122 = call i32 @"?c_30@@YAHXZ"()
  %t123 = add i32 %t121, %t122
  store i32 %t123, ptr %v154, align 4
  %t124 = load i32, ptr %v154, align 4
  %t125 = mul i32 %t124, 31
  %t126 = call i32 @"?c_31@@YAHXZ"()
  %t127 = add i32 %t125, %t126
  store i32 %t127, ptr %v154, align 4
  %t128 = load i32, ptr %v154, align 4
  %t129 = mul i32 %t128, 31
  %t130 = call i32 @"?c_32@@YAHXZ"()
  %t131 = add i32 %t129, %t130
  store i32 %t131, ptr %v154, align 4
  %t132 = load i32, ptr %v154, align 4
  %t133 = mul i32 %t132, 31
  %t134 = call i32 @"?c_33@@YAHXZ"()
  %t135 = add i32 %t133, %t134
  store i32 %t135, ptr %v154, align 4
  %t136 = load i32, ptr %v154, align 4
  %t137 = mul i32 %t136, 31
  %t138 = call i32 @"?c_34@@YAHXZ"()
  %t139 = add i32 %t137, %t138
  store i32 %t139, ptr %v154, align 4
  %t140 = load i32, ptr %v154, align 4
  %t141 = mul i32 %t140, 31
  %t142 = call i32 @"?c_35@@YAHXZ"()
  %t143 = add i32 %t141, %t142
  store i32 %t143, ptr %v154, align 4
  %t144 = load i32, ptr %v154, align 4
  %t145 = mul i32 %t144, 31
  %t146 = call i32 @"?c_36@@YAHXZ"()
  %t147 = add i32 %t145, %t146
  store i32 %t147, ptr %v154, align 4
  %t148 = load i32, ptr %v154, align 4
  %t149 = and i32 %t148, 2147483647
  ret i32 %t149
}

define internal void @"static.end.0"() {
L0:
  call void @"??1L@@QEAA@XZ"(ptr @"?$RT1@gl@@3AEBUL@@EB")
  ret void
}

define linkonce_odr dso_local i32 @"??$ft@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$ft@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v50, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0L@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?o@Mem@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?o@Mem@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K@@QEAA@P8Mem@@EAAHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@@QEAA@P8Mem@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t@H@Mem@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

$"??$t@H@Mem@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@Mem@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?s@Mem@@SAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$st@H@Mem@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$st@H@Mem@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v58, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0X@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@A6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v65, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0R@@QEAA@A6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$V@C@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v72, align 8
  %t3 = call i32 %t2(i32 1)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0$$V@C@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@AEBUK@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v93, align 8
  %t3 = call i32 @"?rk@@YAHAEBUK@@@Z"(ptr %t2)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0H@@QEAA@AEBUK@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0H@@QEAA@AEBUL@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v95, align 8
  store i32 %a1, ptr %v96, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v95, align 8
  %t3 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %t2)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0H@@QEAA@AEBUL@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??RH@@QEAAHAEBUK@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %v98, align 8
  %t1 = call i32 @"?rk@@YAHAEBUK@@@Z"(ptr %t0)
  ret i32 %t1
}

$"??RH@@QEAAHAEBUK@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??AH@@QEAAHAEBUL@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %t0)
  ret i32 %t1
}

$"??AH@@QEAAHAEBUL@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??HH@@QEAAHAEBUL@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = call i32 @"?rl@@YAHAEBUL@@@Z"(ptr %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??HH@@QEAAHAEBUL@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

