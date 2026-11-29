# مثال 979989 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter early, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979989-words-early-twice-join.apl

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
تأكد_يساوي(ف("pencil lazy"), "lazylazy", "حالة 2")
تأكد_يساوي(ف("rocket planet moon light silver"), "lightlight", "حالة 3")
تأكد_يساوي(ف("list apple the loop tent lazy jumps rocket"), "listlist appleapple looploop lazylazy jumpsjumps", "حالة 4")
تأكد_يساوي(ف("stone yellow data orange moon over yellow"), "datadata", "حالة 5")
