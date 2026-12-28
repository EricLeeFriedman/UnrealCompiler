target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?is_odd@@3V<lambda_1>@0?A0x74C3D617@@B" = internal constant [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  %v65 = alloca [5 x i32], align 4
  %v66 = alloca [8 x i8], align 4
  %t0 = call i32 @"??$h@UW@@H$$V@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$h@UW@@UQ@@U2@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$h@UW@@UQ@@$$V@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = trunc i64 8 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$one@UTable@@URows@@@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v64, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 20, i1 false)
  store i32 1, ptr %v65, align 4
  %t12 = getelementptr inbounds i8, ptr %v65, i64 4
  store i32 2, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v65, i64 8
  store i32 3, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v65, i64 12
  store i32 5, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v65, i64 16
  store i32 8, ptr %t15, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v66, ptr align 1 @"?is_odd@@3V<lambda_1>@0?A0x74C3D617@@B", i64 1, i1 false)
  %t16 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 20, ptr %t16, align 4
  %t17 = load i32, ptr %v64, align 4
  %t18 = call i32 @"?count@?$Filter@$$CBV<lambda_1>@is_odd@?A0x74C3D617@@@@QEBAHPEBHH@Z"(ptr %v66, ptr %v65, i32 5)
  %t19 = add nsw i32 %t17, %t18
  %t20 = srem i32 %t19, 251
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$h@UW@@H$$V@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$h@UW@@H$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@UW@@UQ@@U2@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$h@UW@@UQ@@U2@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@UW@@UQ@@$$V@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$h@UW@@UQ@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$one@UTable@@URows@@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$one@UTable@@URows@@@@YAHXZ" = comdat any

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = srem i32 %t1, 2
  %t3 = icmp ne i32 %t2, 0
  ret i1 %t3
}

define linkonce_odr dso_local i32 @"?count@?$Filter@$$CBV<lambda_1>@is_odd@?A0x74C3D617@@@@QEBAHPEBHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  store i32 %a1, ptr %v59, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %v61, align 4
  store i32 0, ptr %v62, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v62, align 4
  %t4 = load i32, ptr %v59, align 4
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %v58, align 8
  %t8 = load i32, ptr %v62, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = call zeroext i1 @"lambda.1"(ptr %t6, ptr %t11)
  br i1 %t12, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t13 = phi i32 [ 1, %L5 ], [ 0, %L6 ]
  %t14 = load i32, ptr %v61, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v61, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v62, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v62, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v61, align 4
  ret i32 %t18
}

$"?count@?$Filter@$$CBV<lambda_1>@is_odd@?A0x74C3D617@@@@QEBAHPEBHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

