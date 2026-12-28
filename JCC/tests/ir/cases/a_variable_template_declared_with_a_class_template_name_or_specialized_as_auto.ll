target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v46, ptr align 4 @"??$sized@F@@3UV@@B", i64 4, i1 false)
  %t0 = call i32 @"??$from_input@H@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$from_input@F@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$from_sized@H@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?get@V@@QEBAHH@Z"(ptr %v46, i32 0)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$from_input@H@@YAHXZ"() comdat {
L0:
  %v40 = alloca [12 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v40, ptr align 4 @"??$input@H@@3U?$Arr@H@@B", i64 12, i1 false)
  %t0 = call i32 @"?get@?$Arr@H@@QEBAHH@Z"(ptr %v40, i32 1)
  ret i32 %t0
}

$"??$from_input@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from_input@F@@YAHXZ"() comdat {
L0:
  %v40 = alloca [6 x i8], align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v40, ptr align 2 @"??$input@F@@3U?$Arr@F@@B", i64 6, i1 false)
  %t0 = call i16 @"?get@?$Arr@F@@QEBAFH@Z"(ptr %v40, i32 1)
  %t1 = sext i16 %t0 to i32
  ret i32 %t1
}

$"??$from_input@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$from_sized@H@@YAHXZ"() comdat {
L0:
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 @"??$sized@H@@3UV@@B", i64 4, i1 false)
  %t0 = call i32 @"?get@V@@QEBAHH@Z"(ptr %v44, i32 0)
  ret i32 %t0
}

$"??$from_sized@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@V@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@V@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Arr@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?get@?$Arr@H@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i16 @"?get@?$Arr@F@@QEBAFH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  ret i16 %t5
}

$"?get@?$Arr@F@@QEBAFH@Z" = comdat any

$"??$sized@F@@3UV@@B" = comdat any

@"??$sized@F@@3UV@@B" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$input@H@@3U?$Arr@H@@B" = comdat any

@"??$input@H@@3U?$Arr@H@@B" = linkonce_odr dso_local constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", comdat, align 4

$"??$input@F@@3U?$Arr@F@@B" = comdat any

@"??$input@F@@3U?$Arr@F@@B" = linkonce_odr dso_local constant [6 x i8] c"\04\00\05\00\06\00", comdat, align 2

$"??$sized@H@@3UV@@B" = comdat any

@"??$sized@H@@3UV@@B" = linkonce_odr dso_local constant [4 x i8] c"\04\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

