target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca i32, align 4
  %v65 = alloca [16 x i8], align 8
  %v67 = alloca i32, align 4
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [8 x i8], align 4
  store i32 3, ptr %v63, align 4
  store i32 0, ptr %v64, align 4
  %t0 = call ptr @"??0TIterator@?$TArr@H@@QEAA@AEAU1@@Z"(ptr %v65, ptr %v63)
  br label %L1
L1:
  %t1 = call zeroext i1 @"??BTIterator@?$TArr@H@@QEBA_NXZ"(ptr %v65)
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v64, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v64, align 4
  br label %L3
L3:
  call void @"??ETIterator@?$TArr@H@@QEAAXXZ"(ptr %v65)
  br label %L1
L4:
  store i32 4, ptr %v67, align 4
  %t4 = load i32, ptr %v64, align 4
  %t5 = icmp sgt i32 %t4, 2
  br i1 %t5, label %L5, label %L6
L5:
  %t6 = load i32, ptr %v67, align 4
  %t7 = add nsw i32 %t6, 10
  store i32 %t7, ptr %v67, align 4
  br label %L6
L6:
  store i32 5, ptr %v70, align 4
  %t8 = getelementptr inbounds i8, ptr %v70, i64 4
  store i32 6, ptr %t8, align 4
  store i32 1, ptr %v71, align 4
  call void @"??$min@H@?$Shape@H@@QEBA?AU?$Op@HH@@AEBU0@@Z"(ptr %v71, ptr sret([8 x i8]) align 4 %v72, ptr %v71)
  %t9 = load i32, ptr %v64, align 4
  %t10 = load i32, ptr %v67, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr %v70, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = getelementptr inbounds i8, ptr %v70, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v72, align 4
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0TIterator@?$TArr@H@@QEAA@AEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v29, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0TIterator@?$TArr@H@@QEAA@AEAU1@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BTIterator@?$TArr@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp slt i32 %t1, %t5
  ret i1 %t6
}

$"??BTIterator@?$TArr@H@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??ETIterator@?$TArr@H@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"??ETIterator@?$TArr@H@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$min@H@?$Shape@H@@QEBA?AU?$Op@HH@@AEBU0@@Z"(ptr %this, ptr sret([8 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v61 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v61, align 4
  %t2 = load ptr, ptr %v58, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 %t3, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v61, i64 8, i1 false)
  ret void
}

$"??$min@H@?$Shape@H@@QEBA?AU?$Op@HH@@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

