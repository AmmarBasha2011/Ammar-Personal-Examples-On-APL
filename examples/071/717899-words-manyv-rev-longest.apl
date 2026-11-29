# مثال 717899 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717899-words-manyv-rev-longest.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item data apple"), "elppa", "حالة 2")
تأكد_يساوي(ف("rocket silver kayak noon star orange"), "tekcor", "حالة 3")
تأكد_يساوي(ف("banana summer yellow noon tree quick"), "ananab", "حالة 4")
تأكد_يساوي(ف("silver ocean star purple banana banana"), "revlis", "حالة 5")
