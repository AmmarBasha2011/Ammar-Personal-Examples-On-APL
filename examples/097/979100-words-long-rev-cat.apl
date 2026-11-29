# مثال 979100 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979100-words-long-rev-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star the"), "rats", "حالة 2")
تأكد_يساوي(ف("banana river item cloud lazy eye"), "ananabrevirmetiduolcyzal", "حالة 3")
تأكد_يساوي(ف("tent apple moon star light loop tent winter"), "tnetelppanoomratsthgilpooltnetretniw", "حالة 4")
تأكد_يساوي(ف("cloud garden noon ocean level loop market"), "duolcnedragnoonnaecolevelpooltekram", "حالة 5")
