# مثال 980681 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980681-words-nothe-twice-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window orange tree"), "windowwindoworangeorangetreetree", "حالة 2")
تأكد_يساوي(ف("forest the data star eye jumps"), "forestforestdatadatastarstareyeeyejumpsjumps", "حالة 3")
تأكد_يساوي(ف("list window jumps loop the"), "listlistwindowwindowjumpsjumpslooploop", "حالة 4")
تأكد_يساوي(ف("light level item forest purple tent dog"), "lightlightlevellevelitemitemforestforestpurplepurpletenttentdogdog", "حالة 5")
