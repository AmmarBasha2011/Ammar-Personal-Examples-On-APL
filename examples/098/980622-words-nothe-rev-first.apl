# مثال 980622 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980622-words-nothe-rev-first.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "noom", "حالة 2")
تأكد_يساوي(ف("brown level forest data market night"), "nworb", "حالة 3")
تأكد_يساوي(ف("list silver quick summer tree item"), "tsil", "حالة 4")
تأكد_يساوي(ف("item yellow garden ocean purple moon apple lazy"), "meti", "حالة 5")
