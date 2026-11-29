# مثال 979188 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979188-words-long-revup-sorted.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code yellow"), ["WOLLEY"], "حالة 2")
تأكد_يساوي(ف("bridge silver apple pencil"), ["EGDIRB", "ELPPA", "LICNEP", "REVLIS"], "حالة 3")
تأكد_يساوي(ف("yellow winter quick market jumps summer rocket"), ["KCIUQ", "REMMUS", "RETNIW", "SPMUJ", "TEKCOR", "TEKRAM", "WOLLEY"], "حالة 4")
تأكد_يساوي(ف("silver tree garden moon level jumps list level winter"), ["LEVEL", "LEVEL", "NEDRAG", "RETNIW", "REVLIS", "SPMUJ"], "حالة 5")
