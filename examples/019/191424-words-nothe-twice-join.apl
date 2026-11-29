# مثال 191424 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191424-words-nothe-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean garden data"), "oceanocean gardengarden datadata", "حالة 2")
تأكد_يساوي(ف("window lazy item orange light"), "windowwindow lazylazy itemitem orangeorange lightlight", "حالة 3")
تأكد_يساوي(ف("stone item orange yellow data brown purple"), "stonestone itemitem orangeorange yellowyellow datadata brownbrown purplepurple", "حالة 4")
تأكد_يساوي(ف("market the river quick loop banana"), "marketmarket riverriver quickquick looploop bananabanana", "حالة 5")
