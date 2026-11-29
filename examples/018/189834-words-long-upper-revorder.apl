# مثال 189834 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter long, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189834-words-long-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon loop noon"), ["NOON", "LOOP", "MOON"], "حالة 2")
تأكد_يساوي(ف("noon moon window kayak moon item"), ["ITEM", "MOON", "KAYAK", "WINDOW", "MOON", "NOON"], "حالة 3")
تأكد_يساوي(ف("star list dog yellow fox silver yellow"), ["YELLOW", "SILVER", "YELLOW", "LIST", "STAR"], "حالة 4")
تأكد_يساوي(ف("forest summer banana tent moon night cloud kayak"), ["KAYAK", "CLOUD", "NIGHT", "MOON", "TENT", "BANANA", "SUMMER", "FOREST"], "حالة 5")
