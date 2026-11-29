# مثال 980844 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasoo, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980844-words-hasoo-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest item window"), [], "حالة 2")
تأكد_يساوي(ف("stone banana kayak winter yellow"), ["yellowyellow"], "حالة 3")
تأكد_يساوي(ف("the planet apple yellow code kayak"), ["appleapple", "yellowyellow"], "حالة 4")
تأكد_يساوي(ف("night star silver planet stone data night radar eye"), [], "حالة 5")
