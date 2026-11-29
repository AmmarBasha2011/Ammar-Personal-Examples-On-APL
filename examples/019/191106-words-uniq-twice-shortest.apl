# مثال 191106 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191106-words-uniq-twice-shortest.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest moon"), "forestforest", "حالة 2")
تأكد_يساوي(ف("purple radar night night jumps"), "nightnight", "حالة 3")
تأكد_يساوي(ف("winter winter window yellow rocket"), "winterwinter", "حالة 4")
تأكد_يساوي(ف("noon radar bridge noon planet silver"), "bridgebridge", "حالة 5")
