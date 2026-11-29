# مثال 191368 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191368-words-nothe-rev-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog light"), "thgil", "حالة 2")
تأكد_يساوي(ف("purple cloud apple item"), "meti", "حالة 3")
تأكد_يساوي(ف("over pencil eye item data garden eye"), "eye", "حالة 4")
تأكد_يساوي(ف("eye apple forest quick garden lazy market"), "tekram", "حالة 5")
