# مثال 716042 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter short, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716042-words-short-twice-first.apl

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
    لو طول(w) < 5:
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar silver apple"), "", "حالة 2")
تأكد_يساوي(ف("bridge market pencil level market"), "", "حالة 3")
تأكد_يساوي(ف("fox list quick code yellow ocean market"), "foxfox", "حالة 4")
تأكد_يساوي(ف("tree planet cloud bridge brown rocket silver lazy"), "treetree", "حالة 5")
