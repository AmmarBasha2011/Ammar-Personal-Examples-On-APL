# مثال 979838 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979838-words-evlen-sortw-last.apl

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
تأكد_يساوي(ف("dog stone eye"), "", "حالة 2")
تأكد_يساوي(ف("garden moon radar loop ocean apple"), "loop", "حالة 3")
تأكد_يساوي(ف("forest list radar star garden brown kayak"), "adegnr", "حالة 4")
تأكد_يساوي(ف("quick loop noon rocket cloud winter summer jumps fox"), "emmrsu", "حالة 5")
