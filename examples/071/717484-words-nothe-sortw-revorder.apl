# مثال 717484 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717484-words-nothe-sortw-revorder.apl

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
    لو w != "the":
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud fox star"), ["arst", "fox", "cdlou"], "حالة 2")
تأكد_يساوي(ف("moon loop orange tent"), ["entt", "aegnor", "loop", "mnoo"], "حالة 3")
تأكد_يساوي(ف("radar rocket tree river dog yellow"), ["ellowy", "dgo", "eirrv", "eert", "cekort", "aadrr"], "حالة 4")
تأكد_يساوي(ف("rocket winter bridge fox purple orange orange code"), ["cdeo", "aegnor", "aegnor", "elppru", "fox", "bdegir", "einrtw", "cekort"], "حالة 5")
