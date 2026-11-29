# مثال 191559 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasoo, map len, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191559-words-hasoo-len-desc.apl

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
      r.أضف(str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple star"), ["5"], "حالة 2")
تأكد_يساوي(ف("radar cloud yellow the"), ["6"], "حالة 3")
تأكد_يساوي(ف("rocket radar rocket kayak river apple radar quick"), ["5"], "حالة 4")
تأكد_يساوي(ف("forest orange pencil banana rocket level loop data summer"), ["6", "4"], "حالة 5")
