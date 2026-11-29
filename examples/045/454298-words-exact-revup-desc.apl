# مثال 454298 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454298-words-exact-revup-desc.apl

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
    لو طول(w) == 5:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer level"), ["LEVEL"], "حالة 2")
تأكد_يساوي(ف("the bridge over orange code level"), ["LEVEL"], "حالة 3")
تأكد_يساوي(ف("kayak yellow item item rocket over"), ["KAYAK"], "حالة 4")
تأكد_يساوي(ف("data star forest summer market window dog fox bridge"), [], "حالة 5")
