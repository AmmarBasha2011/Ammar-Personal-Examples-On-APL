# مثال 453719 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453719-words-early-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), ["dogdog"], "حالة 2")
تأكد_يساوي(ف("cloud lazy moon planet market"), ["lazylazy", "cloudcloud"], "حالة 3")
تأكد_يساوي(ف("forest winter brown jumps jumps code winter"), ["codecode", "jumpsjumps", "jumpsjumps", "brownbrown", "forestforest"], "حالة 4")
تأكد_يساوي(ف("star silver bridge star lazy banana apple fox apple"), ["appleapple", "foxfox", "appleapple", "bananabanana", "lazylazy", "bridgebridge"], "حالة 5")
