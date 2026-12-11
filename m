Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967071;
	b=TFL+GCkHp2c0+BwKGdnh5N1mqKGhDF23smrXX8sN+uwM8dHueWbpEvBsQYq2PnNf6lma
	 OJ4vq5vCV6LwiBC/yB8WBWVOfP6JJO5FcU9ihTKdYrFKAzFOxBJdSOR5LN+QkKJ1RBYpb
	 aeo8383qdMLtvXOx7i+cjul/28T9AejBggl1hXQAiUOYPRvNw3ojNH5rFinr1XnY6F1Z7
	 GNkOc+Jej37ourwqYPSKFLZa/0YSODD/JZmEh66gq3XCJpqBWHDjKIEYI15jXTdgXGv2j
	 82O5C/1Dwpl2NdxCFe11MmHvj6tvNPXOilXYQwdmjrxjCBkNg0YYPw+I2xtfrG6gnpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
	b=Gj1jm3SpEQoGiGKUlkL3b0eWR0AykrmosXZsiOYdItahP+iCvBo6bcsvVbMTKEUvsCgd
	 70cSC2Nqj4exY5JpTiy+C0/vxFdviDcNZA58XhVkD+D5zXijignLE8FI2dXTJcXJASz0q
	 aNYWF4xmQ6V+h4KnlIwUk30hMKaWgZBbYZOYbWVwnGDjnbA75lf7BdFbYEcgcuczE1oGZ
	 DJzOLVUES9OnnPG5C59lDkv3rLMvY89pDeRwPOzex2WHgdameiay4BwtO7Sa3nCL7ah0S
	 22YbPh2YkzgcNOdNJQ0jGH8oTnw6w5uYEaB93iI3P0TfL834LlkmI41f0WyeZq1QxRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=igU4ctZM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9JtIUK1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9F8606A334
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 05:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=igU4ctZM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9JtIUK1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uDLd942990
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 05:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=; b=igU4ctZMxJdNGXZ8
	m8VGFW7PYr3VGZla2QNidbyg586c63/3kCCZsWLDWPKdpmdIhC/xPPF184VRhqHm
	T827AK2phpVSiBGfOVQGboAoJg9tC+FQ+nzD3dG+AQQj7i34JvxSD+3hn26AUVa0
	pl55ajmxs6ykm07oSQHswpc2Mu0XlhAIuZ415HOGgsIBWin0IGjA+n/UwDjFnRIE
	tDn+DObNsASfetGkTy8FpUpju+xqaAkkW6LwE0ZPnlWL1LTeFWiyjdJ5hGXn/w2B
	/eOZgn3KqzJpa9dvoEE+ngLpG6PTSZyXZk3OMCYk51CexZK/P+IiidVccszsqZMM
	rEQPPw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s4gka-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 05:31:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e4d095dc6cso24436b3a.2
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 21:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967070; x=1797571870; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
        b=Q9JtIUK1y2NN6kAbZzVNjIfeG7pVDnWAig9Xo4eLValDmrnkPeG/PNFK08WQYr/RMn
         ipGC26K6JJv76M0qcV+HsPSHTancBbiWT9Qs9ZS0C2t9H3MqLlvGhfePfGPwADd6nD8e
         MR6EvVCg50SgLjXu8XVk4EbbBk+ybCSMeTGovr7RdGXo07IlVUeWrHIuz8Djav/N2lwt
         yXkNtP0eyOt4aI/6zVh1aAFXSaVmS4yCYVNl9erTD82pNyt4uo+pOrsW2NB/GfZulVr7
         Wf+h8LPKzZvmTLVuw47p5pYXkXoDfAczyKncyij8wmbAZ4+jmDLCMdsnlNUpjR9xrXP5
         wsnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967070; x=1797571870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D24q/6DtWAvpWZIraXwLv0ccXVHlKpGLpYDCHlfXY94=;
        b=nHakvJ83ca6xrTwNwUnHs6192vWZ6jUKzD1E9M5RstLSJFXj+EGWOtWzPshL9hHNp4
         70sS2wme4C4IxIJHsyzrzwgnINJdcL1GW096cHJvJqy9GGlhY5uJhiHpDtiLIYbyq7d9
         NSHu2aiCYHKudBggwR4UeAQYz6p+NKEV1pOxInDGRmhOnd0tV/9YaAnGOgeDNzfk3TYs
         qBaFHw6IIXt7aRcU98zD9ROmSx1fzKczhCtp+1LihrouWyTo6B/+cqcJkV+tsCapxj0Z
         efv1s1nQnS1nkXsOgN2FmOJfTxafvdZxF6x+k0WY8KJS/792h9eUL6rs1AZIL3r1AoD9
         c49w==
X-Forwarded-Encrypted: i=1; AL+hErE3Xinf3cTbXFZeffNutnfjHEP4KZW2vIS81EJ8dgyjQaJKZamgn3mFLeu5SpjeZUymnUNC57E0apiYDA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEPda9ulZFikLSKxSK8H5UqGVZx1IIYcyNThBqS4wMTzWJH2RUz
	a63AhxgzgUYSc5NYwfN24rAu9WxgLAnSiv7BOmzMBL3zbyl0OEoFxuLJPwWXzI24OPg+SYdM/oG
	SCFqcSzNUBjDQ3kO1l7rk2iB9NyRwpA9FCCNTAXxlFYxEuTPbfzBPo9RTPg3GzfDDIA==
X-Gm-Gg: AZFdTZcE0epM0KQ6/HOGk96WhTqumezvexKSZ5hK1PU2qinBqNmaKG9TXGtEczdiEzR
	GSgSF2TC+vlYbCMyIFrc/9E3NLYcwDXM7GiLbuMEI8uHsh6t1LlMKxDmPZ3nY9Itej4nYfRHsw1
	5PuD8j4E77UAPk15VX9USDrFiz1WngI6NYUI7xjUitmCTVjqJdNDuRQYafFcxVJgPPuJ2g5XtvP
	e7zTt7/fKKhSISVsz8g4KtSXBOvVXhf6axjTMTphRCwCVC0RKIEZPxoR11XpfONGQiFmIAxeVX4
	XDoHlscllGmL20LgqHhGlh4/NMk53rz5EUBfb4xPGXsFPcRgkAESvtNJBGy8+HB2CddmnUPs2nT
	zMAcfO2BXvh/eCyh8UfD9CVayRHEkW2CT8nDshOAcJqtC9iSkmN3AYAcfASLdmf0o1/topU04Uf
	zP3960KBqAE/7qyt1Kpr95
X-Received: by 2002:a17:902:ea03:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f47ba00ebcmr27583345ad.4.1796967069844;
        Thu, 10 Dec 2026 21:31:09 -0800 (PST)
X-Received: by 2002:a17:902:ea03:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f47ba00ebcmr27582685ad.4.1796967069138;
        Thu, 10 Dec 2026 21:31:09 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:08 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:31:04 -0800
Subject: [PATCH 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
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
Message-Id: <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX9IE6+YnTfGz1
 1cbjHoVWXh8YVN2bA2GnhLBedeSoLjCBHNkbAgiuaJLUon7nc97bznVL8VhUyiy6BV063DYgsvT
 6Q5hosIRkyHxjTAdiHE+cDypdMVoNU0oJySFNPBCoA8SmcwlK1F+KjS+TcJrgwhqEVLRn2r+/8K
 XIzNqcHp43+sW3mxhLB2bmIBxeCdgwQ/JQ2OvEecUZDrwR5z/OMXs+spvS3hp2dRh1kaXLlbrBM
 ralWXmb43tTqTl8+Pv/kVdcdN0BlfZl4wLOVyUeOuC9YN3OdU6skVt6Bqi0NzTX3FICZqv8GBsy
 AhJlkuO7PHk4TWikbnAQe1CEQC9m8xH9fr1mNVw4s9AuFXIr/jL2RQpzlH801pyonYuOtL7lPEC
 fdhsPpFigmS7irTxwnIYGFwFr8rx15sC6evDuFkQiXzZj1VHiEHufpmWa8PoeJV/E4jgGnTZXJ0
 Jf/4i5AFtt/aD5aV1QA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX5WlQVWN4VbC3
 1bQVWljiLyJ9zk7wNvVzdaISkNvblM5ZvmSAMBixJFgKHI7sFfLS+HGEBA6Jx+iULCSlFnxqJBQ
 qtExsDNOsUg7yB1c4vKV6MuBv7ccXIE=
X-Proofpoint-ORIG-GUID: 127kNGu28VoBocQOQeilCzIwzF69m9Ee
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b8a9e cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=YfAk4-xtS184V-HfxSMA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: 127kNGu28VoBocQOQeilCzIwzF69m9Ee
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

Broken HFP over HCI data path is reported for the Intel btusb
controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Core spec requires [Input|Output]_Transport_Unit_Size of
HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
but these controllers reject 0 with "Invalid HCI Command Parameters".

Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for all Intel
btusb controllers, to avoid the same issue on other Intel btusb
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
 drivers/bluetooth/btusb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index c18844e3c5ab..0e4c42904f88 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4615,16 +4615,18 @@ static int btusb_probe(struct usb_interface *intf,
 		err = btintel_configure_setup(hdev, btusb_driver.name);
 		if (err)
 			goto err_kill_tx_urbs;
 
 		/* Transport specific configuration */
 		hdev->send = btusb_send_frame_intel;
 		hdev->reset = btusb_intel_reset;
 
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 		if (id->driver_info & BTUSB_INTEL_NO_WBS_SUPPORT)
 			btintel_set_flag(hdev, INTEL_ROM_LEGACY_NO_WBS_SUPPORT);
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_INITIAL_NCMD)
 			btintel_set_flag(hdev, INTEL_BROKEN_INITIAL_NCMD);
 
 		if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
 			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);

-- 
2.34.1

