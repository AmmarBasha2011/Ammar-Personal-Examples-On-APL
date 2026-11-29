# مثال 453955 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453955-words-hasa-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window yellow"), [], "حالة 2")
تأكد_يساوي(ف("code planet list kayak pencil winter"), ["TENALP", "KAYAK"], "حالة 3")
تأكد_يساوي(ف("fox data eye moon light dog jumps item"), ["ATAD"], "حالة 4")
تأكد_يساوي(ف("lazy silver ocean tree kayak quick fox purple"), ["YZAL", "NAECO", "KAYAK"], "حالة 5")
