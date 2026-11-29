# مثال 453530 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453530-words-evlen-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "silversilver", "حالة 2")
تأكد_يساوي(ف("lazy bridge yellow forest"), "forestforest", "حالة 3")
تأكد_يساوي(ف("forest apple stone purple apple kayak"), "purplepurple", "حالة 4")
تأكد_يساوي(ف("orange river over radar planet apple ocean"), "planetplanet", "حالة 5")
