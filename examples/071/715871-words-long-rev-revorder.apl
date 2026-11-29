# مثال 715871 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715871-words-long-rev-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window level"), ["level", "wodniw"], "حالة 2")
تأكد_يساوي(ف("silver kayak pencil level over window"), ["wodniw", "revo", "level", "licnep", "kayak", "revlis"], "حالة 3")
تأكد_يساوي(ف("brown market silver winter jumps jumps kayak winter"), ["retniw", "kayak", "spmuj", "spmuj", "retniw", "revlis", "tekram", "nworb"], "حالة 4")
تأكد_يساوي(ف("tent light tree pencil dog yellow level eye tent"), ["tnet", "level", "wolley", "licnep", "eert", "thgil", "tnet"], "حالة 5")
