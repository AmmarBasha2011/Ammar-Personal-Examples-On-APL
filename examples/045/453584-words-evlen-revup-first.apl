# مثال 453584 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453584-words-evlen-revup-first.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet"), "TENALP", "حالة 2")
تأكد_يساوي(ف("bridge code ocean code apple"), "EGDIRB", "حالة 3")
تأكد_يساوي(ف("orange pencil lazy star eye moon night the"), "EGNARO", "حالة 4")
تأكد_يساوي(ف("pencil window dog level tree market winter"), "LICNEP", "حالة 5")
