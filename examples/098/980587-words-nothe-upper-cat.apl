# مثال 980587 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980587-words-nothe-upper-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data yellow the"), "DATAYELLOW", "حالة 2")
تأكد_يساوي(ف("lazy tent stone pencil dog"), "LAZYTENTSTONEPENCILDOG", "حالة 3")
تأكد_يساوي(ف("noon dog window jumps the"), "NOONDOGWINDOWJUMPS", "حالة 4")
تأكد_يساوي(ف("the moon banana purple tree summer tent"), "MOONBANANAPURPLETREESUMMERTENT", "حالة 5")
