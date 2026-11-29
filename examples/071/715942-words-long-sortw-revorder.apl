# مثال 715942 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715942-words-long-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver planet"), ["aelnpt", "eilrsv"], "حالة 2")
تأكد_يساوي(ف("brown tree lazy yellow forest list"), ["ilst", "eforst", "ellowy", "alyz", "eert", "bnorw"], "حالة 3")
تأكد_يساوي(ف("apple data stone summer moon the"), ["mnoo", "emmrsu", "enost", "aadt", "aelpp"], "حالة 4")
تأكد_يساوي(ف("bridge window yellow light moon yellow kayak"), ["aakky", "ellowy", "mnoo", "ghilt", "ellowy", "dinoww", "bdegir"], "حالة 5")
