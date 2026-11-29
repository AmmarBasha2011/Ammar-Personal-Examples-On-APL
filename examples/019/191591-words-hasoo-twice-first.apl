# مثال 191591 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasoo, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191591-words-hasoo-twice-first.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the"), "", "حالة 2")
تأكد_يساوي(ف("over bridge summer moon banana item"), "summersummer", "حالة 3")
تأكد_يساوي(ف("yellow over dog star moon data level"), "yellowyellow", "حالة 4")
تأكد_يساوي(ف("river radar apple star river jumps moon"), "appleapple", "حالة 5")
