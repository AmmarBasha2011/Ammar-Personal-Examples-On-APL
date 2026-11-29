# مثال 979239 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979239-words-short-rev-revorder.apl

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
    لو طول(w) < 6:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data banana"), ["atad"], "حالة 2")
تأكد_يساوي(ف("purple moon lazy light apple purple"), ["elppa", "thgil", "yzal", "noom"], "حالة 3")
تأكد_يساوي(ف("window light kayak moon noon loop river moon"), ["noom", "revir", "pool", "noon", "noom", "kayak", "thgil"], "حالة 4")
تأكد_يساوي(ف("item window stone yellow quick lazy"), ["yzal", "kciuq", "enots", "meti"], "حالة 5")
