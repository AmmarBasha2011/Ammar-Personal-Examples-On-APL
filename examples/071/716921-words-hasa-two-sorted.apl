# مثال 716921 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716921-words-hasa-two-sorted.apl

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
    لو "a" في w:
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps loop radar"), ["ra"], "حالة 2")
تأكد_يساوي(ف("list data noon summer the"), ["da"], "حالة 3")
تأكد_يساوي(ف("tent level kayak star level light"), ["ka", "st"], "حالة 4")
تأكد_يساوي(ف("code planet brown jumps list silver window"), ["pl"], "حالة 5")
