# مثال 191507 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191507-words-nothe-stars-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden market"), "*garden* *market*", "حالة 2")
تأكد_يساوي(ف("market item tent silver"), "*market* *item* *tent* *silver*", "حالة 3")
تأكد_يساوي(ف("light orange list apple window forest pencil fox"), "*light* *orange* *list* *apple* *window* *forest* *pencil* *fox*", "حالة 4")
تأكد_يساوي(ف("tent ocean level code level banana"), "*tent* *ocean* *level* *code* *level* *banana*", "حالة 5")
