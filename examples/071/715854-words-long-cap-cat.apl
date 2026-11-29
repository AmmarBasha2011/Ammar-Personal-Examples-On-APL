# مثال 715854 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715854-words-long-cap-cat.apl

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
    لو طول(w) > 3:
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps yellow"), "JumpsYellow", "حالة 2")
تأكد_يساوي(ف("river bridge quick level"), "RiverBridgeQuickLevel", "حالة 3")
تأكد_يساوي(ف("tent jumps dog banana list"), "TentJumpsBananaList", "حالة 4")
تأكد_يساوي(ف("code item eye light tree list over rocket forest"), "CodeItemLightTreeListOverRocketForest", "حالة 5")
