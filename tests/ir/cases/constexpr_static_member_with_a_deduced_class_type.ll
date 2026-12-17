target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$call@H@inst@@SAHXZ"()
  %t1 = icmp eq i32 %t0, 47
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"??$call@D@inst@@SAHXZ"()
  %t3 = icmp eq i32 %t2, 44
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr @"?elements@inst@@2U?$array@UP@@$02@@B", i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp eq i32 %t9, 44
  br label %L4
L4:
  %t11 = phi i1 [ false, %L2 ], [ %t10, %L3 ]
  %t12 = zext i1 %t11 to i32
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$call@H@inst@@SAHXZ"() comdat {
L0:
  %v33 = alloca [24 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 @"?elements@inst@@2U?$array@UP@@$02@@B", i64 24, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr %v33, i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 4
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

$"??$call@H@inst@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@D@inst@@SAHXZ"() comdat {
L0:
  %v33 = alloca [24 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 @"?elements@inst@@2U?$array@UP@@$02@@B", i64 24, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr %v33, i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 1
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

$"??$call@D@inst@@SAHXZ" = comdat any

$"?elements@inst@@2U?$array@UP@@$02@@B" = comdat any

@"?elements@inst@@2U?$array@UP@@$02@@B" = linkonce_odr dso_local constant [24 x i8] c"\00\00\00\00*\00\00\00\01\00\00\00+\00\00\00\02\00\00\00,\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

