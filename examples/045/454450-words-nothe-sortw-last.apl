# مثال 454450 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454450-words-nothe-sortw-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge winter"), "einrtw", "حالة 2")
تأكد_يساوي(ف("stone rocket cloud star rocket"), "cekort", "حالة 3")
تأكد_يساوي(ف("market tent loop dog orange"), "aegnor", "حالة 4")
تأكد_يساوي(ف("data quick stone code orange star pencil purple silver"), "eilrsv", "حالة 5")
