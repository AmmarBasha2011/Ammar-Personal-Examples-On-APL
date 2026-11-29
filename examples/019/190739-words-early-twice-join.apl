# مثال 190739 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190739-words-early-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree list"), "listlist", "حالة 2")
تأكد_يساوي(ف("code over light river apple"), "codecode lightlight appleapple", "حالة 3")
تأكد_يساوي(ف("planet moon radar star data level fox window"), "datadata levellevel foxfox", "حالة 4")
تأكد_يساوي(ف("forest cloud pencil dog banana orange lazy fox purple"), "forestforest cloudcloud dogdog bananabanana lazylazy foxfox", "حالة 5")
