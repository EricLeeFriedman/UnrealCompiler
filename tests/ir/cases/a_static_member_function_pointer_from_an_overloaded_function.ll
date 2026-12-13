target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v36 = alloca [4 x i8], align 4
  store i32 5, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = call i32 @"??$test@U?$Acc@$00@@@@YAHAEAUF@@AEBU?$Acc@$00@@@Z"(ptr %v36, ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$test@U?$Acc@$00@@@@YAHAEAUF@@AEBU?$Acc@$00@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v34 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 2, ptr %v34, align 4
  %t0 = load ptr, ptr %v30, align 8
  call void @"?As@F@@QEAA?AUG@@AEBU2@@Z"(ptr %t0, ptr sret([4 x i8]) align 4 %m0, ptr %v34)
  %t1 = load i32, ptr %m0, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call zeroext i1 @"?Is@F@@QEBA_NXZ"(ptr %t2)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$test@U?$Acc@$00@@@@YAHAEAUF@@AEBU?$Acc@$00@@@Z" = comdat any

define linkonce_odr dso_local void @"?As@F@@QEAA?AUG@@AEBU2@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %ret, align 4
  ret void
}

$"?As@F@@QEAA?AUG@@AEBU2@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Is@F@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 0
  ret i1 %t2
}

$"?Is@F@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

