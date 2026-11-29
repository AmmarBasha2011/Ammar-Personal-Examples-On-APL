# مثال 715963 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715963-words-long-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye"), [], "حالة 2")
تأكد_يساوي(ف("lazy ocean apple summer"), ["REMMUS", "ELPPA", "NAECO", "YZAL"], "حالة 3")
تأكد_يساوي(ف("list bridge over star cloud noon silver"), ["REVLIS", "NOON", "DUOLC", "RATS", "REVO", "EGDIRB", "TSIL"], "حالة 4")
تأكد_يساوي(ف("star planet tent window summer summer forest silver radar"), ["RADAR", "REVLIS", "TSEROF", "REMMUS", "REMMUS", "WODNIW", "TNET", "TENALP", "RATS"], "حالة 5")
