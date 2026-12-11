Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967084;
	b=vb8ublVPaZh7yIAYkXDbIdnaqrUF4VPQDrtWxhEyu+dVNs/1ZTM+br3unO4CVvbeLUYi
	 TspT6YQkL2Wdf9L/bQpINUGhfR7TFYmqd9muD1OOBn/RsDGejEtTL/moC7MXmsKwjxwyj
	 jojwMj+El1lrY3hJhwCxuMZydUyg6PvoHlBHdi/McrjZSPLv4/fLip4ZNeoqMcXZSZ6F0
	 ZTHg5ic1+WSu6CxsdyVd4bVPIrtOq980Xdnk9TEfXG4uMCHcGOJGdCCYCxCH8t1EFSDfA
	 B7N4JgEYX225uU+3BDsuabXN3KvabCx524aIt/VImDcHgwYZiiTN9fLBgxnFRYchRQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
	b=qr5Jg5OKJQ/LmpVpYVTxOCdAlztCGEgeNz7UrV0NMXM00OWpOJgNK9pZfxIQ8q4r6IL7
	 9tx2wIV059nJdJRhO5DN7vbnDHI695m4WK0i8tCulNy1wfavpuILjfrlGnRoaTFvKzTBE
	 hbwS/8dCoa3fMiu8SreW4jwGQjg/d5R+sK9i67oVnoh1GH5PL4BLOmpu8uvGHxD9DEGAB
	 I6vbhn6yEETsnx0iedlazPJL5UyXGiS5vAF76x5FgC/ciKMHMfBvB54Het2cPDh5st7By
	 EexRTmayWlDyqmVXAT2ZfCHFgjGOfvb4s8y0pUxGxftdMLVKu6WomtK48nqLVfRjHuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MhRalblP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0PsMize;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC09606A31A
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 05:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MhRalblP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0PsMize
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4ujDq948136
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 05:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DTiTg8v9JduacEqYyzNpcT
	6WJXS2Ce17DMX3zpr0zgY=; b=MhRalblPUmafDCTFeRTQc69QvgS3jwIJImMcVV
	PTICflSvI5xVeSkhU1MypQ8RooXgoXFwKFuLIzAQ0W0PRbcpGLy5eEebCnJ07+7d
	WF93CcNaISwqG215rDL2ufWxCW1mJoIm+iZTgcTMVvnNWMGNA0qaPIZqHwvu+McD
	0WEE62q2ieBHjpQ2K546cG4p2t8PkwS3RAVyTNb97qR0EDFatNH4mrtQdhc80lUd
	OhtUHsaNiwU6yAf/IxECxgD75onnpxHwgNu/ydRbiA8MIUTBC2miSPxyjO7oJ0sy
	KV5+AUfkb65nFWCY73o8cBtysKdTGFuVDOKmXUl43CSYSb2w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxgbjgw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 05:31:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b406934d8fso116689a91.0
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 21:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967067; x=1797571867; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
        b=d0PsMizeN8vT0Lx1BJ624pV70Q5V8d9NrBIrU+1e/YP/Gy0MfnWOpTnTQnzA2jxXsh
         +k+2yy61zn9q3kTfhWD+14+ua67U/fc8p2l1qK9ODwpm9kINzse2HyRXjcEUv5/4JMpx
         NOFk8bz87s9JPhwP67LthwL/syGAAggszb30ZK+kFKKgw5+s2OVPJKnMI/3NXMTGsjwb
         npFVnjvFf4V5dIVNppP6ljkQc2uld3fKzdWQPhThVlBCxYjRzXkY88OeAZff4SedIGZv
         plzJ1G4d4IqDWJmtpD6ypMgog03c6nIU6qjg1eF2VAB21wSadbSfkBLsKZxDIatiqXLD
         Rm5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967067; x=1797571867;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DTiTg8v9JduacEqYyzNpcT6WJXS2Ce17DMX3zpr0zgY=;
        b=0dZMKQ+o3dVimrFIvdQp6iiXiIBvBf4m7nG3W9zEMC52MWS2zOb+DYxgz8n3gdAHov
         zcfLXyDQj+FeN2zQCp26qbFa1tgD+ogEzG04DOzntET8wm6Z4+DrnHB5Li+fiYFEXl5N
         Ib5DNv1yJS+QW7J7pNYX0GEsrGKhBuF/Z2neX6IsyXI4lhwUYmzOoVkTC4paJ1JLDDBe
         J2i+rL9cGeV6GB4Ab4E2Zee9EzbDxuZ5fP6eXlyrWjio2cUQ5jJraWXnzWMv2Cob3+YN
         sI752royCLZuS67WOGb1iBQ4nPkqxWFY+0do/JKnD7CzbNhq9igRRBKrNySaDiPWMkFp
         CGyg==
X-Forwarded-Encrypted: i=1; AL+hErFEhOb3QpKnIRrYxEEvLL9EOvU0q3Ue0ccsNvqBWnbse514O3ZFhBaDoY0jRF+c+oIpXrzMlx6SYkBT7w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFbRsqDYSv2f4bygEGkT2RqYEzauWp0whh1Ll1yBQQLAKfTGCX3
	GyCmJG+vjLzJvA8+9gjEacxc4Wzwue4/q+ylY1e7zL5XT3sxUxfPaf7VGzLZK1u91zRI7m9mqIA
	44NJ2ytlPYzb8W2tSWaE0jUZchs2jts65fHT2UmsuKcmxAO78eCZaPMfKF5idk9O7Xw==
X-Gm-Gg: AZFdTZf9ivEjvUtXgUP8Um4EFkn3sDtSQB7aP0YpHc7h/KDet0PeKb6cyflnb1vAu7i
	AJ/FoW71N5tECvp7hAnjoRiyuqckEZjzk4q4qg7PMJWWyxWJfrSQgOtfPETGHqreQY/Yred/P1N
	8mv5F13nranfpVsTXC/seKArDqbd/MZ5ibCFF8n2KrWGNx0Him3dy4p/FvQLFFIGOiJixkfFzz/
	+JpgOApV6Sh9pw+5suHXF1zkNRjYYT1AcN6bNbWaFwcAG+moGSWVzb6kidKozu7w8rGrs87JRri
	yOfj+QNg5kR9S2iqywvBALyP6Quu91m4T96aTUzX0iGacFXQ5BEQmWk6yyVEGDP2L47YzCMmXP8
	VwN9l+Qx+PEn93B5KPu/In9HLkY4h9PSM/bTcZBoCOOBq5yKcULg++jxHY0WedNY8nu00oUU6Z2
	GK3GDfQZAaW20XYbqQRHxK
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr26735625ad.0.1796967066709;
        Thu, 10 Dec 2026 21:31:06 -0800 (PST)
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr26735255ad.0.1796967066273;
        Thu, 10 Dec 2026 21:31:06 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763basm7959925ad.13.2026.12.10.21.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:31:05 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH 0/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
Date: Thu, 10 Dec 2026 21:31:02 -0800
Message-Id: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJaKG2sC/yXM3wpAMBQH4FfRubbalhZeRZLtnHFcoA0peXfD5
 dfvzwWRAlOEOrsg0MGRlzlB5Rm4sZ8HEozJoKU2SstKeD670a8CqwKtQ2mwVJDaa6AUfU9N+zv
 udiK3vXO47wcM4Gg6awAAAA==
X-Change-ID: 20261209-fix_hfp-d94dbcd06d81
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX8GhXfqskXLRl
 UioM+aIez4PWZ8J/fozhFQC3A+0+6fM58waVtO32hqgV9mt4GSzBwt3Y0BZJh23J7+UqWVdYW6y
 1jtvy8rGLNTVCf38h2t/wSHJTgHq42a4Y9ss/xQ1OmZPXcNTLcNUYSymdFHHtBbZoPFEkfhREjk
 RpuGiH6DqENMZl8TNF6mDnqpbh3NCbox/QPdVzZm5SWWdik0MqRUJ2ZKF7CBTequg8/MK76JE3Y
 GfKrouVvKNcYjiCgnw9T6FBr2ufYlh4wl4Aj17RhON1tt+fW+e2X6W5tlOFhUTANTXnMqfIfpTC
 iu6dujYdWKmkSEeoTIM4HlH1Tj6LQGpTGl0szcq0YrQ7iDGDnyfIZOEdW8NciBr29d24mAyBv5S
 zZgoiq9BO0YmkEEoozY/zCVEeW4GbS9MmiHsHcBtOUKN8NaH+aokY57zACL11HlMFU9NKAwsmda
 7u57LyN1TqGHcClIwzA==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1b8a9b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Wo8ZT-hw9m-wPg1CAPUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: zGqqwlIlPHiwGeU9q1SkN_MOZzXlGxgQ
X-Proofpoint-GUID: zGqqwlIlPHiwGeU9q1SkN_MOZzXlGxgQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX1n1t83jojzEd
 FZvPNBblOdMTzFJOLJtAxWOpdryWTBR5Vk7T+oGfnVuAssmGD7TUU+LEFsHS9CHQA4a9YF1035P
 wSJkE/kLZguaglVMoeCILTI0C/JZHmg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

This patch series fixes the regression that HFP over HCI data path is
broken for the Intel btusb controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
it to Intel btusb controllers.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Zijun Hu (2):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

 drivers/bluetooth/btusb_main.c |  2 ++
 include/net/bluetooth/hci.h    | 12 ++++++++++++
 net/bluetooth/hci_conn.c       | 10 +++++++---
 3 files changed, 21 insertions(+), 3 deletions(-)
---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261209-fix_hfp-d94dbcd06d81

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

