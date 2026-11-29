# مثال 979191 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979191-words-long-revup-revorder.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code radar"), ["RADAR", "EDOC"], "حالة 2")
تأكد_يساوي(ف("over list tent item item the"), ["METI", "METI", "TNET", "TSIL", "REVO"], "حالة 3")
تأكد_يساوي(ف("item purple star forest moon pencil"), ["LICNEP", "NOOM", "TSEROF", "RATS", "ELPRUP", "METI"], "حالة 4")
تأكد_يساوي(ف("winter item forest purple silver fox banana brown"), ["NWORB", "ANANAB", "REVLIS", "ELPRUP", "TSEROF", "METI", "RETNIW"], "حالة 5")
