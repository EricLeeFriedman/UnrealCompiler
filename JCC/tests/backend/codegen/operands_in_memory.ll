; A load is part of the instruction that uses it, when nothing between them writes memory; and an `and` that is only
; compared with zero is a `test`. Each function gives a number that says which operand was read from where.
target triple = "x86_64-pc-windows-msvc"

@cells = global [8 x i64] [i64 100, i64 7, i64 -3, i64 40, i64 5, i64 4294967303, i64 12, i64 1]
@reals = global [4 x double] [double 8.0, double 2.0, double 0.5, double -1.0]
@bytes = global [8 x i8] c"\01\02\80\FF\10\00\7F\03"
@links = global [2 x ptr] [ptr getelementptr (i8, ptr @links, i64 8), ptr @cells]

define i32 @add.i32.a(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = add i32 %v, %x
  ret i32 %r
}

define i32 @add.i32.b(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = add i32 %x, %v
  ret i32 %r
}

define i32 @sub.i32.a(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = sub i32 %v, %x
  ret i32 %r
}

define i32 @sub.i32.b(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = sub i32 %x, %v
  ret i32 %r
}

define i32 @mul.i32.a(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = mul i32 %v, %x
  ret i32 %r
}

define i32 @mul.i32.b(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = mul i32 %x, %v
  ret i32 %r
}

define i32 @and.i32.a(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = and i32 %v, %x
  ret i32 %r
}

define i32 @and.i32.b(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = and i32 %x, %v
  ret i32 %r
}

define i32 @or.i32.a(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = or i32 %v, %x
  ret i32 %r
}

define i32 @or.i32.b(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = or i32 %x, %v
  ret i32 %r
}

define i32 @xor.i32.a(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = xor i32 %v, %x
  ret i32 %r
}

define i32 @xor.i32.b(ptr %p, i64 %i, i32 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i32, ptr %q
  %r = xor i32 %x, %v
  ret i32 %r
}

define i64 @add.i64.a(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = add i64 %v, %x
  ret i64 %r
}

define i64 @add.i64.b(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = add i64 %x, %v
  ret i64 %r
}

define i64 @sub.i64.a(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = sub i64 %v, %x
  ret i64 %r
}

define i64 @sub.i64.b(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = sub i64 %x, %v
  ret i64 %r
}

define i64 @mul.i64.a(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = mul i64 %v, %x
  ret i64 %r
}

define i64 @mul.i64.b(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = mul i64 %x, %v
  ret i64 %r
}

define i64 @and.i64.a(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = and i64 %v, %x
  ret i64 %r
}

define i64 @and.i64.b(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = and i64 %x, %v
  ret i64 %r
}

define i64 @or.i64.a(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = or i64 %v, %x
  ret i64 %r
}

define i64 @or.i64.b(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = or i64 %x, %v
  ret i64 %r
}

define i64 @xor.i64.a(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = xor i64 %v, %x
  ret i64 %r
}

define i64 @xor.i64.b(ptr %p, i64 %i, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 %i
  %v = load i64, ptr %q
  %r = xor i64 %x, %v
  ret i64 %r
}

define i64 @chain(ptr %p) noinline {
  %a = getelementptr i8, ptr %p, i64 8
  %v = load i64, ptr %a
  %w = add i64 %v, %v
  %b = getelementptr i8, ptr %p, i64 24
  %x = load i64, ptr %b
  %y = sub i64 %w, %x
  %c = getelementptr i8, ptr %p, i64 32
  %z = load i64, ptr %c
  %r = mul i64 %y, %z
  ret i64 %r
}

define i64 @base.is.other(ptr %p) noinline {
  %n = ptrtoint ptr %p to i64
  %v = load i64, ptr %p
  %r = sub i64 %v, %n
  ret i64 %r
}

define i64 @stored.between(ptr %p, i64 %x) noinline {
  %v = load i64, ptr %p
  store i64 %x, ptr %p
  %r = add i64 %v, %x
  store i64 %v, ptr %p
  ret i64 %r
}

define i64 @called.between(ptr %p, i64 %x) noinline {
  %v = load i64, ptr %p
  %w = call i64 @stored.between(ptr %p, i64 %x)
  %r = sub i64 %w, %v
  ret i64 %r
}

define i64 @fadd.r(ptr %p, double %x) noinline {
  %q = getelementptr double, ptr %p, i64 1
  %v = load double, ptr %q
  %s = fadd double %x, %v
  %r = fptosi double %s to i64
  ret i64 %r
}

define i64 @fsub.r(ptr %p, double %x) noinline {
  %q = getelementptr double, ptr %p, i64 1
  %v = load double, ptr %q
  %s = fsub double %x, %v
  %r = fptosi double %s to i64
  ret i64 %r
}

define i64 @fmul.r(ptr %p, double %x) noinline {
  %q = getelementptr double, ptr %p, i64 1
  %v = load double, ptr %q
  %s = fmul double %x, %v
  %r = fptosi double %s to i64
  ret i64 %r
}

define i64 @fdiv.r(ptr %p, double %x) noinline {
  %q = getelementptr double, ptr %p, i64 1
  %v = load double, ptr %q
  %s = fdiv double %x, %v
  %r = fptosi double %s to i64
  ret i64 %r
}

define i64 @fdiv.l(ptr %p, double %x) noinline {
  %v = load double, ptr %p
  %s = fdiv double %v, %x
  %r = fptosi double %s to i64
  ret i64 %r
}

define i64 @fcmp.olt.l(ptr %p, double %x) noinline {
  %v = load double, ptr %p
  %c = fcmp olt double %v, %x
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @fcmp.olt.r(ptr %p, double %x) noinline {
  %v = load double, ptr %p
  %c = fcmp olt double %x, %v
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @fcmp.ogt.l(ptr %p, double %x) noinline {
  %v = load double, ptr %p
  %c = fcmp ogt double %v, %x
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @fcmp.ogt.r(ptr %p, double %x) noinline {
  %v = load double, ptr %p
  %c = fcmp ogt double %x, %v
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @fcmp.une.l(ptr %p, double %x) noinline {
  %v = load double, ptr %p
  %c = fcmp une double %v, %x
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @fcmp.une.r(ptr %p, double %x) noinline {
  %v = load double, ptr %p
  %c = fcmp une double %x, %v
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @icmp.i8.2.eq.l(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp eq i8 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.2.eq.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp eq i8 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.2.eq.k(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp eq i8 %v, 5
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.2.slt.l(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp slt i8 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.2.slt.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp sgt i8 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.2.slt.k(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp slt i8 %v, 5
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.2.ugt.l(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp ugt i8 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.2.ugt.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp ult i8 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.2.ugt.k(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %c = icmp ugt i8 %v, 5
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @test.i8.2.0.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, 1
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.0.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, 1
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.0.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.1.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, -128
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.1.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, -128
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.1.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.2.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, 127
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.2.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, 127
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.2.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.3.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, -2
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.3.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, -2
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.3.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.4.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, 2
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.4.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, 2
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.2.4.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 2
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @icmp.i8.3.eq.l(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp eq i8 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.3.eq.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp eq i8 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.3.eq.k(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp eq i8 %v, -1
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.3.slt.l(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp slt i8 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.3.slt.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp sgt i8 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.3.slt.k(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp slt i8 %v, -1
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.3.ugt.l(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp ugt i8 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.3.ugt.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp ult i8 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i8.3.ugt.k(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %c = icmp ugt i8 %v, -1
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @test.i8.3.0.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, 1
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.0.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, 1
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.0.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.1.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, -128
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.1.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, -128
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.1.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.2.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, 127
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.2.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, 127
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.2.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.3.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, -2
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.3.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, -2
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.3.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.4.m(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, 2
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.4.r(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  store i8 %v, ptr %q
  %d = add i8 %v, 0
  %m = and i8 %d, 2
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i8.3.4.x(ptr %p, i8 %x) noinline {
  %q = getelementptr i8, ptr %p, i64 3
  %v = load i8, ptr %q
  %m = and i8 %v, %x
  %c = icmp ne i8 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @icmp.i16.0.eq.l(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp eq i16 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i16.0.eq.r(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp eq i16 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i16.0.eq.k(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp eq i16 %v, 513
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i16.0.slt.l(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp slt i16 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i16.0.slt.r(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp sgt i16 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i16.0.slt.k(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp slt i16 %v, 513
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i16.0.ugt.l(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp ugt i16 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i16.0.ugt.r(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp ult i16 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i16.0.ugt.k(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %c = icmp ugt i16 %v, 513
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @test.i16.0.0.m(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, 1
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.0.r(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  store i16 %v, ptr %q
  %d = add i16 %v, 0
  %m = and i16 %d, 1
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.0.x(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, %x
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.1.m(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, 128
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.1.r(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  store i16 %v, ptr %q
  %d = add i16 %v, 0
  %m = and i16 %d, 128
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.1.x(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, %x
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.2.m(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, 127
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.2.r(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  store i16 %v, ptr %q
  %d = add i16 %v, 0
  %m = and i16 %d, 127
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.2.x(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, %x
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.3.m(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, -2
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.3.r(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  store i16 %v, ptr %q
  %d = add i16 %v, 0
  %m = and i16 %d, -2
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.3.x(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, %x
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.4.m(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, 256
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.4.r(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  store i16 %v, ptr %q
  %d = add i16 %v, 0
  %m = and i16 %d, 256
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i16.0.4.x(ptr %p, i16 %x) noinline {
  %q = getelementptr i16, ptr %p, i64 0
  %v = load i16, ptr %q
  %m = and i16 %v, %x
  %c = icmp ne i16 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @icmp.i32.1.eq.l(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp eq i32 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i32.1.eq.r(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp eq i32 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i32.1.eq.k(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp eq i32 %v, 7
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i32.1.slt.l(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp slt i32 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i32.1.slt.r(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp sgt i32 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i32.1.slt.k(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp slt i32 %v, 7
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i32.1.ugt.l(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp ugt i32 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i32.1.ugt.r(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp ult i32 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i32.1.ugt.k(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %c = icmp ugt i32 %v, 7
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @test.i32.1.0.m(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, 1
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.0.r(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  store i32 %v, ptr %q
  %d = add i32 %v, 0
  %m = and i32 %d, 1
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.0.x(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, %x
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.1.m(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, 128
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.1.r(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  store i32 %v, ptr %q
  %d = add i32 %v, 0
  %m = and i32 %d, 128
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.1.x(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, %x
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.2.m(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, 127
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.2.r(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  store i32 %v, ptr %q
  %d = add i32 %v, 0
  %m = and i32 %d, 127
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.2.x(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, %x
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.3.m(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, -2
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.3.r(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  store i32 %v, ptr %q
  %d = add i32 %v, 0
  %m = and i32 %d, -2
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.3.x(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, %x
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.4.m(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, 256
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.4.r(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  store i32 %v, ptr %q
  %d = add i32 %v, 0
  %m = and i32 %d, 256
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i32.1.4.x(ptr %p, i32 %x) noinline {
  %q = getelementptr i32, ptr %p, i64 1
  %v = load i32, ptr %q
  %m = and i32 %v, %x
  %c = icmp ne i32 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @icmp.i64.0.eq.l(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp eq i64 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i64.0.eq.r(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp eq i64 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i64.0.eq.k(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp eq i64 %v, 9
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i64.0.slt.l(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp slt i64 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i64.0.slt.r(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp sgt i64 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i64.0.slt.k(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp slt i64 %v, 9
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i64.0.ugt.l(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp ugt i64 %v, %x
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i64.0.ugt.r(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp ult i64 %x, %v
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @icmp.i64.0.ugt.k(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %c = icmp ugt i64 %v, 9
  %r = select i1 %c, i64 1, i64 0
  ret i64 %r
}

define i64 @test.i64.0.0.m(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, 1
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.0.r(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  store i64 %v, ptr %q
  %d = add i64 %v, 0
  %m = and i64 %d, 1
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.0.x(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, %x
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.1.m(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, 128
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.1.r(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  store i64 %v, ptr %q
  %d = add i64 %v, 0
  %m = and i64 %d, 128
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.1.x(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, %x
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.2.m(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, 127
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.2.r(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  store i64 %v, ptr %q
  %d = add i64 %v, 0
  %m = and i64 %d, 127
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.2.x(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, %x
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.3.m(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, -2
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.3.r(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  store i64 %v, ptr %q
  %d = add i64 %v, 0
  %m = and i64 %d, -2
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.3.x(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, %x
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.4.m(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, 256
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.4.r(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  store i64 %v, ptr %q
  %d = add i64 %v, 0
  %m = and i64 %d, 256
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @test.i64.0.4.x(ptr %p, i64 %x) noinline {
  %q = getelementptr i64, ptr %p, i64 0
  %v = load i64, ptr %q
  %m = and i64 %v, %x
  %c = icmp ne i64 %m, 0
  br i1 %c, label %y, label %n
y:
  ret i64 1
n:
  ret i64 0
}

define i64 @phi.address(ptr %p) noinline {
  br label %loop
loop:
  %q = phi ptr [ %p, %0 ], [ %q2, %loop ]
  %n = phi i64 [ 0, %0 ], [ %n2, %loop ]
  %q2 = getelementptr i64, ptr %q, i64 1
  %n2 = add i64 %n, 1
  %v = load i64, ptr %q
  %c = icmp ne i64 %v, 5
  br i1 %c, label %loop, label %end
end:
  ret i64 %n
}

define i32 @main() {
  %r0 = call i32 @add.i32.a(ptr @cells, i64 1, i32 1000)
  %c0 = icmp ne i32 %r0, 1007
  %s0 = select i1 %c0, i32 1, i32 0
  %r1 = call i32 @add.i32.b(ptr @cells, i64 1, i32 1000)
  %c1 = icmp ne i32 %r1, 1007
  %s1 = select i1 %c1, i32 2, i32 %s0
  %r2 = call i32 @sub.i32.a(ptr @cells, i64 1, i32 1000)
  %c2 = icmp ne i32 %r2, -993
  %s2 = select i1 %c2, i32 3, i32 %s1
  %r3 = call i32 @sub.i32.b(ptr @cells, i64 1, i32 1000)
  %c3 = icmp ne i32 %r3, 993
  %s3 = select i1 %c3, i32 4, i32 %s2
  %r4 = call i32 @mul.i32.a(ptr @cells, i64 1, i32 1000)
  %c4 = icmp ne i32 %r4, 7000
  %s4 = select i1 %c4, i32 5, i32 %s3
  %r5 = call i32 @mul.i32.b(ptr @cells, i64 1, i32 1000)
  %c5 = icmp ne i32 %r5, 7000
  %s5 = select i1 %c5, i32 6, i32 %s4
  %r6 = call i32 @and.i32.a(ptr @cells, i64 1, i32 1000)
  %c6 = icmp ne i32 %r6, 0
  %s6 = select i1 %c6, i32 7, i32 %s5
  %r7 = call i32 @and.i32.b(ptr @cells, i64 1, i32 1000)
  %c7 = icmp ne i32 %r7, 0
  %s7 = select i1 %c7, i32 8, i32 %s6
  %r8 = call i32 @or.i32.a(ptr @cells, i64 1, i32 1000)
  %c8 = icmp ne i32 %r8, 1007
  %s8 = select i1 %c8, i32 9, i32 %s7
  %r9 = call i32 @or.i32.b(ptr @cells, i64 1, i32 1000)
  %c9 = icmp ne i32 %r9, 1007
  %s9 = select i1 %c9, i32 10, i32 %s8
  %r10 = call i32 @xor.i32.a(ptr @cells, i64 1, i32 1000)
  %c10 = icmp ne i32 %r10, 1007
  %s10 = select i1 %c10, i32 11, i32 %s9
  %r11 = call i32 @xor.i32.b(ptr @cells, i64 1, i32 1000)
  %c11 = icmp ne i32 %r11, 1007
  %s11 = select i1 %c11, i32 12, i32 %s10
  %r12 = call i64 @add.i64.a(ptr @cells, i64 1, i64 1000)
  %c12 = icmp ne i64 %r12, 1007
  %s12 = select i1 %c12, i32 13, i32 %s11
  %r13 = call i64 @add.i64.b(ptr @cells, i64 1, i64 1000)
  %c13 = icmp ne i64 %r13, 1007
  %s13 = select i1 %c13, i32 14, i32 %s12
  %r14 = call i64 @sub.i64.a(ptr @cells, i64 1, i64 1000)
  %c14 = icmp ne i64 %r14, -993
  %s14 = select i1 %c14, i32 15, i32 %s13
  %r15 = call i64 @sub.i64.b(ptr @cells, i64 1, i64 1000)
  %c15 = icmp ne i64 %r15, 993
  %s15 = select i1 %c15, i32 16, i32 %s14
  %r16 = call i64 @mul.i64.a(ptr @cells, i64 1, i64 1000)
  %c16 = icmp ne i64 %r16, 7000
  %s16 = select i1 %c16, i32 17, i32 %s15
  %r17 = call i64 @mul.i64.b(ptr @cells, i64 1, i64 1000)
  %c17 = icmp ne i64 %r17, 7000
  %s17 = select i1 %c17, i32 18, i32 %s16
  %r18 = call i64 @and.i64.a(ptr @cells, i64 1, i64 1000)
  %c18 = icmp ne i64 %r18, 0
  %s18 = select i1 %c18, i32 19, i32 %s17
  %r19 = call i64 @and.i64.b(ptr @cells, i64 1, i64 1000)
  %c19 = icmp ne i64 %r19, 0
  %s19 = select i1 %c19, i32 20, i32 %s18
  %r20 = call i64 @or.i64.a(ptr @cells, i64 1, i64 1000)
  %c20 = icmp ne i64 %r20, 1007
  %s20 = select i1 %c20, i32 21, i32 %s19
  %r21 = call i64 @or.i64.b(ptr @cells, i64 1, i64 1000)
  %c21 = icmp ne i64 %r21, 1007
  %s21 = select i1 %c21, i32 22, i32 %s20
  %r22 = call i64 @xor.i64.a(ptr @cells, i64 1, i64 1000)
  %c22 = icmp ne i64 %r22, 1007
  %s22 = select i1 %c22, i32 23, i32 %s21
  %r23 = call i64 @xor.i64.b(ptr @cells, i64 1, i64 1000)
  %c23 = icmp ne i64 %r23, 1007
  %s23 = select i1 %c23, i32 24, i32 %s22
  %r24 = call i64 @chain(ptr @cells)
  %c24 = icmp ne i64 %r24, -130
  %s24 = select i1 %c24, i32 25, i32 %s23
  %r25 = call i64 @base.is.other(ptr @links)
  %c25 = icmp ne i64 %r25, 8
  %s25 = select i1 %c25, i32 26, i32 %s24
  %r26 = call i64 @stored.between(ptr @cells, i64 3)
  %c26 = icmp ne i64 %r26, 103
  %s26 = select i1 %c26, i32 27, i32 %s25
  %r27 = call i64 @called.between(ptr @cells, i64 3)
  %c27 = icmp ne i64 %r27, 3
  %s27 = select i1 %c27, i32 28, i32 %s26
  %r28 = call i64 @fadd.r(ptr @reals, double 8.0)
  %c28 = icmp ne i64 %r28, 10
  %s28 = select i1 %c28, i32 29, i32 %s27
  %r29 = call i64 @fsub.r(ptr @reals, double 8.0)
  %c29 = icmp ne i64 %r29, 6
  %s29 = select i1 %c29, i32 30, i32 %s28
  %r30 = call i64 @fmul.r(ptr @reals, double 8.0)
  %c30 = icmp ne i64 %r30, 16
  %s30 = select i1 %c30, i32 31, i32 %s29
  %r31 = call i64 @fdiv.r(ptr @reals, double 8.0)
  %c31 = icmp ne i64 %r31, 4
  %s31 = select i1 %c31, i32 32, i32 %s30
  %r32 = call i64 @fdiv.l(ptr @reals, double 2.0)
  %c32 = icmp ne i64 %r32, 4
  %s32 = select i1 %c32, i32 33, i32 %s31
  %r33 = call i64 @fcmp.olt.l(ptr @reals, double 2.0)
  %c33 = icmp ne i64 %r33, 0
  %s33 = select i1 %c33, i32 34, i32 %s32
  %r34 = call i64 @fcmp.olt.r(ptr @reals, double 2.0)
  %c34 = icmp ne i64 %r34, 1
  %s34 = select i1 %c34, i32 35, i32 %s33
  %r35 = call i64 @fcmp.ogt.l(ptr @reals, double 2.0)
  %c35 = icmp ne i64 %r35, 1
  %s35 = select i1 %c35, i32 36, i32 %s34
  %r36 = call i64 @fcmp.ogt.r(ptr @reals, double 2.0)
  %c36 = icmp ne i64 %r36, 0
  %s36 = select i1 %c36, i32 37, i32 %s35
  %r37 = call i64 @fcmp.une.l(ptr @reals, double 2.0)
  %c37 = icmp ne i64 %r37, 1
  %s37 = select i1 %c37, i32 38, i32 %s36
  %r38 = call i64 @fcmp.une.r(ptr @reals, double 2.0)
  %c38 = icmp ne i64 %r38, 1
  %s38 = select i1 %c38, i32 39, i32 %s37
  %r39 = call i64 @icmp.i8.2.eq.l(ptr @bytes, i8 5)
  %c39 = icmp ne i64 %r39, 0
  %s39 = select i1 %c39, i32 40, i32 %s38
  %r40 = call i64 @icmp.i8.2.eq.r(ptr @bytes, i8 5)
  %c40 = icmp ne i64 %r40, 0
  %s40 = select i1 %c40, i32 41, i32 %s39
  %r41 = call i64 @icmp.i8.2.eq.k(ptr @bytes, i8 5)
  %c41 = icmp ne i64 %r41, 0
  %s41 = select i1 %c41, i32 42, i32 %s40
  %r42 = call i64 @icmp.i8.2.slt.l(ptr @bytes, i8 5)
  %c42 = icmp ne i64 %r42, 1
  %s42 = select i1 %c42, i32 43, i32 %s41
  %r43 = call i64 @icmp.i8.2.slt.r(ptr @bytes, i8 5)
  %c43 = icmp ne i64 %r43, 1
  %s43 = select i1 %c43, i32 44, i32 %s42
  %r44 = call i64 @icmp.i8.2.slt.k(ptr @bytes, i8 5)
  %c44 = icmp ne i64 %r44, 1
  %s44 = select i1 %c44, i32 45, i32 %s43
  %r45 = call i64 @icmp.i8.2.ugt.l(ptr @bytes, i8 5)
  %c45 = icmp ne i64 %r45, 1
  %s45 = select i1 %c45, i32 46, i32 %s44
  %r46 = call i64 @icmp.i8.2.ugt.r(ptr @bytes, i8 5)
  %c46 = icmp ne i64 %r46, 1
  %s46 = select i1 %c46, i32 47, i32 %s45
  %r47 = call i64 @icmp.i8.2.ugt.k(ptr @bytes, i8 5)
  %c47 = icmp ne i64 %r47, 1
  %s47 = select i1 %c47, i32 48, i32 %s46
  %r48 = call i64 @test.i8.2.0.m(ptr @bytes, i8 1)
  %c48 = icmp ne i64 %r48, 0
  %s48 = select i1 %c48, i32 49, i32 %s47
  %r49 = call i64 @test.i8.2.0.r(ptr @bytes, i8 1)
  %c49 = icmp ne i64 %r49, 0
  %s49 = select i1 %c49, i32 50, i32 %s48
  %r50 = call i64 @test.i8.2.0.x(ptr @bytes, i8 1)
  %c50 = icmp ne i64 %r50, 0
  %s50 = select i1 %c50, i32 51, i32 %s49
  %r51 = call i64 @test.i8.2.1.m(ptr @bytes, i8 -128)
  %c51 = icmp ne i64 %r51, 1
  %s51 = select i1 %c51, i32 52, i32 %s50
  %r52 = call i64 @test.i8.2.1.r(ptr @bytes, i8 -128)
  %c52 = icmp ne i64 %r52, 1
  %s52 = select i1 %c52, i32 53, i32 %s51
  %r53 = call i64 @test.i8.2.1.x(ptr @bytes, i8 -128)
  %c53 = icmp ne i64 %r53, 1
  %s53 = select i1 %c53, i32 54, i32 %s52
  %r54 = call i64 @test.i8.2.2.m(ptr @bytes, i8 127)
  %c54 = icmp ne i64 %r54, 0
  %s54 = select i1 %c54, i32 55, i32 %s53
  %r55 = call i64 @test.i8.2.2.r(ptr @bytes, i8 127)
  %c55 = icmp ne i64 %r55, 0
  %s55 = select i1 %c55, i32 56, i32 %s54
  %r56 = call i64 @test.i8.2.2.x(ptr @bytes, i8 127)
  %c56 = icmp ne i64 %r56, 0
  %s56 = select i1 %c56, i32 57, i32 %s55
  %r57 = call i64 @test.i8.2.3.m(ptr @bytes, i8 -2)
  %c57 = icmp ne i64 %r57, 1
  %s57 = select i1 %c57, i32 58, i32 %s56
  %r58 = call i64 @test.i8.2.3.r(ptr @bytes, i8 -2)
  %c58 = icmp ne i64 %r58, 1
  %s58 = select i1 %c58, i32 59, i32 %s57
  %r59 = call i64 @test.i8.2.3.x(ptr @bytes, i8 -2)
  %c59 = icmp ne i64 %r59, 1
  %s59 = select i1 %c59, i32 60, i32 %s58
  %r60 = call i64 @test.i8.2.4.m(ptr @bytes, i8 2)
  %c60 = icmp ne i64 %r60, 0
  %s60 = select i1 %c60, i32 61, i32 %s59
  %r61 = call i64 @test.i8.2.4.r(ptr @bytes, i8 2)
  %c61 = icmp ne i64 %r61, 0
  %s61 = select i1 %c61, i32 62, i32 %s60
  %r62 = call i64 @test.i8.2.4.x(ptr @bytes, i8 2)
  %c62 = icmp ne i64 %r62, 0
  %s62 = select i1 %c62, i32 63, i32 %s61
  %r63 = call i64 @icmp.i8.3.eq.l(ptr @bytes, i8 -1)
  %c63 = icmp ne i64 %r63, 1
  %s63 = select i1 %c63, i32 64, i32 %s62
  %r64 = call i64 @icmp.i8.3.eq.r(ptr @bytes, i8 -1)
  %c64 = icmp ne i64 %r64, 1
  %s64 = select i1 %c64, i32 65, i32 %s63
  %r65 = call i64 @icmp.i8.3.eq.k(ptr @bytes, i8 -1)
  %c65 = icmp ne i64 %r65, 1
  %s65 = select i1 %c65, i32 66, i32 %s64
  %r66 = call i64 @icmp.i8.3.slt.l(ptr @bytes, i8 -1)
  %c66 = icmp ne i64 %r66, 0
  %s66 = select i1 %c66, i32 67, i32 %s65
  %r67 = call i64 @icmp.i8.3.slt.r(ptr @bytes, i8 -1)
  %c67 = icmp ne i64 %r67, 0
  %s67 = select i1 %c67, i32 68, i32 %s66
  %r68 = call i64 @icmp.i8.3.slt.k(ptr @bytes, i8 -1)
  %c68 = icmp ne i64 %r68, 0
  %s68 = select i1 %c68, i32 69, i32 %s67
  %r69 = call i64 @icmp.i8.3.ugt.l(ptr @bytes, i8 -1)
  %c69 = icmp ne i64 %r69, 0
  %s69 = select i1 %c69, i32 70, i32 %s68
  %r70 = call i64 @icmp.i8.3.ugt.r(ptr @bytes, i8 -1)
  %c70 = icmp ne i64 %r70, 0
  %s70 = select i1 %c70, i32 71, i32 %s69
  %r71 = call i64 @icmp.i8.3.ugt.k(ptr @bytes, i8 -1)
  %c71 = icmp ne i64 %r71, 0
  %s71 = select i1 %c71, i32 72, i32 %s70
  %r72 = call i64 @test.i8.3.0.m(ptr @bytes, i8 1)
  %c72 = icmp ne i64 %r72, 1
  %s72 = select i1 %c72, i32 73, i32 %s71
  %r73 = call i64 @test.i8.3.0.r(ptr @bytes, i8 1)
  %c73 = icmp ne i64 %r73, 1
  %s73 = select i1 %c73, i32 74, i32 %s72
  %r74 = call i64 @test.i8.3.0.x(ptr @bytes, i8 1)
  %c74 = icmp ne i64 %r74, 1
  %s74 = select i1 %c74, i32 75, i32 %s73
  %r75 = call i64 @test.i8.3.1.m(ptr @bytes, i8 -128)
  %c75 = icmp ne i64 %r75, 1
  %s75 = select i1 %c75, i32 76, i32 %s74
  %r76 = call i64 @test.i8.3.1.r(ptr @bytes, i8 -128)
  %c76 = icmp ne i64 %r76, 1
  %s76 = select i1 %c76, i32 77, i32 %s75
  %r77 = call i64 @test.i8.3.1.x(ptr @bytes, i8 -128)
  %c77 = icmp ne i64 %r77, 1
  %s77 = select i1 %c77, i32 78, i32 %s76
  %r78 = call i64 @test.i8.3.2.m(ptr @bytes, i8 127)
  %c78 = icmp ne i64 %r78, 1
  %s78 = select i1 %c78, i32 79, i32 %s77
  %r79 = call i64 @test.i8.3.2.r(ptr @bytes, i8 127)
  %c79 = icmp ne i64 %r79, 1
  %s79 = select i1 %c79, i32 80, i32 %s78
  %r80 = call i64 @test.i8.3.2.x(ptr @bytes, i8 127)
  %c80 = icmp ne i64 %r80, 1
  %s80 = select i1 %c80, i32 81, i32 %s79
  %r81 = call i64 @test.i8.3.3.m(ptr @bytes, i8 -2)
  %c81 = icmp ne i64 %r81, 1
  %s81 = select i1 %c81, i32 82, i32 %s80
  %r82 = call i64 @test.i8.3.3.r(ptr @bytes, i8 -2)
  %c82 = icmp ne i64 %r82, 1
  %s82 = select i1 %c82, i32 83, i32 %s81
  %r83 = call i64 @test.i8.3.3.x(ptr @bytes, i8 -2)
  %c83 = icmp ne i64 %r83, 1
  %s83 = select i1 %c83, i32 84, i32 %s82
  %r84 = call i64 @test.i8.3.4.m(ptr @bytes, i8 2)
  %c84 = icmp ne i64 %r84, 1
  %s84 = select i1 %c84, i32 85, i32 %s83
  %r85 = call i64 @test.i8.3.4.r(ptr @bytes, i8 2)
  %c85 = icmp ne i64 %r85, 1
  %s85 = select i1 %c85, i32 86, i32 %s84
  %r86 = call i64 @test.i8.3.4.x(ptr @bytes, i8 2)
  %c86 = icmp ne i64 %r86, 1
  %s86 = select i1 %c86, i32 87, i32 %s85
  %r87 = call i64 @icmp.i16.0.eq.l(ptr @bytes, i16 513)
  %c87 = icmp ne i64 %r87, 1
  %s87 = select i1 %c87, i32 88, i32 %s86
  %r88 = call i64 @icmp.i16.0.eq.r(ptr @bytes, i16 513)
  %c88 = icmp ne i64 %r88, 1
  %s88 = select i1 %c88, i32 89, i32 %s87
  %r89 = call i64 @icmp.i16.0.eq.k(ptr @bytes, i16 513)
  %c89 = icmp ne i64 %r89, 1
  %s89 = select i1 %c89, i32 90, i32 %s88
  %r90 = call i64 @icmp.i16.0.slt.l(ptr @bytes, i16 513)
  %c90 = icmp ne i64 %r90, 0
  %s90 = select i1 %c90, i32 91, i32 %s89
  %r91 = call i64 @icmp.i16.0.slt.r(ptr @bytes, i16 513)
  %c91 = icmp ne i64 %r91, 0
  %s91 = select i1 %c91, i32 92, i32 %s90
  %r92 = call i64 @icmp.i16.0.slt.k(ptr @bytes, i16 513)
  %c92 = icmp ne i64 %r92, 0
  %s92 = select i1 %c92, i32 93, i32 %s91
  %r93 = call i64 @icmp.i16.0.ugt.l(ptr @bytes, i16 513)
  %c93 = icmp ne i64 %r93, 0
  %s93 = select i1 %c93, i32 94, i32 %s92
  %r94 = call i64 @icmp.i16.0.ugt.r(ptr @bytes, i16 513)
  %c94 = icmp ne i64 %r94, 0
  %s94 = select i1 %c94, i32 95, i32 %s93
  %r95 = call i64 @icmp.i16.0.ugt.k(ptr @bytes, i16 513)
  %c95 = icmp ne i64 %r95, 0
  %s95 = select i1 %c95, i32 96, i32 %s94
  %r96 = call i64 @test.i16.0.0.m(ptr @bytes, i16 1)
  %c96 = icmp ne i64 %r96, 1
  %s96 = select i1 %c96, i32 97, i32 %s95
  %r97 = call i64 @test.i16.0.0.r(ptr @bytes, i16 1)
  %c97 = icmp ne i64 %r97, 1
  %s97 = select i1 %c97, i32 98, i32 %s96
  %r98 = call i64 @test.i16.0.0.x(ptr @bytes, i16 1)
  %c98 = icmp ne i64 %r98, 1
  %s98 = select i1 %c98, i32 99, i32 %s97
  %r99 = call i64 @test.i16.0.1.m(ptr @bytes, i16 128)
  %c99 = icmp ne i64 %r99, 0
  %s99 = select i1 %c99, i32 100, i32 %s98
  %r100 = call i64 @test.i16.0.1.r(ptr @bytes, i16 128)
  %c100 = icmp ne i64 %r100, 0
  %s100 = select i1 %c100, i32 101, i32 %s99
  %r101 = call i64 @test.i16.0.1.x(ptr @bytes, i16 128)
  %c101 = icmp ne i64 %r101, 0
  %s101 = select i1 %c101, i32 102, i32 %s100
  %r102 = call i64 @test.i16.0.2.m(ptr @bytes, i16 127)
  %c102 = icmp ne i64 %r102, 1
  %s102 = select i1 %c102, i32 103, i32 %s101
  %r103 = call i64 @test.i16.0.2.r(ptr @bytes, i16 127)
  %c103 = icmp ne i64 %r103, 1
  %s103 = select i1 %c103, i32 104, i32 %s102
  %r104 = call i64 @test.i16.0.2.x(ptr @bytes, i16 127)
  %c104 = icmp ne i64 %r104, 1
  %s104 = select i1 %c104, i32 105, i32 %s103
  %r105 = call i64 @test.i16.0.3.m(ptr @bytes, i16 -2)
  %c105 = icmp ne i64 %r105, 1
  %s105 = select i1 %c105, i32 106, i32 %s104
  %r106 = call i64 @test.i16.0.3.r(ptr @bytes, i16 -2)
  %c106 = icmp ne i64 %r106, 1
  %s106 = select i1 %c106, i32 107, i32 %s105
  %r107 = call i64 @test.i16.0.3.x(ptr @bytes, i16 -2)
  %c107 = icmp ne i64 %r107, 1
  %s107 = select i1 %c107, i32 108, i32 %s106
  %r108 = call i64 @test.i16.0.4.m(ptr @bytes, i16 256)
  %c108 = icmp ne i64 %r108, 0
  %s108 = select i1 %c108, i32 109, i32 %s107
  %r109 = call i64 @test.i16.0.4.r(ptr @bytes, i16 256)
  %c109 = icmp ne i64 %r109, 0
  %s109 = select i1 %c109, i32 110, i32 %s108
  %r110 = call i64 @test.i16.0.4.x(ptr @bytes, i16 256)
  %c110 = icmp ne i64 %r110, 0
  %s110 = select i1 %c110, i32 111, i32 %s109
  %r111 = call i64 @icmp.i32.1.eq.l(ptr @bytes, i32 7)
  %c111 = icmp ne i64 %r111, 0
  %s111 = select i1 %c111, i32 112, i32 %s110
  %r112 = call i64 @icmp.i32.1.eq.r(ptr @bytes, i32 7)
  %c112 = icmp ne i64 %r112, 0
  %s112 = select i1 %c112, i32 113, i32 %s111
  %r113 = call i64 @icmp.i32.1.eq.k(ptr @bytes, i32 7)
  %c113 = icmp ne i64 %r113, 0
  %s113 = select i1 %c113, i32 114, i32 %s112
  %r114 = call i64 @icmp.i32.1.slt.l(ptr @bytes, i32 7)
  %c114 = icmp ne i64 %r114, 0
  %s114 = select i1 %c114, i32 115, i32 %s113
  %r115 = call i64 @icmp.i32.1.slt.r(ptr @bytes, i32 7)
  %c115 = icmp ne i64 %r115, 0
  %s115 = select i1 %c115, i32 116, i32 %s114
  %r116 = call i64 @icmp.i32.1.slt.k(ptr @bytes, i32 7)
  %c116 = icmp ne i64 %r116, 0
  %s116 = select i1 %c116, i32 117, i32 %s115
  %r117 = call i64 @icmp.i32.1.ugt.l(ptr @bytes, i32 7)
  %c117 = icmp ne i64 %r117, 1
  %s117 = select i1 %c117, i32 118, i32 %s116
  %r118 = call i64 @icmp.i32.1.ugt.r(ptr @bytes, i32 7)
  %c118 = icmp ne i64 %r118, 1
  %s118 = select i1 %c118, i32 119, i32 %s117
  %r119 = call i64 @icmp.i32.1.ugt.k(ptr @bytes, i32 7)
  %c119 = icmp ne i64 %r119, 1
  %s119 = select i1 %c119, i32 120, i32 %s118
  %r120 = call i64 @test.i32.1.0.m(ptr @bytes, i32 1)
  %c120 = icmp ne i64 %r120, 0
  %s120 = select i1 %c120, i32 121, i32 %s119
  %r121 = call i64 @test.i32.1.0.r(ptr @bytes, i32 1)
  %c121 = icmp ne i64 %r121, 0
  %s121 = select i1 %c121, i32 122, i32 %s120
  %r122 = call i64 @test.i32.1.0.x(ptr @bytes, i32 1)
  %c122 = icmp ne i64 %r122, 0
  %s122 = select i1 %c122, i32 123, i32 %s121
  %r123 = call i64 @test.i32.1.1.m(ptr @bytes, i32 128)
  %c123 = icmp ne i64 %r123, 0
  %s123 = select i1 %c123, i32 124, i32 %s122
  %r124 = call i64 @test.i32.1.1.r(ptr @bytes, i32 128)
  %c124 = icmp ne i64 %r124, 0
  %s124 = select i1 %c124, i32 125, i32 %s123
  %r125 = call i64 @test.i32.1.1.x(ptr @bytes, i32 128)
  %c125 = icmp ne i64 %r125, 0
  %s125 = select i1 %c125, i32 126, i32 %s124
  %r126 = call i64 @test.i32.1.2.m(ptr @bytes, i32 127)
  %c126 = icmp ne i64 %r126, 1
  %s126 = select i1 %c126, i32 127, i32 %s125
  %r127 = call i64 @test.i32.1.2.r(ptr @bytes, i32 127)
  %c127 = icmp ne i64 %r127, 1
  %s127 = select i1 %c127, i32 128, i32 %s126
  %r128 = call i64 @test.i32.1.2.x(ptr @bytes, i32 127)
  %c128 = icmp ne i64 %r128, 1
  %s128 = select i1 %c128, i32 129, i32 %s127
  %r129 = call i64 @test.i32.1.3.m(ptr @bytes, i32 -2)
  %c129 = icmp ne i64 %r129, 1
  %s129 = select i1 %c129, i32 130, i32 %s128
  %r130 = call i64 @test.i32.1.3.r(ptr @bytes, i32 -2)
  %c130 = icmp ne i64 %r130, 1
  %s130 = select i1 %c130, i32 131, i32 %s129
  %r131 = call i64 @test.i32.1.3.x(ptr @bytes, i32 -2)
  %c131 = icmp ne i64 %r131, 1
  %s131 = select i1 %c131, i32 132, i32 %s130
  %r132 = call i64 @test.i32.1.4.m(ptr @bytes, i32 256)
  %c132 = icmp ne i64 %r132, 0
  %s132 = select i1 %c132, i32 133, i32 %s131
  %r133 = call i64 @test.i32.1.4.r(ptr @bytes, i32 256)
  %c133 = icmp ne i64 %r133, 0
  %s133 = select i1 %c133, i32 134, i32 %s132
  %r134 = call i64 @test.i32.1.4.x(ptr @bytes, i32 256)
  %c134 = icmp ne i64 %r134, 0
  %s134 = select i1 %c134, i32 135, i32 %s133
  %r135 = call i64 @icmp.i64.0.eq.l(ptr @bytes, i64 9)
  %c135 = icmp ne i64 %r135, 0
  %s135 = select i1 %c135, i32 136, i32 %s134
  %r136 = call i64 @icmp.i64.0.eq.r(ptr @bytes, i64 9)
  %c136 = icmp ne i64 %r136, 0
  %s136 = select i1 %c136, i32 137, i32 %s135
  %r137 = call i64 @icmp.i64.0.eq.k(ptr @bytes, i64 9)
  %c137 = icmp ne i64 %r137, 0
  %s137 = select i1 %c137, i32 138, i32 %s136
  %r138 = call i64 @icmp.i64.0.slt.l(ptr @bytes, i64 9)
  %c138 = icmp ne i64 %r138, 0
  %s138 = select i1 %c138, i32 139, i32 %s137
  %r139 = call i64 @icmp.i64.0.slt.r(ptr @bytes, i64 9)
  %c139 = icmp ne i64 %r139, 0
  %s139 = select i1 %c139, i32 140, i32 %s138
  %r140 = call i64 @icmp.i64.0.slt.k(ptr @bytes, i64 9)
  %c140 = icmp ne i64 %r140, 0
  %s140 = select i1 %c140, i32 141, i32 %s139
  %r141 = call i64 @icmp.i64.0.ugt.l(ptr @bytes, i64 9)
  %c141 = icmp ne i64 %r141, 1
  %s141 = select i1 %c141, i32 142, i32 %s140
  %r142 = call i64 @icmp.i64.0.ugt.r(ptr @bytes, i64 9)
  %c142 = icmp ne i64 %r142, 1
  %s142 = select i1 %c142, i32 143, i32 %s141
  %r143 = call i64 @icmp.i64.0.ugt.k(ptr @bytes, i64 9)
  %c143 = icmp ne i64 %r143, 1
  %s143 = select i1 %c143, i32 144, i32 %s142
  %r144 = call i64 @test.i64.0.0.m(ptr @bytes, i64 1)
  %c144 = icmp ne i64 %r144, 1
  %s144 = select i1 %c144, i32 145, i32 %s143
  %r145 = call i64 @test.i64.0.0.r(ptr @bytes, i64 1)
  %c145 = icmp ne i64 %r145, 1
  %s145 = select i1 %c145, i32 146, i32 %s144
  %r146 = call i64 @test.i64.0.0.x(ptr @bytes, i64 1)
  %c146 = icmp ne i64 %r146, 1
  %s146 = select i1 %c146, i32 147, i32 %s145
  %r147 = call i64 @test.i64.0.1.m(ptr @bytes, i64 128)
  %c147 = icmp ne i64 %r147, 0
  %s147 = select i1 %c147, i32 148, i32 %s146
  %r148 = call i64 @test.i64.0.1.r(ptr @bytes, i64 128)
  %c148 = icmp ne i64 %r148, 0
  %s148 = select i1 %c148, i32 149, i32 %s147
  %r149 = call i64 @test.i64.0.1.x(ptr @bytes, i64 128)
  %c149 = icmp ne i64 %r149, 0
  %s149 = select i1 %c149, i32 150, i32 %s148
  %r150 = call i64 @test.i64.0.2.m(ptr @bytes, i64 127)
  %c150 = icmp ne i64 %r150, 1
  %s150 = select i1 %c150, i32 151, i32 %s149
  %r151 = call i64 @test.i64.0.2.r(ptr @bytes, i64 127)
  %c151 = icmp ne i64 %r151, 1
  %s151 = select i1 %c151, i32 152, i32 %s150
  %r152 = call i64 @test.i64.0.2.x(ptr @bytes, i64 127)
  %c152 = icmp ne i64 %r152, 1
  %s152 = select i1 %c152, i32 153, i32 %s151
  %r153 = call i64 @test.i64.0.3.m(ptr @bytes, i64 -2)
  %c153 = icmp ne i64 %r153, 1
  %s153 = select i1 %c153, i32 154, i32 %s152
  %r154 = call i64 @test.i64.0.3.r(ptr @bytes, i64 -2)
  %c154 = icmp ne i64 %r154, 1
  %s154 = select i1 %c154, i32 155, i32 %s153
  %r155 = call i64 @test.i64.0.3.x(ptr @bytes, i64 -2)
  %c155 = icmp ne i64 %r155, 1
  %s155 = select i1 %c155, i32 156, i32 %s154
  %r156 = call i64 @test.i64.0.4.m(ptr @bytes, i64 256)
  %c156 = icmp ne i64 %r156, 0
  %s156 = select i1 %c156, i32 157, i32 %s155
  %r157 = call i64 @test.i64.0.4.r(ptr @bytes, i64 256)
  %c157 = icmp ne i64 %r157, 0
  %s157 = select i1 %c157, i32 158, i32 %s156
  %r158 = call i64 @test.i64.0.4.x(ptr @bytes, i64 256)
  %c158 = icmp ne i64 %r158, 0
  %s158 = select i1 %c158, i32 159, i32 %s157
  %r159 = call i64 @phi.address(ptr @cells)
  %c159 = icmp ne i64 %r159, 4
  %s159 = select i1 %c159, i32 160, i32 %s158
  ret i32 %s159
}
