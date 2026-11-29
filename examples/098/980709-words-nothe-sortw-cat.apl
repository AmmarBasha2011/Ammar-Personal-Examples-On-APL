# مثال 980709 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980709-words-nothe-sortw-cat.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "mnoo", "حالة 2")
تأكد_يساوي(ف("bridge the noon light loop"), "bdegirnnooghiltloop", "حالة 3")
تأكد_يساوي(ف("pencil over fox star planet radar jumps"), "ceilnpeorvfoxarstaelnptaadrrjmpsu", "حالة 4")
تأكد_يساوي(ف("window rocket ocean bridge eye tent fox winter"), "dinowwcekortacenobdegireeyenttfoxeinrtw", "حالة 5")
