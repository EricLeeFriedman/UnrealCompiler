target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?v@@3HA" = dso_local global i32 7, align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?one@@3US@@A", i8 0, i64 24, i1 false)
  store i32 4, ptr @"?one@@3US@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?one@@3US@@A", i64 8
  store i32 5, ptr @"?$RT1@one@@3US@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@one@@3US@@A", i64 4
  store i32 6, ptr %t1, align 4
  store ptr @"?$RT1@one@@3US@@A", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = getelementptr inbounds i8, ptr @"?$RT1@one@@3US@@A", i64 8
  store ptr %t3, ptr %t2, align 8
  ret void
}

@"?one@@3US@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?dyn@@3US@@A", i8 0, i64 24, i1 false)
  store i32 4, ptr @"?dyn@@3US@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?dyn@@3US@@A", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 5)
  store i32 %t1, ptr @"?$RT1@dyn@@3US@@A", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@dyn@@3US@@A", i64 4
  %t3 = load i32, ptr @"?v@@3HA", align 4
  store i32 %t3, ptr %t2, align 4
  store ptr @"?$RT1@dyn@@3US@@A", ptr %t0, align 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = getelementptr inbounds i8, ptr @"?$RT1@dyn@@3US@@A", i64 8
  store ptr %t5, ptr %t4, align 8
  ret void
}

@"?dyn@@3US@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?arr@@3PAUS@@A", i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?arr@@3PAUS@@A", i8 0, i64 24, i1 false)
  store i32 4, ptr @"?arr@@3PAUS@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAUS@@A", i64 8
  store i32 5, ptr @"?$RT1@arr@@3PAUS@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@arr@@3PAUS@@A", i64 4
  store i32 6, ptr %t1, align 4
  store ptr @"?$RT1@arr@@3PAUS@@A", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = getelementptr inbounds i8, ptr @"?$RT1@arr@@3PAUS@@A", i64 8
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr @"?arr@@3PAUS@@A", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 24, i1 false)
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t6, ptr @"?$RT2@arr@@3PAUS@@A", align 4
  store ptr @"?$RT2@arr@@3PAUS@@A", ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  %t8 = getelementptr inbounds i8, ptr @"?$RT2@arr@@3PAUS@@A", i64 4
  store ptr %t8, ptr %t7, align 8
  ret void
}

@"?arr@@3PAUS@@A" = dso_local global [48 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?$RT1@ls@@3V?$initializer_list@US@@@std@@A", i8 0, i64 24, i1 false)
  store i32 1, ptr @"?$RT1@ls@@3V?$initializer_list@US@@@std@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@ls@@3V?$initializer_list@US@@@std@@A", i64 8
  store i32 2, ptr @"?$RT2@ls@@3V?$initializer_list@US@@@std@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?$RT2@ls@@3V?$initializer_list@US@@@std@@A", i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t2, ptr %t1, align 4
  store ptr @"?$RT2@ls@@3V?$initializer_list@US@@@std@@A", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT2@ls@@3V?$initializer_list@US@@@std@@A", i64 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr @"?$RT1@ls@@3V?$initializer_list@US@@@std@@A", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t5, i8 0, i64 24, i1 false)
  store i32 4, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 5, ptr @"?$RT3@ls@@3V?$initializer_list@US@@@std@@A", align 4
  store ptr @"?$RT3@ls@@3V?$initializer_list@US@@@std@@A", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = getelementptr inbounds i8, ptr @"?$RT3@ls@@3V?$initializer_list@US@@@std@@A", i64 4
  store ptr %t8, ptr %t7, align 8
  store ptr @"?$RT1@ls@@3V?$initializer_list@US@@@std@@A", ptr @"?ls@@3V?$initializer_list@US@@@std@@A", align 8
  %t9 = getelementptr inbounds i8, ptr @"?ls@@3V?$initializer_list@US@@@std@@A", i64 8
  %t10 = getelementptr inbounds i8, ptr @"?$RT1@ls@@3V?$initializer_list@US@@@std@@A", i64 48
  store ptr %t10, ptr %t9, align 8
  ret void
}

@"?ls@@3V?$initializer_list@US@@@std@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?nest@@3UD@@A", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?nest@@3UD@@A", i8 0, i64 24, i1 false)
  store i32 1, ptr @"?nest@@3UD@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?nest@@3UD@@A", i64 8
  store i32 2, ptr @"?$RT1@nest@@3UD@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@nest@@3UD@@A", i64 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t2, ptr %t1, align 4
  store ptr @"?$RT1@nest@@3UD@@A", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@nest@@3UD@@A", i64 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr @"?nest@@3UD@@A", i64 24
  store i32 9, ptr %t5, align 4
  ret void
}

@"?nest@@3UD@@A" = dso_local global [32 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?based@@3UB@@A", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?based@@3UB@@A", i8 0, i64 24, i1 false)
  store i32 1, ptr @"?based@@3UB@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?based@@3UB@@A", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr @"?$RT1@based@@3UB@@A", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@based@@3UB@@A", i64 4
  store i32 3, ptr %t2, align 4
  store ptr @"?$RT1@based@@3UB@@A", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@based@@3UB@@A", i64 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr @"?based@@3UB@@A", i64 24
  store i32 5, ptr %t5, align 4
  ret void
}

@"?based@@3UB@@A" = dso_local global [32 x i8] zeroinitializer, align 8

define internal void @"global.init.6"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?cs@@3US@@B", i8 0, i64 24, i1 false)
  store i32 4, ptr @"?cs@@3US@@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?cs@@3US@@B", i64 8
  store i32 5, ptr @"?$RT1@cs@@3US@@B", align 4
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@cs@@3US@@B", i64 4
  store i32 6, ptr %t1, align 4
  store ptr @"?$RT1@cs@@3US@@B", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = getelementptr inbounds i8, ptr @"?$RT1@cs@@3US@@B", i64 8
  store ptr %t3, ptr %t2, align 8
  ret void
}

@"?cs@@3US@@B" = internal global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.7"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?ks@@3US@@B", i8 0, i64 24, i1 false)
  store i32 3, ptr @"?ks@@3US@@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?ks@@3US@@B", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t1, ptr @"?$RT1@ks@@3US@@B", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@ks@@3US@@B", i64 4
  store i32 1, ptr %t2, align 4
  store ptr @"?$RT1@ks@@3US@@B", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@ks@@3US@@B", i64 8
  store ptr %t4, ptr %t3, align 8
  ret void
}

@"?ks@@3US@@B" = internal global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.9"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?held@H@@2US@@A", i8 0, i64 24, i1 false)
  store i32 1, ptr @"?held@H@@2US@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?held@H@@2US@@A", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t1, ptr @"?$RT1@held@H@@2US@@A", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@held@H@@2US@@A", i64 4
  store i32 1, ptr %t2, align 4
  store ptr @"?$RT1@held@H@@2US@@A", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@held@H@@2US@@A", i64 8
  store ptr %t4, ptr %t3, align 8
  ret void
}

@"?held@H@@2US@@A" = dso_local global [24 x i8] zeroinitializer, align 8

@"?live@E@@2HA" = dso_local global i32 0, align 4

define internal void @"global.init.10"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?se@@3USE@@A", i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr @"?$RT1@se@@3USE@@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@se@@3USE@@A", i64 4
  %t2 = call ptr @"??0E@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"?$RT1@se@@3USE@@A", ptr @"?se@@3USE@@A", align 8
  %t4 = getelementptr inbounds i8, ptr @"?se@@3USE@@A", i64 8
  %t5 = getelementptr inbounds i8, ptr @"?$RT1@se@@3USE@@A", i64 8
  store ptr %t5, ptr %t4, align 8
  ret void
}

@"?se@@3USE@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.11"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?rr@@3URR@@A", i8 0, i64 8, i1 false)
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?$RT2@rr@@3URR@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?$RT2@rr@@3URR@@A", i64 4
  store i32 2, ptr %t1, align 4
  store ptr @"?$RT2@rr@@3URR@@A", ptr @"?$RT1@rr@@3URR@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@rr@@3URR@@A", i64 8
  %t3 = getelementptr inbounds i8, ptr @"?$RT2@rr@@3URR@@A", i64 8
  store ptr %t3, ptr %t2, align 8
  store ptr @"?$RT1@rr@@3URR@@A", ptr @"?rr@@3URR@@A", align 8
  ret void
}

@"?rr@@3URR@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.12"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?pp@@3UP@@A", i8 0, i64 32, i1 false)
  store ptr @.str.0, ptr @"?$RT1@pp@@3UP@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@pp@@3UP@@A", i64 8
  store ptr @.str.1, ptr %t0, align 8
  store ptr @"?$RT1@pp@@3UP@@A", ptr @"?pp@@3UP@@A", align 8
  %t1 = getelementptr inbounds i8, ptr @"?pp@@3UP@@A", i64 8
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@pp@@3UP@@A", i64 16
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr @"?pp@@3UP@@A", i64 16
  %t4 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t4, ptr @"?$RT3@pp@@3UP@@A", align 4
  store ptr @"?$RT3@pp@@3UP@@A", ptr @"?$RT2@pp@@3UP@@A", align 8
  %t5 = getelementptr inbounds i8, ptr @"?$RT2@pp@@3UP@@A", i64 8
  %t6 = getelementptr inbounds i8, ptr @"?$RT3@pp@@3UP@@A", i64 4
  store ptr %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr @"?$RT2@pp@@3UP@@A", i64 16
  store i32 2, ptr @"?$RT4@pp@@3UP@@A", align 4
  %t8 = getelementptr inbounds i8, ptr @"?$RT4@pp@@3UP@@A", i64 4
  store i32 3, ptr %t8, align 4
  store ptr @"?$RT4@pp@@3UP@@A", ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  %t10 = getelementptr inbounds i8, ptr @"?$RT4@pp@@3UP@@A", i64 8
  store ptr %t10, ptr %t9, align 8
  store ptr @"?$RT2@pp@@3UP@@A", ptr %t3, align 8
  %t11 = getelementptr inbounds i8, ptr %t3, i64 8
  %t12 = getelementptr inbounds i8, ptr @"?$RT2@pp@@3UP@@A", i64 32
  store ptr %t12, ptr %t11, align 8
  ret void
}

@"?pp@@3UP@@A" = dso_local global [32 x i8] zeroinitializer, align 8

define internal void @"global.init.13"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?$RT1@ref@@3AEBUS@@EB", i8 0, i64 24, i1 false)
  store i32 4, ptr @"?$RT1@ref@@3AEBUS@@EB", align 4
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@ref@@3AEBUS@@EB", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 5)
  store i32 %t1, ptr @"?$RT2@ref@@3AEBUS@@EB", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT2@ref@@3AEBUS@@EB", i64 4
  store i32 6, ptr %t2, align 4
  store ptr @"?$RT2@ref@@3AEBUS@@EB", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT2@ref@@3AEBUS@@EB", i64 8
  store ptr %t4, ptr %t3, align 8
  store ptr @"?$RT1@ref@@3AEBUS@@EB", ptr @"?ref@@3AEBUS@@EB", align 8
  ret void
}

@"?$RT1@ref@@3AEBUS@@EB" = internal global [24 x i8] zeroinitializer, align 8

@"?ref@@3AEBUS@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.14"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?$RT1@ref2@@3AEBUS@@EB", i8 0, i64 24, i1 false)
  store i32 4, ptr @"?$RT1@ref2@@3AEBUS@@EB", align 4
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@ref2@@3AEBUS@@EB", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 5)
  store i32 %t1, ptr @"?$RT2@ref2@@3AEBUS@@EB", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT2@ref2@@3AEBUS@@EB", i64 4
  store i32 7, ptr %t2, align 4
  store ptr @"?$RT2@ref2@@3AEBUS@@EB", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT2@ref2@@3AEBUS@@EB", i64 8
  store ptr %t4, ptr %t3, align 8
  store ptr @"?$RT1@ref2@@3AEBUS@@EB", ptr @"?ref2@@3AEBUS@@EB", align 8
  ret void
}

@"?$RT1@ref2@@3AEBUS@@EB" = internal global [24 x i8] zeroinitializer, align 8

@"?ref2@@3AEBUS@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.15"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 @"?hv2@@3UHW@@A", i8 0, i64 32, i1 false)
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m1, i32 4)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0E@@QEAA@H@Z"(ptr %t1, i32 5)
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0Vec2@@QEAA@V?$initializer_list@UE@@@std@@@Z"(ptr @"?hv2@@3UHW@@A", ptr %m2)
  %t6 = getelementptr inbounds i8, ptr @"?hv2@@3UHW@@A", i64 8
  %t7 = call i32 @"?f@@YAHH@Z"(i32 8)
  store i32 %t7, ptr @"?$RT1@hv2@@3UHW@@A", align 4
  %t8 = getelementptr inbounds i8, ptr @"?$RT1@hv2@@3UHW@@A", i64 4
  store i32 9, ptr %t8, align 4
  store ptr @"?$RT1@hv2@@3UHW@@A", ptr %t6, align 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 8
  %t10 = getelementptr inbounds i8, ptr @"?$RT1@hv2@@3UHW@@A", i64 8
  store ptr %t10, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr @"?hv2@@3UHW@@A", i64 24
  %t12 = load i32, ptr @"?live@E@@2HA", align 4
  store i32 %t12, ptr %t11, align 4
  call void @"??1E@@QEAA@XZ"(ptr %t1)
  call void @"??1E@@QEAA@XZ"(ptr %m1)
  ret void
}

@"?hv2@@3UHW@@A" = dso_local global [32 x i8] zeroinitializer, align 8

define dso_local i32 @"?sum@@YAHAEBUS@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v32 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v34, align 4
  %t2 = load ptr, ptr %v32, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t4, ptr %m0, align 8
  %t5 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v35, align 4
  %t11 = load i32, ptr %v34, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr %v35, align 4
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v34, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store ptr %t16, ptr %m0, align 8
  br label %L1
L4:
  %t17 = load i32, ptr %v34, align 4
  ret i32 %t17
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  ret i32 %t0
}

define dso_local void @"?smash@@YAXXZ"() {
L0:
  %v40 = alloca [64 x i32], align 4
  %v41 = alloca i32, align 4
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v41, align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v41, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v40, i64 %t4
  store atomic volatile i32 99, ptr %t5 release, align 4
  br label %L3
L3:
  %t6 = load i32, ptr %v41, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v41, align 4
  br label %L1
L4:
  ret void
}

define dso_local i32 @"t0"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?one@@3US@@A")
  %t1 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?dyn@@3US@@A")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"t1"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 24
  %t2 = getelementptr inbounds i8, ptr @"?arr@@3PAUS@@A", i64 %t1
  %t3 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t2)
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 24
  %t6 = getelementptr inbounds i8, ptr @"?arr@@3PAUS@@A", i64 %t5
  %t7 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t6)
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define dso_local i32 @"t2"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v112 = alloca i32, align 4
  %v113 = alloca ptr, align 8
  call void @"?smash@@YAXXZ"()
  store i32 0, ptr %v112, align 4
  %t0 = call ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr @"?ls@@3V?$initializer_list@US@@@std@@A")
  store ptr %t0, ptr %m0, align 8
  %t1 = call ptr @"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr @"?ls@@3V?$initializer_list@US@@@std@@A")
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v113, align 8
  %t6 = load i32, ptr %v112, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v113, align 8
  %t9 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t8)
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v112, align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 24
  store ptr %t12, ptr %m0, align 8
  br label %L1
L4:
  %t13 = load i32, ptr %v112, align 4
  ret i32 %t13
}

define dso_local i32 @"t3"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?nest@@3UD@@A")
  %t1 = getelementptr inbounds i8, ptr @"?nest@@3UD@@A", i64 24
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"t4"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?based@@3UB@@A")
  %t1 = getelementptr inbounds i8, ptr @"?based@@3UB@@A", i64 24
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"t6"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?cs@@3US@@B")
  %t1 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?ks@@3US@@B")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"t7"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?held@H@@2US@@A")
  %t1 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?inl@H@@2US@@A")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"t8"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?held@?$TH@H@@2US@@A")
  %t1 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"??$vt@$02@@3US@@A")
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"t9"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr @"?se@@3USE@@A")
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr @"?se@@3USE@@A")
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  %t12 = load i32, ptr @"?live@E@@2HA", align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define dso_local i32 @"t10"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = load ptr, ptr @"?rr@@3URR@@A", align 8
  %t1 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t0)
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr @"?rr@@3URR@@A", align 8
  %t8 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t7)
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t6, %t12
  ret i32 %t13
}

define dso_local i32 @"t11"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = call ptr @"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr @"?pp@@3UP@@A")
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr @"?pp@@3UP@@A", i64 16
  %t9 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t8)
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 16
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t12)
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = sext i8 %t7 to i32
  %t19 = add nsw i32 %t18, %t17
  %t20 = getelementptr inbounds i8, ptr @"?pp@@3UP@@A", i64 16
  %t21 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t20)
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 16
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t24)
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 1000
  %t31 = add nsw i32 %t19, %t30
  ret i32 %t31
}

define dso_local i32 @"t12"() {
L0:
  %v130 = alloca ptr, align 8
  %t0 = call ptr @"?loc@@YAAEAUS@@H@Z"(i32 3)
  store ptr %t0, ptr %v130, align 8
  call void @"?smash@@YAXXZ"()
  %t1 = load ptr, ptr %v130, align 8
  %t2 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"t14"() {
L0:
  %v132 = alloca ptr, align 8
  %t0 = call ptr @"?locc@@YAAEBUS@@XZ"()
  store ptr %t0, ptr %v132, align 8
  call void @"?smash@@YAXXZ"()
  %t1 = load ptr, ptr %v132, align 8
  %t2 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t1)
  ret i32 %t2
}

define dso_local i32 @"t15"() {
L0:
  %v134 = alloca ptr, align 8
  %t0 = call ptr @"?arrl@@YAPEAUS@@XZ"()
  store ptr %t0, ptr %v134, align 8
  call void @"?smash@@YAXXZ"()
  %t1 = load ptr, ptr %v134, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 24
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v134, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 24
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t10)
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

define dso_local i32 @"t16"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v136 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v136, i8 0, i64 24, i1 false)
  store i32 1, ptr %v136, align 4
  %t0 = getelementptr inbounds i8, ptr %v136, i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t2, align 4
  store ptr %m0, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t4, ptr %t3, align 8
  call void @"?smash@@YAXXZ"()
  %t5 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %v136)
  ret i32 %t5
}

define dso_local i32 @"t17"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v138 = alloca i32, align 4
  %v139 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v139, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = call ptr @"??0E@@QEAA@H@Z"(ptr %t1, i32 2)
  store ptr %m0, ptr %v139, align 8
  %t3 = getelementptr inbounds i8, ptr %v139, i64 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load i32, ptr @"?live@E@@2HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %v139)
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t6, %t11
  store i32 %t12, ptr %v138, align 4
  call void @"??1E@@QEAA@XZ"(ptr %t1)
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  %t13 = load i32, ptr %v138, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load i32, ptr @"?live@E@@2HA", align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define dso_local i32 @"t18"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v141 = alloca [2 x [24 x i8]], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v141, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v141, i8 0, i64 24, i1 false)
  store i32 1, ptr %v141, align 4
  %t0 = getelementptr inbounds i8, ptr %v141, i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t2, align 4
  store ptr %m0, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %v141, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t5, i8 0, i64 24, i1 false)
  store i32 2, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 4, ptr %m1, align 4
  store ptr %m1, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t8, ptr %t7, align 8
  call void @"?smash@@YAXXZ"()
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 24
  %t11 = getelementptr inbounds i8, ptr %v141, i64 %t10
  %t12 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t11)
  %t13 = mul nsw i32 %t12, 100
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 24
  %t16 = getelementptr inbounds i8, ptr %v141, i64 %t15
  %t17 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t16)
  %t18 = add nsw i32 %t13, %t17
  ret i32 %t18
}

define dso_local i32 @"t20"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v143 = alloca i32, align 4
  %v144 = alloca i32, align 4
  %v145 = alloca [24 x i8], align 8
  store i32 0, ptr %v143, align 4
  store i32 0, ptr %v144, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v144, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  call void @llvm.memset.p0.i64(ptr align 8 %v145, i8 0, i64 24, i1 false)
  %t2 = load i32, ptr %v144, align 4
  store i32 %t2, ptr %v145, align 4
  %t3 = getelementptr inbounds i8, ptr %v145, i64 8
  %t4 = load i32, ptr %v144, align 4
  %t5 = call i32 @"?f@@YAHH@Z"(i32 %t4)
  store i32 %t5, ptr %m0, align 4
  store ptr %m0, ptr %t3, align 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 4
  store ptr %t7, ptr %t6, align 8
  %t8 = load i32, ptr %v143, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %v145)
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v143, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v144, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v144, align 4
  br label %L1
L4:
  %t14 = load i32, ptr %v143, align 4
  ret i32 %t14
}

define dso_local i32 @"t21"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %v147 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 3, ptr %t2, align 4
  store ptr %m1, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t4, ptr %t3, align 8
  store ptr %m0, ptr %v147, align 8
  call void @"?smash@@YAXXZ"()
  %t5 = load ptr, ptr %v147, align 8
  %t6 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"t22"() {
L0:
  %t0 = load atomic i32, ptr @"static.149.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.149.0.guard")
  %t4 = load atomic i32, ptr @"static.149.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v149 = getelementptr inbounds i8, ptr @"static.149.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.149.0.rt1", i8 0, i64 24, i1 false)
  store i32 4, ptr @"static.149.0.rt1", align 4
  %t6 = getelementptr inbounds i8, ptr @"static.149.0.rt1", i64 8
  %t7 = call i32 @"?f@@YAHH@Z"(i32 5)
  store i32 %t7, ptr @"static.149.0.rt2", align 4
  %t8 = getelementptr inbounds i8, ptr @"static.149.0.rt2", i64 4
  store i32 6, ptr %t8, align 4
  store ptr @"static.149.0.rt2", ptr %t6, align 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 8
  %t10 = getelementptr inbounds i8, ptr @"static.149.0.rt2", i64 8
  store ptr %t10, ptr %t9, align 8
  store ptr @"static.149.0.rt1", ptr %v149, align 8
  call void @_Init_thread_footer(ptr @"static.149.0.guard")
  br label %L3
L3:
  call void @"?smash@@YAXXZ"()
  %t11 = load ptr, ptr @"static.149.0", align 8
  %t12 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t11)
  %t13 = load ptr, ptr @"?ref@@3AEBUS@@EB", align 8
  %t14 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t13)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define dso_local i32 @"t23"() {
L0:
  %t0 = load atomic i32, ptr @"static.151.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.151.1.guard")
  %t4 = load atomic i32, ptr @"static.151.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v151 = getelementptr inbounds i8, ptr @"static.151.1", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.151.1.rt1", i8 0, i64 24, i1 false)
  store i32 4, ptr @"static.151.1.rt1", align 4
  %t6 = getelementptr inbounds i8, ptr @"static.151.1.rt1", i64 8
  %t7 = call i32 @"?f@@YAHH@Z"(i32 5)
  store i32 %t7, ptr @"static.151.1.rt2", align 4
  %t8 = getelementptr inbounds i8, ptr @"static.151.1.rt2", i64 4
  store i32 6, ptr %t8, align 4
  store ptr @"static.151.1.rt2", ptr %t6, align 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 8
  %t10 = getelementptr inbounds i8, ptr @"static.151.1.rt2", i64 8
  store ptr %t10, ptr %t9, align 8
  store ptr @"static.151.1.rt1", ptr %v151, align 8
  call void @_Init_thread_footer(ptr @"static.151.1.guard")
  br label %L3
L3:
  call void @"?smash@@YAXXZ"()
  %t11 = load ptr, ptr @"static.151.1", align 8
  %t12 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t11)
  %t13 = load ptr, ptr @"?ref2@@3AEBUS@@EB", align 8
  %t14 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t13)
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define dso_local i32 @"t25"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = load i32, ptr @"?hv2@@3UHW@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?hv2@@3UHW@@A", i64 8
  %t2 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t1)
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t0, %t7
  %t9 = getelementptr inbounds i8, ptr @"?hv2@@3UHW@@A", i64 24
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"t26"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v154 = alloca i32, align 4
  %v155 = alloca [2 x [16 x i8]], align 8
  %t0 = load i32, ptr @"?live@E@@2HA", align 4
  store i32 %t0, ptr %v154, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v155, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v155, i8 0, i64 16, i1 false)
  %t1 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 1)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = call ptr @"??0E@@QEAA@H@Z"(ptr %t2, i32 2)
  store ptr %m0, ptr %v155, align 8
  %t4 = getelementptr inbounds i8, ptr %v155, i64 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %v155, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t6, i8 0, i64 16, i1 false)
  %t7 = call ptr @"??0E@@QEAA@H@Z"(ptr %m1, i32 3)
  store ptr %m1, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t6, i64 8
  %t9 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t9, ptr %t8, align 8
  call void @"?smash@@YAXXZ"()
  %t10 = load i32, ptr @"?live@E@@2HA", align 4
  %t11 = load i32, ptr %v154, align 4
  %t12 = sub nsw i32 %t10, %t11
  %t13 = mul nsw i32 %t12, 100
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 16
  %t16 = getelementptr inbounds i8, ptr %v155, i64 %t15
  %t17 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %t16)
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t13, %t22
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 16
  %t26 = getelementptr inbounds i8, ptr %v155, i64 %t25
  %t27 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %t26)
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t23, %t28
  store i32 %t29, ptr %v154, align 4
  call void @"??1E@@QEAA@XZ"(ptr %m1)
  call void @"??1E@@QEAA@XZ"(ptr %t2)
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  %t30 = load i32, ptr %v154, align 4
  %t31 = mul nsw i32 %t30, 100
  %t32 = load i32, ptr @"?live@E@@2HA", align 4
  %t33 = add nsw i32 %t31, %t32
  ret i32 %t33
}

define dso_local i32 @"t27"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %v157 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 5)
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 6, ptr %t2, align 4
  store ptr %m1, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t4, ptr %t3, align 8
  store ptr %m0, ptr %v157, align 8
  call void @"?smash@@YAXXZ"()
  %t5 = load ptr, ptr %v157, align 8
  %t6 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"t28"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %v159 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 5)
  store i32 %t1, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 6, ptr %t2, align 4
  store ptr %m1, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t4, ptr %t3, align 8
  store ptr %m0, ptr %v159, align 8
  call void @"?smash@@YAXXZ"()
  %t5 = load ptr, ptr %v159, align 8
  %t6 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"t29"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %v161 = alloca i32, align 4
  %v162 = alloca ptr, align 8
  %t0 = load i32, ptr @"?live@E@@2HA", align 4
  store i32 %t0, ptr %v161, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t1 = call ptr @"??0E@@QEAA@H@Z"(ptr %m1, i32 1)
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = call ptr @"??0E@@QEAA@H@Z"(ptr %t2, i32 2)
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t5, ptr %t4, align 8
  store ptr %m0, ptr %v162, align 8
  call void @"?smash@@YAXXZ"()
  %t6 = load i32, ptr @"?live@E@@2HA", align 4
  %t7 = load i32, ptr %v161, align 4
  %t8 = sub nsw i32 %t6, %t7
  %t9 = mul nsw i32 %t8, 100
  %t10 = load ptr, ptr %v162, align 8
  %t11 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %t10)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t9, %t15
  store i32 %t16, ptr %v161, align 4
  call void @"??1E@@QEAA@XZ"(ptr %t2)
  call void @"??1E@@QEAA@XZ"(ptr %m1)
  %t17 = load i32, ptr %v161, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load i32, ptr @"?live@E@@2HA", align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define dso_local i32 @"t30"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %v164 = alloca i32, align 4
  %v165 = alloca ptr, align 8
  %t0 = load i32, ptr @"?live@E@@2HA", align 4
  store i32 %t0, ptr %v164, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t1 = call ptr @"??0E@@QEAA@H@Z"(ptr %m1, i32 1)
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = call ptr @"??0E@@QEAA@H@Z"(ptr %t2, i32 2)
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t5, ptr %t4, align 8
  store ptr %m0, ptr %v165, align 8
  call void @"?smash@@YAXXZ"()
  %t6 = load i32, ptr @"?live@E@@2HA", align 4
  %t7 = load i32, ptr %v164, align 4
  %t8 = sub nsw i32 %t6, %t7
  %t9 = mul nsw i32 %t8, 100
  %t10 = load ptr, ptr %v165, align 8
  %t11 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %t10)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t9, %t15
  store i32 %t16, ptr %v164, align 4
  call void @"??1E@@QEAA@XZ"(ptr %t2)
  call void @"??1E@@QEAA@XZ"(ptr %m1)
  %t17 = load i32, ptr %v164, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load i32, ptr @"?live@E@@2HA", align 4
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define dso_local i32 @"t31"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v167 = alloca i32, align 4
  %v168 = alloca [24 x i8], align 8
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t0, ptr %v167, align 4
  %t1 = load i32, ptr %v167, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 8 %v168, i8 0, i64 24, i1 false)
  store i32 1, ptr %v168, align 4
  %t3 = getelementptr inbounds i8, ptr %v168, i64 8
  %t4 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t4, ptr %m0, align 4
  store ptr %m0, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 4
  store ptr %t6, ptr %t5, align 8
  br label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 8 %v168, i8 0, i64 24, i1 false)
  store i32 2, ptr %v168, align 4
  %t7 = getelementptr inbounds i8, ptr %v168, i64 8
  %t8 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t8, ptr %m1, align 4
  store ptr %m1, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t7, i64 8
  %t10 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t10, ptr %t9, align 8
  br label %L3
L3:
  call void @"?smash@@YAXXZ"()
  %t11 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %v168)
  ret i32 %t11
}

define dso_local i32 @"t32"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %v170 = alloca i32, align 4
  %v171 = alloca [32 x i8], align 8
  %t0 = load i32, ptr @"?live@E@@2HA", align 4
  store i32 %t0, ptr %v170, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v171, i8 0, i64 32, i1 false)
  %t1 = call ptr @"??0E@@QEAA@H@Z"(ptr %m1, i32 4)
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  %t3 = call ptr @"??0E@@QEAA@H@Z"(ptr %t2, i32 5)
  store ptr %m1, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t5, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0Vec2@@QEAA@V?$initializer_list@UE@@@std@@@Z"(ptr %v171, ptr %m2)
  %t7 = getelementptr inbounds i8, ptr %v171, i64 8
  %t8 = call i32 @"?f@@YAHH@Z"(i32 8)
  store i32 %t8, ptr %m3, align 4
  %t9 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 9, ptr %t9, align 4
  store ptr %m3, ptr %t7, align 8
  %t10 = getelementptr inbounds i8, ptr %t7, i64 8
  %t11 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %t11, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %v171, i64 24
  %t13 = load i32, ptr @"?live@E@@2HA", align 4
  store i32 %t13, ptr %t12, align 4
  call void @"??1E@@QEAA@XZ"(ptr %t2)
  call void @"??1E@@QEAA@XZ"(ptr %m1)
  %t14 = getelementptr inbounds i8, ptr %v171, i64 24
  %t15 = load i32, ptr %t14, align 4
  %t16 = load i32, ptr %v170, align 4
  %t17 = sub nsw i32 %t15, %t16
  ret i32 %t17
}

define dso_local i32 @"t33"() {
L0:
  %v173 = alloca i32, align 4
  %t0 = load i32, ptr @"?live@E@@2HA", align 4
  store i32 %t0, ptr %v173, align 4
  %t1 = load atomic i32, ptr @"static.174.2.guard" unordered, align 4
  %t2 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  br i1 %t4, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.174.2.guard")
  %t5 = load atomic i32, ptr @"static.174.2.guard" unordered, align 4
  %t6 = icmp eq i32 %t5, -1
  br i1 %t6, label %L2, label %L3
L2:
  %v174 = getelementptr inbounds i8, ptr @"static.174.2", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v174, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v174, i8 0, i64 16, i1 false)
  %t7 = call ptr @"??0E@@QEAA@H@Z"(ptr @"static.174.2.rt1", i32 1)
  %t8 = getelementptr inbounds i8, ptr @"static.174.2.rt1", i64 4
  %t9 = call ptr @"??0E@@QEAA@H@Z"(ptr %t8, i32 2)
  %t10 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"static.174.2.rt1", ptr %v174, align 8
  %t11 = getelementptr inbounds i8, ptr %v174, i64 8
  %t12 = getelementptr inbounds i8, ptr @"static.174.2.rt1", i64 8
  store ptr %t12, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %v174, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t13, i8 0, i64 16, i1 false)
  %t14 = call ptr @"??0E@@QEAA@H@Z"(ptr @"static.174.2.rt2", i32 3)
  %t15 = call i32 @atexit(ptr @"static.end.2")
  store ptr @"static.174.2.rt2", ptr %t13, align 8
  %t16 = getelementptr inbounds i8, ptr %t13, i64 8
  %t17 = getelementptr inbounds i8, ptr @"static.174.2.rt2", i64 4
  store ptr %t17, ptr %t16, align 8
  call void @_Init_thread_footer(ptr @"static.174.2.guard")
  br label %L3
L3:
  call void @"?smash@@YAXXZ"()
  %t18 = load i32, ptr @"?live@E@@2HA", align 4
  %t19 = load i32, ptr %v173, align 4
  %t20 = sub nsw i32 %t18, %t19
  %t21 = mul nsw i32 %t20, 100
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 16
  %t24 = getelementptr inbounds i8, ptr @"static.174.2", i64 %t23
  %t25 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %t24)
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = add nsw i32 %t21, %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 16
  %t34 = getelementptr inbounds i8, ptr @"static.174.2", i64 %t33
  %t35 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %t34)
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t31, %t36
  store i32 %t37, ptr %v173, align 4
  %t38 = load i32, ptr %v173, align 4
  %t39 = mul nsw i32 %t38, 100
  %t40 = load i32, ptr @"?live@E@@2HA", align 4
  %t41 = add nsw i32 %t39, %t40
  ret i32 %t41
}

define dso_local i32 @"t34"() {
L0:
  %m0 = alloca [48 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v176 = alloca [16 x i8], align 8
  %v177 = alloca i32, align 4
  %v178 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr %m1, align 4
  store ptr %m1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 24, i1 false)
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 4, ptr %m2, align 4
  store ptr %m2, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t7, ptr %t6, align 8
  store ptr %m0, ptr %v176, align 8
  %t8 = getelementptr inbounds i8, ptr %v176, i64 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 48
  store ptr %t9, ptr %t8, align 8
  call void @"?smash@@YAXXZ"()
  store i32 0, ptr %v177, align 4
  %t10 = call ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %v176)
  store ptr %t10, ptr %m3, align 8
  %t11 = call ptr @"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %v176)
  store ptr %t11, ptr %m4, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m3, align 8
  %t13 = load ptr, ptr %m4, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m3, align 8
  store ptr %t15, ptr %v178, align 8
  %t16 = load i32, ptr %v177, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = load ptr, ptr %v178, align 8
  %t19 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t18)
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr %v177, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %m3, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 24
  store ptr %t22, ptr %m3, align 8
  br label %L1
L4:
  %t23 = load i32, ptr %v177, align 4
  ret i32 %t23
}

define dso_local i32 @"t35"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v181 = alloca i32, align 4
  %v182 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"static.180.3.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.180.3.guard")
  %t4 = load atomic i32, ptr @"static.180.3.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v180 = getelementptr inbounds i8, ptr @"static.180.3", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 @"static.180.3.list", i8 0, i64 24, i1 false)
  store i32 1, ptr @"static.180.3.list", align 4
  %t6 = getelementptr inbounds i8, ptr @"static.180.3.list", i64 8
  %t7 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t7, ptr @"static.180.3.rt2", align 4
  store ptr @"static.180.3.rt2", ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t6, i64 8
  %t9 = getelementptr inbounds i8, ptr @"static.180.3.rt2", i64 4
  store ptr %t9, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr @"static.180.3.list", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t10, i8 0, i64 24, i1 false)
  store i32 3, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store i32 4, ptr @"static.180.3.rt3", align 4
  store ptr @"static.180.3.rt3", ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = getelementptr inbounds i8, ptr @"static.180.3.rt3", i64 4
  store ptr %t13, ptr %t12, align 8
  store ptr @"static.180.3.list", ptr %v180, align 8
  %t14 = getelementptr inbounds i8, ptr %v180, i64 8
  %t15 = getelementptr inbounds i8, ptr @"static.180.3.list", i64 48
  store ptr %t15, ptr %t14, align 8
  call void @_Init_thread_footer(ptr @"static.180.3.guard")
  br label %L3
L3:
  call void @"?smash@@YAXXZ"()
  store i32 0, ptr %v181, align 4
  %t16 = call ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr @"static.180.3")
  store ptr %t16, ptr %m0, align 8
  %t17 = call ptr @"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr @"static.180.3")
  store ptr %t17, ptr %m1, align 8
  br label %L4
L4:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load ptr, ptr %m1, align 8
  %t20 = icmp ne ptr %t18, %t19
  br i1 %t20, label %L5, label %L7
L5:
  %t21 = load ptr, ptr %m0, align 8
  store ptr %t21, ptr %v182, align 8
  %t22 = load i32, ptr %v181, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = load ptr, ptr %v182, align 8
  %t25 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t24)
  %t26 = add nsw i32 %t23, %t25
  store i32 %t26, ptr %v181, align 4
  br label %L6
L6:
  %t27 = load ptr, ptr %m0, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 24
  store ptr %t28, ptr %m0, align 8
  br label %L4
L7:
  %t29 = load i32, ptr %v181, align 4
  ret i32 %t29
}

define dso_local i32 @"t36"() {
L0:
  %m0 = alloca [48 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v184 = alloca i32, align 4
  %v185 = alloca [24 x i8], align 8
  store i32 0, ptr %v184, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr %m1, align 4
  store ptr %m1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 24, i1 false)
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 4, ptr %m2, align 4
  store ptr %m2, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t7, ptr %t6, align 8
  store ptr %m0, ptr %m3, align 8
  %t8 = getelementptr inbounds i8, ptr %m0, i64 48
  store ptr %t8, ptr %m4, align 8
  br label %L1
L1:
  %t9 = load ptr, ptr %m3, align 8
  %t10 = load ptr, ptr %m4, align 8
  %t11 = icmp ne ptr %t9, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v185, ptr align 8 %t12, i64 24, i1 false)
  %t13 = load i32, ptr %v184, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %v185)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v184, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m3, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 24
  store ptr %t18, ptr %m3, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v184, align 4
  ret i32 %t19
}

define dso_local i32 @"t37"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v187 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v187, i8 0, i64 24, i1 false)
  store i32 1, ptr %v187, align 4
  %t0 = getelementptr inbounds i8, ptr %v187, i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t2, align 4
  store ptr %m0, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t4, ptr %t3, align 8
  call void @"?smash@@YAXXZ"()
  %t5 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %v187)
  ret i32 %t5
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v192 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v192, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 3)
  store ptr %m0, ptr %v192, align 8
  %t1 = getelementptr inbounds i8, ptr %v192, i64 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  store ptr %t2, ptr %t1, align 8
  %t3 = load i32, ptr @"?live@E@@2HA", align 4
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"t39"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v189 = alloca i32, align 4
  %v190 = alloca [16 x i8], align 8
  %v191 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v190, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0E@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = call ptr @"??0E@@QEAA@H@Z"(ptr %t1, i32 2)
  store ptr %m0, ptr %v190, align 8
  %t3 = getelementptr inbounds i8, ptr %v190, i64 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v191, ptr align 1 %m1, i64 1, i1 false)
  %t5 = call i32 @"lambda.0"(ptr %v191)
  %t6 = load i32, ptr @"?live@E@@2HA", align 4
  %t7 = sub nsw i32 %t5, %t6
  store i32 %t7, ptr %v189, align 4
  call void @"??1E@@QEAA@XZ"(ptr %t1)
  call void @"??1E@@QEAA@XZ"(ptr %m0)
  %t8 = load i32, ptr %v189, align 4
  ret i32 %t8
}

define dso_local i32 @"t40"() {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.194.4")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.194.4.thread")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v194 = getelementptr inbounds i8, ptr %t0, i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v194, i8 0, i64 24, i1 false)
  store i32 1, ptr %v194, align 4
  %t6 = getelementptr inbounds i8, ptr %v194, i64 8
  %t7 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t7, ptr @"static.194.4.rt1", align 4
  %t8 = getelementptr inbounds i8, ptr @"static.194.4.rt1", i64 4
  store i32 3, ptr %t8, align 4
  store ptr @"static.194.4.rt1", ptr %t6, align 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 8
  %t10 = getelementptr inbounds i8, ptr @"static.194.4.rt1", i64 8
  store ptr %t10, ptr %t9, align 8
  br label %L2
L2:
  %t11 = call ptr @llvm.threadlocal.address.p0(ptr @"static.195.5")
  %t12 = call ptr @llvm.threadlocal.address.p0(ptr @"static.194.4.thread")
  %t13 = load i32, ptr %t12, align 4
  %t14 = and i32 %t13, 2
  %t15 = icmp eq i32 %t14, 0
  br i1 %t15, label %L3, label %L4
L3:
  %t16 = or i32 %t13, 2
  store i32 %t16, ptr %t12, align 4
  %v195 = getelementptr inbounds i8, ptr %t11, i64 0
  %t17 = call ptr @llvm.threadlocal.address.p0(ptr @"static.194.4")
  store ptr %t17, ptr %v195, align 8
  br label %L4
L4:
  call void @"?smash@@YAXXZ"()
  %t18 = call ptr @llvm.threadlocal.address.p0(ptr @"static.195.5")
  %t19 = load ptr, ptr %t18, align 8
  %t20 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t19)
  ret i32 %t20
}

define dso_local i32 @"t41"() {
L0:
  %t0 = call ptr @llvm.threadlocal.address.p0(ptr @"static.197.6")
  %t1 = call ptr @llvm.threadlocal.address.p0(ptr @"static.197.6.thread")
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = or i32 %t2, 1
  store i32 %t5, ptr %t1, align 4
  %v197 = getelementptr inbounds i8, ptr %t0, i64 0
  %t6 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t6, ptr @"static.197.6.rt1", align 4
  %t7 = getelementptr inbounds i8, ptr @"static.197.6.rt1", i64 4
  store i32 3, ptr %t7, align 4
  store ptr @"static.197.6.rt1", ptr %v197, align 8
  %t8 = getelementptr inbounds i8, ptr %v197, i64 8
  %t9 = getelementptr inbounds i8, ptr @"static.197.6.rt1", i64 8
  store ptr %t9, ptr %t8, align 8
  br label %L2
L2:
  call void @"?smash@@YAXXZ"()
  %t10 = call ptr @llvm.threadlocal.address.p0(ptr @"static.197.6")
  %t11 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t10)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v199 = alloca i32, align 4
  store i32 0, ptr %v199, align 4
  %t0 = load i32, ptr %v199, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"t0"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v199, align 4
  %t4 = load i32, ptr %v199, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"t1"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v199, align 4
  %t8 = load i32, ptr %v199, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"t2"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v199, align 4
  %t12 = load i32, ptr %v199, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"t3"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v199, align 4
  %t16 = load i32, ptr %v199, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"t4"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v199, align 4
  %t20 = load i32, ptr %v199, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"t6"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v199, align 4
  %t24 = load i32, ptr %v199, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"t7"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v199, align 4
  %t28 = load i32, ptr %v199, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"t8"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v199, align 4
  %t32 = load i32, ptr %v199, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"t9"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v199, align 4
  %t36 = load i32, ptr %v199, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"t10"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v199, align 4
  %t40 = load i32, ptr %v199, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"t11"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v199, align 4
  %t44 = load i32, ptr %v199, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"t12"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v199, align 4
  %t48 = load i32, ptr %v199, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"t14"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v199, align 4
  %t52 = load i32, ptr %v199, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"t15"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v199, align 4
  %t56 = load i32, ptr %v199, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"t16"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v199, align 4
  %t60 = load i32, ptr %v199, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"t17"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v199, align 4
  %t64 = load i32, ptr %v199, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"t18"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v199, align 4
  %t68 = load i32, ptr %v199, align 4
  %t69 = mul i32 %t68, 31
  %t70 = call i32 @"t20"()
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v199, align 4
  %t72 = load i32, ptr %v199, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"t21"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v199, align 4
  %t76 = load i32, ptr %v199, align 4
  %t77 = mul i32 %t76, 31
  %t78 = call i32 @"t22"()
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v199, align 4
  %t80 = load i32, ptr %v199, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"t23"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v199, align 4
  %t84 = load i32, ptr %v199, align 4
  %t85 = mul i32 %t84, 31
  %t86 = call i32 @"t25"()
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v199, align 4
  %t88 = load i32, ptr %v199, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"t26"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v199, align 4
  %t92 = load i32, ptr %v199, align 4
  %t93 = mul i32 %t92, 31
  %t94 = call i32 @"t27"()
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v199, align 4
  %t96 = load i32, ptr %v199, align 4
  %t97 = mul i32 %t96, 31
  %t98 = call i32 @"t28"()
  %t99 = add i32 %t97, %t98
  store i32 %t99, ptr %v199, align 4
  %t100 = load i32, ptr %v199, align 4
  %t101 = mul i32 %t100, 31
  %t102 = call i32 @"t29"()
  %t103 = add i32 %t101, %t102
  store i32 %t103, ptr %v199, align 4
  %t104 = load i32, ptr %v199, align 4
  %t105 = mul i32 %t104, 31
  %t106 = call i32 @"t30"()
  %t107 = add i32 %t105, %t106
  store i32 %t107, ptr %v199, align 4
  %t108 = load i32, ptr %v199, align 4
  %t109 = mul i32 %t108, 31
  %t110 = call i32 @"t31"()
  %t111 = add i32 %t109, %t110
  store i32 %t111, ptr %v199, align 4
  %t112 = load i32, ptr %v199, align 4
  %t113 = mul i32 %t112, 31
  %t114 = call i32 @"t32"()
  %t115 = add i32 %t113, %t114
  store i32 %t115, ptr %v199, align 4
  %t116 = load i32, ptr %v199, align 4
  %t117 = mul i32 %t116, 31
  %t118 = call i32 @"t33"()
  %t119 = add i32 %t117, %t118
  store i32 %t119, ptr %v199, align 4
  %t120 = load i32, ptr %v199, align 4
  %t121 = mul i32 %t120, 31
  %t122 = call i32 @"t34"()
  %t123 = add i32 %t121, %t122
  store i32 %t123, ptr %v199, align 4
  %t124 = load i32, ptr %v199, align 4
  %t125 = mul i32 %t124, 31
  %t126 = call i32 @"t35"()
  %t127 = add i32 %t125, %t126
  store i32 %t127, ptr %v199, align 4
  %t128 = load i32, ptr %v199, align 4
  %t129 = mul i32 %t128, 31
  %t130 = call i32 @"t36"()
  %t131 = add i32 %t129, %t130
  store i32 %t131, ptr %v199, align 4
  %t132 = load i32, ptr %v199, align 4
  %t133 = mul i32 %t132, 31
  %t134 = call i32 @"t37"()
  %t135 = add i32 %t133, %t134
  store i32 %t135, ptr %v199, align 4
  %t136 = load i32, ptr %v199, align 4
  %t137 = mul i32 %t136, 31
  %t138 = call i32 @"t39"()
  %t139 = add i32 %t137, %t138
  store i32 %t139, ptr %v199, align 4
  %t140 = load i32, ptr %v199, align 4
  %t141 = mul i32 %t140, 31
  %t142 = call i32 @"t40"()
  %t143 = add i32 %t141, %t142
  store i32 %t143, ptr %v199, align 4
  %t144 = load i32, ptr %v199, align 4
  %t145 = mul i32 %t144, 31
  %t146 = call i32 @"t41"()
  %t147 = add i32 %t145, %t146
  store i32 %t147, ptr %v199, align 4
  %t148 = load i32, ptr %v199, align 4
  %t149 = lshr i32 %t148, 1
  ret i32 %t149
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@se@@3USE@@A", i64 4
  call void @"??1E@@QEAA@XZ"(ptr %t0)
  call void @"??1E@@QEAA@XZ"(ptr @"?$RT1@se@@3USE@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.174.2.rt1", i64 4
  call void @"??1E@@QEAA@XZ"(ptr %t0)
  call void @"??1E@@QEAA@XZ"(ptr @"static.174.2.rt1")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1E@@QEAA@XZ"(ptr @"static.174.2.rt2")
  ret void
}

define linkonce_odr dso_local ptr @"??0E@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v76, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?live@E@@2HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live@E@@2HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0E@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Vec2@@QEAA@V?$initializer_list@UE@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v100 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v100, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %v100, align 8
  %t3 = call ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %t2)
  store ptr %t3, ptr %m0, align 8
  %t4 = call ptr @"?end@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %t2)
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v102, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v102, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %this.addr, align 8
  store i32 %t14, ptr %t15, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  store ptr %t17, ptr %m0, align 8
  br label %L1
L4:
  %t18 = load ptr, ptr %this.addr, align 8
  ret ptr %t18
}

$"??0Vec2@@QEAA@V?$initializer_list@UE@@@std@@@Z" = comdat any

define linkonce_odr dso_local void @"??1E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@E@@2HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@E@@2HA", align 4
  %t2 = sub nsw i32 0, 1
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@PEBD@std@@QEBAPEBQEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define internal ptr @"?loc@@YAAEAUS@@H@Z"(i32 %a0) {
L0:
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v122, align 4
  %t0 = load atomic i32, ptr @"static.124.7.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.124.7.guard")
  %t4 = load atomic i32, ptr @"static.124.7.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v124 = getelementptr inbounds i8, ptr @"static.124.7", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v124, i8 0, i64 24, i1 false)
  %t6 = load i32, ptr %v122, align 4
  store i32 %t6, ptr %v124, align 4
  %t7 = getelementptr inbounds i8, ptr %v124, i64 8
  %t8 = load i32, ptr %v122, align 4
  %t9 = call i32 @"?f@@YAHH@Z"(i32 %t8)
  store i32 %t9, ptr @"static.124.7.rt1", align 4
  %t10 = getelementptr inbounds i8, ptr @"static.124.7.rt1", i64 4
  store i32 2, ptr %t10, align 4
  store ptr @"static.124.7.rt1", ptr %t7, align 8
  %t11 = getelementptr inbounds i8, ptr %t7, i64 8
  %t12 = getelementptr inbounds i8, ptr @"static.124.7.rt1", i64 8
  store ptr %t12, ptr %t11, align 8
  call void @_Init_thread_footer(ptr @"static.124.7.guard")
  br label %L3
L3:
  ret ptr @"static.124.7"
}

define internal ptr @"?locc@@YAAEBUS@@XZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.126.8.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.126.8.guard")
  %t4 = load atomic i32, ptr @"static.126.8.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v126 = getelementptr inbounds i8, ptr @"static.126.8", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v126, i8 0, i64 24, i1 false)
  store i32 3, ptr %v126, align 4
  %t6 = getelementptr inbounds i8, ptr %v126, i64 8
  store i32 4, ptr @"static.126.8.rt1", align 4
  %t7 = getelementptr inbounds i8, ptr @"static.126.8.rt1", i64 4
  store i32 5, ptr %t7, align 4
  store ptr @"static.126.8.rt1", ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t6, i64 8
  %t9 = getelementptr inbounds i8, ptr @"static.126.8.rt1", i64 8
  store ptr %t9, ptr %t8, align 8
  call void @_Init_thread_footer(ptr @"static.126.8.guard")
  br label %L3
L3:
  ret ptr @"static.126.8"
}

define internal ptr @"?arrl@@YAPEAUS@@XZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.128.9.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.128.9.guard")
  %t4 = load atomic i32, ptr @"static.128.9.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v128 = getelementptr inbounds i8, ptr @"static.128.9", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v128, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v128, i8 0, i64 24, i1 false)
  store i32 1, ptr %v128, align 4
  %t6 = getelementptr inbounds i8, ptr %v128, i64 8
  %t7 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t7, ptr @"static.128.9.rt1", align 4
  %t8 = getelementptr inbounds i8, ptr @"static.128.9.rt1", i64 4
  store i32 2, ptr %t8, align 4
  store ptr @"static.128.9.rt1", ptr %t6, align 8
  %t9 = getelementptr inbounds i8, ptr %t6, i64 8
  %t10 = getelementptr inbounds i8, ptr @"static.128.9.rt1", i64 8
  store ptr %t10, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %v128, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t11, i8 0, i64 24, i1 false)
  store i32 2, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t13, ptr @"static.128.9.rt2", align 4
  store ptr @"static.128.9.rt2", ptr %t12, align 8
  %t14 = getelementptr inbounds i8, ptr %t12, i64 8
  %t15 = getelementptr inbounds i8, ptr @"static.128.9.rt2", i64 4
  store ptr %t15, ptr %t14, align 8
  call void @_Init_thread_footer(ptr @"static.128.9.guard")
  br label %L3
L3:
  ret ptr @"static.128.9"
}

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@UE@@@std@@QEBAPEBUE@@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  call void @"global.init.9"()
  call void @"global.init.10"()
  call void @"global.init.11"()
  call void @"global.init.12"()
  call void @"global.init.13"()
  call void @"global.init.14"()
  call void @"global.init.15"()
  ret void
}

@llvm.global_ctors = appending global [4 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?inl@H@@2US@@A@@YAXXZ", ptr @"?inl@H@@2US@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?held@?$TH@H@@2US@@A@@YAXXZ", ptr @"?held@?$TH@H@@2US@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$vt@$02@@3US@@A@@YAXXZ", ptr @"??$vt@$02@@3US@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@"?$RT1@one@@3US@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@dyn@@3US@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@arr@@3PAUS@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT2@arr@@3PAUS@@A" = internal global [4 x i8] zeroinitializer, align 4

$"?$RT1@ls@@3V?$initializer_list@US@@@std@@A" = comdat any

@"?$RT1@ls@@3V?$initializer_list@US@@@std@@A" = linkonce_odr dso_local global [48 x i8] zeroinitializer, comdat, align 8

@"?$RT2@ls@@3V?$initializer_list@US@@@std@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT3@ls@@3V?$initializer_list@US@@@std@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@nest@@3UD@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@based@@3UB@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@cs@@3US@@B" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@ks@@3US@@B" = internal global [8 x i8] zeroinitializer, align 4

$"?$RT1@inl@H@@2US@@A" = comdat any

@"?$RT1@inl@H@@2US@@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?inl@H@@2US@@A@@YAXXZ"() comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?inl@H@@2US@@A", i8 0, i64 24, i1 false)
  store i32 2, ptr @"?inl@H@@2US@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?inl@H@@2US@@A", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t1, ptr @"?$RT1@inl@H@@2US@@A", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@inl@H@@2US@@A", i64 4
  store i32 4, ptr %t2, align 4
  store ptr @"?$RT1@inl@H@@2US@@A", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@inl@H@@2US@@A", i64 8
  store ptr %t4, ptr %t3, align 8
  ret void
}

$"??__E?inl@H@@2US@@A@@YAXXZ" = comdat any

$"?inl@H@@2US@@A" = comdat any

@"?inl@H@@2US@@A" = linkonce_odr dso_local global [24 x i8] zeroinitializer, comdat, align 8

@"?$RT1@held@H@@2US@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@se@@3USE@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@rr@@3URR@@A" = internal global [16 x i8] zeroinitializer, align 8

@"?$RT2@rr@@3URR@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@pp@@3UP@@A" = internal global [16 x i8] zeroinitializer, align 8

@"?$RT2@pp@@3UP@@A" = internal global [32 x i8] zeroinitializer, align 8

@"?$RT3@pp@@3UP@@A" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT4@pp@@3UP@@A" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT2@ref@@3AEBUS@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT2@ref2@@3AEBUS@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT1@hv2@@3UHW@@A" = internal global [8 x i8] zeroinitializer, align 4

$"?$RT1@held@?$TH@H@@2US@@A" = comdat any

@"?$RT1@held@?$TH@H@@2US@@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?held@?$TH@H@@2US@@A@@YAXXZ"() comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?held@?$TH@H@@2US@@A", i8 0, i64 24, i1 false)
  store i32 1, ptr @"?held@?$TH@H@@2US@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?held@?$TH@H@@2US@@A", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 6)
  store i32 %t1, ptr @"?$RT1@held@?$TH@H@@2US@@A", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@held@?$TH@H@@2US@@A", i64 4
  store i32 1, ptr %t2, align 4
  store ptr @"?$RT1@held@?$TH@H@@2US@@A", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@held@?$TH@H@@2US@@A", i64 8
  store ptr %t4, ptr %t3, align 8
  ret void
}

$"??__E?held@?$TH@H@@2US@@A@@YAXXZ" = comdat any

$"?held@?$TH@H@@2US@@A" = comdat any

@"?held@?$TH@H@@2US@@A" = linkonce_odr dso_local global [24 x i8] zeroinitializer, comdat, align 8

$"?$RT1@?$vt@$02@@3US@@A" = comdat any

@"?$RT1@?$vt@$02@@3US@@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local void @"??__E?$vt@$02@@3US@@A@@YAXXZ"() comdat {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"??$vt@$02@@3US@@A", i8 0, i64 24, i1 false)
  store i32 3, ptr @"??$vt@$02@@3US@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"??$vt@$02@@3US@@A", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t1, ptr @"?$RT1@?$vt@$02@@3US@@A", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@?$vt@$02@@3US@@A", i64 4
  store i32 3, ptr %t2, align 4
  store ptr @"?$RT1@?$vt@$02@@3US@@A", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@?$vt@$02@@3US@@A", i64 8
  store ptr %t4, ptr %t3, align 8
  ret void
}

$"??__E?$vt@$02@@3US@@A@@YAXXZ" = comdat any

$"??$vt@$02@@3US@@A" = comdat any

@"??$vt@$02@@3US@@A" = linkonce_odr dso_local global [24 x i8] zeroinitializer, comdat, align 8

@"static.149.0" = internal global ptr null, align 8

@"static.149.0.guard" = internal global i32 0, align 4

@"static.149.0.rt1" = internal global [24 x i8] zeroinitializer, align 8

@"static.149.0.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.151.1" = internal global ptr null, align 8

@"static.151.1.guard" = internal global i32 0, align 4

@"static.151.1.rt1" = internal global [24 x i8] zeroinitializer, align 8

@"static.151.1.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.174.2" = internal global [32 x i8] zeroinitializer, align 8

@"static.174.2.guard" = internal global i32 0, align 4

@"static.174.2.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.174.2.rt2" = internal global [4 x i8] zeroinitializer, align 4

@"static.180.3" = internal global [16 x i8] zeroinitializer, align 8

@"static.180.3.guard" = internal global i32 0, align 4

@"static.180.3.list" = internal global [48 x i8] zeroinitializer, align 8

@"static.180.3.rt2" = internal global [4 x i8] zeroinitializer, align 4

@"static.180.3.rt3" = internal global [4 x i8] zeroinitializer, align 4

@"static.194.4" = internal thread_local global [24 x i8] zeroinitializer, align 8

@"static.194.4.thread" = internal thread_local global i32 0, align 4

@"static.194.4.rt1" = internal thread_local global [8 x i8] zeroinitializer, align 4

@"static.195.5" = internal thread_local global ptr null, align 8

@"static.197.6" = internal thread_local global [16 x i8] zeroinitializer, align 8

@"static.197.6.thread" = internal thread_local global i32 0, align 4

@"static.197.6.rt1" = internal thread_local global [8 x i8] zeroinitializer, align 4

@"static.124.7" = internal global [24 x i8] zeroinitializer, align 8

@"static.124.7.guard" = internal global i32 0, align 4

@"static.124.7.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.126.8" = internal global [24 x i8] zeroinitializer, align 8

@"static.126.8.guard" = internal global i32 0, align 4

@"static.126.8.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.128.9" = internal global [48 x i8] zeroinitializer, align 8

@"static.128.9.guard" = internal global i32 0, align 4

@"static.128.9.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.128.9.rt2" = internal global [4 x i8] zeroinitializer, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

