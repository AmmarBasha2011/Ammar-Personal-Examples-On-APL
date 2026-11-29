# مثال 454938 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454938-words-manyv-tail-last.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over"), "ver", "حالة 2")
تأكد_يساوي(ف("kayak data over window garden"), "arden", "حالة 3")
تأكد_يساوي(ف("list garden garden loop market market jumps orange"), "range", "حالة 4")
تأكد_يساوي(ف("night kayak apple cloud purple tree pencil tree"), "ree", "حالة 5")
