Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220791;
	b=CuEHLB1zTqD8tf3aK18RM19H915hN/LUeBR8vQLm6R0n0jm1oVS/hL/Hc7Yq6Z2ub1Mk
	 8XPhCAjgrm+n4S28xQrMM0axdZmzrKSz94AKlNgENyB9JxdW3J28N5k8ybawsSCH3QoPR
	 WMI2tvUmDr1HU7Rlrci5l3/5GSH51SFw8oUv73ZPT4/t1bWgB1hXtQXlIXsReUzhu5W1R
	 t+9TGLf+JQj3aN33SUIU1cYXrRk6XnXyz+x8E2OSdraBUj7sdB6I881xoh6HPjgKYcd4h
	 0GivVasGkjMt2qv0oziQ00re3PU4ql7kXKqBd2lNIb7xykKWXYvO6t0EFJb9U+r5h1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OULnTVnt0doawlQi+Fm8mY42PjecEvy+/CRCCPppBFs=;
	b=TrgGqpkoewZl000zAAWrnyZKTJd+Ue9aiADbddWdRmpuli6U5kr9Ooh8fC48W4cbLyq7
	 VSgQHyAwlZmRKqZxnL/sphviqtvCG3thG/b5l7hZM6f9n6LTk83ZjPqk4UBusatItsLwo
	 IJYG7Vbkw8GaWUYwtLZRKrrLdctFF1DE4JKjO34tEwyQDYDhp3RSAkXQcsYjgX3+8VN7R
	 E1Fr6Jhku0qm00RBVb9rsAFZGVtUtA7IwQ/WbW4lyJK7V9zlSqMbUx69n/ViTbOy48x2i
	 7wdw7EOLDo8/6dbCpH4h/l78ZovTVK4m+q602uFpi1F+N/d5igdK3dGkOOBiHCkgVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyrznTRF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jzehQu/E";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D10606A330
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D10606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YyrznTRF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jzehQu/E
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3evud3202722
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OULnTVnt0doawlQi+Fm8mY42PjecEvy+/CRCCPppBFs=; b=YyrznTRFkloH5BYX
	+4ow653xlgltR6AhnJDYCEOU7oAfsfrqfOqbgUkjz7SXazRjD56gYoflBI8X8lkC
	00xwSt2JmR1qmen1/omjdjNdF0bhKE8Mi/sPF4CihR/HWYyUTmH1VuEFy1DHQ43A
	A+soBFQKQ7y1t8AJd3hseHDvah6nGVsosQIp96yRR6cG17e2s17A9VxnLoKgdoW3
	DR61o96U7y2hGlAd0/FEHfXco8l9xH90+Bxd3m7Yg8De/1ReMoQAh2k60+3HEYna
	QLZ4egar068TDc2MW5twdDokprVHlVtZU7XY6Nt4uNpxtQpqqGMswLaXxurWQp5Y
	7hgiQg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnva79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:50 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869c59c491so265101eec.0
        for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 19:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797220790; x=1797825590; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OULnTVnt0doawlQi+Fm8mY42PjecEvy+/CRCCPppBFs=;
        b=jzehQu/EAKcBhLqwEywGpDfzGIqiuTHHSu39syUDAZ6yLv6AV5vqXQy9L7Ax2pOxjx
         ayo2BqQPrzOoGTkEQ4T0ZodG/2ZgFloLQQZmeRrWDaeEwL3lcWu1jf6Basc2qaxOcI/a
         dj4b0/z9spFIvIDyRU67GCbi2rgTlDxZZuNBUOHleeFE6HmJkPlc9Je+RpCLIyti/5WD
         VeqiLLjyDPRigzhhJZojM+TNi9aRcHrJR9kDAlzVEGFyAUiQrrlmRvVHUqhjNosOQqRI
         a2bvP0uyJ3vBAWnzV/hqh1kQbyjCEvaeAhYzP/pVwx8UAX2UidiTnYVm69D41bjCkdra
         wv/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220790; x=1797825590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OULnTVnt0doawlQi+Fm8mY42PjecEvy+/CRCCPppBFs=;
        b=k/QY65miSi0ZdY2dWuxAdxq7kFHkgQlvOeFTII1YKG1/CZURDVn7fRYLjAwgZoOL81
         JIWcpQXsDitssa4p9y10vYCTS251+MGJscvNiSJQcb2OICrzYDuGk0X7l77KgBsza+vq
         DwXxFkUgtd2wphnu/+7s/jvIsTW8+C2NZGNYx+SpF3JeKnitp61NJL9PhYnpqqaJ9k19
         nGzBcGNutT/FeMPFdzwuQN60yWLWuV7h4nsss2aADio++7gm3vh0siCIEWFMGpoQlDB9
         AHbi90sKErHykjFe+xSV9T2KiV/Vo1rADID/P/RQISHyRKCazOgnQUgSh7c9jVNr5eXt
         2bRg==
X-Forwarded-Encrypted: i=1; AL+hErE9qcTsLWvHDX7I9WIZnisDF0OBs898a6+q9MVp01ZotJZ09ujdEITC7kZuVDfQ1zqfBWIhhGZumySuMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE7Z4N4ywbOh3id3Y8DxSkn9jaznR48J61mmTLU9f8xa/D0SxBG
	TPrrUlfRptElbLGrn1dGTL8OP+rFZR1JcG6R/iFwLF7kOyEsekpSUkPtnElFrh7GS05mCsbD2Fm
	VfiFj4yj1B5cQoxEDLdP7walTLCdXV81A4/YIg5EzsudSd+MA/EjPwhDgAR0EzEMzmQ==
X-Gm-Gg: AZFdTZeRr4Egg+ZSmdmbcfgYOdIAxY+Pjfh3RlF8ekrwReo2HmGFZSL5mNKHS1xrQAB
	I8wNARuJiaL7ZItzB9ZDJTq9M2ofihgddgN9YBjPLcVsn2GTNczx6STRqVU7I5+9Gte9rTHW8rR
	0KktMD/i39m4lEOs0PxBWW9uoV/bBVANj12ve7RNB2mdRZ3OH4s7miWwtC7277r+cxjrcsubtpN
	2dQ8OvSf3lZsLLjR7lu3mDHIx776S1OoEaiyusSmeaW19EP3Y+LLKatXtgRsBE7vuYY3olE63Rt
	d6NmdYeWrrRWhX7ao8zyO7hLLnpNdEILOQM5PF6J2gRaQrfCZsytwrBvfFY+TC7nQIqnVbkgm4l
	eNb/NxKyUZyN5rZyZGn3fyW0kLWHRmRRY17aTvjO2NLmVntG9dMovq8Bf7AnQrnBOtfXp5amiyL
	24gDAJCGSZycUpvIgNcw8Y
X-Received: by 2002:a05:693c:4505:10b0:38a:2ad0:29eb with SMTP id 5a478bee46e88-38a2ad02b4cmr96773eec.1.1797220789867;
        Sun, 13 Dec 2026 19:59:49 -0800 (PST)
X-Received: by 2002:a05:693c:4505:10b0:38a:2ad0:29eb with SMTP id 5a478bee46e88-38a2ad02b4cmr96727eec.1.1797220789149;
        Sun, 13 Dec 2026 19:59:49 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41139905eec.18.2026.12.13.19.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:59:48 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 19:59:43 -0800
Subject: [PATCH v2 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
In-Reply-To: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
        Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Marton Toth <marton@martontoth.dev>, Jens <kessmeier@t-online.de>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX2x36VVY3zv/l
 Mb19Jkxx04UrcniL1V4IK/TuGbffuxHdiYRCHpTgH8+gJHeU9d6QbXoiWBZbjvtcvkEpPLEyktu
 ZPYH2aEy/chiLH1iyyMLoCw7h42mNC/Jdjo68p9qjLk6eQnRTfMo9EBoWEn3Cna6JWytXskjK4Q
 4BB5VTDYlVYviDwSFlChiXRuceA/Q3rgvCFgL/XdQx26/jO+4BLi+CWJb8CZjNhSSKpThcn7ht2
 +9TQz8kGDU57gcTAJt2yob96HZDeSWzCMFwLofHhojVvJ8mkzWb+Q2zQJG8yLvSX048QwUVF0Op
 NZqy89IrfTM0/bTubb+hXBEROYJymhjwR9l2jroFr405Otxbz7TyYNMIuiZp5AHAwFGXiUnVtKN
 +wXRVtNnavVxtwQoBPz81zzFnGUUPAT2+ss4NCXKkv6cbo6OEDwD5TGUXCGXWxs5gPin63NDpYL
 IIuOtHonk1HrH+AvB8Q==
X-Proofpoint-GUID: 6NnW1hGQqvC-RDlSEDnmwzajsT7SA8Sr
X-Proofpoint-ORIG-GUID: 6NnW1hGQqvC-RDlSEDnmwzajsT7SA8Sr
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1f69b6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=6ncXGzZuw1nvRTHHxtEA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX5jqH1UNKulwd
 59A0o72rZ/Q9mMLvOLv305MvTbgYPMG7XphCh8kMr2XDACgCBI9+MUHAoyUqci8xcTybOUQS+h9
 KWaE5ojD7MzmY7oL9KAuNSdUus8cl4U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015

Broken HFP over HCI data path is reported for the Intel btusb
controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but these controllers reject 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for these
controllers.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Reported-by: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
Closes: https://lore.kernel.org/all/2026120426-presume-haven-a398@gregkh/
Reported-by: Marton Toth <marton@martontoth.dev>
Closes: https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.dev/
Reported-by: Jens <kessmeier@t-online.de>
Closes: https://lore.kernel.org/all/8ae088be-b298-4f6a-8919-ccf81ffe06aa@t-online.de/
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c5ab..1390dbd0988d 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -65,16 +65,17 @@ static struct usb_driver btusb_driver;
 #define BTUSB_WIDEBAND_SPEECH		BIT(21)
 #define BTUSB_INVALID_LE_STATES		BIT(22)
 #define BTUSB_QCA_WCN6855		BIT(23)
 #define BTUSB_INTEL_BROKEN_SHUTDOWN_LED	BIT(24)
 #define BTUSB_INTEL_BROKEN_INITIAL_NCMD BIT(25)
 #define BTUSB_INTEL_NO_WBS_SUPPORT	BIT(26)
 #define BTUSB_ACTIONS_SEMI		BIT(27)
 #define BTUSB_BARROT			BIT(28)
+#define BTUSB_BROKEN_HCI_TU_SIZE	BIT(29)
 #define BTUSB_QUALCOMM			BIT(30)
 
 static const struct usb_device_id btusb_table[] = {
 	/*
 	 * NXP IW610 (0471:0215): the composite device reports Bluetooth
 	 * class at the whole-device level, so the generic entry below
 	 * would also match this WiFi vendor interface. Ignore it here
 	 * first so mwifiex-nxp can bind it instead.
@@ -523,18 +524,20 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x07da), .driver_info = BTUSB_CSR },
 	{ USB_DEVICE(0x8087, 0x07dc), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
 						     BTUSB_INTEL_BROKEN_INITIAL_NCMD |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2a), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
-	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED },
+	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
+						     BTUSB_BROKEN_HCI_TU_SIZE },
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
+						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
 
 	/* Other Intel Bluetooth devices */
 	{ USB_VENDOR_AND_INTERFACE_INFO(0x8087, 0xe0, 0x01, 0x01),
 	  .driver_info = BTUSB_IGNORE },
 
 	/* Realtek 8821CE Bluetooth devices */
@@ -4768,16 +4771,19 @@ static int btusb_probe(struct usb_interface *intf,
 		data->isoc = NULL;
 
 	if (id->driver_info & BTUSB_WIDEBAND_SPEECH)
 		hci_set_quirk(hdev, HCI_QUIRK_WIDEBAND_SPEECH_SUPPORTED);
 
 	if (id->driver_info & BTUSB_INVALID_LE_STATES)
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_STATES);
 
+	if (id->driver_info & BTUSB_BROKEN_HCI_TU_SIZE)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 	if (id->driver_info & BTUSB_DIGIANSWER) {
 		data->cmdreq_type = USB_TYPE_VENDOR;
 		hci_set_quirk(hdev, HCI_QUIRK_RESET_ON_CLOSE);
 	}
 
 	if (id->driver_info & BTUSB_CSR) {
 		struct usb_device *udev = data->udev;
 		u16 bcdDevice = le16_to_cpu(udev->descriptor.bcdDevice);

-- 
2.34.1

