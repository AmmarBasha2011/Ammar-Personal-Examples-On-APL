# مثال 980690 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980690-words-nothe-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog purple noon"), "dpn", "حالة 2")
تأكد_يساوي(ف("winter over winter winter bridge apple"), "wowwba", "حالة 3")
تأكد_يساوي(ف("star bridge brown winter item winter data"), "sbbwiwd", "حالة 4")
تأكد_يساوي(ف("market cloud planet the orange ocean bridge moon"), "mcpoobm", "حالة 5")
