# مثال 981008 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981008-words-late-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), [], "حالة 2")
تأكد_يساوي(ف("purple planet ocean apple brown"), ["oceanocean", "planetplanet", "purplepurple"], "حالة 3")
تأكد_يساوي(ف("forest window light garden stone jumps apple"), ["stonestone", "windowwindow"], "حالة 4")
تأكد_يساوي(ف("silver tent tree river rocket fox level star loop"), ["starstar", "rocketrocket", "riverriver", "treetree", "tenttent", "silversilver"], "حالة 5")
