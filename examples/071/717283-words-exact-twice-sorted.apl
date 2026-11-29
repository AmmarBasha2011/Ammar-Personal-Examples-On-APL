# مثال 717283 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717283-words-exact-twice-sorted.apl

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
    لو طول(w) == 3:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light lazy"), [], "حالة 2")
تأكد_يساوي(ف("jumps radar planet list item orange"), [], "حالة 3")
تأكد_يساوي(ف("rocket tree apple garden purple dog"), ["dogdog"], "حالة 4")
تأكد_يساوي(ف("fox market light lazy noon ocean"), ["foxfox"], "حالة 5")
