# مثال 191036 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191036-words-uniq-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent window fox"), ["Fox"], "حالة 2")
تأكد_يساوي(ف("market rocket quick garden eye fox"), ["Rocket", "Quick", "Market", "Garden", "Fox"], "حالة 3")
تأكد_يساوي(ف("the market yellow orange winter jumps yellow winter"), ["Winter", "Winter", "The", "Orange", "Market", "Jumps"], "حالة 4")
تأكد_يساوي(ف("moon light list garden over cloud"), ["Over", "List", "Light", "Garden", "Cloud"], "حالة 5")
