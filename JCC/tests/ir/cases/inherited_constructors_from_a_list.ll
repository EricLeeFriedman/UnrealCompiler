target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [16 x i8], align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %m2, align 1
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0_N@B1@@QEAA@V?$initializer_list@_N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$take@UF1@@@@YAHUF1@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0x3FF8000000000000, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0N@B1@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call i32 @"??$ref@UF1@@@@YAHAEBUF1@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v121 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v121, ptr %m2)
  %t3 = load i32, ptr %v121, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i8 97, ptr %m1, align 1
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0D@B1@@QEAA@V?$initializer_list@D@std@@@Z"(ptr %t0, ptr %m2)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_20@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [16 x i8], align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %m2, align 1
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0_N@B1@@QEAA@V?$initializer_list@_N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_21@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$take@UF2@@@@YAHUF2@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_22@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0x3FF8000000000000, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0N@B1@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call i32 @"??$ref@UF2@@@@YAHAEBUF2@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_23@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v128 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v128, ptr %m2)
  %t3 = load i32, ptr %v128, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_24@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i8 97, ptr %m1, align 1
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0D@B1@@QEAA@V?$initializer_list@D@std@@@Z"(ptr %t0, ptr %m2)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_25@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_30@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [16 x i8], align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %m2, align 1
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??$?0_N@B1@@QEAA@V?$initializer_list@_N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_31@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$take@UF3@@@@YAHUF3@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_32@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  store double 0x3FF8000000000000, ptr %m2, align 8
  %t0 = getelementptr inbounds i8, ptr %m2, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0F3@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = call i32 @"??$ref@UF3@@@@YAHAEBUF3@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?c_33@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %v135 = alloca [4 x i8], align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v135, ptr %m2)
  %t3 = load i32, ptr %v135, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_34@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store i8 97, ptr %m1, align 1
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$?0D@B1@@QEAA@V?$initializer_list@D@std@@@Z"(ptr %t0, ptr %m2)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_35@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_40@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %t0 = zext i1 true to i32
  store i32 %t0, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_41@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  store i32 1, ptr %m2, align 4
  %t0 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t2 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"??$take@UF4@@@@YAHUF4@@@Z"(i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?c_42@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0B4@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_43@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v142 = alloca i16, align 2
  %t0 = trunc i32 1 to i16
  store i16 %t0, ptr %v142, align 2
  %t1 = load i16, ptr %v142, align 2
  %t2 = sext i16 %t1 to i32
  store i32 %t2, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t5 = load i32, ptr %m0, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_50@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_51@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$take@UF5@@@@YAHUF5@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_52@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v146 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %v146, ptr %m0)
  %t2 = load i32, ptr %v146, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_53@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr null, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t1, align 8
  %t2 = call ptr @"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %t0, ptr %m0)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_54@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = call i32 @"??$ref@UF5@@@@YAHAEBUF5@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_55@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v150 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v150, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %v150, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v150, i64 4
  store i32 1, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t3, align 8
  %t4 = call ptr @"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %t2, ptr %m1)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v150, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v150, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?c_60@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_61@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$take@U?$F6@$00@@@@YAHU?$F6@$00@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_62@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v154 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %v154, ptr %m0)
  %t2 = load i32, ptr %v154, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_63@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr null, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t1, align 8
  %t2 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %t0, ptr %m0)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_64@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = call i32 @"??$ref@U?$F6@$00@@@@YAHAEBU?$F6@$00@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_65@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v158 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v158, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %v158, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v158, i64 4
  store i32 1, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t3, align 8
  %t4 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %t2, ptr %m1)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v158, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v158, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?c_70@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_71@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$take@U?$F7@$00@@@@YAHU?$F7@$00@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_72@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v162 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %v162, ptr %m0)
  %t2 = load i32, ptr %v162, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_73@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr null, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t1, align 8
  %t2 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %t0, ptr %m0)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_74@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m1)
  %t2 = call i32 @"??$ref@U?$F7@$00@@@@YAHAEBU?$F7@$00@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_75@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v166 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v166, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  %t1 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %v166, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v166, i64 4
  store i32 1, ptr %m2, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t3, align 8
  %t4 = call ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %t2, ptr %m1)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v166, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v166, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?c_80@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m2)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_81@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m2)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$take@UB4@@@@YAHUB4@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_82@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v170 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v170, ptr %m1)
  %t2 = load i32, ptr %v170, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_83@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr null, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t0, ptr %m1)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_84@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m2)
  %t2 = call i32 @"??$ref@UB4@@@@YAHAEBUB4@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_85@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v174 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v174, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v174, ptr %m1)
  %t2 = getelementptr inbounds i8, ptr %v174, i64 4
  store i32 1, ptr %m3, align 4
  store ptr %m3, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 1, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t2, ptr %m4)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v174, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v174, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?c_90@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m2)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_91@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m2)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$take@UF4@@@@YAHUF4@@@Z"(i32 %t2)
  ret i32 %t3
}

define dso_local i32 @"?c_92@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v178 = alloca [4 x i8], align 4
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v178, ptr %m1)
  %t2 = load i32, ptr %v178, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_93@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr null, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t0, ptr %m1)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_94@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  store ptr null, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m2)
  %t2 = call i32 @"??$ref@UF4@@@@YAHAEBUF4@@@Z"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?c_95@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %v182 = alloca [2 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v182, i8 0, i64 8, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 0, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t1 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v182, ptr %m1)
  %t2 = getelementptr inbounds i8, ptr %v182, i64 4
  store i32 1, ptr %m3, align 4
  store ptr %m3, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 1, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t2, ptr %m4)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v182, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v182, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  ret i32 484
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v194 = alloca i32, align 4
  store i32 0, ptr %v194, align 4
  %t0 = load i32, ptr %v194, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_10@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v194, align 4
  %t4 = load i32, ptr %v194, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_11@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v194, align 4
  %t8 = load i32, ptr %v194, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_12@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v194, align 4
  %t12 = load i32, ptr %v194, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_13@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v194, align 4
  %t16 = load i32, ptr %v194, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_14@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v194, align 4
  %t20 = load i32, ptr %v194, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_15@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v194, align 4
  %t24 = load i32, ptr %v194, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_20@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v194, align 4
  %t28 = load i32, ptr %v194, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_21@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v194, align 4
  %t32 = load i32, ptr %v194, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_22@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v194, align 4
  %t36 = load i32, ptr %v194, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_23@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v194, align 4
  %t40 = load i32, ptr %v194, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_24@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v194, align 4
  %t44 = load i32, ptr %v194, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_25@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v194, align 4
  %t48 = load i32, ptr %v194, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_30@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v194, align 4
  %t52 = load i32, ptr %v194, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_31@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v194, align 4
  %t56 = load i32, ptr %v194, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_32@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v194, align 4
  %t60 = load i32, ptr %v194, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_33@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v194, align 4
  %t64 = load i32, ptr %v194, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?c_34@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v194, align 4
  %t68 = load i32, ptr %v194, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"?c_35@@YAHXZ"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v194, align 4
  %t72 = load i32, ptr %v194, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?c_40@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v194, align 4
  %t76 = load i32, ptr %v194, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"?c_41@@YAHXZ"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v194, align 4
  %t80 = load i32, ptr %v194, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?c_42@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v194, align 4
  %t84 = load i32, ptr %v194, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"?c_43@@YAHXZ"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v194, align 4
  %t88 = load i32, ptr %v194, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?c_50@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v194, align 4
  %t92 = load i32, ptr %v194, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"?c_51@@YAHXZ"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v194, align 4
  %t96 = load i32, ptr %v194, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"?c_52@@YAHXZ"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v194, align 4
  %t100 = load i32, ptr %v194, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"?c_53@@YAHXZ"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v194, align 4
  %t104 = load i32, ptr %v194, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"?c_54@@YAHXZ"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v194, align 4
  %t108 = load i32, ptr %v194, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"?c_55@@YAHXZ"()
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v194, align 4
  %t112 = load i32, ptr %v194, align 4
  %t113 = mul i32 %t112, 31
  %t114 = call i32 @"?c_60@@YAHXZ"()
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v194, align 4
  %t116 = load i32, ptr %v194, align 4
  %t117 = mul i32 %t116, 31
  %t118 = call i32 @"?c_61@@YAHXZ"()
  %t119 = add i32 %t117, %t118
  store i32 %t119, ptr %v194, align 4
  %t120 = load i32, ptr %v194, align 4
  %t121 = mul i32 %t120, 31
  %t122 = call i32 @"?c_62@@YAHXZ"()
  %t123 = add i32 %t121, %t122
  store i32 %t123, ptr %v194, align 4
  %t124 = load i32, ptr %v194, align 4
  %t125 = mul i32 %t124, 31
  %t126 = call i32 @"?c_63@@YAHXZ"()
  %t127 = add i32 %t125, %t126
  store i32 %t127, ptr %v194, align 4
  %t128 = load i32, ptr %v194, align 4
  %t129 = mul i32 %t128, 31
  %t130 = call i32 @"?c_64@@YAHXZ"()
  %t131 = add i32 %t129, %t130
  store i32 %t131, ptr %v194, align 4
  %t132 = load i32, ptr %v194, align 4
  %t133 = mul i32 %t132, 31
  %t134 = call i32 @"?c_65@@YAHXZ"()
  %t135 = add i32 %t133, %t134
  store i32 %t135, ptr %v194, align 4
  %t136 = load i32, ptr %v194, align 4
  %t137 = mul i32 %t136, 31
  %t138 = call i32 @"?c_70@@YAHXZ"()
  %t139 = add i32 %t137, %t138
  store i32 %t139, ptr %v194, align 4
  %t140 = load i32, ptr %v194, align 4
  %t141 = mul i32 %t140, 31
  %t142 = call i32 @"?c_71@@YAHXZ"()
  %t143 = add i32 %t141, %t142
  store i32 %t143, ptr %v194, align 4
  %t144 = load i32, ptr %v194, align 4
  %t145 = mul i32 %t144, 31
  %t146 = call i32 @"?c_72@@YAHXZ"()
  %t147 = add i32 %t145, %t146
  store i32 %t147, ptr %v194, align 4
  %t148 = load i32, ptr %v194, align 4
  %t149 = mul i32 %t148, 31
  %t150 = call i32 @"?c_73@@YAHXZ"()
  %t151 = add i32 %t149, %t150
  store i32 %t151, ptr %v194, align 4
  %t152 = load i32, ptr %v194, align 4
  %t153 = mul i32 %t152, 31
  %t154 = call i32 @"?c_74@@YAHXZ"()
  %t155 = add i32 %t153, %t154
  store i32 %t155, ptr %v194, align 4
  %t156 = load i32, ptr %v194, align 4
  %t157 = mul i32 %t156, 31
  %t158 = call i32 @"?c_75@@YAHXZ"()
  %t159 = add i32 %t157, %t158
  store i32 %t159, ptr %v194, align 4
  %t160 = load i32, ptr %v194, align 4
  %t161 = mul i32 %t160, 31
  %t162 = call i32 @"?c_80@@YAHXZ"()
  %t163 = add i32 %t161, %t162
  store i32 %t163, ptr %v194, align 4
  %t164 = load i32, ptr %v194, align 4
  %t165 = mul i32 %t164, 31
  %t166 = call i32 @"?c_81@@YAHXZ"()
  %t167 = add i32 %t165, %t166
  store i32 %t167, ptr %v194, align 4
  %t168 = load i32, ptr %v194, align 4
  %t169 = mul i32 %t168, 31
  %t170 = call i32 @"?c_82@@YAHXZ"()
  %t171 = add i32 %t169, %t170
  store i32 %t171, ptr %v194, align 4
  %t172 = load i32, ptr %v194, align 4
  %t173 = mul i32 %t172, 31
  %t174 = call i32 @"?c_83@@YAHXZ"()
  %t175 = add i32 %t173, %t174
  store i32 %t175, ptr %v194, align 4
  %t176 = load i32, ptr %v194, align 4
  %t177 = mul i32 %t176, 31
  %t178 = call i32 @"?c_84@@YAHXZ"()
  %t179 = add i32 %t177, %t178
  store i32 %t179, ptr %v194, align 4
  %t180 = load i32, ptr %v194, align 4
  %t181 = mul i32 %t180, 31
  %t182 = call i32 @"?c_85@@YAHXZ"()
  %t183 = add i32 %t181, %t182
  store i32 %t183, ptr %v194, align 4
  %t184 = load i32, ptr %v194, align 4
  %t185 = mul i32 %t184, 31
  %t186 = call i32 @"?c_90@@YAHXZ"()
  %t187 = add i32 %t185, %t186
  store i32 %t187, ptr %v194, align 4
  %t188 = load i32, ptr %v194, align 4
  %t189 = mul i32 %t188, 31
  %t190 = call i32 @"?c_91@@YAHXZ"()
  %t191 = add i32 %t189, %t190
  store i32 %t191, ptr %v194, align 4
  %t192 = load i32, ptr %v194, align 4
  %t193 = mul i32 %t192, 31
  %t194 = call i32 @"?c_92@@YAHXZ"()
  %t195 = add i32 %t193, %t194
  store i32 %t195, ptr %v194, align 4
  %t196 = load i32, ptr %v194, align 4
  %t197 = mul i32 %t196, 31
  %t198 = call i32 @"?c_93@@YAHXZ"()
  %t199 = add i32 %t197, %t198
  store i32 %t199, ptr %v194, align 4
  %t200 = load i32, ptr %v194, align 4
  %t201 = mul i32 %t200, 31
  %t202 = call i32 @"?c_94@@YAHXZ"()
  %t203 = add i32 %t201, %t202
  store i32 %t203, ptr %v194, align 4
  %t204 = load i32, ptr %v194, align 4
  %t205 = mul i32 %t204, 31
  %t206 = call i32 @"?c_95@@YAHXZ"()
  %t207 = add i32 %t205, %t206
  store i32 %t207, ptr %v194, align 4
  %t208 = load i32, ptr %v194, align 4
  %t209 = mul i32 %t208, 31
  %t210 = call i32 @"?c_1@@YAHXZ"()
  %t211 = add i32 %t209, %t210
  store i32 %t211, ptr %v194, align 4
  %t212 = load i32, ptr %v194, align 4
  %t213 = and i32 %t212, 2147483647
  ret i32 %t213
}

define linkonce_odr dso_local ptr @"??$?0_N@B1@@QEAA@V?$initializer_list@_N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 %t2, 1
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v25, align 8
  %t7 = call i64 @"?size@?$initializer_list@_N@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0_N@B1@@QEAA@V?$initializer_list@_N@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 %t2, 4
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v25, align 8
  %t7 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0H@B1@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@UF1@@@@YAHUF1@@@Z"(i32 %a0) comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$take@UF1@@@@YAHUF1@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0N@B1@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 %t2, 8
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v25, align 8
  %t7 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0N@B1@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@UF1@@@@YAHAEBUF1@@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ref@UF1@@@@YAHAEBUF1@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0D@B1@@QEAA@V?$initializer_list@D@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 10 to i64
  %t3 = mul i64 %t2, 1
  %t4 = sext i32 100 to i64
  %t5 = add i64 %t4, %t3
  %t6 = load ptr, ptr %v25, align 8
  %t7 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %t6)
  %t8 = trunc i64 %t7 to i32
  %t9 = sext i32 %t8 to i64
  %t10 = add i64 %t5, %t9
  %t11 = trunc i64 %t10 to i32
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0D@B1@@QEAA@V?$initializer_list@D@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@UF2@@@@YAHUF2@@@Z"(i32 %a0) comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$take@UF2@@@@YAHUF2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@UF2@@@@YAHAEBUF2@@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ref@UF2@@@@YAHAEBUF2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@UF3@@@@YAHUF3@@@Z"(i32 %a0) comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$take@UF3@@@@YAHUF3@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F3@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B1@@QEAA@HH@Z"(ptr %t0, i32 3, i32 4)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 8, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0F3@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@UF3@@@@YAHAEBUF3@@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ref@UF3@@@@YAHAEBUF3@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B4@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v51, align 8
  %t3 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 20, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0B4@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@UF4@@@@YAHUF4@@@Z"(i32 %a0) comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$take@UF4@@@@YAHUF4@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B4@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B4@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B5@@QEAA@PEAH@Z"(ptr %t0, ptr null)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v79, align 8
  %t4 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t3)
  %t5 = trunc i64 %t4 to i32
  %t6 = add nsw i32 30, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0F5@@QEAA@AEBV?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@UF5@@@@YAHUF5@@@Z"(i32 %a0) comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$take@UF5@@@@YAHUF5@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@UF5@@@@YAHAEBUF5@@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ref@UF5@@@@YAHAEBUF5@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B5@@QEAA@PEAH@Z"(ptr %t0, ptr null)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v86, align 8
  %t4 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t3)
  %t5 = trunc i64 %t4 to i32
  %t6 = add nsw i32 30, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$F6@$00@@QEAA@AEBV?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$F6@$00@@@@YAHU?$F6@$00@@@Z"(i32 %a0) comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$take@U?$F6@$00@@@@YAHU?$F6@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@U?$F6@$00@@@@YAHAEBU?$F6@$00@@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ref@U?$F6@$00@@@@YAHAEBU?$F6@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@U?$F7@$00@@@@YAHU?$F7@$00@@@Z"(i32 %a0) comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$take@U?$F7@$00@@@@YAHU?$F7@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@U?$F7@$00@@@@YAHAEBU?$F7@$00@@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ref@U?$F7@$00@@@@YAHAEBU?$F7@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$take@UB4@@@@YAHUB4@@@Z"(i32 %a0) comdat {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  ret i32 %t0
}

$"??$take@UB4@@@@YAHUB4@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@UB4@@@@YAHAEBUB4@@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ref@UB4@@@@YAHAEBUB4@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ref@UF4@@@@YAHAEBUF4@@@Z"(ptr %a0) comdat {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$ref@UF4@@@@YAHAEBUF4@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@_N@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@_N@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@N@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@D@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"??0B1@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B1@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B5@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v70, align 8
  %t3 = icmp ne ptr %t2, null
  %t4 = zext i1 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0B5@@QEAA@PEAH@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

