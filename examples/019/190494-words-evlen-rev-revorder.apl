# مثال 190494 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190494-words-evlen-rev-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow orange"), ["egnaro", "wolley"], "حالة 2")
تأكد_يساوي(ف("garden star summer winter"), ["retniw", "remmus", "rats", "nedrag"], "حالة 3")
تأكد_يساوي(ف("summer pencil dog lazy dog"), ["yzal", "licnep", "remmus"], "حالة 4")
تأكد_يساوي(ف("the lazy brown brown winter quick"), ["retniw", "yzal"], "حالة 5")
