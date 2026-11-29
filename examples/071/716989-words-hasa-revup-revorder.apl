# مثال 716989 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716989-words-hasa-revup-revorder.apl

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
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light"), [], "حالة 2")
تأكد_يساوي(ف("ocean purple market fox light"), ["TEKRAM", "NAECO"], "حالة 3")
تأكد_يساوي(ف("apple kayak planet code banana stone dog"), ["ANANAB", "TENALP", "KAYAK", "ELPPA"], "حالة 4")
تأكد_يساوي(ف("river the radar star forest planet over apple winter"), ["ELPPA", "TENALP", "RATS", "RADAR"], "حالة 5")
