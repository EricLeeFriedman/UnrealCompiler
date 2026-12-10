target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?start@Manager@@QEAAXPEAX@Z"(ptr %this, ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @"??0ProcHandle@@QEAA@PEAX@Z"(ptr %m0, ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %m0, i64 8, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 3, ptr %t4, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca i32, align 4
  %v41 = alloca [16 x i8], align 8
  %v42 = alloca i32, align 4
  store i32 5, ptr %v40, align 4
  %t0 = call ptr @"??0ProcHandle@@QEAA@XZ"(ptr %v41)
  %t1 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 0, ptr %t1, align 4
  %t2 = call zeroext i1 @"?running@Manager@@QEBA_NXZ"(ptr %v41)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t3, ptr %v42, align 4
  call void @"?start@Manager@@QEAAXPEAX@Z"(ptr %v41, ptr %v40)
  %t4 = call zeroext i1 @"?running@Manager@@QEBA_NXZ"(ptr %v41)
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t6 = load i32, ptr %v42, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v42, align 4
  %t8 = load i32, ptr %v42, align 4
  %t9 = getelementptr inbounds i8, ptr %v41, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = call i32 @"??$read_or@$0A@@@YAHH@Z"(i32 7)
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0ProcHandle@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call ptr @"??0?$Handle@PEAX$0A@@@QEAA@PEAX@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0ProcHandle@@QEAA@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ProcHandle@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$Handle@PEAX$0A@@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0ProcHandle@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?running@Manager@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"?valid@?$Handle@PEAX$0A@@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

$"?running@Manager@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$read_or@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = icmp ne ptr null, null
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi ptr [ null, %L1 ], [ %v27, %L2 ]
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$read_or@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Handle@PEAX$0A@@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Handle@PEAX$0A@@@QEAA@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Handle@PEAX$0A@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Handle@PEAX$0A@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?valid@?$Handle@PEAX$0A@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"?valid@?$Handle@PEAX$0A@@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

