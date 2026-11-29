# مثال 980736 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980736-words-nothe-revup-cat.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil dog star"), "LICNEPGODRATS", "حالة 2")
تأكد_يساوي(ف("night level star silver apple winter"), "THGINLEVELRATSREVLISELPPARETNIW", "حالة 3")
تأكد_يساوي(ف("orange silver brown radar kayak"), "EGNAROREVLISNWORBRADARKAYAK", "حالة 4")
تأكد_يساوي(ف("code purple planet noon quick apple bridge market"), "EDOCELPRUPTENALPNOONKCIUQELPPAEGDIRBTEKRAM", "حالة 5")
