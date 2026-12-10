target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 6, ptr %t1, align 4
  call void @"??$MakeFixed@W4Kind@@$02@@YA?AU?$Fixed@W4Kind@@$02@@AEAY02$$CBW4Kind@@@Z"(ptr sret([12 x i8]) align 4 @"?Kinds@@3U?$Fixed@W4Kind@@$02@@A", ptr %m0)
  ret void
}

@"?Kinds@@3U?$Fixed@W4Kind@@$02@@A" = dso_local global [12 x i8] zeroinitializer, align 4

@"?Pair@@3U?$Fixed@H$01@@B" = internal constant [8 x i8] c"\05\00\00\00\08\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ"(ptr @"?Kinds@@3U?$Fixed@W4Kind@@$02@@A")
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"?Kinds@@3U?$Fixed@W4Kind@@$02@@A", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add i32 %t0, %t5
  %t7 = call i32 @"?Num@?$Fixed@H$01@@QEBAIXZ"(ptr @"?Pair@@3U?$Fixed@H$01@@B")
  %t8 = mul i32 %t7, 100
  %t9 = add i32 %t6, %t8
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?Pair@@3U?$Fixed@H$01@@B", i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

define linkonce_odr dso_local void @"??$MakeFixed@W4Kind@@$02@@YA?AU?$Fixed@W4Kind@@$02@@AEAY02$$CBW4Kind@@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v23 = alloca [12 x i8], align 4
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 12, i1 false)
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v24, align 4
  %t1 = icmp ult i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %v24, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v24, align 4
  %t9 = zext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v23, i64 %t10
  store i32 %t7, ptr %t11, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v24, align 4
  %t13 = add i32 %t12, 1
  store i32 %t13, ptr %v24, align 4
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v23, i64 12, i1 false)
  ret void
}

$"??$MakeFixed@W4Kind@@$02@@YA?AU?$Fixed@W4Kind@@$02@@AEAY02$$CBW4Kind@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?Num@?$Fixed@W4Kind@@$02@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Fixed@H$01@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?Num@?$Fixed@H$01@@QEBAIXZ" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

