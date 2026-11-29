# مثال 189900 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189900-words-long-twice-revorder.apl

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
    لو طول(w) > 5:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow loop"), ["yellowyellow"], "حالة 2")
تأكد_يساوي(ف("radar light purple data the night"), ["purplepurple"], "حالة 3")
تأكد_يساوي(ف("tent light pencil code forest apple river"), ["forestforest", "pencilpencil"], "حالة 4")
تأكد_يساوي(ف("lazy fox tree river ocean light"), [], "حالة 5")
