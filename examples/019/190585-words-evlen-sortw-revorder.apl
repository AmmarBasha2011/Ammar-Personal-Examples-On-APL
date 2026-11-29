# مثال 190585 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190585-words-evlen-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown radar"), [], "حالة 2")
تأكد_يساوي(ف("window level window dog loop loop"), ["loop", "loop", "dinoww", "dinoww"], "حالة 3")
تأكد_يساوي(ف("tent code river winter loop loop"), ["loop", "loop", "einrtw", "cdeo", "entt"], "حالة 4")
تأكد_يساوي(ف("window tree rocket bridge light orange"), ["aegnor", "bdegir", "cekort", "eert", "dinoww"], "حالة 5")
