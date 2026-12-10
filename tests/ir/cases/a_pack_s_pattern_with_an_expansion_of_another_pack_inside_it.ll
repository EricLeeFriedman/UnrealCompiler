target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v52, align 8
  store i32 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v53, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v54, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v52, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  %v52 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 8, i1 false)
  store i32 3, ptr %v50, align 4
  %t0 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  store i32 5, ptr %v51, align 4
  %t1 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 6, ptr %t1, align 4
  store i32 0, ptr %v52, align 4
  store ptr %v52, ptr %m0, align 8
  call void @"??$Do@V<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAX$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z"(ptr %m0, ptr %v50, ptr %v51)
  %t2 = load i32, ptr %v52, align 4
  %t3 = call i32 @"??$Sums@UT2@@U1@@?$Visit@U?$Seq@$0A@$00@@@@SAHAEAUT2@@0@Z"(ptr %v50, ptr %v51)
  %t4 = mul nsw i32 %t3, 10000
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"??$Do@V<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAX$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v45 = alloca [3 x i32], align 4
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v56, align 8
  store ptr %a2, ptr %v57, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 12, i1 false)
  store i32 0, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  %t1 = load ptr, ptr %v37, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load ptr, ptr %v57, align 8
  call void @"??$Invoke@$0A@AEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z"(ptr %t1, ptr %t2, ptr %t3)
  store i32 0, ptr %t0, align 4
  %t4 = getelementptr inbounds i8, ptr %v45, i64 8
  %t5 = load ptr, ptr %v37, align 8
  %t6 = load ptr, ptr %v56, align 8
  %t7 = load ptr, ptr %v57, align 8
  call void @"??$Invoke@$00AEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z"(ptr %t5, ptr %t6, ptr %t7)
  store i32 0, ptr %t4, align 4
  ret void
}

$"??$Do@V<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAX$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Sums@UT2@@U1@@?$Visit@U?$Seq@$0A@$00@@@@SAHAEAUT2@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v46 = alloca [2 x i32], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v56, align 8
  store ptr %a1, ptr %v57, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  %t0 = mul i32 0, 50
  %t1 = load ptr, ptr %v56, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 0, %t2
  %t4 = load ptr, ptr %v57, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = add i32 %t0, %t6
  store i32 %t7, ptr %v46, align 4
  %t8 = getelementptr inbounds i8, ptr %v46, i64 4
  %t9 = mul i32 1, 50
  %t10 = load ptr, ptr %v56, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 0, %t11
  %t13 = load ptr, ptr %v57, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = add i32 %t9, %t15
  store i32 %t16, ptr %t8, align 4
  store i32 0, ptr %v47, align 4
  store ptr %v46, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %v46, i64 8
  store ptr %t17, ptr %m1, align 8
  br label %L1
L1:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load ptr, ptr %m1, align 8
  %t20 = icmp ne ptr %t18, %t19
  br i1 %t20, label %L2, label %L4
L2:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v48, align 4
  %t23 = load i32, ptr %v47, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = load i32, ptr %v48, align 4
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v47, align 4
  br label %L3
L3:
  %t27 = load ptr, ptr %m0, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  store ptr %t28, ptr %m0, align 8
  br label %L1
L4:
  %t29 = load i32, ptr %v47, align 4
  ret i32 %t29
}

$"??$Sums@UT2@@U1@@?$Visit@U?$Seq@$0A@$00@@@@SAHAEAUT2@@0@Z" = comdat any

define linkonce_odr dso_local void @"??$Invoke@$0A@AEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v56, align 8
  store ptr %a2, ptr %v57, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v56, align 8
  %t2 = call ptr @"??$Get@$0A@@T2@@QEAAAEAHXZ"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v57, align 8
  %t5 = call ptr @"??$Get@$0A@@T2@@QEAAAEAHXZ"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  call void @"lambda.0"(ptr %t0, i32 %t3, i32 %t6)
  ret void
}

$"??$Invoke@$0A@AEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z" = comdat any

define linkonce_odr dso_local void @"??$Invoke@$00AEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v56, align 8
  store ptr %a2, ptr %v57, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v56, align 8
  %t2 = call ptr @"??$Get@$00@T2@@QEAAAEAHXZ"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v57, align 8
  %t5 = call ptr @"??$Get@$00@T2@@QEAAAEAHXZ"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  call void @"lambda.0"(ptr %t0, i32 %t3, i32 %t6)
  ret void
}

$"??$Invoke@$00AEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@AEAU3@@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAV<lambda_1>@?0??run@@YAHXZ@AEAUT2@@1@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$0A@@T2@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp eq i32 0, 0
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  br label %L3
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  br label %L3
L3:
  %t4 = phi ptr [ %t1, %L1 ], [ %t3, %L2 ]
  ret ptr %t4
}

$"??$Get@$0A@@T2@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$00@T2@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp eq i32 1, 0
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  br label %L3
L2:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  br label %L3
L3:
  %t4 = phi ptr [ %t1, %L1 ], [ %t3, %L2 ]
  ret ptr %t4
}

$"??$Get@$00@T2@@QEAAAEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

