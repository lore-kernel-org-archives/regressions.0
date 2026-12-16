Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454442;
	b=SrX4ciHBOhbFntE2GPToqExdo6Bn4egWScco+acyrzI24+Gz3FjOyHjkkRIumuRW3Qjy
	 lfGA+TJl29g32jnGKbhs+mpDEmjbEnBLjljNje/DQGfpgx9bjVKr39RRBk7xSNGcAwsYI
	 7o9Nf/N0SByntak5rvk7wvksnc/n9ihjHYAfJ6z9joGR4GUJQu82uJhTG1fJtprEOfUZ7
	 kvDQmz0lHFBIQAPUTJMjyOsYn/UQXFN6e1Zflg/SzaZoXKjnNb+kJXLGYlHIal5JqsFXq
	 CPQKk09il9vuP5URrD3yfRob3eA7zupFd86ol2wrEbk/fKF52YNDtRUbyfDkQnWUB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=;
	b=gYNYhEXG7uRH1YgtRGALeWY/H6WFS672we54pzSOTbk/WQmqj5w7B5zoA1LAMeqdpjja
	 uV4jzdkbRjL9OMDfkXl9tNe0+qxmJ56dzhBKQCMNxP24pVON3iKMODQghkhplI1KtRU/A
	 big9ZJCGNrEZFTNd90RjvPripg7A1uE2QWlScArkfIUD3rq+8EYOCiPz9DzzPc4eEFH56
	 4yX5TObkofbhUmtjUIRLWvFK2dJYbFsseEY5Go9q98/craJ3zqnPf0H3eWJkptxnQ5tPG
	 redu/08WL2BZocuLyM+EZjgj7JPaPisPDxdDU5PPCNjpm4wbyDnRvBAC2dy+zoVHr5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqCnieSL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJZhzGFy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4BC606A684
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4BC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqCnieSL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJZhzGFy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6vMq2040068
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=; b=ZqCnieSLtqB4HS+z
	ongbXUELh4YoIGlQ+J28gM1XwzB4Z3lmfISCJyLcCsNY6nI6cFuw4d0vYpOUEc+w
	Zwa6wJ1MVv32epnPN1TxiqNtwcAo7gvdcfB/Oj8ncg6L+JV/IHwTxJ1qGVYLwH4f
	+BBaoSC7kY4aMxYZKaiTgY14ZJehXBHe3CE8Vt5OVpYrH9ZBlD2XG4d8lAuTRcVm
	Tjg81zEZhuFG2nV1VE4+zDwGCQvYcswgVXSzaJqNDjcFUQmmDI8GgOOdZVQz/u7G
	lXCv1HMGcoJD3u0OhFnov0qEs/yb3IzyXI/2Peneer/d/9fhukkJEyI+peweMyxu
	PBy2Hw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c8jqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:54:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso1055751cf.2
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 12:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797454440; x=1798059240; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=;
        b=OJZhzGFy+CTtGLdNi54qyMbQbDTXNJrGc4bLp0Rs80BB5Bd5Oa5T+3HC73zIpp8bM/
         M1v89lusUquDibdHGqmeHBxLV9yPb8lMxcPSjEf3TTvsdd3DQ70f6eBkcWjveau4XRbe
         iQmoHC8/iuuCgumcTl/V2BLJeu53NQU4FwwXlNI/i5vMIlmE0zir+MK5N5Uh/dHz+LiX
         iOKQpVoTMPZks+TdV00tBGOcw/CQxPJ4h+9SdOk3BFl802pGXBthkJqTl+S7t2YL1sAt
         KpOFJxO//zH1O9XA8OOPRTArsl+r6buJiKoegY7EMIQ/1F5LwQYgG7dHHdLM6ZDtaQHK
         D0AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454440; x=1798059240;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djQOTDhcjmvB2Pi11tZJuWrbcJzO51DY8moNEJVDy3Y=;
        b=aExhy6F5fkRqBfIyt2WnXtvMqDu//EwtIpffdAHoNijBkcf4bo4S7HizbkO99sgf/o
         5wBnMhJYV7klcvr6b+1jjlOHgtxl9TQa1B6amVLHbbDh7zI+3vFrtpfozDR4VYGZ+YTC
         IrkDLUB3mZTAVXEDg/3N614QcP661mUnsynd7w6S9uKM/VSosenxYULPG5Uvqox7yDp5
         MhbDOXPyolA4lWOk8j6nZez6ZTu1FQujQ56934ls8mTJvCAsit/MxiHwDUuTu6XWIxiV
         VZ5j6hQEXA0Sg9Db/uBr3kC6AHf6KuO70GNxi+4uTlSpawlSPXNuBmOKWK0q3t/JXQHt
         UcPw==
X-Forwarded-Encrypted: i=1; AL+hErGYjXiYsQx180As6n2XrkvUAU+SyQJuQw9IIcniFCI5dy+1cy9ne+X8wnoUILzav2bEcA1dYRf/FO9t/Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFZ0TZryv84LjvT0Y2CHqZZf4oc6hyt4V9XNgJ5XWL4HJKoZ5h8
	oMddcGjBrXP2tlQuR+wUmT2/jg8vexZkDPcOVmaWQMAJ1B+JAh9p12Nf4DxU/UN7t0kFMhOWZd8
	0gHVJsyErSxsI0jTAOBfFMOhGC9Fh2jWNFXWkP30XAvJMwk/ifhF37mdzaRxmAAiGCQ==
X-Gm-Gg: AZFdTZcnJNFc6MKTdAA2hNic4IfQHbqPD34E8/l25W9nndW0ngA58/596PC2j/AmxSN
	dUvwPCG9vgY1o1iua2DlX3YLdd8vhCa9b0uG5PX4noknr2drOdmf0s8sIL6sKZTW4peeD/Q+5i5
	/FyQ83xi4yKpmkNNxUqbXI9ElynMo0h9rGFkDYX3rR8umNSIxdvBis8mz5n5EM4qG5tNbfZxgJA
	2Qd2AjITwTBwZcNnusmw6G3h8/Ve7weynd28jvImqHpYqVTcakzB5y4niUn7DJwG/PJ6hVOfClW
	cWn4Jljb+SnDXRjcKu/wiCrDDRwjMHthC+A4H0jnv08ObcdKnDZSMYz0Vdj/d6LDtW/Qug6YhRG
	+WfOR6OyGV7qX7CsraodFdrcrx5cbbBtwi0gkYC5cyIBXO8/90811n4dI/5tWyvlR0/B6WP/5Tm
	Ttl8SUL6GGBnCQ6rrw1L+4H+WO/tREyNp/TkPrsp70EwHc/5wTMTrR3r9rmnRnPBbXqR1ggu4mn
	2W9zvkB04Qihg==
X-Received: by 2002:a05:622a:1a8b:b0:55e:638e:b462 with SMTP id d75a77b69052e-5603fe45bb7mr58437771cf.33.1797454439635;
        Wed, 16 Dec 2026 12:53:59 -0800 (PST)
X-Received: by 2002:a05:622a:1a8b:b0:55e:638e:b462 with SMTP id d75a77b69052e-5603fe45bb7mr58437301cf.33.1797454438929;
        Wed, 16 Dec 2026 12:53:58 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm164310905e9.14.2026.12.16.12.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:53:58 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:37 +0100
Subject: [PATCH 3/4] misc: fastrpc: Factor out returning the remote heap to
 HLOS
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-3-f8c02fdbc0e1@oss.qualcomm.com>
References: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
In-Reply-To: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
To: arnd@arndb.de, gregkh@linuxfoundation.org, andersson@kernel.org,
        ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
        srini@kernel.org, jianping.li@oss.qualcomm.com,
        mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        shengchao.guo@oss.qualcomm.com, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5230;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=qFQtRU7PfwLeRTe1LjEhu3w9/MbvtimWQ1p7kXFAkvY=;
 b=owEBbAKT/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpdeueKLztzC5i8e59WbBdwF2mqbjfTfk3+6
 kkxIHa1RDqJAjIEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6XQAKCRDxFAhMCGER
 Eb5UD/jWBj7QmY/eHFp+wiPl8Om1sy1wNFF1aIARNH+nHgE4BoT2Y+NabJt0i9CWl9CxDgGg3ng
 JqbLQhpP+utBr5S++6uhMCWvfx5g7gNvi75Fi/tzesL54HfF1VyEVkqkLQjyr6P7zZCgq3Vv4Fv
 mT5YPBQ4Iro+e+UqGTIq0A4zhCXweI14bMQyA5VyQVJuRw+Nx59X5ePouGRXB8lqAM/eDed3KxY
 RTlQX8jeyd7goS7XlJJtHZTRztyXTH0fi3aN6hVG9ADwUBmHPzXuWUQVZL1jkpAufMUmooEnCP0
 BNbwcLQx5ag/472PdWl+dhkHrSQm2ZQymlbW0gDVAtpSF2fklAyBK9fx/33/tZJdqQaVbBejL+o
 n+pdEar47eo3yW2syS9UPrdnkF+lEiYyoXv3sO+ncWhV481kfxxpfgyh3uMlocS5RdKrhmAOl75
 fOVektYSHG/TFAhNN1ROUki38wQIdDgvnGhdGgDZc2rRuT2ercTKR/MyY5srcFT02mo31hWfBQH
 r+Xls5hVotxmgi7g2h4NfAt8ZWBpmaaCY/t8BmzVrVCFgcDNaLVJPMY5WZ7RDCuQ2+ca/MP5ejY
 MCEd2gBbqCIOiyiJZ6q+fycBCIp1DUM+Ed74iqXHb34iLwoBplARrsTsW8doqrkyfj1uX8ayvSj
 fXye7AbjDVEod
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-GUID: 4UB6ZtBDDsWLyBH1hObXYdkunD8TObf2
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b22fa68 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=E2Jj7a9teeFqodN3ZycA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX5cWJBWvWkQEU
 wo8lvVun8XEI07XxdgtyPWExqbvonWwe/ZVTotzaXys5Qwxf66DNTq74iYjqoPAwlwirmdyBWxc
 A+x/OXjH1GykBBdqohKzSUap3id3gIg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX7IzT0VL9z0Gk
 PXzPcKF5liHAKI85G8sRYV0ysXQu60AAXx77TpsKwwCjEZrl0Yh9YcWzFLdNrGD5YIJ03TcZK9/
 PLjfFYZdg0iU2zYpi0SfAVjjS99LtiSSgFjhmtv+mynNGMJ46WOz2yoe/OXt1l+mhZMQvWSmWdd
 1ztq2OYcTseyOkvAPTV5Q9Uy2FZcd5Leu4CsWppHfai79QT1V8LL6+/C0rJv6awftazMpb1TH1E
 1ToeVYKM03GIcWQWD/QAbxHT/NiELjnETTZ4ARmdJNHK079hpuh8vIB2566zeDtNs6glcWBvqDl
 tXoWI0BkZJVvXXCCKmpkcvy6jEN6Dzri75VC7kAkRquF3Dgl2FLDUZCk0m/I5Blb4BwOtV1GCAH
 QMTeTspip0j0Ue+RdIGdQL3sFAHpLyl17X5qWAERwGZzYNmFq2stID6QprsrUNmP4pmfMfaeSXh
 DXpGAKI1CtKmcyXVlWw==
X-Proofpoint-ORIG-GUID: 4UB6ZtBDDsWLyBH1hObXYdkunD8TObf2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

Returning the Audio PD remote heap to HLOS needs its channel: the
remoteproc device, whose IOMMU domain maps the heap, is looked up from
the channel device, and the messages are printed against it.

To allow returning the heap once the channel is gone, move unmapping it
from the remoteproc IOMMU domain, or assigning it back from the DSP VMs,
to fastrpc_remote_heap_return(). It takes the heap, the remoteproc device
and a name for its messages as parameters.

No functional change, other than the messages being printed with pr_*()
and the channel name instead of dev_*().

Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 106 ++++++++++++++++++++++++++++---------------------
 1 file changed, 61 insertions(+), 45 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index e55d182bd79b..f5a9d7cf865c 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2743,70 +2743,86 @@ static int fastrpc_remote_heap_map(struct device *rdev,
 	return ret;
 }
 
-static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
-				      phys_addr_t addr, u64 size)
+/* The remoteproc device of a channel, with a reference */
+static struct device *fastrpc_get_rproc_dev(struct device *dev)
 {
-	struct device_node *rproc_node;
 	struct platform_device *rproc_pdev;
-	struct iommu_domain *domain;
-	size_t unmapped;
+	struct device_node *rproc_node;
 
-	rproc_node = fastrpc_get_rproc_node(rpdev->dev.of_node);
-	if (!rproc_node) {
-		dev_warn(&rpdev->dev, "failed to find remoteproc node for heap unmap\n");
-		return;
-	}
+	rproc_node = fastrpc_get_rproc_node(dev->of_node);
+	if (!rproc_node)
+		return NULL;
 
 	rproc_pdev = of_find_device_by_node(rproc_node);
 	of_node_put(rproc_node);
-	if (!rproc_pdev) {
-		dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
-		return;
-	}
 
-	domain = iommu_get_domain_for_dev(&rproc_pdev->dev);
-	if (!domain) {
-		dev_warn(&rpdev->dev, "no IOMMU domain for remoteproc during heap unmap\n");
-		put_device(&rproc_pdev->dev);
-		return;
-	}
-
-	unmapped = iommu_unmap(domain, addr, size);
-	if (unmapped != size)
-		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",
-			 size, unmapped);
-
-	put_device(&rproc_pdev->dev);
+	return rproc_pdev ? &rproc_pdev->dev : NULL;
 }
 
-static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
-					 struct rpmsg_device *rpdev)
-{
-	if (!cctx->remote_heap_size)
-		return;
+/*
+ * Return the remote heap to HLOS: unmap it from the IOMMU domain of
+ * @rproc_dev when @use_iommu_map, or assign it back from the @vmperms VMs.
+ */
+static void fastrpc_remote_heap_return(const char *name, bool use_iommu_map,
+				       struct device *rproc_dev,
+				       phys_addr_t addr, u64 size,
+				       const struct qcom_scm_vmperm *vmperms,
+				       int vmcount)
+{
+	if (use_iommu_map) {
+		struct iommu_domain *domain;
+		size_t unmapped;
+
+		domain = rproc_dev ? iommu_get_domain_for_dev(rproc_dev) : NULL;
+		if (!domain) {
+			pr_warn("%s: no IOMMU domain for remoteproc during heap unmap\n",
+				name);
+			return;
+		}
 
-	if (cctx->use_iommu_map) {
-		fastrpc_remote_heap_unmap(rpdev, cctx->remote_heap_addr,
-					  cctx->remote_heap_size);
-	} else if (cctx->vmcount) {
+		unmapped = iommu_unmap(domain, addr, size);
+		if (unmapped != size)
+			pr_warn("%s: partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",
+				name, size, unmapped);
+	} else if (vmcount) {
+		struct qcom_scm_vmperm dst_perms;
 		u64 src_perms = 0;
 		int err, i;
-		struct qcom_scm_vmperm dst_perms;
 
-		for (i = 0; i < cctx->vmcount; i++)
-			src_perms |= BIT(cctx->vmperms[i].vmid);
+		for (i = 0; i < vmcount; i++)
+			src_perms |= BIT(vmperms[i].vmid);
 
 		dst_perms.vmid = QCOM_SCM_VMID_HLOS;
 		dst_perms.perm = QCOM_SCM_PERM_RWX;
 
-		err = qcom_scm_assign_mem(cctx->remote_heap_addr,
-					  cctx->remote_heap_size, &src_perms,
-					  &dst_perms, 1);
+		err = qcom_scm_assign_mem(addr, size, &src_perms, &dst_perms, 1);
 		if (err)
-			dev_err(&rpdev->dev,
-				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
-				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
+			pr_err("%s: Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
+			       name, &addr, size, err);
+	}
+}
+
+static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
+					 struct rpmsg_device *rpdev)
+{
+	struct device *rproc_dev = NULL;
+
+	if (!cctx->remote_heap_size)
+		return;
+
+	if (cctx->use_iommu_map) {
+		rproc_dev = fastrpc_get_rproc_dev(&rpdev->dev);
+		if (!rproc_dev) {
+			dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
+			return;
+		}
 	}
+
+	fastrpc_remote_heap_return(dev_name(&rpdev->dev), cctx->use_iommu_map,
+				   rproc_dev, cctx->remote_heap_addr,
+				   cctx->remote_heap_size, cctx->vmperms,
+				   cctx->vmcount);
+	put_device(rproc_dev);
 }
 
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,

-- 
2.53.0

