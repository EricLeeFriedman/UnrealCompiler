target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca i8, align 1
  %v38 = alloca [16 x i8], align 8
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v37, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 16, i1 false)
  store ptr %v37, ptr %v38, align 8
  %t1 = getelementptr inbounds i8, ptr %v38, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = call zeroext i1 @"?Test@?$View@D@@QEBA_NPEBD@Z"(ptr %v38, ptr %v37)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t3
}

define linkonce_odr dso_local zeroext i1 @"?Test@?$View@D@@QEBA_NPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v28, align 8
  %t2 = call zeroext i1 @"??$Eq@D@?$View@D@@QEBA_NPEBDH@Z"(ptr %t0, ptr %t1, i32 1)
  ret i1 %t2
}

$"?Test@?$View@D@@QEBA_NPEBD@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Eq@D@?$View@D@@QEBA_NPEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v33, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v32, align 8
  %t6 = icmp ne ptr %t5, null
  br label %L2
L2:
  %t7 = phi i1 [ false, %L0 ], [ %t6, %L1 ]
  ret i1 %t7
}

$"??$Eq@D@?$View@D@@QEBA_NPEBDH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

