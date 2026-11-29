# مثال 716574 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716574-words-evlen-tail-join.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول(w) % 2 == 0:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "ilver", "حالة 2")
تأكد_يساوي(ف("moon rocket yellow apple light"), "oon ocket ellow", "حالة 3")
تأكد_يساوي(ف("purple fox kayak star yellow silver orange jumps"), "urple tar ellow ilver range", "حالة 4")
تأكد_يساوي(ف("list level tent eye forest window data kayak garden"), "ist ent orest indow ata arden", "حالة 5")
