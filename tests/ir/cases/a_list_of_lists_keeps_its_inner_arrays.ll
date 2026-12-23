target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  store i32 1, ptr @"nested.0.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", align 4
  %t0 = getelementptr inbounds i8, ptr @"nested.0.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", i64 4
  store i32 2, ptr %t0, align 4
  store ptr @"nested.0.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", ptr @"nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", align 8
  %t1 = getelementptr inbounds i8, ptr @"nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", i64 8
  %t2 = getelementptr inbounds i8, ptr @"nested.0.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", i64 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr @"nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", i64 16
  store i32 3, ptr @"nested.1.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", align 4
  store ptr @"nested.1.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = getelementptr inbounds i8, ptr @"nested.1.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", i64 4
  store ptr %t5, ptr %t4, align 8
  store ptr @"nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", ptr @"?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B", align 8
  %t6 = getelementptr inbounds i8, ptr @"?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B", i64 8
  %t7 = getelementptr inbounds i8, ptr @"nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", i64 32
  store ptr %t7, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr @"?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B", i64 16
  store i32 4, ptr @"nested.0.nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", align 4
  store ptr @"nested.0.nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", ptr @"nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", align 8
  %t9 = getelementptr inbounds i8, ptr @"nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", i64 8
  %t10 = getelementptr inbounds i8, ptr @"nested.0.nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list", i64 4
  store ptr %t10, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr @"nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", i64 16
  store ptr null, ptr %t11, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  store ptr null, ptr %t12, align 8
  store ptr @"nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", ptr %t8, align 8
  %t13 = getelementptr inbounds i8, ptr %t8, i64 8
  %t14 = getelementptr inbounds i8, ptr @"nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list", i64 32
  store ptr %t14, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr @"?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B", i64 32
  store ptr null, ptr %t15, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store ptr null, ptr %t16, align 8
  store ptr @"?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B", ptr @"?deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B", align 8
  %t17 = getelementptr inbounds i8, ptr @"?deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B", i64 8
  %t18 = getelementptr inbounds i8, ptr @"?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B", i64 48
  store ptr %t18, ptr %t17, align 8
  ret void
}

@"?deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  store i32 5, ptr @"nested.0.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list", align 4
  store ptr @"nested.0.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list", ptr @"?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A", i64 8
  %t1 = getelementptr inbounds i8, ptr @"nested.0.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list", i64 4
  store ptr %t1, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A", i64 16
  store i32 6, ptr @"nested.1.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list", align 4
  %t3 = getelementptr inbounds i8, ptr @"nested.1.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list", i64 4
  store i32 7, ptr %t3, align 4
  store ptr @"nested.1.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list", ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  %t5 = getelementptr inbounds i8, ptr @"nested.1.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list", i64 8
  store ptr %t5, ptr %t4, align 8
  store ptr @"?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A", ptr @"?plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A", align 8
  %t6 = getelementptr inbounds i8, ptr @"?plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A", i64 8
  %t7 = getelementptr inbounds i8, ptr @"?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A", i64 32
  store ptr %t7, ptr %t6, align 8
  ret void
}

@"?plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  store i32 1, ptr @"nested.0.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list", align 4
  %t0 = getelementptr inbounds i8, ptr @"nested.0.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list", i64 4
  store i32 2, ptr %t0, align 4
  store ptr @"nested.0.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list", ptr @"?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B", i64 8
  %t2 = getelementptr inbounds i8, ptr @"nested.0.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list", i64 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr @"?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B", i64 16
  store i32 3, ptr @"nested.1.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list", align 4
  store ptr @"nested.1.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = getelementptr inbounds i8, ptr @"nested.1.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list", i64 4
  store ptr %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr @"?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B", i64 32
  store ptr null, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store ptr null, ptr %t7, align 8
  store ptr @"?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B", ptr @"?nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B", align 8
  %t8 = getelementptr inbounds i8, ptr @"?nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B", i64 8
  %t9 = getelementptr inbounds i8, ptr @"?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B", i64 48
  store ptr %t9, ptr %t8, align 8
  ret void
}

@"?nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?twice@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.37.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.37.0.guard")
  %t4 = load atomic i32, ptr @"static.37.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v37 = getelementptr inbounds i8, ptr @"static.37.0", i64 0
  store i32 8, ptr @"nested.0.static.37.0.list.list", align 4
  store ptr @"nested.0.static.37.0.list.list", ptr @"static.37.0.list", align 8
  %t6 = getelementptr inbounds i8, ptr @"static.37.0.list", i64 8
  %t7 = getelementptr inbounds i8, ptr @"nested.0.static.37.0.list.list", i64 4
  store ptr %t7, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr @"static.37.0.list", i64 16
  store i32 9, ptr @"nested.1.static.37.0.list.list", align 4
  store ptr @"nested.1.static.37.0.list.list", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = getelementptr inbounds i8, ptr @"nested.1.static.37.0.list.list", i64 4
  store ptr %t10, ptr %t9, align 8
  store ptr @"static.37.0.list", ptr %v37, align 8
  %t11 = getelementptr inbounds i8, ptr %v37, i64 8
  %t12 = getelementptr inbounds i8, ptr @"static.37.0.list", i64 32
  store ptr %t12, ptr %t11, align 8
  call void @_Init_thread_footer(ptr @"static.37.0.guard")
  br label %L3
L3:
  %t13 = call i32 @"??$add@V?$initializer_list@V?$initializer_list@H@std@@@std@@@@YAHAEBV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr @"static.37.0")
  ret i32 %t13
}

define dso_local i32 @"?local@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca [8 x i32], align 4
  store i32 1, ptr %m1, align 4
  %t0 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 3, ptr %m2, align 4
  store ptr %m2, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t5, ptr %t4, align 8
  store ptr %m0, ptr %v39, align 8
  %t6 = getelementptr inbounds i8, ptr %v39, i64 8
  %t7 = getelementptr inbounds i8, ptr %m0, i64 32
  store ptr %t7, ptr %t6, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 32, i1 false)
  store i32 9, ptr %v40, align 4
  %t8 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 9, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 9, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v40, i64 12
  store i32 9, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v40, i64 16
  store i32 9, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v40, i64 20
  store i32 9, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v40, i64 24
  store i32 9, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v40, i64 28
  store i32 9, ptr %t14, align 4
  %t15 = call i32 @"??$add@V?$initializer_list@V?$initializer_list@H@std@@@std@@@@YAHAEBV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %v39)
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v40, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

define dso_local i32 @"?local_constexpr@@YAHXZ"() {
L0:
  %v43 = alloca [8 x i32], align 4
  %t0 = load atomic i32, ptr @"static.42.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.42.1.guard")
  %t4 = load atomic i32, ptr @"static.42.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v42 = getelementptr inbounds i8, ptr @"static.42.1", i64 0
  store i32 4, ptr @"nested.0.static.42.1.list.list", align 4
  store ptr @"nested.0.static.42.1.list.list", ptr @"static.42.1.list", align 8
  %t6 = getelementptr inbounds i8, ptr @"static.42.1.list", i64 8
  %t7 = getelementptr inbounds i8, ptr @"nested.0.static.42.1.list.list", i64 4
  store ptr %t7, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr @"static.42.1.list", i64 16
  store i32 5, ptr @"nested.1.static.42.1.list.list", align 4
  %t9 = getelementptr inbounds i8, ptr @"nested.1.static.42.1.list.list", i64 4
  store i32 6, ptr %t9, align 4
  store ptr @"nested.1.static.42.1.list.list", ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t8, i64 8
  %t11 = getelementptr inbounds i8, ptr @"nested.1.static.42.1.list.list", i64 8
  store ptr %t11, ptr %t10, align 8
  store ptr @"static.42.1.list", ptr %v42, align 8
  %t12 = getelementptr inbounds i8, ptr %v42, i64 8
  %t13 = getelementptr inbounds i8, ptr @"static.42.1.list", i64 32
  store ptr %t13, ptr %t12, align 8
  call void @_Init_thread_footer(ptr @"static.42.1.guard")
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 32, i1 false)
  store i32 7, ptr %v43, align 4
  %t14 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 7, ptr %t14, align 4
  %t15 = call i32 @"??$add@V?$initializer_list@V?$initializer_list@H@std@@@std@@@@YAHAEBV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr @"static.42.1")
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v43, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store i32 0, ptr %v45, align 4
  %t0 = call ptr @"?begin@?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@QEBAPEBV?$initializer_list@V?$initializer_list@H@std@@@2@XZ"(ptr @"?deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B")
  store ptr %t0, ptr %m0, align 8
  %t1 = call ptr @"?end@?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@QEBAPEBV?$initializer_list@V?$initializer_list@H@std@@@2@XZ"(ptr @"?deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B")
  store ptr %t1, ptr %m1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m0, align 8
  %t3 = load ptr, ptr %m1, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m0, align 8
  store ptr %t5, ptr %v46, align 8
  %t6 = load ptr, ptr %v46, align 8
  %t7 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t6)
  store ptr %t7, ptr %m2, align 8
  %t8 = call ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t6)
  store ptr %t8, ptr %m3, align 8
  br label %L5
L5:
  %t9 = load ptr, ptr %m2, align 8
  %t10 = load ptr, ptr %m3, align 8
  %t11 = icmp ne ptr %t9, %t10
  br i1 %t11, label %L6, label %L8
L6:
  %t12 = load ptr, ptr %m2, align 8
  store ptr %t12, ptr %v47, align 8
  %t13 = load i32, ptr %v45, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load ptr, ptr %v47, align 8
  %t16 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t15)
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  store i32 %t18, ptr %v45, align 4
  %t19 = load ptr, ptr %v47, align 8
  %t20 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t19)
  store ptr %t20, ptr %m4, align 8
  %t21 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t19)
  store ptr %t21, ptr %m5, align 8
  br label %L9
L9:
  %t22 = load ptr, ptr %m4, align 8
  %t23 = load ptr, ptr %m5, align 8
  %t24 = icmp ne ptr %t22, %t23
  br i1 %t24, label %L10, label %L12
L10:
  %t25 = load ptr, ptr %m4, align 8
  %t26 = load i32, ptr %t25, align 4
  store i32 %t26, ptr %v48, align 4
  %t27 = load i32, ptr %v48, align 4
  %t28 = load i32, ptr %v45, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v45, align 4
  br label %L11
L11:
  %t30 = load ptr, ptr %m4, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 4
  store ptr %t31, ptr %m4, align 8
  br label %L9
L12:
  br label %L7
L7:
  %t32 = load ptr, ptr %m2, align 8
  %t33 = getelementptr inbounds i8, ptr %t32, i64 16
  store ptr %t33, ptr %m2, align 8
  br label %L5
L8:
  br label %L3
L3:
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 16
  store ptr %t35, ptr %m0, align 8
  br label %L1
L4:
  %t36 = load i32, ptr %v45, align 4
  %t37 = call i32 @"??$add@V?$initializer_list@V?$initializer_list@H@std@@@std@@@@YAHAEBV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr @"?plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A")
  %t38 = mul nsw i32 %t37, 100
  %t39 = add nsw i32 %t36, %t38
  %t40 = call i32 @"?twice@@YAHXZ"()
  %t41 = add nsw i32 %t39, %t40
  %t42 = call i32 @"?twice@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  %t44 = call i32 @"?local@@YAHXZ"()
  %t45 = mul nsw i32 %t44, 1000
  %t46 = add nsw i32 %t43, %t45
  %t47 = call i32 @"?local_constexpr@@YAHXZ"()
  %t48 = add nsw i32 %t46, %t47
  %t49 = call i32 @"??$add@V?$initializer_list@V?$initializer_list@H@std@@@std@@@@YAHAEBV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr @"?nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B")
  %t50 = mul nsw i32 %t49, 3
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

define linkonce_odr dso_local i32 @"??$add@V?$initializer_list@V?$initializer_list@H@std@@@std@@@@YAHAEBV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v30, align 8
  store i32 0, ptr %v33, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v34, align 8
  %t7 = load i32, ptr %v33, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v34, align 8
  %t10 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t9)
  %t11 = trunc i64 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  store i32 %t12, ptr %v33, align 4
  %t13 = load ptr, ptr %v34, align 8
  %t14 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t13)
  store ptr %t14, ptr %m2, align 8
  %t15 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t13)
  store ptr %t15, ptr %m3, align 8
  br label %L5
L5:
  %t16 = load ptr, ptr %m2, align 8
  %t17 = load ptr, ptr %m3, align 8
  %t18 = icmp ne ptr %t16, %t17
  br i1 %t18, label %L6, label %L8
L6:
  %t19 = load ptr, ptr %m2, align 8
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %v35, align 4
  %t21 = load i32, ptr %v35, align 4
  %t22 = load i32, ptr %v33, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v33, align 4
  br label %L7
L7:
  %t24 = load ptr, ptr %m2, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  store ptr %t25, ptr %m2, align 8
  br label %L5
L8:
  br label %L3
L3:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 16
  store ptr %t27, ptr %m0, align 8
  br label %L1
L4:
  %t28 = load i32, ptr %v33, align 4
  ret i32 %t28
}

$"??$add@V?$initializer_list@V?$initializer_list@H@std@@@std@@@@YAHAEBV?$initializer_list@V?$initializer_list@H@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@QEBAPEBV?$initializer_list@V?$initializer_list@H@std@@@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@QEBAPEBV?$initializer_list@V?$initializer_list@H@std@@@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@QEBAPEBV?$initializer_list@V?$initializer_list@H@std@@@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@QEBAPEBV?$initializer_list@V?$initializer_list@H@std@@@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@V?$initializer_list@H@std@@@std@@QEBAPEBV?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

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

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B" = comdat any

@"?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B" = linkonce_odr dso_local global [48 x i8] zeroinitializer, comdat, align 8

@"nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list" = internal global [32 x i8] zeroinitializer, align 8

@"nested.0.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list" = internal global [8 x i8] zeroinitializer, align 4

@"nested.1.nested.0.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list" = internal global [4 x i8] zeroinitializer, align 4

@"nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list" = internal global [32 x i8] zeroinitializer, align 8

@"nested.0.nested.1.?$RT1@deep@@3V?$initializer_list@V?$initializer_list@V?$initializer_list@H@std@@@std@@@std@@B.list.list" = internal global [4 x i8] zeroinitializer, align 4

$"?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A" = comdat any

@"?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A" = linkonce_odr dso_local global [32 x i8] zeroinitializer, comdat, align 8

@"nested.0.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list" = internal global [4 x i8] zeroinitializer, align 4

@"nested.1.?$RT1@plain@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@A.list" = internal global [8 x i8] zeroinitializer, align 4

$"?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B" = comdat any

@"?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B" = linkonce_odr dso_local global [48 x i8] zeroinitializer, comdat, align 8

@"nested.0.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list" = internal global [8 x i8] zeroinitializer, align 4

@"nested.1.?$RT1@nn@@3V?$initializer_list@V?$initializer_list@H@std@@@std@@B.list" = internal global [4 x i8] zeroinitializer, align 4

@"static.37.0" = internal global [16 x i8] zeroinitializer, align 8

@"static.37.0.guard" = internal global i32 0, align 4

@"static.37.0.list" = internal global [32 x i8] zeroinitializer, align 8

@"nested.0.static.37.0.list.list" = internal global [4 x i8] zeroinitializer, align 4

@"nested.1.static.37.0.list.list" = internal global [4 x i8] zeroinitializer, align 4

@"static.42.1" = internal global [16 x i8] zeroinitializer, align 8

@"static.42.1.guard" = internal global i32 0, align 4

@"static.42.1.list" = internal global [32 x i8] zeroinitializer, align 8

@"nested.0.static.42.1.list.list" = internal global [4 x i8] zeroinitializer, align 4

@"nested.1.static.42.1.list.list" = internal global [8 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

