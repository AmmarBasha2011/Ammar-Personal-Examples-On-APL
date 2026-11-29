# مثال 189894 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189894-words-long-twice-join.apl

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
    لو طول(w) > 4:
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple jumps"), "purplepurple jumpsjumps", "حالة 2")
تأكد_يساوي(ف("light star dog orange"), "lightlight orangeorange", "حالة 3")
تأكد_يساوي(ف("level brown moon loop forest radar market star"), "levellevel brownbrown forestforest radarradar marketmarket", "حالة 4")
تأكد_يساوي(ف("window bridge noon cloud garden garden purple"), "windowwindow bridgebridge cloudcloud gardengarden gardengarden purplepurple", "حالة 5")
