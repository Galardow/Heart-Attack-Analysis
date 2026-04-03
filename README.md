# Heart Attack Analysis

Saya melakukan analisis pada dataset yang berisi faktor yang berkemungkinan memicu serangan jantung. Pertama, saya mengimpor dataset untuk dibersihkan menggunakan pandas. Saya mengisi value untuk beberapa setiap baris yang kosong dan mengubah data binary (1 / 0) menjadi ("Yes" / "No"), kemudian mengunduh data yang sudah dibersihkan sebagai data baru. Mohon maaf, saya tidak bisa mengunggah dataset ke github dikarenakan ukuran yang terlalu besar.

![Screenshot](images/filldata.png)
![Screenshot](images/convertdata.png)
![Screenshot](images/exportdata.png)

Selanjutnya, saya melakukan query di Microsoft SQL untuk mencari data yang dapat diubah menjadi insight di Tableau.

![Screenshot](images/query1.png)
![Screenshot](images/query2.png)

Setelah mendapat data yang diperlukan, saya mengubah hasil query saya menjadi bentuk grafik menggunakan Tableau. Ini yang saya temukan:

1. Penderita obesitas memiliki risiko serangan jantung lebih tinggi.
![Screenshot](images/heartattackbyobesity.png)

    Dapat dilihat pada data bahwa lebih dari setengah penderita obesitas (56,68%) mengalami serangan jantung. Sebaliknya, orang non-obesitas memiliki kemungkinan sebesar 64,76% untuk tidak mengalami serangan jantung.

2. Orang dengan riwayat penyakit jantung memiliki risiko serangan jantung lebih tinggi.
![Screenshot](images/heartattackbyprevheartdisease.png)

    Terjadi ketimpangan yang besar antara orang yang memiliki riwayat penyakit jantung dan orang yang tidak memiliki riwayat penyakit jantung. Dapat dilihat bahwa sebagian besar orang yang tidak memiliki riwayat penyakit jantung (66,65%) tidak mengalami serangan jantung, berbeda dengan 67% orang yang memiliki riwayat penyakit jantung yang ternyata mengalami serangan jantung. 

3. Risiko serangan jantung meningkat setelah usia 50 tahun.
![Screenshot](images/heartattackbyage.png)

    Terjadi lonjakan yang cukup besar untuk resiko serangan jantung pada individu dengan usia di atas 50 tahun. Sebagai gambaran, terdapat 35,49% individu dengan umur 50 tahun yang mengalami serangan jantung. Persentase ini melonjak ke angka 48,36% di umur 60 tahun, dan mengalami peningkatan ke angka lebih dari 50% di umur 70 tahun.

4. Penderita hipertensi memiliki risiko serangan jantung lebih tinggi.
![Screenshot](images/heartattackbyhypertension.png)

    Terdapat 2 pie chart, dimana pie chart kiri menggambarkan individu non-hipertensi, sedangkan pie chart kanan menggambarkan individu hipertensi. Dapat dilihat bahwa dari total 100% kandidat, hampir setengah dari keseluruhan orang non-hipertensi yang tidak mengalami serangan jantung. Sedangkan pada pie chart orang hipertensi, terdapat 28.559 (18,03%) orang hipertensi yang mengalami serangan jantung, dan hanya 18.800 (11,87%) penderita hipertensi yang tidak mengalami serangan jantung. Artinya, jika kita hanya melihat pada responden penderita hipertensi, terdapat sekitar 39,69% penderita hipertensi yang tidak mengalami serangan jantung, dan 60,31% penderita hipertensi yang mengalami serangan jantung.

5. Penderita diabetes memiliki risiko serangan jantung lebih tinggi.
![Screenshot](images/heartattackbydiabetes.png)

    Walaupun data tidak menunjukkan selisih yang signifikan, penderita diabetes tetap memiliki peluang lebih tinggi untuk mengalami serangan jantung (44%) dibandingkan 2 kategori lainnya yaitu "Normal" dan "Prediabetes" (38%). 

6. Orang dengan aktivitas fisik yang tinggi memiliki risiko serangan jantung lebih tinggi.
![Screenshot](images/heartattackbyactivity.png)

    Dapat dilihat bahwa individu dengan aktivitas fisik yang tinggi memiliki risiko serangan jantung yang lebih rendah. Sebagai perbandingan:

    a.  Dari 63.417 orang dengan aktivitas fisik rendah, 39,83% mengalami serangan jantung.

    b. Dari 63.027 orang dengan aktivitas fisik sedang, 40,21% mengalami serangan jantung.

    c. Dari 31911 orang dengan aktivitas fisik tinggi, 40,44% mengalami serangan jantung.

    Namun perbandingan angka tersebut tidak terlalu signifikan.

7. Perokok memiliki risiko serangan jantung lebih tinggi.
![Screenshot](images/heartattackbyalcohol&smoke.png)

    Jika dilihat dari data, konsumsi alkohol tidak menjadi faktor kuat untuk menentukan suatu individu mengalami serangan jantung atau tidak. Namun apabila digabungkan dengan status merokok, dapat dilihat bahwa perokok memiliki risiko serangan jantung jauh lebih tinggi daripada non-perokok. Sebagai perbandingan, individu dengan status perokok dan konsumsi alkohol yang tinggi memiliki kemungkinan sebesar 56,38% untuk mengalami serangan jantung. Sedangkan individu non-perokok yang tidak mengonsumsi alkohol hanya memiliki kemungkinan sebesar 34,98% untuk mengalami serangan jantung.

8. Peningkatan risiko serangan jantung berbanding lurus dengan seberapa banyak komplikasi yang diderita suatu individu. 
![Screenshot](images/heartattackbycomplication.png)

    Saya menggabungkan 5 faktor, yaitu hipertensi, diabetes, obesitas, status merokok, dan kolesterol level di atas 240 (batas medis), dimana masing-masing faktor akan memberi nilai "1" untuk setiap individu yang menderita faktor tersebut, dan nilai "0" untuk individu yang tidak menderita faktor tersebut. Hasilnya, terbukti bahwa semakin banyak kombinasi penyakit (komplikasi) yang diderita oleh suatu individu, semakin tinggi pula kemungkinan untuk menderita serangan jantung. Sebagai gambaran, individu dengan 3 komplikasi penyakit memiliki 81,32% kemungkinan menderita serangan jantung. Bahkan, individu dengan 4 komplikasi penyakit memiliki 96,5% kemungkinan mendrita serangan jantung.

Saran saya:

1. Masyarakat lebih menjaga berat badan, dan harus sadar akan pentingnya gizi seimbang dalam setiap hal yang dikonsumsi tubuh. Pola hidup sehat ini dapat mencegah munculnya obesitas, kolesterol, dan hipertensi yang akan sangat bermanfaat untuk menekan kemungkinan serangan jantung. Pemerintah bisa memberikan program makan sehat untuk memantau kesehatan masyarakat Indonesia.
2. Masyarakat lebih sering melakukan medical check-up untuk terus memantau kesehatan diri. Pemerintah dapat mengembangkan sebuah aplikasi untuk mencatat medical record penggunanya, dan dapat memberikan pengingat untuk melakukan medical check-up rutin. Program ini harus difokuskan pada masyarakat yang memiliki riwayat penyakit jantung dan masyarakat dengan umur lebih dari 50 tahun.
3. Masyarakat diharapkan untuk tidak beraktivitas terlalu berat, guna menekan angka kemungkinan serangan jantung. Pemerintah bisa memberikan kebijakan kerja, misalnya memberikan batas maksimal jam kerja dalam sehari, menetapkan hari libur tambahan dalam 1 minggu, atau menetapkan kebijakan "work from home" di hari tertentu.
4. Masyarakat harus memiliki kesadaran bahwa konsumsi alkohol dan rokok sangat berbahaya bagi kesehatan diri. Pemerintah bisa membuat kampanye stop merokok, atau meningkatkan harga cukai rokok secara berkala agar minat merokok masyarakat Indonesia bisa terus menurun.

Tautan grafik: https://public.tableau.com/app/profile/alexandro.galardo/viz/HeartAttackAnalysis_17752127208180/Dashboard1?publish=yes
