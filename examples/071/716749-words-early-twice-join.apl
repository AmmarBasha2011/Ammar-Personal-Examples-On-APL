# مثال 716749 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716749-words-early-twice-join.apl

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
تأكد_يساوي(ف("ocean brown yellow"), "brownbrown", "حالة 2")
تأكد_يساوي(ف("eye banana cloud cloud over"), "eyeeye bananabanana cloudcloud cloudcloud", "حالة 3")
تأكد_يساوي(ف("tent data tree orange lazy bridge"), "datadata lazylazy bridgebridge", "حالة 4")
تأكد_يساوي(ف("quick fox over light quick list radar window brown"), "foxfox lightlight listlist brownbrown", "حالة 5")
