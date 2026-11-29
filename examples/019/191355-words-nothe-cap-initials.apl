# مثال 191355 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191355-words-nothe-cap-initials.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level window"), "LW", "حالة 2")
تأكد_يساوي(ف("yellow tree loop fox brown"), "YTLFB", "حالة 3")
تأكد_يساوي(ف("winter eye loop ocean garden list orange yellow"), "WELOGLOY", "حالة 4")
تأكد_يساوي(ف("apple code radar kayak lazy level quick market"), "ACRKLLQM", "حالة 5")
