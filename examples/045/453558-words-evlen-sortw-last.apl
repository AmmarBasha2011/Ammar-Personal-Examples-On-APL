# مثال 453558 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453558-words-evlen-sortw-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "alyz", "حالة 2")
تأكد_يساوي(ف("dog loop cloud summer ocean"), "emmrsu", "حالة 3")
تأكد_يساوي(ف("list rocket purple purple river moon"), "mnoo", "حالة 4")
تأكد_يساوي(ف("banana stone list cloud tree garden ocean orange"), "aegnor", "حالة 5")
