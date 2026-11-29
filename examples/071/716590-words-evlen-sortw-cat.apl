# مثال 716590 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716590-words-evlen-sortw-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code rocket"), "cdeocekort", "حالة 2")
تأكد_يساوي(ف("moon yellow orange item"), "mnooellowyaegnoreimt", "حالة 3")
تأكد_يساوي(ف("yellow loop item radar dog summer"), "ellowyloopeimtemmrsu", "حالة 4")
تأكد_يساوي(ف("lazy data cloud silver lazy quick"), "alyzaadteilrsvalyz", "حالة 5")
