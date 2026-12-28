target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?PerElement@@3UEPerElement@@B" = comdat any

@"?PerElement@@3UEPerElement@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

@"?Layouts@@3V?$StaticArray@W4Layout@@$0BE@@@B" = internal constant [80 x i8] c"\00\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\FF\FF\FF\FF\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\02\00\00\00\FF\FF\FF\FF", align 4

@"?Small@@3V?$StaticArray@H$02@@B" = internal constant [12 x i8] c"\07\00\00\00\08\00\00\00\09\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$value@$0CN@@@YAHXZ"()
  %t1 = call i32 @"??$at@$2V?$StaticArray@W4Layout@@$0BE@@@3W4Layout@@0A@@00@01@02@03@04@0?0@00@01@02@03@04@0A@@00@01@02@03@04@01@0?0@@@@@YAHI@Z"(i32 19)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$at@$2V?$StaticArray@H$02@@3H06@07@08@@@@@YAHI@Z"(i32 2)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$value@$0BI@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?Num@?$StaticArray@W4Layout@@$0BE@@@QEBAHXZ"(ptr @"?Layouts@@3V?$StaticArray@W4Layout@@$0BE@@@B")
  %t11 = mul nsw i32 %t10, 1000000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$value@$0CN@@@YAHXZ"() comdat {
L0:
  ret i32 45
}

$"??$value@$0CN@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$at@$2V?$StaticArray@W4Layout@@$0BE@@@3W4Layout@@0A@@00@01@02@03@04@0?0@00@01@02@03@04@0A@@00@01@02@03@04@01@0?0@@@@@YAHI@Z"(i32 %a0) comdat {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  %t1 = call ptr @"??A?$StaticArray@W4Layout@@$0BE@@@QEBAAEBW4Layout@@I@Z"(ptr @"??__N2V?$StaticArray@W4Layout@@$0BE@@@3W4Layout@@0A@@00@01@02@03@04@0?0@00@01@02@03@04@0A@@00@01@02@03@04@01@0?0@@@@", i32 %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$at@$2V?$StaticArray@W4Layout@@$0BE@@@3W4Layout@@0A@@00@01@02@03@04@0?0@00@01@02@03@04@0A@@00@01@02@03@04@01@0?0@@@@@YAHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$at@$2V?$StaticArray@H$02@@3H06@07@08@@@@@YAHI@Z"(i32 %a0) comdat {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  %t1 = call ptr @"??A?$StaticArray@H$02@@QEBAAEBHI@Z"(ptr @"??__N2V?$StaticArray@H$02@@3H06@07@08@@@@", i32 %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$at@$2V?$StaticArray@H$02@@3H06@07@08@@@@@YAHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$value@$0BI@@@YAHXZ"() comdat {
L0:
  ret i32 24
}

$"??$value@$0BI@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$StaticArray@W4Layout@@$0BE@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 20
}

$"?Num@?$StaticArray@W4Layout@@$0BE@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??A?$StaticArray@W4Layout@@$0BE@@@QEBAAEBW4Layout@@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = icmp ult i32 %t0, 20
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v67, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  ret ptr %t6
}

$"??A?$StaticArray@W4Layout@@$0BE@@@QEBAAEBW4Layout@@I@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$StaticArray@H$02@@QEBAAEBHI@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = icmp ult i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v67, align 4
  %t4 = zext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  ret ptr %t6
}

$"??A?$StaticArray@H$02@@QEBAAEBHI@Z" = comdat any

$"??__N2V?$StaticArray@W4Layout@@$0BE@@@3W4Layout@@0A@@00@01@02@03@04@0?0@00@01@02@03@04@0A@@00@01@02@03@04@01@0?0@@@@" = comdat any

@"??__N2V?$StaticArray@W4Layout@@$0BE@@@3W4Layout@@0A@@00@01@02@03@04@0?0@00@01@02@03@04@0A@@00@01@02@03@04@01@0?0@@@@" = linkonce_odr dso_local constant [80 x i8] c"\00\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\FF\FF\FF\FF\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\00\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\02\00\00\00\FF\FF\FF\FF", comdat, align 4

$"??__N2V?$StaticArray@H$02@@3H06@07@08@@@@" = comdat any

@"??__N2V?$StaticArray@H$02@@3H06@07@08@@@@" = linkonce_odr dso_local constant [12 x i8] c"\07\00\00\00\08\00\00\00\09\00\00\00", comdat, align 4

