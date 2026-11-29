# مثال 454442 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454442-words-nothe-sortw-cat.apl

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
تأكد_يساوي(ف("purple"), "elppru", "حالة 2")
تأكد_يساوي(ف("star purple quick the code quick"), "arstelpprucikqucdeocikqu", "حالة 3")
تأكد_يساوي(ف("orange banana brown forest bridge ocean kayak star"), "aegnoraaabnnbnorweforstbdegiracenoaakkyarst", "حالة 4")
تأكد_يساوي(ف("noon quick over apple bridge summer bridge night noon"), "nnoocikqueorvaelppbdegiremmrsubdegirghintnnoo", "حالة 5")
