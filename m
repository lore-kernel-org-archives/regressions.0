Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556061;
	b=e2jGAwZ1yTn565eNWUx8mYOdF9Cs6L7t29lN88e3tTlTEVjcg8OD9v41+o/QabD45EIc
	 ABxnI5cOsGQAxb7Uq72iRAqcXWKohiItBU/G0QKcxjQ0EVSPexxawZgA34rM4mEkOuAMu
	 u/cMvtObgScmdmkX/XheGwLYJO5ko8HVqpRv9Cg7wkLIKaeM78RNy4hxJzFfnZh9jXyeg
	 4INavQTowH04dkGMZRMa1z44IiF0+HPgi8g+3XpR34SOymrhpPnY8VSb6OOpgIYDtD6tU
	 gifyl/6cWuLfuXGobf8HXfeaCGdoRQjZQ8AsODv/uiSxdIuJT9e88uIdgv0lMH238ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
	b=h9hXmM6ZM7R6vzd9F8IkK3geXJCsHcWiENNXB4hMBjWfmnKXdut4HVqyI9BQVV3iZ7VV
	 LGBWxov7yTkzJYW6nU2fZRc5GVlaWxgp2n9OC5QqKyJvnV6r1Pe7FXrahASJmEJM05POw
	 Nz07cQF7iogpU20oup+bCS77hjPgar/p+XejCJF/zc2DksfqClRIL8m2EwLt6YOhdMd1t
	 8TEfk3oKkH9nzOHPjAlB4pPOroYqbOIkdD71/YxBdPtbSeoHKYqB3+5hzaoMg4P0gbPUI
	 JXb0EzvYwuOsOiBfGOIo0BIfTdj3XuL6h4lSqs1U+vfLa0UcmBFfTqFg2UQhtZMAsRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbqYhZw6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WY4euOjV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A10606A322
	for <regressions@lists.linux.dev>; Sun,  6 Dec 2026 11:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A10606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbqYhZw6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WY4euOjV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AKxbR3529322
	for <regressions@lists.linux.dev>; Sun, 6 Dec 2026 11:21:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+YZeQAC0NVNWovddawwewapL
	46k2aw2LR+W71iNWLTg=; b=LbqYhZw6WEGSxbWC55/DTZGTSfCjGWHJwtdw4vFH
	s6zpI+WxXJSYajI8jVt72ljvkO0jereusqTPuBoPy4+byATMv56w/JHVbCF/b7E6
	6dSM3hhin0WgbmAawmVKYlKf+Xb8pHJybU6xe6ivzHt1S/hcRElHJLoa2tttiOzb
	FW9bN3NEtJjumShe4ZF9b3UQmQTxXTL7VsBLq4hFxq+jiAyp+6EPfyzVN4zShxj5
	jzrqgAtuaRNT+FxssdCllv6OLn3naoNEI3Fprm0XFPw6mMpZCLKDVrGKdQ1vyjkL
	A8XAOD2Hi5NLwQB8snziI/T9w2yFcFlPi12qO+sDhCRzww==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8bctj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Sun, 06 Dec 2026 11:21:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94975041698so808194785a.0
        for <regressions@lists.linux.dev>; Sun, 06 Dec 2026 03:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796556060; x=1797160860; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
        b=WY4euOjVLoi4fJ1DiKqBeeX/5OCCx4NOPUhitESJmk/vIWNMNvHE3e/yi64FuBfEf/
         NeUfQ0W9XiKK+f3JhRXUTR9vz7klLjV+l0P+OS+Tk/5NVyJF2Ip0m/hq+wtQeTwPtWuY
         gKq/pcRiXbd6pioCkWoH+J6VmMWwhBOgUVLXpe/Easox+dSJ8Ltcx9v0jZxQef08BOcQ
         E3wr55v3AxBE2mBqB7d+sNf8iZGoZRyDFtlUxfbWxFue1R90m/YSzMk4GJtFORgixWrX
         ZOUP3x14cmLOhpEjwdMPKRyGCv6BPvYzm1A7q1Qs3QhusXy78WsH1SBJDVc25oNQ6+c3
         2irQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556060; x=1797160860;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
        b=Zg4wKqI6kSv38wMnBweBXnqalkffmYTetzsBe6yZtgLrNQipFrIlPcPKQ7O1I+qkXI
         i/KobAmQ6aAhqmEFUD9El+aqPeQVPGxQSTnA97EkeuMVvCAUkuP19FlDf53JUAzqDcsZ
         WvVcnDVhqH/TKZC+4DBAY2U4xqW+jSrH76zcjOCxyjVS+g4y49eAhtVysiksJFGHQgfG
         PV6gAvmT5r25QLz2VgGkhW3DElMzFhgUjLgYwHfJ4eDWJTKP7AydrUKxvzbbfNLwUUT8
         IIKUeIK3WI8fUlAdxwF+xz0LfjUV7gmf+a7xTiJLkG3L44H9EjeHp7G5SeijwQbs/zo9
         jngQ==
X-Forwarded-Encrypted: i=1; AL+hErHjpxiPtD4COgj9J7fFpQAYHxb5HzDnvVLcQrYMXEnxN4scaaLzoaFNkDMG4845wXsJnp/mN2Vz1bimlw==@lists.linux.dev
X-Gm-Message-State: APuU4Z84fCie/m9yf6BjPuFPui7P+A9bzqsevaGj+B+UJ3aaGFpKqkeV
	syDVhqo6s4ks2McV8cyiMqXhgCSXveVEC5RIYbIJTJUbNHyypubhef1qVT9oZu/GT4lzBkFrewQ
	CwBRHY2NbQ96jbIm9bXJ0pNf6a1U/bs+NScw5BJj78QlpcQ+fWCjt7Q8fOfeDxULACQ==
X-Gm-Gg: AZFdTZfcBUMNiSCbRCJ7ucb5nRg41XbzoM0mIdUHZNJ5gUSgUbKLVEYVM4aQ/BR7z6d
	iX1IQEMzZtrqx8g7yvKR0PQhaJrDzuroLZkDVJpfZQPhzpgg9CiFY2E2xAP/YtPvecIbdpqPMu/
	SC/FkXtOfgA4tTz+R8FtsDK/V/iTiUEu8XroU8+k6p3CWOby2jD7VxmyWdvEYjd9qzvBa+4kSRb
	Pbra0Bi14cnHGMWm7esslNyyzxSDFrOfnrOY5JI8DfyDio65mcnE6GigbGuqJoeXoWOine45am3
	Ek6Vdb7zzL83rr3iyYqZ0Bs1zQU5eh1i000ReMJAHUWc7hZIdAe9+vTHACuHh6ZyH1tsYASUiAL
	TSv+H1PEp8mZixvHgvMdCKs80ezw6Cn8uUDN9tGmH7ke/pDNTykur3bkvmN6XNFUL3s7koFlMyv
	SPf8rlkrJR9yLrGChchRX7guqdGCz2QmM9Nn5qgndwg5mD0XQiVtOQVeOIQU1n
X-Received: by 2002:a05:620a:261d:b0:949:7058:dbcb with SMTP id af79cd13be357-94a7228f934mr1674795385a.14.1796556059633;
        Sun, 06 Dec 2026 03:20:59 -0800 (PST)
X-Received: by 2002:a05:620a:261d:b0:949:7058:dbcb with SMTP id af79cd13be357-94a7228f934mr1674792785a.14.1796556059134;
        Sun, 06 Dec 2026 03:20:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb88sm26877741fa.36.2026.12.06.03.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:20:56 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Burke Cates <burke.cates@gmail.com>
Cc: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNiBTYWx0ZWRfX68OgBxI50YTK
 VxJwlT3PC0lZ//v5B6sJSg7qXFxMVCjiBHyZQmCaB9ubksicCZTCJaAR/D5JczCNKpG+idSm8cK
 maDPO1X9dOX4PROh0x7IyqAgjPhW8TM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNiBTYWx0ZWRfX3cJR7VI3M2JJ
 bIMdUPMm4AX0A4pQ6SekdpXpYz58A5ZTAWMCYjurcp0yyMjrBy03nYr7ZeIWkCI9v3rdyxhksx8
 uh9xczPEQSc1ifYRWZvvZj+5OSnlatZmEWmDTE7G/96jkD6DkEkEmxT+64K9mRc+kBlC1IqF07h
 Co4kM1nGXUdXBrv8GG/vsTETuL+3Kpe5+SAe3oauv3XYQh0kwUFrICzQoQ8F4PSlQuUH7yBR3C4
 2TQnFfykcjX9az6GG51Rq2Iyef/gF3vrfXNdTjt5brK3pmQPlf+caDOwBooDIgdS7PMNQugilTa
 x+IGAFzalHHWsK8xsqCyurpp0PVPEWVwo+R9Pgt4tqTm02RdJY5Db5Xjb3t3pl6QoGcq9l5j5fw
 bzQFWEWFM6y/4t/tLaTa526ItdcLkZUyAJNsdrNOtjYruiijPdF9yDPQJd+OhmQxKcIwRE/YoPM
 eKM6+XJYUJmsb7B4fAg==
X-Proofpoint-GUID: _WUTT9_sw1hyPYJnufYzUSwotXii4QNC
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b15451c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=xoDiPwRwF060LkpGa4EA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: _WUTT9_sw1hyPYJnufYzUSwotXii4QNC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1011 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060036

On Tue, Nov 03, 2026 at 11:20:48PM -0800, Burke Cates wrote:
> Commit 1bda647ce61b ("drm/msm/dp: move link-level teardown from
> display_disable to display_unprepare") moved msm_dp_ctrl_off_link() and
> the PHY exit into msm_dp_display_unprepare(). Unlike
> msm_dp_display_disable(), that function does not check power_on.
> 
> When link training fails, msm_dp_ctrl_on_link() has already turned the
> link clocks and the PHY off, and .atomic_enable() returns with power_on
> still false. The next disable now runs msm_dp_ctrl_off_link() anyway,
> which writes REG_DP_MAINLINK_CTRL and pulses DP_SW_RESET with the link
> clocks off. On an ASUS Zenbook A16 (Glymur, eDP) the SoC then resets.
> 
> Skip the link teardown when power_on is false, as before that commit,
> but still drop the runtime PM reference.
> 
> Tested on the A16 by forcing link training to fail and then blanking
> the display: the SoC reset 2/2 times without this patch and 0/3 with
> it.
> 
> Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
> Signed-off-by: Burke Cates <burke.cates@gmail.com>
> ---

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
