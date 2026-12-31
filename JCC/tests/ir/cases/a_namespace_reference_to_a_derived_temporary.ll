target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  call void @"?make_derived@@YA?AUDerived@@XZ"(ptr sret([8 x i8]) align 4 @"?$RT1@r1@@3AEBUBase@@EB")
  store ptr @"?$RT1@r1@@3AEBUBase@@EB", ptr @"?r1@@3AEBUBase@@EB", align 8
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?$RT1@r1@@3AEBUBase@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"?r1@@3AEBUBase@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @"?make_both@@YA?AUBoth@@XZ"(ptr sret([12 x i8]) align 4 @"?$RT1@r2@@3AEBUBase@@EB")
  store ptr getelementptr inbounds (i8, ptr @"?$RT1@r2@@3AEBUBase@@EB", i64 4), ptr @"?r2@@3AEBUBase@@EB", align 8
  %t0 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?$RT1@r2@@3AEBUBase@@EB" = internal global [12 x i8] zeroinitializer, align 4

@"?r2@@3AEBUBase@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  call void @"?make_derived@@YA?AUDerived@@XZ"(ptr sret([8 x i8]) align 4 @"?$RT1@r3@@3$$QEAUBase@@EA")
  store ptr @"?$RT1@r3@@3$$QEAUBase@@EA", ptr @"?r3@@3$$QEAUBase@@EA", align 8
  %t0 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

@"?$RT1@r3@@3$$QEAUBase@@EA" = internal global [8 x i8] zeroinitializer, align 4

@"?r3@@3$$QEAUBase@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local void @"?make_derived@@YA?AUDerived@@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  %v26 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 1, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t0, align 4
  ret void
}

define dso_local void @"?make_both@@YA?AUBoth@@XZ"(ptr sret([12 x i8]) align 4 %ret) {
L0:
  %v28 = getelementptr inbounds i8, ptr %ret, i64 0
  %t0 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 5, ptr %v28, align 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v28, i64 8
  store i32 4, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?run0@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?r1@@3AEBUBase@@EB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr @"?r2@@3AEBUBase@@EB", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr @"?r3@@3$$QEAUBase@@EA", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?local@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %t0 = load atomic i32, ptr @"static.34.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.34.0.guard")
  %t4 = load atomic i32, ptr @"static.34.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v34 = getelementptr inbounds i8, ptr @"static.34.0", i64 0
  call void @"?make_both@@YA?AUBoth@@XZ"(ptr sret([12 x i8]) align 4 %m0)
  %t6 = getelementptr inbounds i8, ptr %m0, i64 4
  store ptr %t6, ptr %v34, align 8
  call void @_Init_thread_footer(ptr @"static.34.0.guard")
  br label %L3
L3:
  %t7 = load ptr, ptr @"static.34.0", align 8
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run0@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?local@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr @"?m@H@@2AEBUBase@@EB", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Base@@QEAA@XZ"(ptr @"?$RT1@r1@@3AEBUBase@@EB")
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@r2@@3AEBUBase@@EB", i64 4
  call void @"??1Base@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1Base@@QEAA@XZ"(ptr @"?$RT1@r3@@3$$QEAUBase@@EA")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1Base@@QEAA@XZ"(ptr @"?$RT1@m@H@@2AEBUBase@@EB")
  ret void
}

define linkonce_odr dso_local void @"??1Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?m@H@@2AEBUBase@@EB@@YAXXZ", ptr @"?m@H@@2AEBUBase@@EB" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [1 x ptr] [ptr @"?m@H@@2AEBUBase@@EB"], section "llvm.metadata"

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.34.0" = internal global ptr null, align 8

@"static.34.0.guard" = internal global i32 0, align 4

define linkonce_odr dso_local void @"??__E?m@H@@2AEBUBase@@EB@@YAXXZ"() comdat {
L0:
  call void @"?make_derived@@YA?AUDerived@@XZ"(ptr sret([8 x i8]) align 4 @"?$RT1@m@H@@2AEBUBase@@EB")
  store ptr @"?$RT1@m@H@@2AEBUBase@@EB", ptr @"?m@H@@2AEBUBase@@EB", align 8
  %t0 = call i32 @atexit(ptr @"static.end.3")
  ret void
}

$"?$RT1@m@H@@2AEBUBase@@EB" = comdat any

@"?$RT1@m@H@@2AEBUBase@@EB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

$"??__E?m@H@@2AEBUBase@@EB@@YAXXZ" = comdat any

$"?m@H@@2AEBUBase@@EB" = comdat any

@"?m@H@@2AEBUBase@@EB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

