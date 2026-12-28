target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?freed@@3HA" = dso_local global i32 0, align 4

@"?held@@3PEAUElement@@EA" = dso_local global ptr null, align 8

define dso_local void @"?Free@@YAXPEAX@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?freed@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?freed@@3HA", align 4
  br label %L2
L2:
  ret void
}

define dso_local i32 @"?use@@YAHXZ"() {
L0:
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [8 x i8], align 8
  %v58 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0?$ForElement@H@?$THeapAllocator@$0CA@UMemory@@@@QEAA@XZ"(ptr %v56)
  store ptr null, ptr %v57, align 8
  call void @"?Set@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEAAXPEAUElement@@@Z"(ptr %v57, ptr %v58)
  %t1 = call ptr @"?GetAllocation@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBAPEAUElement@@XZ"(ptr %v57)
  store ptr %t1, ptr @"?held@@3PEAUElement@@EA", align 8
  %t2 = call ptr @"?GetAllocation@?$ForElement@H@?$THeapAllocator@$0CA@UMemory@@@@QEBAPEAHXZ"(ptr %v56)
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = call ptr @"?Allocation@ForAny@?$THeapAllocator@$0EA@UMemory@@@@QEBAPEAXXZ"(ptr %v57)
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t8 = add nsw i32 %t4, %t7
  %t9 = call zeroext i1 @"?HasAllocation@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBA_NXZ"(ptr %v57)
  br i1 %t9, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t10 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?Twice@ForAny@?$THeapAllocator@$0CA@UMemory@@@@QEBAHXZ"(ptr %v56)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"?Size@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBAHXZ"(ptr %v57)
  %t16 = mul nsw i32 %t15, 100000
  %t17 = add nsw i32 %t14, %t16
  call void @"??1ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEAA@XZ"(ptr %v57)
  call void @"??1ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEAA@XZ"(ptr %v56)
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?use@@YAHXZ"()
  %t1 = load i32, ptr @"?freed@@3HA", align 4
  %t2 = mul nsw i32 %t1, 7
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr @"?held@@3PEAUElement@@EA", align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 3, %L1 ], [ 0, %L2 ]
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$ForElement@H@?$THeapAllocator@$0CA@UMemory@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$ForElement@H@?$THeapAllocator@$0CA@UMemory@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Set@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEAAXPEAUElement@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  ret void
}

$"?Set@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEAAXPEAUElement@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?GetAllocation@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBAPEAUElement@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?GetAllocation@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBAPEAUElement@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?GetAllocation@?$ForElement@H@?$THeapAllocator@$0CA@UMemory@@@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?GetAllocation@ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEBAPEAUElement@@XZ"(ptr %t0)
  ret ptr %t1
}

$"?GetAllocation@?$ForElement@H@?$THeapAllocator@$0CA@UMemory@@@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Allocation@ForAny@?$THeapAllocator@$0EA@UMemory@@@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Allocation@ForAny@?$THeapAllocator@$0EA@UMemory@@@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?HasAllocation@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  %t3 = xor i1 %t2, true
  %t4 = xor i1 %t3, true
  ret i1 %t4
}

$"?HasAllocation@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?Twice@ForAny@?$THeapAllocator@$0CA@UMemory@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Size@ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?Twice@ForAny@?$THeapAllocator@$0CA@UMemory@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Size@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 64
}

$"?Size@ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"?Free@@YAXPEAX@Z"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1ForAny@?$TAllocatorBase@$0EA@V?$THeapAllocator@$0EA@UMemory@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"?Free@@YAXPEAX@Z"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?GetAllocation@ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEBAPEAUElement@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?GetAllocation@ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEBAPEAUElement@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Size@ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 32
}

$"?Size@ForAny@?$TAllocatorBase@$0CA@V?$THeapAllocator@$0CA@UMemory@@@@@@QEBAHXZ" = comdat any

