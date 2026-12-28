target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca [8 x i8], align 4
  %v31 = alloca [8 x i8], align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 4
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 4, ptr %v28, align 4
  call void @"??BFrom@@QEBA?AUPair@@XZ"(ptr %v28, ptr sret([8 x i8]) align 4 %v30)
  call void @"??BFrom@@QEBA?AUPair@@XZ"(ptr %v28, ptr sret([8 x i8]) align 4 %v31)
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @"??BFrom@@QEBA?AUPair@@XZ"(ptr %v28, ptr sret([8 x i8]) align 4 %t0)
  store ptr %t0, ptr %v32, align 8
  call void @"??$?BUPair@@@Any@@QEBA?AUPair@@XZ"(ptr %v29, ptr sret([8 x i8]) align 4 %v33)
  call void @"??BFrom@@QEBA?AUEmpty@@XZ"(ptr %v28, ptr sret([1 x i8]) align 1 %v34)
  call void @"??$?BUEmpty@@@Any@@QEBA?AUEmpty@@XZ"(ptr %v29, ptr sret([1 x i8]) align 1 %v35)
  %t1 = load i32, ptr %v30, align 4
  %t2 = getelementptr inbounds i8, ptr %v31, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v32, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  %t11 = load i32, ptr %v33, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = add i64 1, 1
  %t14 = trunc i64 %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v36, align 4
  %t16 = load ptr, ptr %v32, align 8
  %t17 = icmp ne ptr %t16, null
  br i1 %t17, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t16, i64 8)
  br label %L2
L2:
  %t18 = load i32, ptr %v36, align 4
  ret i32 %t18
}

define linkonce_odr dso_local void @"??BFrom@@QEBA?AUPair@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t2, align 4
  ret void
}

$"??BFrom@@QEBA?AUPair@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUPair@@@Any@@QEBA?AUPair@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  ret void
}

$"??$?BUPair@@@Any@@QEBA?AUPair@@XZ" = comdat any

define linkonce_odr dso_local void @"??BFrom@@QEBA?AUEmpty@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??BFrom@@QEBA?AUEmpty@@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUEmpty@@@Any@@QEBA?AUEmpty@@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??$?BUEmpty@@@Any@@QEBA?AUEmpty@@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

