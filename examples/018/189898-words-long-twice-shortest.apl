# مثال 189898 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق تكرار الكلمة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter long, map twice, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189898-words-long-twice-shortest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night code market"), "marketmarket", "حالة 2")
تأكد_يساوي(ف("lazy rocket silver bridge radar"), "rocketrocket", "حالة 3")
تأكد_يساوي(ف("tent tree banana star stone stone summer"), "bananabanana", "حالة 4")
تأكد_يساوي(ف("river star pencil night fox planet eye fox"), "pencilpencil", "حالة 5")
