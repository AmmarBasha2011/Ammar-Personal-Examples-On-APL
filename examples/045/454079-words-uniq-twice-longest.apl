# مثال 454079 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454079-words-uniq-twice-longest.apl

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
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean"), "oceanocean", "حالة 2")
تأكد_يساوي(ف("the tent orange planet"), "orangeorange", "حالة 3")
تأكد_يساوي(ف("winter window list over tent"), "winterwinter", "حالة 4")
تأكد_يساوي(ف("planet item the item noon stone brown stone"), "planetplanet", "حالة 5")
