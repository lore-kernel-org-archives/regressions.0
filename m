Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388301;
	b=zc5gCFQ6DD6MHYCEmW4RPXgh+tnxR6F3L46H5qUoVU45q49gT/b0dB/4/7z6bgo7it5L
	 qZJKfVZgkwwkoXb96tQFsUtOcFVPb86ER0en2VUWzxMnLEfoS+IovI/mpc0CYoGz6BgNA
	 2JVgVCCI4y5qUn7yH8nuS9Rf1Qi4dPdUR+Zb4bCth6Fl5WFrGHCCUcnXZTNYMEfT4vqP4
	 GBdX8B5TtSVhQRk1M/BbV6gSoNZso0GWMEvuTL/G/DFL0wU62DdwR3o9McbOhdxakDKHD
	 BzG/iJNBo5VlVEOAzlzXfnxuzU+EJbHfqVg8rftTDuOzHDmumk20WO3tjTs8LpFWvIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
	b=Yd7WDABAs6SWKX+2+y1qlHQQcT7pNNDYlLKwNnDZgHGnFryknrne5BLqeovMkzLKAmiH
	 kQuKAhB7sYH/XOHilLZhClT438bTC3r1cOlmDTm+29jaHZQbGWD7PEALARgN9icqAyGAi
	 R7T6imQan1rODkVnVbimWmWiEyxCUxXPfExL6DeMhhIUcxVvYbCfPBd7VNxiwuwlVaqWZ
	 ar3A6gdWfwxo6FCvvy5I3hKi/pclTJb7BYGL1yaojxwV6kCN5erqzqwdmS67Uo/+juth+
	 j50N/dakG4skQqpQGVSISIP1mHo8rJWQEndFTRnbbo+wQ2O866Rz+9IroMoCveagzXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j+FmH35H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6uQtCIi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1903606A6A1
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 02:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1903606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j+FmH35H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6uQtCIi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b3uv977902
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 02:31:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/jH5UBEP8at8zlx2yc4K+m
	YE6Pl+vD80MuCv5cFppIQ=; b=j+FmH35HEoUUjs0g7Lvs5cnqPmXG/JFpV5QuSP
	InT4MDkcTV53iLDTrPlyQslz20W7/WrCswIV9PFPJNSxNlrZDwTBWFrxYUG4Mr2f
	Ub+vuufyDhWuylbwYvV2CbgE8skPGpY0jEYqe5CdloWWSFQWIp7eJF1qArJfcf9s
	UUuioK3bikVizOuoH19WPF7pQZ83kf6jDyGtx/QWVnBrXBSqc1R6yQgQsFmOyFkh
	18G+OzT0+Yp50Gte3A8Q/w8wH87agukJl1O/3gzz8DILmr4GhV0ZymU0Pr6/RGMk
	zfhIRBiLV6nlnCIWQhAxvXdOKnLL5kohGbeTFi+uKbYpg6lQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn51b3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 02:31:28 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a3cc042faso140581eec.0
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 18:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797388288; x=1797993088; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
        b=H6uQtCIit9mJwOvbsb4BiaI43tUEZXcdqUiGkWzKAolrq47S8+F3fyta9KIi2Y359k
         SLpEkOlYxJBg+a1FS0/mkmRnq2TO52+pOFEEBwcb1OunZHBUVjZiU6C7thU1LPqnQpy3
         AK+eAIJk91L0sfG8bzw+0gPSMWk5+ZfMUdtCUQrC+7dRkCowXgOODZRum/I7epW6Vv7g
         TxYkp4RSuddd7/kK69lNjtQpSw3TGsvjYav9Fv5MUb7jvmcAcakfztsDzXRvoYiJlxO6
         7KVCwPrIs0qlH9c+1xjkKO8OzyTbv/yIjkwiqUhVwt9vh3eSmVRHcNEmgu5sUIpCS4Jd
         MC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388288; x=1797993088;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/jH5UBEP8at8zlx2yc4K+mYE6Pl+vD80MuCv5cFppIQ=;
        b=biqqipGiDGIO8Iuuwgeq6LW1TmJxC8NOgBdvC+xX0oGOdaYL5tyM0rdQuS+6h+kKUj
         nlQtm568qukXo4GViEeqnth7f/issI3rIhlQsCSzrcQWrbIJY3lTgbcpuQtpj2A94pFE
         MbUoQeHCiuNLrm13xJ96NZzLuYbgJLLC2helOE5bi43wIDIDz3VyN8lnd70V6ZY2fuc7
         hamSDuEGEiyFUkewLEq7qM2LNBQApf0pZ87foFnNdB/DY7384yQK74N7rzFjzgGImqcy
         yA35DwI5adESXuTfp29jzWk+WAXJcoIoCULzTVUHwPFPZuPAMfYl2HJjJXZAiBFyfYVT
         tzxQ==
X-Forwarded-Encrypted: i=1; AL+hErEKsiqQnSNMvh/oj3YA3qBKIdmYptP64d6amU+VzYL4q8L+1p8xyItvQAw16r5B8UiTw76qTnbcNz9KJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3ilw7butgtUzS/PlwWZDsN3DMaSe69oNV0tU/MdSfIhlA7hrp
	JUcNJqra7fNXFTVy3t03zOdH5fxu4ssUqHY8xeDgxV63B5ZqoVz9Lm+nwBzr9EcwYvLajkCveXg
	rTgcWtCdXC2xiSo6tyUnYR5rN8S8tJqyZXunOy9Hqoe+C613ecBTQK8CRlsk679vmqA==
X-Gm-Gg: AZFdTZdt1r5r/HUXCtTZ2kizfgGP1rinIdzIWwxrcrAPXWoKzUrb9Wei38wNvzYKYDd
	LkdP7YWT8USAWfMN6dluKp/8wywPYLOy4pLAvnrw1gxjl2mJpSQ6sBOUNlSEL+DkNkRliysLtD7
	HDO4V0dEnE4flCLmuZ7F1kX8fR9zUgJVaBYAyBvC8JrJ3R4JbqfCtwcUPgUEnBJ+JZNmRfkmLgi
	YlzRruhTefbDpFlyGhflskRNqtXbcTpDueYghbrvPFgmKCBSv/lucNh0JqTJi6Cvg2qYzAFJi6+
	VhXPQYYeZ3ApVLdJptzgXMMq/GS3qO0NjvdAKl/D/foxKHeQbkohiPTTbfoO6Nzas88k+n12JIi
	3khGAkq3JLyU6Cj5l0ziFyoF+uHm0jNfdzRxlwmmgJKxiN5Fzcq7BCFPO4j8BCXNAsS0YPWtt4L
	AVNRkot9KqdZ7SJcMpajDhmQMCfhqBxQ==
X-Received: by 2002:a05:7300:24d4:b0:386:a698:6755 with SMTP id 5a478bee46e88-38a53e3edaemr1929863eec.0.1797388287940;
        Tue, 15 Dec 2026 18:31:27 -0800 (PST)
X-Received: by 2002:a05:7300:24d4:b0:386:a698:6755 with SMTP id 5a478bee46e88-38a53e3edaemr1929819eec.0.1797388287204;
        Tue, 15 Dec 2026 18:31:27 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm8469164eec.7.2026.12.15.18.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:31:26 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:31:25 -0800
Subject: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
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
Message-Id: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPz3IWsC/yXMQQ5AMBCF4avIrDXRUsJVRGTUYCyQFpE07q5Yf
 nl5vwdHlslBFXmwdLLjdQmQcQRmwmUkwX0wqETlUkktBr7aadjaBBUKxNLkRaqzTiOEy2Yp7F+
 ubn67o5vJ7G8D7vsBhwP6THAAAAA=
X-Change-ID: 20261215-fix_hfp_0a2a-aa9c67354b5a
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, regressions@lists.linux.dev,
        Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: LILcJeIrRJI1JXx8kK-Hg-VTEjoMMCpq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX/cq/lAIPR7NO
 jA7mrpAWwtvalhhXISwYZ5x7LiFDw67NGOBXXqVimrj/khNnmuL0o1D77Awko50lNx3GzvNJvVX
 xK+QBH1KSIU3zMQSOVqcbmsqNloxlCQ=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21f800 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=VeEMSDxWN42OPQ_70g0A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX4COyypdtRi4+
 93OwOfc7uB8tX1Gis3x1/BTxjaKdCcSySO0Sda4OOe41Ya9axHnbJY+X5OAaaLerbvNML/GDBYm
 NRIdycCpOMS5jy8/q7OBaCCUdGKn1nu9YdAgCbF3fw4rg01aTw44efcmBpjs7ABefHuROtKmBW3
 oozUJYbcB1AKiiziqZ3OvtCnXZhQxhD0o7Zbw3MjO5G7jgYIEYnh3407PrdU0oaiKP6OlFAITpn
 7baKw2wCgCjxJ07C0yayGV907NnN25ZkIBQww4UfjYnY/t3GuAGNBqH08TTxv67UFVbPf8FuTiD
 nabyLKTMMP55SuptxMMRXQ9X1eaG8UgG2adb0jJfRK8TUCgJ9fJ+6FoGspbIaWqHgATCAaXnzou
 qhubLmCeR7ev8WBWQ6v/l8ZAyk0zi/uo3m2+GWx106+yyw/AfkHEaZPZytHv6bsBrTDu1rMpDun
 722DLvWfaFOH+78rK/w==
X-Proofpoint-ORIG-GUID: LILcJeIrRJI1JXx8kK-Hg-VTEjoMMCpq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160009

Broken HFP over HCI data path is also reported for the Intel btusb
controller 8087:0a2a

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but this controller rejects 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
controller.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Reported-by: Adam Reeve <adreeve@gmail.com>
Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 drivers/bluetooth/btusb_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd0988d..c92bd5eacf03 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -523,16 +523,17 @@ static const struct usb_device_id quirks_table[] = {
 	{ USB_DEVICE(0x8087, 0x0043), .driver_info = BTUSB_INTEL_COMBINED },
 	{ USB_DEVICE(0x8087, 0x07da), .driver_info = BTUSB_CSR },
 	{ USB_DEVICE(0x8087, 0x07dc), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
 						     BTUSB_INTEL_BROKEN_INITIAL_NCMD |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2a), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_INTEL_NO_WBS_SUPPORT |
+						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE },
 	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
 						     BTUSB_BROKEN_HCI_TU_SIZE |
 						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
 	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
 

---
base-commit: d01a7af308a4190533103debd3ac7604c3189018
change-id: 20261215-fix_hfp_0a2a-aa9c67354b5a

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

