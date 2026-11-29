# مثال 454762 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454762-words-late-sortw-last.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest code"), "", "حالة 2")
تأكد_يساوي(ف("pencil dog silver market summer window"), "dinoww", "حالة 3")
تأكد_يساوي(ف("river jumps silver over level lazy"), "eorv", "حالة 4")
تأكد_يساوي(ف("silver garden orange summer light summer"), "emmrsu", "حالة 5")
