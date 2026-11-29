# مثال 717028 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717028-words-uniq-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), ["THE"], "حالة 2")
تأكد_يساوي(ف("cloud tree garden lazy kayak"), ["CLOUD", "GARDEN", "LAZY"], "حالة 3")
تأكد_يساوي(ف("yellow moon market cloud pencil ocean"), ["CLOUD", "MARKET", "OCEAN", "PENCIL"], "حالة 4")
تأكد_يساوي(ف("code purple item garden light river forest the moon"), ["CODE", "FOREST", "GARDEN", "ITEM", "LIGHT", "THE"], "حالة 5")
