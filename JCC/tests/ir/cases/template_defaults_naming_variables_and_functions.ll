target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@S@@2HA" = dso_local global i32 4, align 4

@"?global@@3HA" = dso_local global i32 11, align 4

$"?pair@@3UPair@@A" = comdat any

@"?pair@@3UPair@@A" = linkonce_odr dso_local global [8 x i8] c"\0D\00\00\00\0E\00\00\00", comdat, align 4

define dso_local i32 @"?g@S@@SAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?over@S@@SAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?over@S@@SAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  ret i32 8
}

define dso_local i32 @"?function@@YAHXZ"() {
L0:
  ret i32 12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v72 = alloca i32, align 4
  %t0 = call i32 @"?of@?$Held@$1?global@@3HA$0A@@@SAHXZ"()
  %t1 = call i32 @"?of@?$Held@$1?s@S@@2HA$1?function@@YAHXZ@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?of@?$Held@$1?global@@3HA$1?function@@YAHXZ@@SAHXZ"()
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = add nsw i32 %t6, 0
  %t8 = add nsw i32 %t7, 7
  store i32 %t8, ptr %v72, align 4
  %t9 = load i32, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t10 = load i32, ptr %m0, align 4
  %t11 = call i32 @"??$told@US@@$1?s@1@2HA$1?g@1@SAHXZ$1?f@1@QEAAHXZ$0A@$1?global@@3HA@@YAHUS@@@Z"(i32 %t10)
  %t12 = add nsw i32 %t9, %t11
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t13 = load i32, ptr %m1, align 4
  %t14 = call i32 @"?of@?$Told@US@@$1?global@@3HA$1?function@@YAHXZ$MP81@EAAHXZ1?f@1@QEAAHXZ$MPEQ1@H0A@$1?over@1@SAHXZ@@SAHUS@@@Z"(i32 %t13)
  %t15 = mul nsw i32 %t14, 2
  %t16 = add nsw i32 %t12, %t15
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t17 = load i32, ptr %m2, align 4
  %t18 = call i32 @"??$deduced@US@@$MPEAH61?pair@@3UPair@@Ab@@$MP6AHXZ1?g@1@SAHXZ$0?0$0A@@@YAHUS@@@Z"(i32 %t17)
  %t19 = mul nsw i32 %t18, 3
  %t20 = add nsw i32 %t16, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"?of@?$Held@$1?global@@3HA$0A@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?global@@3HA", align 4
  %t1 = icmp eq ptr null, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 null()
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L2 ]
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?of@?$Held@$1?global@@3HA$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?of@?$Held@$1?s@S@@2HA$1?function@@YAHXZ@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?s@S@@2HA", align 4
  %t1 = icmp eq ptr @"?function@@YAHXZ", null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"?function@@YAHXZ"()
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L2 ]
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?of@?$Held@$1?s@S@@2HA$1?function@@YAHXZ@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?of@?$Held@$1?global@@3HA$1?function@@YAHXZ@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?global@@3HA", align 4
  %t1 = icmp eq ptr @"?function@@YAHXZ", null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"?function@@YAHXZ"()
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ %t2, %L2 ]
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"?of@?$Held@$1?global@@3HA$1?function@@YAHXZ@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$told@US@@$1?s@1@2HA$1?g@1@SAHXZ$1?f@1@QEAAHXZ$0A@$1?global@@3HA@@YAHUS@@@Z"(i32 %a0) comdat {
L0:
  %v38 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr @"?s@S@@2HA", align 4
  %t1 = call i32 @"?g@S@@SAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f@S@@QEAAHXZ"(ptr %v38)
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %v38, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t6, %t10
  %t12 = load i32, ptr @"?global@@3HA", align 4
  %t13 = mul nsw i32 %t12, 11
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"??$told@US@@$1?s@1@2HA$1?g@1@SAHXZ$1?f@1@QEAAHXZ$0A@$1?global@@3HA@@YAHUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?of@?$Told@US@@$1?global@@3HA$1?function@@YAHXZ$MP81@EAAHXZ1?f@1@QEAAHXZ$MPEQ1@H0A@$1?over@1@SAHXZ@@SAHUS@@@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr @"?global@@3HA", align 4
  %t1 = call i32 @"?function@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f@S@@QEAAHXZ"(ptr %v50)
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %v50, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t6, %t10
  %t12 = call i32 @"?over@S@@SAHXZ"()
  %t13 = mul nsw i32 %t12, 11
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

$"?of@?$Told@US@@$1?global@@3HA$1?function@@YAHXZ$MP81@EAAHXZ1?f@1@QEAAHXZ$MPEQ1@H0A@$1?over@1@SAHXZ@@SAHUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@US@@$MPEAH61?pair@@3UPair@@Ab@@$MP6AHXZ1?g@1@SAHXZ$0?0$0A@@@YAHUS@@@Z"(i32 %a0) comdat {
L0:
  %v57 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v57, align 4
  %t0 = getelementptr inbounds i8, ptr @"?pair@@3UPair@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?g@S@@SAHXZ"()
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t1, %t3
  %t5 = icmp eq i32 -1, -1
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = icmp eq ptr null, null
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 200
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

$"??$deduced@US@@$MPEAH61?pair@@3UPair@@Ab@@$MP6AHXZ1?g@1@SAHXZ$0?0$0A@@@YAHUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?f@S@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

