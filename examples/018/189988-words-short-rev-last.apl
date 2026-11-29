# مثال 189988 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter short, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189988-words-short-rev-last.apl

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
    لو طول(w) < 5:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak light"), "", "حالة 2")
تأكد_يساوي(ف("moon river night radar"), "noom", "حالة 3")
تأكد_يساوي(ف("pencil river bridge winter level window list data"), "atad", "حالة 4")
تأكد_يساوي(ف("summer over radar loop stone rocket kayak window kayak"), "pool", "حالة 5")
