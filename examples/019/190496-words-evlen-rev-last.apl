# مثال 190496 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190496-words-evlen-rev-last.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window yellow stone"), "wolley", "حالة 2")
تأكد_يساوي(ف("winter level list tree item window"), "wodniw", "حالة 3")
تأكد_يساوي(ف("list summer yellow rocket planet brown orange"), "egnaro", "حالة 4")
تأكد_يساوي(ف("list banana stone tree light purple"), "elprup", "حالة 5")
