target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3IA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %t0 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"?$RT1@global@@3AEBUL@@EB", i32 4)
  %t3 = call i32 @atexit(ptr @"static.end.0")
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@global@@3AEBUL@@EB", i64 4
  br label %L3
L2:
  %t5 = call ptr @"??0L@@QEAA@H@Z"(ptr %m1, i32 6)
  store i8 1, ptr %m2, align 1
  %t6 = call i32 @"?read@@YAHAEBUL@@@Z"(ptr %m1)
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"?$RT2@global@@3AEBUL@@EB", i32 %t6)
  %t7 = call i32 @atexit(ptr @"static.end.1")
  br label %L3
L3:
  %t8 = phi ptr [ %t4, %L1 ], [ @"?$RT2@global@@3AEBUL@@EB", %L2 ]
  store ptr %t8, ptr @"?global@@3AEBUL@@EB", align 8
  %t9 = load i8, ptr %m2, align 1
  %t10 = icmp ne i8 %t9, 0
  br i1 %t10, label %L4, label %L5
L4:
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m2, align 1
  br label %L5
L5:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  ret void
}

@"?global@@3AEBUL@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = load i32, ptr @"?ended@@3IA", align 4
  store i32 %t0, ptr @"?after_global@@3IA", align 4
  ret void
}

@"?after_global@@3IA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v22, align 4
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %ret, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load i32, ptr %v22, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0L@@QEAA@H@Z"(ptr %t2, i32 %t4)
  ret void
}

define dso_local i32 @"?read@@YAHAEBUL@@@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?first@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load atomic i32, ptr @"static.29.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.29.0.guard")
  %t4 = load atomic i32, ptr @"static.29.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v29 = getelementptr inbounds i8, ptr @"static.29.0", i64 0
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 15)
  %t7 = load i32, ptr %m0, align 4
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L4, label %L5
L4:
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.29.0.rt1", i32 4)
  %t9 = call i32 @atexit(ptr @"static.end.2")
  %t10 = getelementptr inbounds i8, ptr @"static.29.0.rt1", i64 4
  br label %L6
L5:
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.29.0.rt2", i32 6)
  %t11 = call i32 @atexit(ptr @"static.end.3")
  br label %L6
L6:
  %t12 = phi ptr [ %t10, %L4 ], [ @"static.29.0.rt2", %L5 ]
  store ptr %t12, ptr %v29, align 8
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @_Init_thread_footer(ptr @"static.29.0.guard")
  br label %L3
L3:
  %t13 = load ptr, ptr @"static.29.0", align 8
  %t14 = load i32, ptr %t13, align 4
  ret i32 %t14
}

define dso_local i32 @"?second@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %t0 = load atomic i32, ptr @"static.31.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.31.1.guard")
  %t4 = load atomic i32, ptr @"static.31.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v31 = getelementptr inbounds i8, ptr @"static.31.1", i64 0
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 15)
  %t7 = load i32, ptr %m0, align 4
  %t8 = icmp ne i32 %t7, 0
  %t9 = xor i1 %t8, true
  br i1 %t9, label %L4, label %L5
L4:
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.31.1.rt1", i32 4)
  %t10 = call i32 @atexit(ptr @"static.end.4")
  %t11 = getelementptr inbounds i8, ptr @"static.31.1.rt1", i64 4
  br label %L6
L5:
  %t12 = call ptr @"??0L@@QEAA@H@Z"(ptr %m1, i32 6)
  store i8 1, ptr %m2, align 1
  %t13 = call i32 @"?read@@YAHAEBUL@@@Z"(ptr %m1)
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.31.1.rt2", i32 %t13)
  %t14 = call i32 @atexit(ptr @"static.end.5")
  br label %L6
L6:
  %t15 = phi ptr [ %t11, %L4 ], [ @"static.31.1.rt2", %L5 ]
  store ptr %t15, ptr %v31, align 8
  %t16 = load i8, ptr %m2, align 1
  %t17 = icmp ne i8 %t16, 0
  br i1 %t17, label %L7, label %L8
L7:
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m2, align 1
  br label %L8
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @_Init_thread_footer(ptr @"static.31.1.guard")
  br label %L3
L3:
  %t18 = load ptr, ptr @"static.31.1", align 8
  %t19 = load i32, ptr %t18, align 4
  ret i32 %t19
}

define dso_local i32 @"?nested@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  store i8 0, ptr %m4, align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [1 x i8], align 1
  store i8 0, ptr %m6, align 1
  %t0 = load atomic i32, ptr @"static.33.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.33.2.guard")
  %t4 = load atomic i32, ptr @"static.33.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v33 = getelementptr inbounds i8, ptr @"static.33.2", i64 0
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 0)
  %t7 = load i32, ptr %m0, align 4
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L4, label %L5
L4:
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.33.2.rt1", i32 1)
  %t9 = call i32 @atexit(ptr @"static.end.6")
  br label %L6
L5:
  %t10 = call ptr @"??0L@@QEAA@H@Z"(ptr %m1, i32 0)
  store i8 1, ptr %m2, align 1
  %t11 = load i32, ptr %m1, align 4
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L7, label %L8
L7:
  %t13 = call ptr @"??0L@@QEAA@H@Z"(ptr %m3, i32 3)
  store i8 1, ptr %m4, align 1
  %t14 = call i32 @"?read@@YAHAEBUL@@@Z"(ptr %m3)
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.33.2.rt2", i32 %t14)
  %t15 = call i32 @atexit(ptr @"static.end.7")
  %t16 = getelementptr inbounds i8, ptr @"static.33.2.rt2", i64 4
  br label %L9
L8:
  %t17 = call ptr @"??0L@@QEAA@H@Z"(ptr %m5, i32 5)
  store i8 1, ptr %m6, align 1
  %t18 = call i32 @"?read@@YAHAEBUL@@@Z"(ptr %m5)
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.33.2.rt3", i32 %t18)
  %t19 = call i32 @atexit(ptr @"static.end.8")
  br label %L9
L9:
  %t20 = phi ptr [ %t16, %L7 ], [ @"static.33.2.rt3", %L8 ]
  br label %L6
L6:
  %t21 = phi ptr [ @"static.33.2.rt1", %L4 ], [ %t20, %L9 ]
  store ptr %t21, ptr %v33, align 8
  %t22 = load i8, ptr %m6, align 1
  %t23 = icmp ne i8 %t22, 0
  br i1 %t23, label %L10, label %L11
L10:
  call void @"??1L@@QEAA@XZ"(ptr %m5)
  store i8 0, ptr %m6, align 1
  br label %L11
L11:
  %t24 = load i8, ptr %m4, align 1
  %t25 = icmp ne i8 %t24, 0
  br i1 %t25, label %L12, label %L13
L12:
  call void @"??1L@@QEAA@XZ"(ptr %m3)
  store i8 0, ptr %m4, align 1
  br label %L13
L13:
  %t26 = load i8, ptr %m2, align 1
  %t27 = icmp ne i8 %t26, 0
  br i1 %t27, label %L14, label %L15
L14:
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m2, align 1
  br label %L15
L15:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @_Init_thread_footer(ptr @"static.33.2.guard")
  br label %L3
L3:
  %t28 = load ptr, ptr @"static.33.2", align 8
  %t29 = load i32, ptr %t28, align 4
  ret i32 %t29
}

define dso_local i32 @"?under_a_member@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  store i8 0, ptr %m2, align 1
  %t0 = load atomic i32, ptr @"static.35.3.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.35.3.guard")
  %t4 = load atomic i32, ptr @"static.35.3.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v35 = getelementptr inbounds i8, ptr @"static.35.3", i64 0
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 0)
  %t7 = load i32, ptr %m0, align 4
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L4, label %L5
L4:
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.35.3.rt1", i32 4)
  %t9 = call i32 @atexit(ptr @"static.end.9")
  %t10 = getelementptr inbounds i8, ptr @"static.35.3.rt1", i64 4
  br label %L6
L5:
  %t11 = call ptr @"??0L@@QEAA@H@Z"(ptr %m1, i32 9)
  store i8 1, ptr %m2, align 1
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.35.3.rt2", i32 6)
  %t12 = call i32 @atexit(ptr @"static.end.10")
  br label %L6
L6:
  %t13 = phi ptr [ %t10, %L4 ], [ @"static.35.3.rt2", %L5 ]
  store ptr %t13, ptr %v35, align 8
  %t14 = load i8, ptr %m2, align 1
  %t15 = icmp ne i8 %t14, 0
  br i1 %t15, label %L7, label %L8
L7:
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  store i8 0, ptr %m2, align 1
  br label %L8
L8:
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @_Init_thread_footer(ptr @"static.35.3.guard")
  br label %L3
L3:
  %t16 = load ptr, ptr @"static.35.3", align 8
  %t17 = load i32, ptr %t16, align 4
  ret i32 %t17
}

define dso_local i32 @"?in_a_member@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = load atomic i32, ptr @"static.41.4.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.41.4.guard")
  %t4 = load atomic i32, ptr @"static.41.4.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v41 = getelementptr inbounds i8, ptr @"static.41.4", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 16, i1 false)
  %t6 = call ptr @"??0L@@QEAA@H@Z"(ptr %m0, i32 0)
  %t7 = load i32, ptr %m0, align 4
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L4, label %L5
L4:
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.41.4.rt1", i32 4)
  %t9 = call i32 @atexit(ptr @"static.end.11")
  %t10 = getelementptr inbounds i8, ptr @"static.41.4.rt1", i64 4
  br label %L6
L5:
  call void @"?mk@@YA?AUA@@H@Z"(ptr sret([8 x i8]) align 4 @"static.41.4.rt2", i32 6)
  %t11 = call i32 @atexit(ptr @"static.end.12")
  br label %L6
L6:
  %t12 = phi ptr [ %t10, %L4 ], [ @"static.41.4.rt2", %L5 ]
  store ptr %t12, ptr %v41, align 8
  %t13 = getelementptr inbounds i8, ptr %v41, i64 8
  %t14 = call ptr @"??0L@@QEAA@H@Z"(ptr %m1, i32 77)
  %t15 = call i32 @"?read@@YAHAEBUL@@@Z"(ptr %m1)
  store i32 %t15, ptr %t13, align 4
  call void @"??1L@@QEAA@XZ"(ptr %m1)
  call void @"??1L@@QEAA@XZ"(ptr %m0)
  call void @_Init_thread_footer(ptr @"static.41.4.guard")
  br label %L3
L3:
  %t16 = load ptr, ptr @"static.41.4", align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr @"static.41.4", i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v43 = alloca i32, align 4
  %v44 = alloca [5 x ptr], align 8
  %v45 = alloca ptr, align 8
  %t0 = load i32, ptr @"?after_global@@3IA", align 4
  store i32 %t0, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 40, i1 false)
  store ptr @"?first@@YAHXZ", ptr %v44, align 8
  %t1 = getelementptr inbounds i8, ptr %v44, i64 8
  store ptr @"?second@@YAHXZ", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v44, i64 16
  store ptr @"?nested@@YAHXZ", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v44, i64 24
  store ptr @"?under_a_member@@YAHXZ", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v44, i64 32
  store ptr @"?in_a_member@@YAHXZ", ptr %t4, align 8
  store ptr %v44, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %v44, i64 40
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = load ptr, ptr %t9, align 8
  store ptr %t10, ptr %v45, align 8
  %t11 = load i32, ptr %v43, align 4
  %t12 = mul i32 %t11, 31
  %t13 = load ptr, ptr %v45, align 8
  %t14 = call i32 %t13()
  %t15 = mul i32 %t14, 7
  %t16 = add i32 %t12, %t15
  %t17 = load i32, ptr @"?ended@@3IA", align 4
  %t18 = add i32 %t16, %t17
  store i32 %t18, ptr %v43, align 4
  br label %L3
L3:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store ptr %t20, ptr %m0, align 8
  br label %L1
L4:
  %t21 = load i32, ptr %v43, align 4
  %t22 = load ptr, ptr @"?global@@3AEBUL@@EB", align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add i32 %t21, %t23
  ret i32 %t24
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@global@@3AEBUL@@EB", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"?$RT1@global@@3AEBUL@@EB")
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT2@global@@3AEBUL@@EB", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"?$RT2@global@@3AEBUL@@EB")
  ret void
}

define internal void @"static.end.2"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.29.0.rt1", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.29.0.rt1")
  ret void
}

define internal void @"static.end.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.29.0.rt2", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.29.0.rt2")
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.31.1.rt1", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.31.1.rt1")
  ret void
}

define internal void @"static.end.5"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.31.1.rt2", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.31.1.rt2")
  ret void
}

define internal void @"static.end.6"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.33.2.rt1", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.33.2.rt1")
  ret void
}

define internal void @"static.end.7"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.33.2.rt2", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.33.2.rt2")
  ret void
}

define internal void @"static.end.8"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.33.2.rt3", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.33.2.rt3")
  ret void
}

define internal void @"static.end.9"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.35.3.rt1", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.35.3.rt1")
  ret void
}

define internal void @"static.end.10"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.35.3.rt2", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.35.3.rt2")
  ret void
}

define internal void @"static.end.11"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.41.4.rt1", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.41.4.rt1")
  ret void
}

define internal void @"static.end.12"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.41.4.rt2", i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t0)
  call void @"??1L@@QEAA@XZ"(ptr @"static.41.4.rt2")
  ret void
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0L@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add i32 %t1, %t3
  store i32 %t4, ptr @"?ended@@3IA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"?$RT1@global@@3AEBUL@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT2@global@@3AEBUL@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"static.29.0" = internal global ptr null, align 8

@"static.29.0.guard" = internal global i32 0, align 4

@"static.29.0.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.29.0.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.31.1" = internal global ptr null, align 8

@"static.31.1.guard" = internal global i32 0, align 4

@"static.31.1.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.31.1.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.33.2" = internal global ptr null, align 8

@"static.33.2.guard" = internal global i32 0, align 4

@"static.33.2.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.33.2.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.33.2.rt3" = internal global [8 x i8] zeroinitializer, align 4

@"static.35.3" = internal global ptr null, align 8

@"static.35.3.guard" = internal global i32 0, align 4

@"static.35.3.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.35.3.rt2" = internal global [8 x i8] zeroinitializer, align 4

@"static.41.4" = internal global [16 x i8] zeroinitializer, align 8

@"static.41.4.guard" = internal global i32 0, align 4

@"static.41.4.rt1" = internal global [8 x i8] zeroinitializer, align 4

@"static.41.4.rt2" = internal global [8 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

