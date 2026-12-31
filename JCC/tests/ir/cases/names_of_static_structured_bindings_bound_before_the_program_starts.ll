target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?called@@3HA" = dso_local global i32 0, align 4

@"?other@@3HA" = dso_local global i32 77, align 4

@"?z@@3HA" = dso_local global i32 9, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Early@@QEAA@XZ"(ptr @"?early_one@@3UEarly@@A")
  ret void
}

@"?early_one@@3UEarly@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  call void @"?make@@YA?AUC@@H@Z"(ptr sret([40 x i8]) align 8 @"?$S1@@3UC@@A", i32 10)
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?$S1@@3UC@@A" = dso_local global [40 x i8] zeroinitializer, align 8

@"?a@@3$$QEAHEA" = dso_local constant ptr @"?$S1@@3UC@@A", align 8

@"?s@@3$$QEAUS@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?$S1@@3UC@@A", i64 4), align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??$get@$01@C@@QEHAA$$QEA_PXZ"(ptr @"?$S1@@3UC@@A")
  store ptr %t0, ptr @"?p@@3AEAHEA", align 8
  ret void
}

@"?p@@3AEAHEA" = dso_local global ptr null, align 8

@"?d@@3$$QEAUB@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?$S1@@3UC@@A", i64 16), align 8

@"?o@@3AEAHEA" = dso_local constant ptr @"?other@@3HA", align 8

@"?i@@3$$QEBHEB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?$S1@@3UC@@A", i64 32), align 8

@"?plain@@3UC@@A" = dso_local global <{ [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\15\00\00\00\16\00\00\00", ptr @"?z@@3HA", [24 x i8] c"\17\00\00\00\18\00\00\00\05\00\00\00\06\00\00\00\1B\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?$S2@@3AEAUC@@EA" = dso_local constant ptr @"?plain@@3UC@@A", align 8

@"?qa@@3AEAHEA" = dso_local constant ptr @"?plain@@3UC@@A", align 8

@"?qs@@3AEAUS@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 4), align 8

define internal void @"global.init.4"() {
L0:
  %t0 = load ptr, ptr @"?$S2@@3AEAUC@@EA", align 8
  %t1 = call ptr @"??$get@$01@C@@QEGAA$$QEA_PXZ"(ptr %t0)
  store ptr %t1, ptr @"?qp@@3AEAHEA", align 8
  ret void
}

@"?qp@@3AEAHEA" = dso_local global ptr null, align 8

@"?qd@@3AEAUB@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 16), align 8

@"?qo@@3AEAHEA" = dso_local constant ptr @"?other@@3HA", align 8

@"?qi@@3AEBHEB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 32), align 8

@"?$S3@@3$$QEAUC@@EA" = dso_local constant ptr @"?plain@@3UC@@A", align 8

@"?ua@@3$$QEAHEA" = dso_local constant ptr @"?plain@@3UC@@A", align 8

@"?us@@3$$QEAUS@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 4), align 8

define internal void @"global.init.5"() {
L0:
  %t0 = load ptr, ptr @"?$S3@@3$$QEAUC@@EA", align 8
  %t1 = call ptr @"??$get@$01@C@@QEHAA$$QEA_PXZ"(ptr %t0)
  store ptr %t1, ptr @"?up@@3AEAHEA", align 8
  ret void
}

@"?up@@3AEAHEA" = dso_local global ptr null, align 8

@"?ud@@3$$QEAUB@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 16), align 8

@"?uo@@3AEAHEA" = dso_local constant ptr @"?other@@3HA", align 8

@"?ui@@3$$QEBHEB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 32), align 8

@"?$S4@@3UP@N@@A" = internal global [20 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\02\00\00\00", align 4

@"?x@@3$$QEAHEA" = internal constant ptr @"?$S4@@3UP@N@@A", align 8

@"?y@@3$$QEAHEA" = internal constant ptr getelementptr inbounds (i8, ptr @"?$S4@@3UP@N@@A", i64 4), align 8

@"?$S5@@3UP@N@@B" = internal constant [20 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\02\00\00\00", align 4

define internal void @"global.init.6"() {
L0:
  %t0 = call ptr @"??$get@$0A@@N@@YAAEBHAEBUP@0@@Z"(ptr @"?$S5@@3UP@N@@B")
  store ptr %t0, ptr @"?cx@@3AEBHEB", align 8
  ret void
}

@"?cx@@3AEBHEB" = internal global ptr null, align 8

define internal void @"global.init.7"() {
L0:
  %t0 = call ptr @"??$get@$00@N@@YAAEBHAEBUP@0@@Z"(ptr @"?$S5@@3UP@N@@B")
  store ptr %t0, ptr @"?cy@@3AEBHEB", align 8
  ret void
}

@"?cy@@3AEBHEB" = internal global ptr null, align 8

define dso_local void @"?make@@YA?AUC@@H@Z"(ptr sret([40 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v103 = alloca i32, align 4
  store i32 %a0, ptr %v103, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 40, i1 false)
  %t0 = load i32, ptr %v103, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load i32, ptr %v103, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %t1, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %ret, i64 8
  store ptr @"?z@@3HA", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %ret, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 4, i1 false)
  %t7 = load i32, ptr %v103, align 4
  %t8 = add nsw i32 %t7, 2
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 4
  %t10 = load i32, ptr %v103, align 4
  %t11 = add nsw i32 %t10, 3
  store i32 %t11, ptr %t9, align 4
  %t12 = getelementptr inbounds i8, ptr %ret, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t12, i8 0, i64 12, i1 false)
  store i32 1, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store i32 2, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %t12, i64 8
  %t15 = load i32, ptr %v103, align 4
  %t16 = add nsw i32 %t15, 4
  store i32 %t16, ptr %t14, align 4
  ret void
}

define dso_local ptr @"??0Early@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr @"?qa@@3AEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr @"?qs@@3AEAUS@@EA", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr @"?qd@@3AEAUB@@EA", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr @"?qi@@3AEBHEB", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr @"?ua@@3$$QEAHEA", align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t15, %t18
  %t20 = load ptr, ptr @"?ud@@3$$QEAUB@@EA", align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 11
  %t23 = add nsw i32 %t19, %t22
  %t24 = load ptr, ptr @"?x@@3$$QEAHEA", align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 13
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr @"?y@@3$$QEAHEA", align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 17
  %t31 = add nsw i32 %t27, %t30
  %t32 = load ptr, ptr @"?o@@3AEAHEA", align 8
  %t33 = icmp eq ptr %t32, @"?other@@3HA"
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 1000
  %t36 = add nsw i32 %t31, %t35
  store i32 %t36, ptr %t1, align 4
  %t37 = load ptr, ptr @"?a@@3$$QEAHEA", align 8
  store i32 5, ptr %t37, align 4
  %t38 = load ptr, ptr %this.addr, align 8
  ret ptr %t38
}

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v144 = alloca ptr, align 8
  %v145 = alloca ptr, align 8
  %v146 = alloca ptr, align 8
  %v147 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"static.141.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.141.0.guard")
  %t4 = load atomic i32, ptr @"static.141.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v141 = getelementptr inbounds i8, ptr @"static.141.0", i64 0
  call void @"?make@@YA?AUC@@H@Z"(ptr sret([40 x i8]) align 8 %v141, i32 30)
  %t6 = call i32 @atexit(ptr @"static.end.2")
  call void @_Init_thread_footer(ptr @"static.141.0.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.141.0.guard0" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"static.141.0.guard0")
  %t11 = load atomic i32, ptr @"static.141.0.guard0" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = call ptr @"??$get@$01@C@@QEHAA$$QEA_PXZ"(ptr @"static.141.0")
  store ptr %t13, ptr @"static.141.0.ptr2", align 8
  call void @_Init_thread_footer(ptr @"static.141.0.guard0")
  br label %L6
L6:
  store ptr @"static.141.0", ptr %v142, align 8
  store ptr getelementptr inbounds (i8, ptr @"static.141.0", i64 4), ptr %v143, align 8
  %t14 = load ptr, ptr @"static.141.0.ptr2", align 8
  store ptr %t14, ptr %v144, align 8
  store ptr getelementptr inbounds (i8, ptr @"static.141.0", i64 16), ptr %v145, align 8
  store ptr @"?other@@3HA", ptr %v146, align 8
  store ptr getelementptr inbounds (i8, ptr @"static.141.0", i64 32), ptr %v147, align 8
  %t15 = load ptr, ptr %v142, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %t15, align 4
  %t18 = load ptr, ptr %v143, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v144, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load ptr, ptr %v145, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = load ptr, ptr %v146, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t26, %t28
  %t30 = load ptr, ptr %v147, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %v150 = alloca ptr, align 8
  %v151 = alloca ptr, align 8
  %v152 = alloca ptr, align 8
  %v153 = alloca ptr, align 8
  %v154 = alloca ptr, align 8
  %v155 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"static.149.1.guard0" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.149.1.guard0")
  %t4 = load atomic i32, ptr @"static.149.1.guard0" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr @"static.149.1", align 8
  %t7 = call ptr @"??$get@$01@C@@QEGAA$$QEA_PXZ"(ptr %t6)
  store ptr %t7, ptr @"static.149.1.ptr2", align 8
  call void @_Init_thread_footer(ptr @"static.149.1.guard0")
  br label %L3
L3:
  store ptr @"?plain@@3UC@@A", ptr %v150, align 8
  store ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 4), ptr %v151, align 8
  %t8 = load ptr, ptr @"static.149.1.ptr2", align 8
  store ptr %t8, ptr %v152, align 8
  store ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 16), ptr %v153, align 8
  store ptr @"?other@@3HA", ptr %v154, align 8
  store ptr getelementptr inbounds (i8, ptr @"?plain@@3UC@@A", i64 32), ptr %v155, align 8
  %t9 = load ptr, ptr %v150, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t9, align 4
  %t12 = load ptr, ptr %v151, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v152, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = load ptr, ptr %v153, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  %t21 = load ptr, ptr %v154, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load ptr, ptr %v155, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  ret i32 %t26
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v171 = alloca i32, align 4
  %t0 = load i32, ptr @"?early_one@@3UEarly@@A", align 4
  store i32 %t0, ptr %v171, align 4
  %t1 = load i32, ptr %v171, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = srem i32 %t2, 100003
  %t4 = call i32 @"?f@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?f@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v171, align 4
  %t9 = load i32, ptr %v171, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = srem i32 %t10, 100003
  %t12 = call i32 @"?g@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?g@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 2
  %t16 = add nsw i32 %t13, %t15
  store i32 %t16, ptr %v171, align 4
  %t17 = load i32, ptr %v171, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = srem i32 %t18, 100003
  %t20 = call i32 @"??$h@$03@@YAHXZ"()
  %t21 = add nsw i32 %t19, %t20
  %t22 = call i32 @"??$h@$04@@YAHXZ"()
  %t23 = mul nsw i32 %t22, 2
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"??$h@$03@@YAHXZ"()
  %t26 = mul nsw i32 %t25, 5
  %t27 = add nsw i32 %t24, %t26
  store i32 %t27, ptr %v171, align 4
  %t28 = load i32, ptr %v171, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = srem i32 %t29, 100003
  %t31 = call i32 @"?k@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  %t33 = call i32 @"?k@@YAHXZ"()
  %t34 = mul nsw i32 %t33, 2
  %t35 = add nsw i32 %t32, %t34
  store i32 %t35, ptr %v171, align 4
  %t36 = load i32, ptr %v171, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = srem i32 %t37, 100003
  %t39 = load ptr, ptr @"?a@@3$$QEAHEA", align 8
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t38, %t40
  %t42 = load ptr, ptr @"?s@@3$$QEAUS@@EA", align 8
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t41, %t43
  %t45 = load ptr, ptr @"?p@@3AEAHEA", align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t44, %t46
  %t48 = load ptr, ptr @"?d@@3$$QEAUB@@EA", align 8
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t47, %t49
  %t51 = load ptr, ptr @"?i@@3$$QEBHEB", align 8
  %t52 = load i32, ptr %t51, align 4
  %t53 = add nsw i32 %t50, %t52
  %t54 = load ptr, ptr @"?cx@@3AEBHEB", align 8
  %t55 = load i32, ptr %t54, align 4
  %t56 = mul nsw i32 %t55, 5
  %t57 = add nsw i32 %t53, %t56
  %t58 = load ptr, ptr @"?cy@@3AEBHEB", align 8
  %t59 = load i32, ptr %t58, align 4
  %t60 = mul nsw i32 %t59, 7
  %t61 = add nsw i32 %t57, %t60
  store i32 %t61, ptr %v171, align 4
  %t62 = load i32, ptr %v171, align 4
  %t63 = mul nsw i32 %t62, 100
  %t64 = load i32, ptr @"?called@@3HA", align 4
  %t65 = add nsw i32 %t63, %t64
  ret i32 %t65
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$S1@@3UC@@A", i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.1"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?plain@@3UC@@A", i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.2"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.141.0", i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t0)
  ret void
}

define linkonce_odr dso_local ptr @"??$get@$01@C@@QEHAA$$QEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?T@@YAXXZ"()
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"??$get@$01@C@@QEHAA$$QEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$01@C@@QEGAA$$QEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?T@@YAXXZ"()
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"??$get@$01@C@@QEGAA$$QEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@@N@@YAAEBHAEBUP@0@@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  call void @"?T@@YAXXZ"()
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load ptr, ptr %v85, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  ret ptr %t6
}

$"??$get@$0A@@N@@YAAEBHAEBUP@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00@N@@YAAEBHAEBUP@0@@Z"(ptr %a0) comdat {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  call void @"?T@@YAXXZ"()
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load ptr, ptr %v85, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  ret ptr %t6
}

$"??$get@$00@N@@YAAEBHAEBUP@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@$03@@YAHXZ"() comdat {
L0:
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v162 = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$h@$03@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$h@$03@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$h@$03@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v159 = getelementptr inbounds i8, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A", i64 0
  call void @"?make@@YA?AUC@@H@Z"(ptr sret([40 x i8]) align 8 %v159, i32 4)
  %t6 = call i32 @atexit(ptr @"static.end.3")
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$h@$03@@YAHXZ@4HA")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.guard0" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.guard0")
  %t11 = load atomic i32, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.guard0" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = call ptr @"??$get@$01@C@@QEHAA$$QEA_PXZ"(ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A")
  store ptr %t13, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.ptr2", align 8
  call void @_Init_thread_footer(ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.guard0")
  br label %L6
L6:
  store ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A", ptr %v160, align 8
  store ptr getelementptr inbounds (i8, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A", i64 4), ptr %v161, align 8
  %t14 = load ptr, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.ptr2", align 8
  store ptr %t14, ptr %v162, align 8
  store ptr getelementptr inbounds (i8, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A", i64 16), ptr %v163, align 8
  store ptr @"?other@@3HA", ptr %v164, align 8
  store ptr getelementptr inbounds (i8, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A", i64 32), ptr %v165, align 8
  %t15 = load ptr, ptr %v160, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %t15, align 4
  %t18 = load ptr, ptr %v161, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v162, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load ptr, ptr %v163, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = load ptr, ptr %v164, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t26, %t28
  %t30 = load ptr, ptr %v165, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

$"??$h@$03@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$04@@YAHXZ"() comdat {
L0:
  %v160 = alloca ptr, align 8
  %v161 = alloca ptr, align 8
  %v162 = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$h@$04@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$h@$04@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$h@$04@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v159 = getelementptr inbounds i8, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A", i64 0
  call void @"?make@@YA?AUC@@H@Z"(ptr sret([40 x i8]) align 8 %v159, i32 5)
  %t6 = call i32 @atexit(ptr @"static.end.4")
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$h@$04@@YAHXZ@4HA")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.guard0" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6, !prof !{!"branch_weights", i32 1, i32 2000}
L4:
  call void @_Init_thread_header(ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.guard0")
  %t11 = load atomic i32, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.guard0" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = call ptr @"??$get@$01@C@@QEHAA$$QEA_PXZ"(ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A")
  store ptr %t13, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.ptr2", align 8
  call void @_Init_thread_footer(ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.guard0")
  br label %L6
L6:
  store ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A", ptr %v160, align 8
  store ptr getelementptr inbounds (i8, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A", i64 4), ptr %v161, align 8
  %t14 = load ptr, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.ptr2", align 8
  store ptr %t14, ptr %v162, align 8
  store ptr getelementptr inbounds (i8, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A", i64 16), ptr %v163, align 8
  store ptr @"?other@@3HA", ptr %v164, align 8
  store ptr getelementptr inbounds (i8, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A", i64 32), ptr %v165, align 8
  %t15 = load ptr, ptr %v160, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %t15, align 4
  %t18 = load ptr, ptr %v161, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v162, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load ptr, ptr %v163, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = load ptr, ptr %v164, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t26, %t28
  %t30 = load ptr, ptr %v165, align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

$"??$h@$04@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@@YAHXZ"() comdat {
L0:
  %v168 = alloca ptr, align 8
  %v169 = alloca ptr, align 8
  store ptr @"?$S1@?1??k@@YAHXZ@4UP@N@@A", ptr %v168, align 8
  store ptr getelementptr inbounds (i8, ptr @"?$S1@?1??k@@YAHXZ@4UP@N@@A", i64 4), ptr %v169, align 8
  %t0 = load ptr, ptr %v168, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v169, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t1, %t4
  ret i32 %t5
}

$"?k@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?T@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret void
}

$"?T@@YAXXZ" = comdat any

define internal void @"static.end.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$S1@?1???$h@$03@@YAHXZ@4UC@@A", i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$S1@?1???$h@$04@@YAHXZ@4UC@@A", i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t0)
  ret void
}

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
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.141.0" = internal global [40 x i8] zeroinitializer, align 8

@"static.141.0.guard" = internal global i32 0, align 4

@"static.141.0.guard0" = internal global i32 0, align 4

@"static.141.0.ptr2" = internal global ptr null, align 8

@"static.149.1" = internal constant ptr @"?plain@@3UC@@A", align 8

@"static.149.1.guard0" = internal global i32 0, align 4

@"static.149.1.ptr2" = internal global ptr null, align 8

$"?$S1@?1???$h@$03@@YAHXZ@4UC@@A" = comdat any

@"?$S1@?1???$h@$03@@YAHXZ@4UC@@A" = linkonce_odr dso_local global [40 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1???$h@$03@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1???$h@$03@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.guard0" = comdat any

@"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.guard0" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.ptr2" = comdat any

@"?$S1@?1???$h@$03@@YAHXZ@4UC@@A.ptr2" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$S1@?1???$h@$04@@YAHXZ@4UC@@A" = comdat any

@"?$S1@?1???$h@$04@@YAHXZ@4UC@@A" = linkonce_odr dso_local global [40 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1???$h@$04@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1???$h@$04@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.guard0" = comdat any

@"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.guard0" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.ptr2" = comdat any

@"?$S1@?1???$h@$04@@YAHXZ@4UC@@A.ptr2" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$S1@?1??k@@YAHXZ@4UP@N@@A" = comdat any

@"?$S1@?1??k@@YAHXZ@4UP@N@@A" = linkonce_odr dso_local global [20 x i8] c"\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\01\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

