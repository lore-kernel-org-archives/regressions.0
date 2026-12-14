Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220789;
	b=0GzONWZZ1nulTm88p+xo3aCBT/XUN3IneXGzP9uwPwdQULjZiKHoEFOvebaciCc40KAR
	 KNqVwc+Y7SSurYBTJ33QCaRaePjE1n+VhKx+4lAL/V67IRerLuF4Mp8cKiS63LcBXTaGm
	 Z2pEUknXGZjNd96sGkoeUBBwn5cZGNOIR/9Irj7HozeJPzs4+AVAXmS2qdRj2mh9lVsZF
	 Qwugfn4rs54i4HzWZj6+U/QLQq1brYSylP+0UztEt77D0mWuAB/6bIJRhHiK25H92BRst
	 gBC8H2cMfD4IdXx6LNMQYIidgtgTj/8fO/e1Oni0hiM8/1B0K6F+rKgm1xGDCC4Vbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
	b=r9KX/MKPGXdkAQx1v9tB8jQm1mI5zkIbF6Wy/ZsGidmjDviYIf00QhNfb7t7hWi2f5MK
	 6h3byweoGdRVK2DguIuWZpwcZJD95RY4QDIv6xTS1oZpo0P2oiDRP7dODoKRoke5egtQx
	 OEADO/JHqSPaLLJQW2ZNIV6iH+mrgM3ocYBl8qeSlHj7dAH+uXu0SmbIVJMPEf55z9pHG
	 2YxdAIKRrRr9vTjRsjoQi5j8QqGTFgo4JjHuvP5mPBeE3OPZTW2DsP1+RoQ2aROihygeM
	 ccsehQFHwX5CUCBRfr7e2n1unFEFcSWD+j0AgUafmDenRZzBidN9ct9nYi/S5yHp4Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Z8/avGax";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHOrb7Px;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE5C606A31D
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8/avGax;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHOrb7Px
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f2h53203595
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lgRujLhM7aR6VRvSTbk9Xk
	BfkSIfH/eGE4TngqXpp1E=; b=Z8/avGaxPYf7i/fs75JxOgAN4CSCHd/dw3tmkU
	mnH59LmqLh/VrCZPNS8y8Gd8C+SDzifXX6KYc1EC9IIC7Zouho/oLgLur47//la7
	y9dbhqqd0CP5D5RKK4SN/9i16Xqa8oHFtlvdPN4IvooYog/4tylte0fVc1QMlgEi
	dRdOUO2EiGjj/IwRSksmuSIqb8R9teZz3N+hRkCFgfS+Vebsi17GdIJlcnLKGmCC
	ZiqjxVRZoU5/k3lRgl6Wf+Ao7kAnq41tRbsqCTPprDNHxXoIfHkkUF5WxHfcNHWU
	CsZot8H1TcRJpV7WsGDtkXiVcHCf0daRW9UFQeaEQi2me9Ag==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnva71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:48 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3838b531addso508619eec.2
        for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 19:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797220787; x=1797825587; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
        b=SHOrb7PxTBxG4RfZpXH8dUbBD1HlWWFfGEIIpmp6zOpz80sPsAtlu239ZZuI1o2xgT
         0gGKOXunm0zrb/b6jjH1JLCSgSwDWGhcH1GbjRzg4OO5w/UglUZgumqvec+81ui1mJDo
         nwnNQqZEdUd038xBfZOI8VnN2+Y3NlCSBXDcxK2tSoZg+YZiF0phn/oVP6fNlqME2azb
         VNNnUsRXFh/Q+kQoN+yE1r3Z0Rv8I9xI4iQ2GyFtXlNqS38FjRMWN1ymzte9UJ+jqd/z
         7tiSF0YNoh+H1kwHZQTa9Amg5znq+0jkdq00kcGmAl5XqjyiKRQZZbw1pfAAKqmmvzFI
         IqIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220787; x=1797825587;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lgRujLhM7aR6VRvSTbk9XkBfkSIfH/eGE4TngqXpp1E=;
        b=p2x8wPNAjYbUIsqQ/47MljUmGE4dBZlGRLSJG9swXTEwDZbMIX5Ob8ajZJg2dNg0St
         QIuqh0WVy7MTVNDqHqug7lkfkEdt+nHpy+G3zVPumG9vgEvfVb5vmXNezDtLgiYDRmwt
         DqQcGe/X8HkVZuUGQzvsushll9vbI2ATCyHriDZzm0PFgctlibgNVP4e2eirgtapiZDr
         moyFmrVZzL3ydA0z0ABiBHauvWvjn6SzS685kadiF930cR9Ohpz0XcxEXWZHEEFakjCM
         hD6mGSyqF9XIzKXU4qqnJ9M2rw3ueB7tsR4P7b+n1IM3fC1fhjKGcPsYVJ+vjAZehcTM
         PPjw==
X-Forwarded-Encrypted: i=1; AL+hErEsa5OH2uO9rOyeeoO9DFOoghd2jC1y6MJkS4gLciBhYRDIWZYJLPuWFVjratlfmyPVRSB4pZOMn0qg7Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEk7TF5JsrX4xEBVBd4c00j78tOAvsiOHlRInUvPzDB73/5XfPm
	vaSKMVMnxrwNMzbUee8YLLacXsZdtVdrDTXowJb8GBWb8oKn49LZA9xFB4y2R3RoUq5hkSwnrQF
	tFP0PTnQUOLQPjCSzCauLgl0uCN3iQb889A25ve8nakvSokFBRB5b8EZpEqK+J0bJhw==
X-Gm-Gg: AZFdTZdfiunRiJyOgWivegaB/tEJ3cTgmnVEXDTp2yRfSNLN1pPuqs6QPqsjMWsXyOX
	xX7jbdEe26meg9vv3o6nM+rtSn4VJHU/HoqUuAYvBPl8TRQN4FzG8BDREfSvc6LN/m3RlH7EpNI
	hCslmB5AC8HhUqDgpd5RUGt2eafBCUmHN413oRCezl2G8lpJ+Pqdg92Po9pWCvZzMNvJjDLjw9L
	bLBezhtLgKALC9xEE/U3PS2Jzok/jAL3Sc68+o3px+tlXkABd2G9NVFciqOJctNNYXnO8MTbT/+
	zx/fWCE8Vh1OkzzNXFWxo2BMxSS71G3nnjIJ/u9TW+mP1ckARsRhcAd65FZkQnUei34WblZawWM
	BooEbtHoxqaTZTZ4YCTLvCIaUAgYby+vLUswGezCRtMIZHCHxxJnczTUR8gVRlpoU2vRq/JY7iY
	cnizQHb6rV9Zyw06G8hYkS
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr11686590eec.0.1797220787397;
        Sun, 13 Dec 2026 19:59:47 -0800 (PST)
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr11686555eec.0.1797220786798;
        Sun, 13 Dec 2026 19:59:46 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41139905eec.18.2026.12.13.19.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:59:46 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
Date: Sun, 13 Dec 2026 19:59:41 -0800
Message-Id: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK1pH2sC/z2N2w6CMAxAf4X02ZF1EgSf+A9DDLsgM8JwBaIh+
 3cHGl+anPT0dAUy3hqCc7KCN4sl64YI4pCA6prhZpjVkUFwkaPgJWvt69q1I9NlpqXSPNcFQrR
 Hb+JqL13qL9Ms70ZN2/lmdJYm59/7qwU371dF/q8uyDiT2Mi2ECd9xKxyROlzbh7K9X0aB9Qhh
 A945B4jtwAAAA==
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX1lHvPA9/yiAQ
 4fIe10qrPoh5daTBfMwUUNKPOUnaRsiTz29hXl44OcmptBB4q5h17WxbOfJWU3YpCRR9WWRCifx
 y5II/haqtZOgrDyrQ6JLBM7vadKxeHiwjSaFlWiACMB61sFwK/Uugd+Jgu0RSJYmeJDCJ7GpYFf
 sOXgzwyzNgD4dUStjBQ9P4XbGXX8wZYidENkr2OpQwbf5/AzHKr6IJOWPldX0ehccW6e9xxTf91
 qM+XyNSwyFWo/4zPy4CmSaS+J4fDD+nZ/HGQzEjuxuXUP+UfFO9dUA8FBxxfQqTk1OiMy2gaaBg
 KVll7vBHPXy+seZuw3lZI4iy9h2zZyTPG+1F3ebfi2p02sm+r0nt7RaS6JGW88ofi9T5lFy4nHX
 /3ABJzY07T4WfOnZGaTghBdKGriobehP1psS9Vq5T916PXW9n3fUDoLzBNAlETma7idSYEx+AFv
 Nl0UimLe6Ix8uaCFdCQ==
X-Proofpoint-GUID: 2dQohpd1lekXG4wZb0JtIUW2xRA1cX1k
X-Proofpoint-ORIG-GUID: 2dQohpd1lekXG4wZb0JtIUW2xRA1cX1k
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1f69b4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=kORdjwJBanyN1-aTAjMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX7XGdZbtVHbsi
 U99wvRoP26cEFolt2b7CPwhAAlB1sO2yGhZjcjW2CLwi0FvXJdFnv9eXmSu1cYm3yt0mUWzuTeu
 DxeRGs7ZW/K6z9GxZQSG5q6I7TD6nTo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015

This patch series fixes the regression that HFP over HCI data path is
broken for the Intel btusb controllers with the VID:PID below:

  8087:0aa7
  8087:0a2b

Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
it to these Intel controllers.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Changes in v2:
- Only set the quirk for the reported Intel controllers (Luiz)
- Link to v1: https://patch.msgid.link/20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com

---
Zijun Hu (2):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

 drivers/bluetooth/btusb_main.c |  8 +++++++-
 include/net/bluetooth/hci.h    | 12 ++++++++++++
 net/bluetooth/hci_conn.c       | 10 +++++++---
 3 files changed, 26 insertions(+), 4 deletions(-)
---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261209-fix_hfp-d94dbcd06d81

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

