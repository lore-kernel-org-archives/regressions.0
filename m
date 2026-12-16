Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454443;
	b=pCXFHXMCTvpit0r6/LaUVaQD3zCJHWZIVcT3I0ku43eBsvFWTR29zxUtOcwcr38MV3M3
	 WvSSz7TvMoSXRRqJ4+KxgWgy2mBh97mHwCDc+SJaotic6xzYpdJSuJTTOsSWyW3Uy1bjC
	 2zI9iudGhIGYE5A3pwxJrmWCBGHzqfQdFGK2Oxf1oSqJ0GFlHsnhH9Jo+onbMtfOg8mSa
	 wj/+i35+Ke49XsmQP3WsTIHW9DFqLrgUJxFCR9gMJmNfrs8MkktLJehuJrxv8oQ2amhwY
	 4cPQTKKPEq6H6vprzSbNlN5aY2MfE1hlMKo16fzQiVp5C+RNXEsfVOH05JRFMdtU6Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wC6nJcbRqNmD9+ZzEp0ZlisnUyNS0qaBuP7sxNo3ONM=;
	b=x+JL2ld8FHKw9tyVrjA/Vl2xn5iPuQb14bdfTUYc/OP7Ub3XIOys6tnk85Uw0zlJuPjn
	 /2AKRLix2yxUBfAXfRB6Uux0x5hOsEb0VaHxcMnQxng/xplsVwFyTI6WTJKVYNxTYEUje
	 y8n3PfLHGa/0O/qQ//ggnwgKToiJ2/NglIY3r1YA4YRnzmi7Rygoid6N0haJCT0Ajz8hu
	 fJTBRkHHiAmtpT1PFPzMlL7dhfgpihU37Vu8/4pLQrgYwxH8vmeumXAmGhfnrB3x6mP3n
	 UvEJcdm+URRj5fnW6zP1B/3BEaaW2nx7w9jYiCKASPlRBhaw4wQu9dRZZ0zrSB1RFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNozcMT0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c9fJ9FqN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F51560A2608
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F51560A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNozcMT0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c9fJ9FqN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gat1238320
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:54:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wC6nJcbRqNmD9+ZzEp0ZlisnUyNS0qaBuP7sxNo3ONM=; b=UNozcMT0PfFDgIuk
	0BkFhcFH0Wq+dXBfrT6N938tfDQgVZLfq9eKHBOVIgMl+WxN/ifvGZtrW+KtV8Dx
	Kq24F2x8Bg82swtVkZu9IurCmV7ySTavotXEt9SVwOleocofXVKYYxWCHa2f+Y40
	/0o8YJbCcY7EyEAU12jXp+VR6mboO3ewinRVZz1fAXSTOSfCwQElUFzo4FoD6xJA
	CmnkIOFq3sarlLBwamAxESz0O30M1FlPgM81WCTovQb7rGfReeyUIoTaHHXl5YD2
	4Q4NiVxx+gSWlhFtBaqTWtFQJsxW4m8X7/S0VmtgCnEwbwcYZD67YlI6jFK8Msak
	28DMlQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e0kh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 20:54:01 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db3623d63cso469797137.1
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 12:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797454441; x=1798059241; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wC6nJcbRqNmD9+ZzEp0ZlisnUyNS0qaBuP7sxNo3ONM=;
        b=c9fJ9FqNI1O7KgeelJerO+1hlCiny80pMtXaCc+mlq1+w5LYGzlkmjStct4WCrIfcx
         7lR+rGtGpIm1ew+G9Bwfz4umvfwFCIF9Kk8aIbYDFFTQrO73Jr9jA2UtZbvpWOTWtb+q
         LmQrpHRhQS0ouuwsducdfHR1e8cOzwPy8S6TEcchmorPs5Y0wkEX0++s82h+fgDSMWAU
         ju2c+f807LLy7JuShlRsgQpVXmNDaivYeKSO/dUin0fuj3y4eqUPPeiJOcUhjn2FuGKI
         Wq+lLET9JOmU5stjD3h427eu2Jn1y6INidwZ1aOuX2SE+mRPVd8xgM9gsoTk9xYGdWxt
         kRfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454441; x=1798059241;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wC6nJcbRqNmD9+ZzEp0ZlisnUyNS0qaBuP7sxNo3ONM=;
        b=sY1zwEmrL2a3Dn/dHoAI1xKtdNutQ+rfspejeGa3xK0Ciyu7SJDdnGtNue1GrLNFtJ
         lW1HaNqUrlUMHRAn586vEvKHUEON+Ho6cNBx00045M6ObcEKVcmJbyyzxjPJj9l1ov7n
         OB5QWA2u8xMmj4n2JdQNXFsOlTlFydI5zN+JhwLZtbuHDKwPXyOF0Aaa/wePnCiZHPFM
         pZWsEnlEjsePB/IEZxUedHvGgTRrSPqaAjZZIgtgMWGcOETT/2E8DnNN9MknI9PYxror
         +h2kvybCu2VMwlVNG3EjISkqWByL+CVHBLiztaF3ftdE7zZVzgrbyB3e3yUfqk4wGdL1
         gH0A==
X-Forwarded-Encrypted: i=1; AL+hErFXodKdVFrh67uSZvtv0Qhcsj2gNG3XRJjDN9VjRi/Kzx5wFr7QHWKelF9JiZFCc3W3N4v5+0GYe/SP6g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGX4XAiZ8+wk6kvTEcEw55w+jDDD9rmUMJyTPxVeyZsgkf7sJCV
	KzO6HY91r7nl/AtO9oaBMw/yX/Mr5gjzMCFR9sfk4aT3Oc1kzycU+Oha0cqVTOAXtM6DaVn9/Oa
	jQ31rV0kr10f0QBcvK0G+kWNACoskY4k3fmT3SI0i63AqQeDIrhabDMRz5lMctKBAnQ==
X-Gm-Gg: AZFdTZfsQjtl3OgReiW5M8+ZE5nSKUVhuTONge3qoAXi1uXx6zboHQV5wyOJJMbZYuK
	/w3d7N/YHW3brifhha7ayOa+7bLSYPgV+x4AEAS7/ddaCIQ8iEsGy2nweKvua1iT91hy1IAf0HY
	GBlVwG+Q+zQVISQJBs0FmuywiUg3N9sPEStuEytYdeD4YfO6kw0XtGNvctODabVAdWj5HMNVLaU
	22RmI5EsJ8CnoGxaOrhDGioZcEVnqDQgc/xKALPGOwBM1OtpvH0VkC0nFWX37v0HQMOm+3nGrGP
	B376HMxoCHfTBzCusafO9aAKHPPebykH74R//HiTgbpOqAxG6e7ojnO8oY8lwdMtMc7a7PY8I+L
	NR5QIdLcVlGdKc0ryvqLA/ATxIR1z5o1fG6C+YzZUCplw9xmDSqmnpAj7PFos8mWX39HmIJVfG9
	JMN6g962bXXIk1aCgCv3LzQVn6C/m60rd7ECJ+xVLBOUwvBD68y6uM6Z9KYmOi1Wb+prIwYx3Cs
	Q99y7dCfsKjdg==
X-Received: by 2002:a05:6102:418a:b0:7db:b99e:b7e9 with SMTP id ada2fe7eead31-7dbcfe62741mr2310780137.5.1797454440625;
        Wed, 16 Dec 2026 12:54:00 -0800 (PST)
X-Received: by 2002:a05:6102:418a:b0:7db:b99e:b7e9 with SMTP id ada2fe7eead31-7dbcfe62741mr2310766137.5.1797454440091;
        Wed, 16 Dec 2026 12:54:00 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm7965779f8f.21.2026.12.16.12.53.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:53:59 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:38 +0100
Subject: [PATCH 4/4] misc: fastrpc: Return the remote heap only after the
 DSP has shut down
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
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-4-f8c02fdbc0e1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9655;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=LcAKnSEI1fYFu0hq5PGIPMlI3iODsh1EB9h9LsJM5/M=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpe3w+Y9MkY3m1NV7P2AG8nvO7QME/n7d10+
 gvEGLf23xuJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6XgAKCRDxFAhMCGER
 EdL4D/4rbOdYBX9b7Y8vSi4ofi60pOwX/IHtLncKWcZ5DlecIaYlsjv8Es3ZRGMTH6Ta8MAvPD/
 qe4NR7/c2QG8Y2Z5uU3x/D4oXsXGDTexpONF7tiZ89uZeKSlA0M/FLxctm7bCOnL0UKI1h6eATm
 XGD5oYjDpuWQIaptQfEl40zqWXJiY0pYZjThyKqOYDGnVMiizFJryHDMxOJSWgZoc70xtjMojMg
 SqEgaYjaujVp2G5aUAgvVyJphsxoEoz5s/aL0IKQhcPHJfbXB36e6gi/qYlnJRHBfzWHC3GUyf1
 Str6/av1Zu/YyiNgkjKLQoIRhpxgZRiAncTsIxUbTThcvm/XEu8JUMv2D0L1zMTGjfI1oIaJP2/
 LZEq+w4sFN8eH5AOU//lCsv5IptfhbY4Q7xGTOPWlpWD3WvKelrNkBjmbOhA2VEK50QeSE+h9jf
 s0f4GV7q2yB5k11Yvquv39T6nhsI/URMt/rokbeP6Vk7vRT5allbOrHosmZCz3Ihj3Ww4D7/3km
 zI0ttDUuitWyH3JtzJ4tL8+aGZmVWw4zBcZmdVNDwnzCU5Saurt9uLMmr5KewcwFsnAPeQVCqYv
 eTo7Aktx3YMzaaTH722FrgPha3SYk0OpIGuOHW3WRQP7NY/hDpFNA2640LFXjwZxEq8LV6ieTIX
 +2lusGVo3e43Psw==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b22fa69 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=Ub98ecZB28WE55Ph:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=bV7A6dp6JnN5dt26xnoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: h-t1RLsi3sbF48v1DCMnpvTO5pc0w65-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX2kFHsiFgwe8C
 ngm+ntro78u3Lt3/rHuDtnwvJj8LLfQype3wl0dD5Ndq/V+TjgK1VxyCFSWHRAmnxvUV3FViLth
 KIbwaqKfPXF5J7ZLio9ae8wu2Sqr5xg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX64kd0AYEtxK5
 mNrOcLgc1T2HuA6EHTsg8bRIE4VMF1VFRjU78uqMifEpe4MDjwbVdJVFu2fBbIa21VMi/DWdIUb
 pcJd8/cyy7vGJqo2Ftw/Ef28AHMyWnWg3u6Dy4AbuNjR1Ps43nN3xSi1vxzyLnn6tDpdCIiKgf7
 zSZ1WS2ORJ7ONz3o9aFQX8HX5vAVzvIsPISw0uUALKDeH+xwMkXYnspcp7hmtDLFJoE9Tk/fMmG
 wh2yqBtc79osd51lsxGa9ghB1/sf9AyCchnFGJCDWBM/Byd8ABtky1RIxjw/03tOYXRATlI6JiT
 ua/YPT5wSQnoKmEtXviO4ysgd1GCNHnhtjfbtvuOAKG6JQ+uDMjl16f6usNEvgPfLiD00SQ7CWM
 9lTv6cKcG6nU6su9C2UPMV13nsKi/nXnUM+e6q7xxAb9vtvqDrokahCEDl3HuujXQI1a3bQ8CM3
 ErfHUHcS03ggbq42OmQ==
X-Proofpoint-ORIG-GUID: h-t1RLsi3sbF48v1DCMnpvTO5pc0w65-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

fastrpc_rpmsg_remove() runs from rproc_stop_subdevices(), before the
remote processor is powered off, and returns the Audio PD remote heap to
HLOS at that point: it assigns the heap back from the DSP VMs, or, since
commit 5bdab8e3f765 ("misc: fastrpc: map ADSP remote heap into remoteproc
IOMMU domain"), unmaps it from the remoteproc IOMMU domain. The DSP may
still be using the heap then.

As for the in-flight contexts, record the heap when the channel is
removed, and return it on QCOM_SSR_AFTER_SHUTDOWN, or at module exit.

The heap is a fixed reserved memory region, which every probe of the
channel assigns or maps for the DSP. When a channel is probed while the
heap of the previous channel of that remote processor was not returned
yet, the processor was not shut down in between: the channel was unbound
and bound again, or there is no SSR notifier. Keep the heap assigned or
mapped as it is then, rather than assigning or mapping it a second time,
which would fail.

For the same reason, the probe error paths after the heap was set up
defer its return too. A failure to set it up still returns it right
away, as before.

No failure was seen from the early return on a Glymur CRD, but an access
to the heap by the stopping DSP would fault.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Fixes: 5bdab8e3f765 ("misc: fastrpc: map ADSP remote heap into remoteproc IOMMU domain")
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 144 +++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 128 insertions(+), 16 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index f5a9d7cf865c..cbd03bab4507 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -385,10 +385,11 @@ struct fastrpc_user {
 
 /*
  * A channel is removed from rproc_stop_subdevices(), before the remote
- * processor is powered off, and the DSP may still access the buffers of the
- * invocations it was handling. The DSP-response reference of these contexts,
- * which frees and unmaps their buffers, is therefore only dropped once the
- * remote processor is down, on QCOM_SSR_AFTER_SHUTDOWN.
+ * processor is powered off, and the DSP may still access its remote heap and
+ * the buffers of the invocations it was handling. The DSP-response reference
+ * of these contexts, which frees and unmaps their buffers, is therefore only
+ * dropped once the remote processor is down, on QCOM_SSR_AFTER_SHUTDOWN, and
+ * the remote heap only returned to HLOS then.
  *
  * There is one instance per remote processor, named after its SSR name and
  * kept for as long as the module is loaded, as that event comes after the
@@ -402,6 +403,16 @@ struct fastrpc_ssr {
 	/* Protects ctxs */
 	spinlock_t lock;
 	struct list_head ctxs;
+	/* Protects the heap_* fields */
+	struct mutex heap_lock;
+	/* Remote heap of a removed channel, not returned to HLOS yet */
+	bool heap_pending;
+	bool heap_use_iommu_map;
+	phys_addr_t heap_addr;
+	u64 heap_size;
+	struct device *heap_rproc_dev;
+	int heap_vmcount;
+	struct qcom_scm_vmperm heap_vmperms[FASTRPC_MAX_VMIDS];
 };
 
 static LIST_HEAD(fastrpc_ssr_list);
@@ -2825,6 +2836,89 @@ static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
 	put_device(rproc_dev);
 }
 
+/* Return the heap of a removed channel, once the remote processor is down */
+static void fastrpc_ssr_release_heap(struct fastrpc_ssr *ssr)
+{
+	guard(mutex)(&ssr->heap_lock);
+
+	if (!ssr->heap_pending)
+		return;
+
+	fastrpc_remote_heap_return(ssr->name, ssr->heap_use_iommu_map,
+				   ssr->heap_rproc_dev, ssr->heap_addr,
+				   ssr->heap_size, ssr->heap_vmperms,
+				   ssr->heap_vmcount);
+	put_device(ssr->heap_rproc_dev);
+	ssr->heap_rproc_dev = NULL;
+	ssr->heap_pending = false;
+}
+
+/*
+ * On channel removal: leave the remote heap to the remote processor, which
+ * may still be using it, until fastrpc_ssr_release_heap() runs after its
+ * shutdown.
+ */
+static void fastrpc_remote_heap_release_after_shutdown(struct fastrpc_channel_ctx *cctx,
+						       struct rpmsg_device *rpdev)
+{
+	struct fastrpc_ssr *ssr = cctx->ssr;
+	struct device *rproc_dev = NULL;
+
+	if (!cctx->remote_heap_size ||
+	    (!cctx->use_iommu_map && !cctx->vmcount))
+		return;
+
+	if (cctx->use_iommu_map) {
+		rproc_dev = fastrpc_get_rproc_dev(&rpdev->dev);
+		if (!rproc_dev) {
+			dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
+			return;
+		}
+	}
+
+	guard(mutex)(&ssr->heap_lock);
+
+	/* A release still pending is for this same heap */
+	if (ssr->heap_pending) {
+		put_device(rproc_dev);
+		return;
+	}
+
+	ssr->heap_pending = true;
+	ssr->heap_use_iommu_map = cctx->use_iommu_map;
+	ssr->heap_addr = cctx->remote_heap_addr;
+	ssr->heap_size = cctx->remote_heap_size;
+	ssr->heap_rproc_dev = rproc_dev;
+	ssr->heap_vmcount = cctx->vmcount;
+	memcpy(ssr->heap_vmperms, cctx->vmperms, sizeof(ssr->heap_vmperms));
+}
+
+/*
+ * The heap of a previous channel of the same remote processor is still
+ * assigned to, or mapped for, it if the processor was not shut down since,
+ * e.g. when the channel was unbound and bound again: keep it as it is.
+ */
+static bool fastrpc_remote_heap_reuse(struct fastrpc_ssr *ssr,
+				      phys_addr_t addr, u64 size)
+{
+	guard(mutex)(&ssr->heap_lock);
+
+	if (!ssr->heap_pending)
+		return false;
+
+	if (ssr->heap_addr != addr || ssr->heap_size != size) {
+		pr_warn("fastrpc: %s: remote heap changed while still in use\n",
+			ssr->name);
+		return false;
+	}
+
+	put_device(ssr->heap_rproc_dev);
+	ssr->heap_rproc_dev = NULL;
+	ssr->heap_pending = false;
+
+	return true;
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
@@ -2860,6 +2954,12 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 		if (rproc_node)
 			cctx->use_iommu_map = of_property_present(rproc_node, "iommus");
 
+		if (fastrpc_remote_heap_reuse(cctx->ssr, res.start,
+					      resource_size(&res))) {
+			of_node_put(rproc_node);
+			return 0;
+		}
+
 		if (cctx->use_iommu_map) {
 			err = fastrpc_remote_heap_map(rdev, rproc_node, res.start,
 						      resource_size(&res));
@@ -2906,8 +3006,10 @@ static int fastrpc_ssr_notify(struct notifier_block *nb, unsigned long event,
 {
 	struct fastrpc_ssr *ssr = container_of(nb, struct fastrpc_ssr, nb);
 
-	if (event == QCOM_SSR_AFTER_SHUTDOWN)
+	if (event == QCOM_SSR_AFTER_SHUTDOWN) {
 		fastrpc_ssr_release(ssr);
+		fastrpc_ssr_release_heap(ssr);
+	}
 
 	return NOTIFY_OK;
 }
@@ -2942,12 +3044,13 @@ static struct fastrpc_ssr *fastrpc_ssr_get(struct rpmsg_device *rpdev,
 	}
 	spin_lock_init(&ssr->lock);
 	INIT_LIST_HEAD(&ssr->ctxs);
+	mutex_init(&ssr->heap_lock);
 	ssr->nb.notifier_call = fastrpc_ssr_notify;
 
 	/*
-	 * Without a notifier, the references are dropped at module exit: for
-	 * the in-flight contexts of a channel, a leak is better than freeing
-	 * memory the DSP may write to.
+	 * Without a notifier, the references are dropped and the heap returned
+	 * at module exit: for the in-flight contexts of a channel, a leak is
+	 * better than freeing memory the DSP may write to.
 	 */
 	notifier = ssr_name ? qcom_register_ssr_notifier(ssr->name, &ssr->nb) :
 			      ERR_PTR(-ENODEV);
@@ -2971,7 +3074,9 @@ static void fastrpc_ssr_destroy_all(void)
 		if (ssr->notifier)
 			qcom_unregister_ssr_notifier(ssr->notifier, &ssr->nb);
 		fastrpc_ssr_release(ssr);
+		fastrpc_ssr_release_heap(ssr);
 		list_del(&ssr->node);
+		mutex_destroy(&ssr->heap_lock);
 		kfree_const(ssr->name);
 		kfree(ssr);
 	}
@@ -3066,6 +3171,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		}
 	}
 
+	data->ssr = fastrpc_ssr_get(rpdev, domain);
+	if (!data->ssr) {
+		kfree(data);
+		return -ENOMEM;
+	}
+
 	err = fastrpc_init_reserved_mem(data, rdev, domain_id);
 	if (err)
 		goto err_free_data;
@@ -3086,16 +3197,11 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
-	data->ssr = fastrpc_ssr_get(rpdev, domain);
-	if (!data->ssr) {
-		err = -ENOMEM;
-		goto err_free_data;
-	}
 	dev_set_drvdata(&rpdev->dev, data);
 
 	err = fastrpc_cb_devices_create(rpdev);
 	if (err)
-		goto err_free_data;
+		goto err_release_heap;
 
 	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
 		struct fastrpc_session_ctx *last_sess;
@@ -3160,10 +3266,16 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_unlock_irqrestore(&data->lock, flags);
 
 	fastrpc_cb_sessions_invalidate(data);
-	fastrpc_remote_heap_release(data, rpdev);
+	fastrpc_remote_heap_release_after_shutdown(data, rpdev);
 	fastrpc_channel_ctx_put(data);
 	return err;
 
+err_release_heap:
+	/* The heap may have been kept from a previous channel, still in use */
+	fastrpc_remote_heap_release_after_shutdown(data, rpdev);
+	kfree(data);
+	return err;
+
 err_free_data:
 	fastrpc_remote_heap_release(data, rpdev);
 	kfree(data);
@@ -3189,7 +3301,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	fastrpc_remote_heap_release(cctx, rpdev);
+	fastrpc_remote_heap_release_after_shutdown(cctx, rpdev);
 
 	fastrpc_cb_sessions_invalidate(cctx);
 

-- 
2.53.0

