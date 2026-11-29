# مثال 979862 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979862-words-evlen-revup-chars.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent star"), 8, "حالة 2")
تأكد_يساوي(ف("jumps item forest lazy planet data"), 24, "حالة 3")
تأكد_يساوي(ف("list planet lazy ocean fox jumps level forest"), 20, "حالة 4")
تأكد_يساوي(ف("apple quick river tent summer tree quick winter"), 20, "حالة 5")
