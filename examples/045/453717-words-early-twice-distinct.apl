# مثال 453717 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453717-words-early-twice-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level kayak lazy"), 3, "حالة 2")
تأكد_يساوي(ف("eye item list banana"), 4, "حالة 3")
تأكد_يساوي(ف("tent item moon over list winter"), 2, "حالة 4")
تأكد_يساوي(ف("level item brown tree fox summer ocean moon apple"), 5, "حالة 5")
