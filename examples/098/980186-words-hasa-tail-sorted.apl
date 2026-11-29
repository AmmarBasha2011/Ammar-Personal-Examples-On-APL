# مثال 980186 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter hasa, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980186-words-hasa-tail-sorted.apl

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
    لو "a" في w:
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market summer dog"), ["arket"], "حالة 2")
تأكد_يساوي(ف("brown ocean garden noon window summer"), ["arden", "cean"], "حالة 3")
تأكد_يساوي(ف("jumps code moon silver data silver brown"), ["ata"], "حالة 4")
تأكد_يساوي(ف("garden data pencil forest brown list kayak bridge data"), ["arden", "ata", "ata", "ayak"], "حالة 5")
