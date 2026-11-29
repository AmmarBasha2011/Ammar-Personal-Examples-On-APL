# مثال 979898 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979898-words-early-upper-cat.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana apple"), "BANANAAPPLE", "حالة 2")
تأكد_يساوي(ف("eye rocket ocean over pencil loop"), "EYELOOP", "حالة 3")
تأكد_يساوي(ف("planet over window winter yellow bridge apple"), "BRIDGEAPPLE", "حالة 4")
تأكد_يساوي(ف("summer code over silver orange tree level"), "CODELEVEL", "حالة 5")
