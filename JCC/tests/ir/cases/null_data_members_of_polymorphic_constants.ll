target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g1@@3QBUB@@B", i8 0, i64 96, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?g1@@3QBUB@@B", i64 8
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?g1@@3QBUB@@B", i64 40
  store i32 -1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?g1@@3QBUB@@B", i64 72
  store i32 -1, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 @"?g1@@3QBUB@@B", i8 0, i64 32, i1 false)
  %t3 = getelementptr inbounds i8, ptr @"?g1@@3QBUB@@B", i64 8
  store i32 -1, ptr %t3, align 4
  store ptr @"??_7A@@6B@", ptr @"?g1@@3QBUB@@B", align 8
  store ptr @"??_7B@@6B@", ptr @"?g1@@3QBUB@@B", align 8
  %t4 = getelementptr inbounds i8, ptr @"?g1@@3QBUB@@B", i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 32, i1 false)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 -1, ptr %t5, align 4
  store ptr @"??_7A@@6B@", ptr %t4, align 8
  store ptr @"??_7B@@6B@", ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr @"?g1@@3QBUB@@B", i64 64
  store ptr @"??_7A@@6B@", ptr %t6, align 8
  store ptr @"??_7B@@6B@", ptr %t6, align 8
  ret void
}

@"?g1@@3QBUB@@B" = internal global [96 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g2@@3QBUA@@B", i8 0, i64 72, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?g2@@3QBUA@@B", i64 8
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?g2@@3QBUA@@B", i64 32
  store i32 -1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?g2@@3QBUA@@B", i64 56
  store i32 -1, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 @"?g2@@3QBUA@@B", i8 0, i64 24, i1 false)
  %t3 = getelementptr inbounds i8, ptr @"?g2@@3QBUA@@B", i64 8
  store i32 -1, ptr %t3, align 4
  store ptr @"??_7A@@6B@", ptr @"?g2@@3QBUA@@B", align 8
  %t4 = getelementptr inbounds i8, ptr @"?g2@@3QBUA@@B", i64 24
  store ptr @"??_7A@@6B@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 24
  store ptr @"??_7A@@6B@", ptr %t5, align 8
  ret void
}

@"?g2@@3QBUA@@B" = internal global [72 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g3@@3PAUA@@A", i8 0, i64 48, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?g3@@3PAUA@@A", i64 8
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?g3@@3PAUA@@A", i64 32
  store i32 -1, ptr %t1, align 4
  store ptr @"??_7A@@6B@", ptr @"?g3@@3PAUA@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g3@@3PAUA@@A", i64 24
  store ptr @"??_7A@@6B@", ptr %t2, align 8
  ret void
}

@"?g3@@3PAUA@@A" = dso_local global [48 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g4@@3PAUM@@A", i8 0, i64 72, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?g4@@3PAUM@@A", i64 8
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?g4@@3PAUM@@A", i64 32
  store i32 -1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?g4@@3PAUM@@A", i64 56
  store i32 -1, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 @"?g4@@3PAUM@@A", i8 0, i64 24, i1 false)
  %t3 = getelementptr inbounds i8, ptr @"?g4@@3PAUM@@A", i64 8
  store i32 -1, ptr %t3, align 4
  store ptr @"??_7A@@6B@", ptr @"?g4@@3PAUM@@A", align 8
  %t4 = getelementptr inbounds i8, ptr @"?g4@@3PAUM@@A", i64 24
  store ptr @"??_7A@@6B@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 24
  store ptr @"??_7A@@6B@", ptr %t5, align 8
  ret void
}

@"?g4@@3PAUM@@A" = dso_local global [72 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.4"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g5@@3PAUX@@A", i8 0, i64 80, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?g5@@3PAUX@@A", i64 16
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?g5@@3PAUX@@A", i64 56
  store i32 -1, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 @"?g5@@3PAUX@@A", i8 0, i64 40, i1 false)
  %t2 = getelementptr inbounds i8, ptr @"?g5@@3PAUX@@A", i64 16
  store i32 -1, ptr %t2, align 4
  store i32 1, ptr @"?g5@@3PAUX@@A", align 4
  %t3 = getelementptr inbounds i8, ptr @"?g5@@3PAUX@@A", i64 8
  store ptr @"??_7A@@6B@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr @"?g5@@3PAUX@@A", i64 40
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store ptr @"??_7A@@6B@", ptr %t5, align 8
  ret void
}

@"?g5@@3PAUX@@A" = dso_local global [80 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.5"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g6@@3UW@@A", i8 0, i64 56, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?g6@@3UW@@A", i64 8
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?g6@@3UW@@A", i64 32
  store i32 -1, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 @"?g6@@3UW@@A", i8 0, i64 48, i1 false)
  %t2 = getelementptr inbounds i8, ptr @"?g6@@3UW@@A", i64 8
  store i32 -1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?g6@@3UW@@A", i64 32
  store i32 -1, ptr %t3, align 4
  store ptr @"??_7A@@6B@", ptr @"?g6@@3UW@@A", align 8
  %t4 = getelementptr inbounds i8, ptr @"?g6@@3UW@@A", i64 24
  store ptr @"??_7A@@6B@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr @"?g6@@3UW@@A", i64 48
  store i32 3, ptr %t5, align 4
  ret void
}

@"?g6@@3UW@@A" = dso_local global [56 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.6"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g7@@3UW@@A", i8 0, i64 56, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?g7@@3UW@@A", i64 8
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?g7@@3UW@@A", i64 32
  store i32 -1, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 @"?g7@@3UW@@A", i8 0, i64 48, i1 false)
  %t2 = getelementptr inbounds i8, ptr @"?g7@@3UW@@A", i64 8
  store i32 -1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?g7@@3UW@@A", i64 32
  store i32 -1, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 8 @"?g7@@3UW@@A", i8 0, i64 24, i1 false)
  %t4 = getelementptr inbounds i8, ptr @"?g7@@3UW@@A", i64 8
  store i32 -1, ptr %t4, align 4
  store ptr @"??_7A@@6B@", ptr @"?g7@@3UW@@A", align 8
  %t5 = getelementptr inbounds i8, ptr @"?g7@@3UW@@A", i64 24
  store ptr @"??_7A@@6B@", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr @"?g7@@3UW@@A", i64 48
  store i32 4, ptr %t6, align 4
  ret void
}

@"?g7@@3UW@@A" = dso_local global [56 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

define internal void @"global.init.7"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?g8@@3UW@@B", i8 0, i64 56, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?g8@@3UW@@B", i64 8
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?g8@@3UW@@B", i64 32
  store i32 -1, ptr %t1, align 4
  store ptr @"??_7A@@6B@", ptr @"?g8@@3UW@@B", align 8
  %t2 = getelementptr inbounds i8, ptr @"?g8@@3UW@@B", i64 24
  store ptr @"??_7A@@6B@", ptr %t2, align 8
  ret void
}

@"?g8@@3UW@@B" = internal global [56 x i8] c"\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?g9@@3PAUV@@A" = dso_local global [24 x i8] c"\FF\FF\FF\FF\05\00\00\00\FF\FF\FF\FF\05\00\00\00\FF\FF\FF\FF\05\00\00\00", align 4

@"?h1@@3PAUY@@A" = dso_local global [24 x i8] c"\FF\FF\FF\FF\05\00\00\00\06\00\00\00\FF\FF\FF\FF\05\00\00\00\00\00\00\00", align 4

@"?h2@@3UY@@A" = dso_local global [12 x i8] c"\FF\FF\FF\FF\05\00\00\00\00\00\00\00", align 4

define dso_local i32 @"?one@@YAHAEBUA@@@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

define dso_local i32 @"?two@@YAHAEBUV@@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = load ptr, ptr %v57, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t5, -1
  %t7 = zext i1 %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [8 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %m15 = alloca [8 x i8], align 8
  %v60 = alloca i32, align 4
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca [3 x ptr], align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store i32 0, ptr %v60, align 4
  store ptr @"?g1@@3QBUB@@B", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?g1@@3QBUB@@B", i64 96
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  store ptr %t4, ptr %v61, align 8
  %t5 = load i32, ptr %v60, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = load ptr, ptr %v61, align 8
  %t8 = call i32 @"?one@@YAHAEBUA@@@Z"(ptr %t7)
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v60, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 32
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  store ptr @"?g2@@3QBUA@@B", ptr %m2, align 8
  %t12 = getelementptr inbounds i8, ptr @"?g2@@3QBUA@@B", i64 72
  store ptr %t12, ptr %m3, align 8
  br label %L5
L5:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = load ptr, ptr %m3, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L6, label %L8
L6:
  %t16 = load ptr, ptr %m2, align 8
  store ptr %t16, ptr %v62, align 8
  %t17 = load i32, ptr %v60, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = load ptr, ptr %v62, align 8
  %t20 = call i32 @"?one@@YAHAEBUA@@@Z"(ptr %t19)
  %t21 = add nsw i32 %t18, %t20
  store i32 %t21, ptr %v60, align 4
  br label %L7
L7:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 24
  store ptr %t23, ptr %m2, align 8
  br label %L5
L8:
  store ptr @"?g3@@3PAUA@@A", ptr %m4, align 8
  %t24 = getelementptr inbounds i8, ptr @"?g3@@3PAUA@@A", i64 48
  store ptr %t24, ptr %m5, align 8
  br label %L9
L9:
  %t25 = load ptr, ptr %m4, align 8
  %t26 = load ptr, ptr %m5, align 8
  %t27 = icmp ne ptr %t25, %t26
  br i1 %t27, label %L10, label %L12
L10:
  %t28 = load ptr, ptr %m4, align 8
  store ptr %t28, ptr %v63, align 8
  %t29 = load i32, ptr %v60, align 4
  %t30 = mul nsw i32 %t29, 3
  %t31 = load ptr, ptr %v63, align 8
  %t32 = call i32 @"?one@@YAHAEBUA@@@Z"(ptr %t31)
  %t33 = add nsw i32 %t30, %t32
  store i32 %t33, ptr %v60, align 4
  br label %L11
L11:
  %t34 = load ptr, ptr %m4, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 24
  store ptr %t35, ptr %m4, align 8
  br label %L9
L12:
  store ptr @"?g4@@3PAUM@@A", ptr %m6, align 8
  %t36 = getelementptr inbounds i8, ptr @"?g4@@3PAUM@@A", i64 72
  store ptr %t36, ptr %m7, align 8
  br label %L13
L13:
  %t37 = load ptr, ptr %m6, align 8
  %t38 = load ptr, ptr %m7, align 8
  %t39 = icmp ne ptr %t37, %t38
  br i1 %t39, label %L14, label %L16
L14:
  %t40 = load ptr, ptr %m6, align 8
  store ptr %t40, ptr %v64, align 8
  %t41 = load i32, ptr %v60, align 4
  %t42 = mul nsw i32 %t41, 3
  %t43 = load ptr, ptr %v64, align 8
  %t44 = call i32 @"?one@@YAHAEBUA@@@Z"(ptr %t43)
  %t45 = add nsw i32 %t42, %t44
  store i32 %t45, ptr %v60, align 4
  br label %L15
L15:
  %t46 = load ptr, ptr %m6, align 8
  %t47 = getelementptr inbounds i8, ptr %t46, i64 24
  store ptr %t47, ptr %m6, align 8
  br label %L13
L16:
  store ptr @"?g5@@3PAUX@@A", ptr %m8, align 8
  %t48 = getelementptr inbounds i8, ptr @"?g5@@3PAUX@@A", i64 80
  store ptr %t48, ptr %m9, align 8
  br label %L17
L17:
  %t49 = load ptr, ptr %m8, align 8
  %t50 = load ptr, ptr %m9, align 8
  %t51 = icmp ne ptr %t49, %t50
  br i1 %t51, label %L18, label %L20
L18:
  %t52 = load ptr, ptr %m8, align 8
  store ptr %t52, ptr %v65, align 8
  %t53 = load i32, ptr %v60, align 4
  %t54 = mul nsw i32 %t53, 3
  %t55 = load ptr, ptr %v65, align 8
  %t56 = getelementptr inbounds i8, ptr %t55, i64 8
  %t57 = call i32 @"?one@@YAHAEBUA@@@Z"(ptr %t56)
  %t58 = add nsw i32 %t54, %t57
  %t59 = load ptr, ptr %v65, align 8
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t58, %t60
  %t62 = load ptr, ptr %v65, align 8
  %t63 = getelementptr inbounds i8, ptr %t62, i64 32
  %t64 = load i32, ptr %t63, align 4
  %t65 = add nsw i32 %t61, %t64
  store i32 %t65, ptr %v60, align 4
  br label %L19
L19:
  %t66 = load ptr, ptr %m8, align 8
  %t67 = getelementptr inbounds i8, ptr %t66, i64 40
  store ptr %t67, ptr %m8, align 8
  br label %L17
L20:
  call void @llvm.memset.p0.i64(ptr align 8 %v66, i8 0, i64 24, i1 false)
  store ptr @"?g6@@3UW@@A", ptr %v66, align 8
  %t68 = getelementptr inbounds i8, ptr %v66, i64 8
  store ptr @"?g7@@3UW@@A", ptr %t68, align 8
  %t69 = getelementptr inbounds i8, ptr %v66, i64 16
  store ptr @"?g8@@3UW@@B", ptr %t69, align 8
  store ptr %v66, ptr %m10, align 8
  %t70 = getelementptr inbounds i8, ptr %v66, i64 24
  store ptr %t70, ptr %m11, align 8
  br label %L21
L21:
  %t71 = load ptr, ptr %m10, align 8
  %t72 = load ptr, ptr %m11, align 8
  %t73 = icmp ne ptr %t71, %t72
  br i1 %t73, label %L22, label %L24
L22:
  %t74 = load ptr, ptr %m10, align 8
  %t75 = load ptr, ptr %t74, align 8
  store ptr %t75, ptr %v67, align 8
  %t76 = load i32, ptr %v60, align 4
  %t77 = mul nsw i32 %t76, 3
  %t78 = load ptr, ptr %v67, align 8
  %t79 = sext i32 0 to i64
  %t80 = mul i64 %t79, 24
  %t81 = getelementptr inbounds i8, ptr %t78, i64 %t80
  %t82 = call i32 @"?one@@YAHAEBUA@@@Z"(ptr %t81)
  %t83 = mul nsw i32 %t82, 2
  %t84 = add nsw i32 %t77, %t83
  %t85 = load ptr, ptr %v67, align 8
  %t86 = sext i32 1 to i64
  %t87 = mul i64 %t86, 24
  %t88 = getelementptr inbounds i8, ptr %t85, i64 %t87
  %t89 = call i32 @"?one@@YAHAEBUA@@@Z"(ptr %t88)
  %t90 = add nsw i32 %t84, %t89
  %t91 = load ptr, ptr %v67, align 8
  %t92 = getelementptr inbounds i8, ptr %t91, i64 48
  %t93 = load i32, ptr %t92, align 4
  %t94 = add nsw i32 %t90, %t93
  store i32 %t94, ptr %v60, align 4
  br label %L23
L23:
  %t95 = load ptr, ptr %m10, align 8
  %t96 = getelementptr inbounds i8, ptr %t95, i64 8
  store ptr %t96, ptr %m10, align 8
  br label %L21
L24:
  store ptr @"?g9@@3PAUV@@A", ptr %m12, align 8
  %t97 = getelementptr inbounds i8, ptr @"?g9@@3PAUV@@A", i64 24
  store ptr %t97, ptr %m13, align 8
  br label %L25
L25:
  %t98 = load ptr, ptr %m12, align 8
  %t99 = load ptr, ptr %m13, align 8
  %t100 = icmp ne ptr %t98, %t99
  br i1 %t100, label %L26, label %L28
L26:
  %t101 = load ptr, ptr %m12, align 8
  store ptr %t101, ptr %v68, align 8
  %t102 = load i32, ptr %v60, align 4
  %t103 = mul nsw i32 %t102, 3
  %t104 = load ptr, ptr %v68, align 8
  %t105 = call i32 @"?two@@YAHAEBUV@@@Z"(ptr %t104)
  %t106 = add nsw i32 %t103, %t105
  store i32 %t106, ptr %v60, align 4
  br label %L27
L27:
  %t107 = load ptr, ptr %m12, align 8
  %t108 = getelementptr inbounds i8, ptr %t107, i64 8
  store ptr %t108, ptr %m12, align 8
  br label %L25
L28:
  store ptr @"?h1@@3PAUY@@A", ptr %m14, align 8
  %t109 = getelementptr inbounds i8, ptr @"?h1@@3PAUY@@A", i64 24
  store ptr %t109, ptr %m15, align 8
  br label %L29
L29:
  %t110 = load ptr, ptr %m14, align 8
  %t111 = load ptr, ptr %m15, align 8
  %t112 = icmp ne ptr %t110, %t111
  br i1 %t112, label %L30, label %L32
L30:
  %t113 = load ptr, ptr %m14, align 8
  store ptr %t113, ptr %v69, align 8
  %t114 = load i32, ptr %v60, align 4
  %t115 = mul nsw i32 %t114, 3
  %t116 = load ptr, ptr %v69, align 8
  %t117 = call i32 @"?two@@YAHAEBUV@@@Z"(ptr %t116)
  %t118 = add nsw i32 %t115, %t117
  %t119 = load ptr, ptr %v69, align 8
  %t120 = getelementptr inbounds i8, ptr %t119, i64 8
  %t121 = load i32, ptr %t120, align 4
  %t122 = add nsw i32 %t118, %t121
  store i32 %t122, ptr %v60, align 4
  br label %L31
L31:
  %t123 = load ptr, ptr %m14, align 8
  %t124 = getelementptr inbounds i8, ptr %t123, i64 12
  store ptr %t124, ptr %m14, align 8
  br label %L29
L32:
  %t125 = load i32, ptr %v60, align 4
  %t126 = mul nsw i32 %t125, 3
  %t127 = call i32 @"?two@@YAHAEBUV@@@Z"(ptr @"?h2@@3UY@@A")
  %t128 = add nsw i32 %t126, %t127
  ret i32 %t128
}

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@B@@UEBAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@A@@UEBAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@B@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 20, %t2
  ret i32 %t3
}

$"?f@B@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t2, -1
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 8, %t4
  ret i32 %t5
}

$"?f@A@@UEBAHXZ" = comdat any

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

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

