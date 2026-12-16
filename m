Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454439;
	b=yS+2RxSJ2CLcwBYp6Kll/kNnEqlD1HetRVnacbYp4+u0cU5gkYgnT8zKPEnB+Qg7n3Id
	 qRh+r4y+8GwriDlYDnQ0vs2fINgG4P2g1z8o12kYH+pkxoK3g/A2zouWG+nulLY3RyxLW
	 D3c7Z4eZFN7Vo2hGU5EPsGdSkdbwHutFFLDatTuv9vHOErR6hSRWKKsmv8Z3GDg0em9TT
	 ytFmUeJLQS2j/Z/lfK4WlFNEFZbWOFNR42nIJSiZT/CZGgJ1/kLkfgsY0CDD8lGfGgq5i
	 L1t2RZ/3irn/6UJj7UCmgfCNRKwxUL87ZJGabE0AF0BWMOgpF8Cgrbdn3ZfK2eaxbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=;
	b=0DJ9NUqVxR/7I4Ja2sTYm+vFFdryOpKUA2PwBUfKpJLN/KKxNdzF/Biq83QrMVooLs+h
	 cctLLBAh1l8/JKb8ck0T9fk4OQsvcUyHEkL/T5uEzQhQ6GxEX3G7VtBLZk7qVhMG+z2NV
	 5tcdkPTB4HfKpHP17KS01AXVptMwHo5RoVo351tRRByIL9vsngE2ea1eiS5YMJ+ppa7bI
	 LKhezmL2y+K4NecAmvLtIr90KaUAMz/mkXXzD92qH7luGuk9lgQqwAVaRXqas1CLVkFI4
	 5jfdNfdeYrDSlpF9aqew4tJpllz22IJCTKkK5HWyv7dEVJncHwkzX7GeOrVDbfcTF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fc3UuMPi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buyuK2x6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281ED606A33D
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281ED606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fc3UuMPi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buyuK2x6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6h151238521
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:53:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=; b=Fc3UuMPiM3VCzQB5
	DxTfb3uxnjMSOKxv0Kz2dhpQEYyBv3QzjOKnrLMy8tLfgyZPecWM/drgh6CMgZHC
	KtbcP4CN9D9wtq2kCR81vJBHCMbEAW2cYSwsVYjUEjhwKCPrys6a9Zur0xP465lC
	nXcWM5uG3dHPJhwU6LKrXfXGx0KUDIIrogr0j7vbVFHFMFlDxgrJk/86eF1U19No
	KhX7ATR5xOYC4p0lMIR/bK46LoT94Xs0GcdYBFH6GlSB4htWmdyRjNkTjNvKVrjg
	U9RABWmIyt246kQm4bV3W2a49zCsGOwu0E6ljI2fLUXUoBqtxlxpUx/dGDxEl/GK
	rtyW2w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e0kgu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:53:57 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d27e34c97dso438496137.0
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 12:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797454436; x=1798059236; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=;
        b=buyuK2x6m+FikKYEbQ7rkiy+5/2JvD6Vc6i8vFh7v9c5KLBK4ZGq3ggUwghSEoxp+F
         rtllC/X0C+WAwl4lxJult1Zu5yciM7yCfYdHImJXwiVJReABhvpFGfhfRyClk/NkNfw6
         pKhYTnnNtrvt8F3kMi22vyb7QPlnSBA8mweSaIxblG7SFYfFaK8UT9BYQqEtdPa7LrfQ
         ub5cikQalx74INqQpSbc10b9ok97WRzq8fBZYrXY0DVsYCZvD6lmGi7BIRqrFuxs9qXY
         AsDWCCDJ/wFJ4J7GBrdM0LShhvk8NvgqAOnqCP6t24KxSXzzMpzs2XVPpvU4yBdisl6L
         HhOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454436; x=1798059236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=;
        b=yB/BfAv4p8eYnnku8QLMwqPX5cU9mgJYQep+6c+Xin+VWlrGw5x8vjcQskBBbsEvm6
         i7/9KbuzbHTspvciJ9Sq4JpMOTRSRaqhchAhyqRQM5jI0ZUFIZ6MIqXyDC+zYUl9olFs
         G2bEg1XnFEHAxuoFKv/ID0yeMsfIENtzMcs68F26u1un8EvgWxG7/vvK1CnAfmHj9kud
         qihNif7dLEhvJdyuuGvzceU5MVpPhfplDxIFxq2eXsVp+csVHRJn0Uky/voeQUAwrDod
         s4h8L/eAcDdl6Bws+Aw6aoKKxdAbpfBA3zM2f5ocwP0zha51zl2vNSlukNatHRwq6NO6
         YkxA==
X-Forwarded-Encrypted: i=1; AL+hErHDW0AwXj88IBeIH544xCTHhZlQl/6pv5YZK8QJrjvUg3vvd5rgGaZ38aQNo0/Zz16mcFtTOaceKytkGA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGt0ENOh4sEbhCq9wye+RFr2vHA5Wbm/Yqdd3kDNKIQ/n3xaYTi
	+RGH9F4vxUVwxoSxwdSPBZoCdM4X3I9r9X6TiF38+PLcxYH3VHqp4p7Wu0aJbdMrlUkyD2E8HMO
	LGChZ15icHbyu9IwuOFfhykvZcDBM0zha9L+4TM8LQXOuD9wy4U28QgbPLnBaH5JIMvV5sD193A
	Hl
X-Gm-Gg: AZFdTZdMmmvK5WCygaWBONDvpRO8B5iH+j3CNKt0xvzoLdCF22hzO030k+h4P19KlgR
	yp1uPjK7wFnRBLR0QBCt7h5dvzWyk+Aavou5uYu0zdyEZSEwcbFj0X+31E5COFf4U8Gcg3ipC3U
	EcYjwWw8VbREErr8kqmG2RaoTCqoc/STmvwL3eyHzy74OxgsKptisZi5BdpAA3dEoaNgnU+58YV
	ITqHxxs4OyN3Gp5NkZuf5s8gf9lTISKRRlEF4jFbyABEfTa3tVC7CY5l6fic+xqT2ygs5+EOKI1
	uWvUzez3KHYIka2It967jR5nZl/ax8BBtmWWY6jC4+y1uVoRB27dFfLDED1807l2Ets3kHTALJp
	gLk+yr7L9QPIK5MhGXyrEh0MNHdBmCp3exPNaAqD579XZQ1MHmVcjyngterRncS8j4puagS9IuA
	IE+DuUMtOBKZVy639mOfk3Ij4NArujUIF64y0FIyMJ64aauP6ad4OjSJUlboJDV+o4Y5SUtzEcm
	DEGahKMyfhyjw==
X-Received: by 2002:a05:6102:2c0b:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7dbd205c39cmr1392553137.1.1797454436378;
        Wed, 16 Dec 2026 12:53:56 -0800 (PST)
X-Received: by 2002:a05:6102:2c0b:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7dbd205c39cmr1392544137.1.1797454435879;
        Wed, 16 Dec 2026 12:53:55 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm7841425f8f.58.2026.12.16.12.53.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:53:55 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:35 +0100
Subject: [PATCH 1/4] remoteproc: qcom: Add a helper to get the SSR name of
 a remote processor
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
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-1-f8c02fdbc0e1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=xp7U1loY/KK6pmFngHnEHo2eUWmCx72cC4sHO3x9y00=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpb5QPjkiBlKVTR4FpsTg9yfjKE5wTfkhDf4
 aLiZZG94ReJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6WwAKCRDxFAhMCGER
 EZOgD/0YtFvcX9veVsJTDK79ZCW/Af3l/4aLMBXXwC5xlJwy9JKsSbbk7ktpZqVlrW7qG4YfLq3
 9X2OVDusU6DfmDB8VoYDSQH9u5ZdCBEin3h8t0gWzLwEwlhXCBHtxaXkWoVp5DjAjHn9E5fmylN
 PQ3TFEhu4IPjAHU/2KhQIz3rft45+WfNUM/mn1A5Z2Amu6tQQGMsq4d1FcQcinMeREN6XBjHMlL
 nCw28Hs4V2EQvadYa9Qd1oE2xgjEJRWA2ZdS9rpdVrf2wABqreN3Hm+6rFyPSmN85v7gN4hAY/0
 3ggMnyJXp+fTkdqEUFJDSw+J20Dpc6cw4Nfg6N1rdo87rFbCjcv8g+ZI1PW39GMNCoC79kJ7i3n
 bvbSYbVTZne3BpzRBiTu64aETtp2HFBoYzkRGS6ApsDJipugTyNGyCKMXK0KOvVPBrIX51BKJQF
 EVGfFQjZWgQPWaPdLsav8xtXMeRWPfmqdxeDj1P+N56+KTtOvjcj/nZLDgJg2+j20zqECYX6SOd
 ymj2HC5Exrs4KYnKwNScJfiL40XFSTix2yPppKfgHH6e76YJp0EB6OWbHwszdkmBrNU0UR/qVs9
 CLkE/wiRYEe4IzwnsyjLkbUXCmiB3YCcJrlijmi856LbGYD7DL/SfTWgxyHJYKjZ7ZujRJ6lHLP
 jcnhnx6F/3j0n2Q==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b22fa65 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=mpKhjw5kR-zmzE6V:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AzTlluPnwXtcn1ImYSQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: ZdKrBiVcGZ5VrsHk7v2eU_TAie8N9-kj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX2L8/9uMLEeFO
 +nanf0yD+HD3M6mPs8CrRLl/MByZg/gOmmY3F4NO9hO5JtzfpORK7UVL9v47nyJb4WhydjytPxg
 QrFZXNiUO2oZdcspnpuSbhnqfXRDk8s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX+h0PcT+LlzoY
 OUa8+rGmcQ5NruxGeGuh5i2clNDPCpa5CO9Y11ynX8sOslhE09oBTgron4+2r7IUtHVuGqACtwk
 ccy+sDxTx+EIGlIqHfE30iAzgYJ2m964zsZ2NtdFZuHmd+KRde/tJwPDxRbiIAfWgyiHf7K0kD3
 DFCffvZimjGjmMlN8txBJo6ixP4H9oTmJPf5XZSGyG5Ff7TlIJbFrNjiXtuQuoHmxdOwssu2W/R
 dww8RbCM7EclPW8eJglRUR39dJs2LiRIbUJ4sUZ83ArlMTYJe5AUjFVOS0RbHQwGQZLJ02mjyw8
 XOAN90eRA3fLtOgy54p1zfUbSDKEKRDjb0vwNA1lEVwQQH1b4HrdOSpQ1EhXNeGc4EATJpE9b/x
 amLdOdTdw0rzwHCcyJEPdDY7Ob3MjbIbE7rPqD8nXnvYStyb+qMcX5F22cwOjuwrgwLGC/l8weQ
 S7TW8c6KuUL2VAN+seQ==
X-Proofpoint-ORIG-GUID: ZdKrBiVcGZ5VrsHk7v2eU_TAie8N9-kj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

Clients register for the SSR events of a remote processor with
qcom_register_ssr_notifier(), by the SSR name its remoteproc driver
defines. The device tree doesn't carry this name, and the labels it has
for the processor don't match it reliably: e.g. on SC8280XP, the glink
edge of the first NSP is labeled "nsp0" and its FastRPC channel "cdsp",
while its SSR name is "cdsp0"; on Nord, the glink edges of the four CDSPs
are all labeled "cdsp". The current users hardcode the name of the one
processor they care about.

Add qcom_rproc_ssr_name(), which returns the SSR name of the remote
processor that a device is a child of, such as an rpmsg device of its
glink edge, so a driver that serves channels of several remote
processors can find their SSR events.

Cc: stable@vger.kernel.org
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c      | 28 ++++++++++++++++++++++++++++
 include/linux/remoteproc/qcom_rproc.h |  7 +++++++
 2 files changed, 35 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..5cd4045b3369 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -528,6 +528,34 @@ void qcom_add_ssr_subdev(struct rproc *rproc, struct qcom_rproc_ssr *ssr,
 }
 EXPORT_SYMBOL_GPL(qcom_add_ssr_subdev);
 
+/**
+ * qcom_rproc_ssr_name() - SSR name of the remote processor of a device
+ * @dev:	device below a remoteproc, e.g. an rpmsg device of its glink edge
+ *
+ * The SSR name of a remote processor is defined by its remoteproc driver and
+ * may differ from the names of its other devices, such as its glink edge or
+ * the clients of its channels.
+ *
+ * Return: the name to pass to qcom_register_ssr_notifier() for the SSR events
+ * of the remote processor that @dev is a child of, or NULL if there is none.
+ */
+const char *qcom_rproc_ssr_name(struct device *dev)
+{
+	struct rproc_subdev *subdev;
+	struct rproc *rproc;
+
+	rproc = rproc_get_by_child(dev);
+	if (!rproc)
+		return NULL;
+
+	list_for_each_entry(subdev, &rproc->subdevs, node)
+		if (subdev->prepare == ssr_notify_prepare)
+			return to_ssr_subdev(subdev)->info->name;
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(qcom_rproc_ssr_name);
+
 /**
  * qcom_remove_ssr_subdev() - remove subdevice as restart notification source
  * @rproc:	rproc handle
diff --git a/include/linux/remoteproc/qcom_rproc.h b/include/linux/remoteproc/qcom_rproc.h
index 82b211518136..f855d5722551 100644
--- a/include/linux/remoteproc/qcom_rproc.h
+++ b/include/linux/remoteproc/qcom_rproc.h
@@ -1,6 +1,7 @@
 #ifndef __QCOM_RPROC_H__
 #define __QCOM_RPROC_H__
 
+struct device;
 struct notifier_block;
 
 /**
@@ -28,6 +29,7 @@ struct qcom_ssr_notify_data {
 
 void *qcom_register_ssr_notifier(const char *name, struct notifier_block *nb);
 int qcom_unregister_ssr_notifier(void *notify, struct notifier_block *nb);
+const char *qcom_rproc_ssr_name(struct device *dev);
 
 #else
 
@@ -43,6 +45,11 @@ static inline int qcom_unregister_ssr_notifier(void *notify,
 	return 0;
 }
 
+static inline const char *qcom_rproc_ssr_name(struct device *dev)
+{
+	return NULL;
+}
+
 #endif
 
 #endif

-- 
2.53.0

