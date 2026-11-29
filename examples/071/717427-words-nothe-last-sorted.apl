# مثال 717427 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717427-words-nothe-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean rocket dog"), ["g", "n", "t"], "حالة 2")
تأكد_يساوي(ف("stone data bridge star summer"), ["a", "e", "e", "r", "r"], "حالة 3")
تأكد_يساوي(ف("market light light data banana"), ["a", "a", "t", "t", "t"], "حالة 4")
تأكد_يساوي(ف("rocket fox code kayak brown kayak lazy forest forest"), ["e", "k", "k", "n", "t", "t", "t", "x", "y"], "حالة 5")
