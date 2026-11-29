# مثال 454323 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454323-words-nothe-upper-sorted.apl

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
    لو w != "the":
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), ["DATA"], "حالة 2")
تأكد_يساوي(ف("moon tree item cloud code"), ["CLOUD", "CODE", "ITEM", "MOON", "TREE"], "حالة 3")
تأكد_يساوي(ف("ocean fox lazy the tent forest"), ["FOREST", "FOX", "LAZY", "OCEAN", "TENT"], "حالة 4")
تأكد_يساوي(ف("yellow banana winter bridge silver code light"), ["BANANA", "BRIDGE", "CODE", "LIGHT", "SILVER", "WINTER", "YELLOW"], "حالة 5")
