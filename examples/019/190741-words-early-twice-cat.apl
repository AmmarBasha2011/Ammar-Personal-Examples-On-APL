# مثال 190741 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190741-words-early-twice-cat.apl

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
    لو w[0] < "m":
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window window winter"), "", "حالة 2")
تأكد_يساوي(ف("orange brown stone code"), "brownbrowncodecode", "حالة 3")
تأكد_يساوي(ف("yellow forest garden fox tree radar jumps"), "forestforestgardengardenfoxfoxjumpsjumps", "حالة 4")
تأكد_يساوي(ف("eye eye rocket data level silver night"), "eyeeyeeyeeyedatadatalevellevel", "حالة 5")
