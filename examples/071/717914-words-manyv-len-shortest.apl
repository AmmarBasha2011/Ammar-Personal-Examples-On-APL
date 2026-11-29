# مثال 717914 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق طول الكلمة كنص، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter manyv, map len, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717914-words-manyv-len-shortest.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market fox planet"), "6", "حالة 2")
تأكد_يساوي(ف("river eye orange radar orange level"), "5", "حالة 3")
تأكد_يساوي(ف("tree silver orange silver summer over data fox"), "4", "حالة 4")
تأكد_يساوي(ف("banana pencil loop night the eye silver"), "6", "حالة 5")
