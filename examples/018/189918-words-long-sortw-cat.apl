# مثال 189918 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189918-words-long-sortw-cat.apl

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
    لو طول(w) > 5:
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop"), "", "حالة 2")
تأكد_يساوي(ف("brown night jumps rocket list stone"), "cekort", "حالة 3")
تأكد_يساوي(ف("over river jumps yellow silver moon star"), "ellowyeilrsv", "حالة 4")
تأكد_يساوي(ف("noon light planet garden kayak ocean list"), "aelnptadegnr", "حالة 5")
