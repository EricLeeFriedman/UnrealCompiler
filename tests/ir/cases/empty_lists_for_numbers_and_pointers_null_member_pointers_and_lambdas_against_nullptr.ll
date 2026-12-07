target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHPEAUS@@@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?f@@YAHUV@@@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?g@@YAHHPEAUS@@PEQ1@H@Z"(i32 %a0, ptr %a1, i32 %a2) {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  store ptr %a1, ptr %v26, align 8
  store i32 %a2, ptr %v27, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = load ptr, ptr %v26, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t0, %t3
  %t5 = load i32, ptr %v27, align 4
  %t6 = icmp ne i32 %t5, -1
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?r@@YAHAEBHAEBN@Z"(ptr %a0, ptr %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?t4@@YAHP6AHXZ@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 1
}

define dso_local i32 @"?t4@@YAHUV@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 2
}

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %t0 = call i32 @"?f@@YAHPEAUS@@@Z"(ptr null)
  %t1 = call i32 @"?g@@YAHHPEAUS@@PEQ1@H@Z"(i32 0, ptr null, i32 -1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?g@@YAHHPEAUS@@PEQ1@H@Z"(i32 3, ptr null, i32 -1)
  %t4 = add nsw i32 %t2, %t3
  store i32 0, ptr %m0, align 4
  %t5 = sitofp i32 2 to double
  store double %t5, ptr %m1, align 8
  %t6 = call i32 @"?r@@YAHAEBHAEBN@Z"(ptr %m0, ptr %m1)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?g2@@YAHHPEAUS2@@PEQ1@H@Z"(i32 %a0, ptr %a1, i32 %a2) {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  store ptr %a1, ptr %v41, align 8
  store i32 %a2, ptr %v42, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = load ptr, ptr %v41, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t0, %t3
  %t5 = load i32, ptr %v42, align 4
  %t6 = icmp ne i32 %t5, -1
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?h3@@YAHXZ"() {
L0:
  %v45 = alloca i32, align 4
  store i32 -1, ptr %v45, align 4
  %t0 = call i32 @"?g2@@YAHHPEAUS2@@PEQ1@H@Z"(i32 0, ptr null, i32 -1)
  %t1 = load i32, ptr %v45, align 4
  %t2 = icmp ne i32 %t1, -1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define dso_local i32 @"?h2@@YAHXZ"() {
L0:
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %t0 = call ptr @"??0H@@QEAA@XZ"(ptr %v52)
  store i32 -1, ptr %v53, align 4
  %t1 = load i32, ptr %v53, align 4
  store i32 %t1, ptr %v54, align 4
  %t2 = load i32, ptr %v52, align 4
  %t3 = icmp ne i32 %t2, -1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = load i32, ptr %v54, align 4
  %t6 = icmp ne i32 %t5, -1
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t8 = add nsw i32 %t4, %t7
  %t9 = load i32, ptr %v53, align 4
  %t10 = icmp eq i32 %t9, -1
  br i1 %t10, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t11 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"?pick6@@YAHUA6@@@Z"(i8 %a0) {
L0:
  %v65 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v65, align 1
  ret i32 1
}

define dso_local i32 @"?pick6@@YAHUB6@@@Z"(i8 %a0) {
L0:
  %v67 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v67, align 1
  ret i32 2
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define dso_local i32 @"?call6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call ptr @"??$?0V<lambda_1>@?0??call6@@YAHXZ@@B6@@QEAA@V<lambda_1>@?0??call6@@YAHXZ@@Z"(ptr %m0, i8 %t0)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?pick6@@YAHUB6@@@Z"(i8 %t2)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?h@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?h3@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?h2@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?call6@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 -1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??call6@@YAHXZ@@B6@@QEAA@V<lambda_1>@?0??call6@@YAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v62, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"lambda.0"(ptr %v62)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0V<lambda_1>@?0??call6@@YAHXZ@@B6@@QEAA@V<lambda_1>@?0??call6@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

