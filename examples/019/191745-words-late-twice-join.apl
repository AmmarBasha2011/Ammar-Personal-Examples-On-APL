# مثال 191745 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191745-words-late-twice-join.apl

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
    لو w[0] >= "m":
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver window"), "silversilver windowwindow", "حالة 2")
تأكد_يساوي(ف("light orange fox pencil over"), "orangeorange pencilpencil overover", "حالة 3")
تأكد_يساوي(ف("dog item forest rocket lazy market"), "rocketrocket marketmarket", "حالة 4")
تأكد_يساوي(ف("silver river data garden level moon planet"), "silversilver riverriver moonmoon planetplanet", "حالة 5")
