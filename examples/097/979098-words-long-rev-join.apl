# مثال 979098 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979098-words-long-rev-join.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange forest over"), "egnaro tserof revo", "حالة 2")
تأكد_يساوي(ف("cloud the cloud eye"), "duolc duolc", "حالة 3")
تأكد_يساوي(ف("loop list loop item lazy loop"), "pool tsil pool meti yzal pool", "حالة 4")
تأكد_يساوي(ف("eye river over the the bridge planet winter"), "revir revo egdirb tenalp retniw", "حالة 5")
