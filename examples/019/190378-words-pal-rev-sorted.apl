# مثال 190378 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190378-words-pal-rev-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet list fox"), [], "حالة 2")
تأكد_يساوي(ف("radar over code purple winter window"), ["radar"], "حالة 3")
تأكد_يساوي(ف("ocean tree brown level bridge river"), ["level"], "حالة 4")
تأكد_يساوي(ف("eye noon purple cloud ocean over planet cloud"), ["eye", "noon"], "حالة 5")
