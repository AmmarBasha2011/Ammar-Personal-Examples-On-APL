# مثال 191509 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191509-words-nothe-stars-cat.apl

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
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list window noon"), "*list**window**noon*", "حالة 2")
تأكد_يساوي(ف("light loop item jumps radar"), "*light**loop**item**jumps**radar*", "حالة 3")
تأكد_يساوي(ف("rocket lazy ocean loop jumps"), "*rocket**lazy**ocean**loop**jumps*", "حالة 4")
تأكد_يساوي(ف("stone list over moon quick jumps planet star"), "*stone**list**over**moon**quick**jumps**planet**star*", "حالة 5")
