# مثال 191753 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191753-words-late-twice-revorder.apl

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
تأكد_يساوي(ف("silver yellow bridge"), ["yellowyellow", "silversilver"], "حالة 2")
تأكد_يساوي(ف("market quick pencil kayak forest ocean"), ["oceanocean", "pencilpencil", "quickquick", "marketmarket"], "حالة 3")
تأكد_يساوي(ف("orange level bridge ocean tent dog"), ["tenttent", "oceanocean", "orangeorange"], "حالة 4")
تأكد_يساوي(ف("light ocean tree apple data summer fox winter"), ["winterwinter", "summersummer", "treetree", "oceanocean"], "حالة 5")
