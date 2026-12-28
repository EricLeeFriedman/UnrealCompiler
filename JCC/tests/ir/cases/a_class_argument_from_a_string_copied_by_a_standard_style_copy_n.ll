target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 4, i1 false)
  store i32 1, ptr %v62, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 2, ptr %v63, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 3, ptr %v64, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = load i32, ptr %v63, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v64, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?b@?$Col@H$2U?$VName@$02@@3D0GB@@0GC@@@@@@QEBAHXZ"(ptr %v62)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?b@?$Col@H$2U?$VName@$03@@3D0HI@@0HJ@@0HK@@@@@@QEBAHXZ"(ptr %v63)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?b@?$Col@H$2U?$VName@$0A@@@3D0A@@@@@@QEBAHXZ"(ptr %v64)
  %t10 = add nsw i32 %t8, %t9
  %t11 = add nsw i32 %t10, 57
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?b@?$Col@H$2U?$VName@$02@@3D0GB@@0GC@@@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?get@?$VName@$02@@QEBAHXZ"(ptr @"??__N2U?$VName@$02@@3D0GB@@0GC@@@@@")
  ret i32 %t0
}

$"?b@?$Col@H$2U?$VName@$02@@3D0GB@@0GC@@@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?b@?$Col@H$2U?$VName@$03@@3D0HI@@0HJ@@0HK@@@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?get@?$VName@$03@@QEBAHXZ"(ptr @"??__N2U?$VName@$03@@3D0HI@@0HJ@@0HK@@@@@")
  ret i32 %t0
}

$"?b@?$Col@H$2U?$VName@$03@@3D0HI@@0HJ@@0HK@@@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?b@?$Col@H$2U?$VName@$0A@@@3D0A@@@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?get@?$VName@$0A@@@QEBAHXZ"(ptr @"??__N2U?$VName@$0A@@@3D0A@@@@@")
  ret i32 %t0
}

$"?b@?$Col@H$2U?$VName@$0A@@@3D0A@@@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$VName@$02@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp sgt i32 3, 1
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sub nsw i32 3, 2
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t4 to i32
  %t11 = sext i8 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ %t12, %L1 ], [ 0, %L2 ]
  ret i32 %t13
}

$"?get@?$VName@$02@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$VName@$03@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp sgt i32 4, 1
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sub nsw i32 4, 2
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t4 to i32
  %t11 = sext i8 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ %t12, %L1 ], [ 0, %L2 ]
  ret i32 %t13
}

$"?get@?$VName@$03@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$VName@$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp sgt i32 0, 1
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sub nsw i32 0, 2
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t4 to i32
  %t11 = sext i8 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ %t12, %L1 ], [ 0, %L2 ]
  ret i32 %t13
}

$"?get@?$VName@$0A@@@QEBAHXZ" = comdat any

$"??__N2U?$VName@$02@@3D0GB@@0GC@@@@@" = comdat any

@"??__N2U?$VName@$02@@3D0GB@@0GC@@@@@" = linkonce_odr dso_local constant [2 x i8] c"ab", comdat, align 1

$"??__N2U?$VName@$03@@3D0HI@@0HJ@@0HK@@@@@" = comdat any

@"??__N2U?$VName@$03@@3D0HI@@0HJ@@0HK@@@@@" = linkonce_odr dso_local constant [3 x i8] c"xyz", comdat, align 1

$"??__N2U?$VName@$0A@@@3D0A@@@@@" = comdat any

@"??__N2U?$VName@$0A@@@3D0A@@@@@" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

