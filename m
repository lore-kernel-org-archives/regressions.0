Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458076;
	b=F8D1DvvVM5vPuqOfVSASJ7CWk9isQbIhih5hxk14SSx4RDW/aNaptu2ajqUsshjC0ZBT
	 mmnAkdfTMqPu/gwgnqUo/rkCSZhHGhbaBImfpAyPG6AvumrWADEH9OALb0h/74H9X/fOY
	 bvJneGT1CaDP4cyxZyoBol94DjIGYLxojAB6d3ECIWP/zXys+SCqjId52QUFMk9ySEl9k
	 NW2n/LSGTBcTnC6QjzSRFDL9O19067dUFw7rIbG8/Vw5+0y5dNWDVF8NpX/a3erfbld+a
	 n7RvyYeuxdPmOe/NoxlK4uEqFJmeELjSKyN31EDJT8H6NVFMjL8I2BsJBqg22bvjlhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
	b=D4lba8U5TyVSXMqOx7f3uRssX6yLbOGRrUFyDwRW6MF4QO4fyMJg3R9lbGWoZTphqwJH
	 3P867ZF8by4xRnJ8Ztfnvse/pYxcNRmK3u4IeJr97do3iK0wD04ahH/Fn67DKMKSS4G3M
	 nR20Cl8f3aOCaVuJkraHGOPb0DXdkG8JXxj8PZqBzUxr3ox2jlmxe4MNspxQs3yewNBHg
	 GVC7/ECGpzOL/ibH8FQyC1BI/bMkWkqHQDkVELTyOKFvgra8OTHF+PnHtoOSqNyD61XAS
	 rvAZFGQGeQMCNh/F+nD3vOc9URLvbMWkHY0EpAyxQmmFHfs/5pTRAA9Iw9GigS1e8pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POosl+cu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCSYIWC1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4FE606A31D
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 21:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POosl+cu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCSYIWC1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6iwn4078959
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 21:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=; b=POosl+curLsuSwGn
	FDAXc3gJ8dP0udq51gOGNtWa4qT4UkJq/4WjMS3cL1TcbU7592PMSXCNGLmv30+2
	8rPGNsIMfVdQZD4ubHXNeirhU/T7lD3Ro9JQdPkexcHWzJGDbtncdlDX6SJ/krPv
	EA37pvYwTggzSdLUIvaHdYc5gzC954VjwJSd7FqH3rqoYkO7geBSydSc3fAkpUAP
	jq4CxwUlRMiM2eIUlQZtczJz0cGHkTszdLx0V2Fg2DqNBFPJUbeBtq9sZCg0hpqq
	iDnApJFoIhfQGIbjRSMdtJX2yDRLf4xRJzOLl0ZQPOlXN2vj4RyrfXcsArLI8JIv
	nsG4cg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46k5r3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 21:54:34 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9210ad74fdeso147006d6.0
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 13:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458073; x=1798062873; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
        b=PCSYIWC15hs8c+HfVhdX5Zm8P9I4Un310rMI2ae32iDLds5n11EpR6UDBAtCZKsx8N
         AytFPQLY80cgxum8Smb9127u8ymFGdE7w/+dhpL3GUmwW52fxo2Q1J7I+8Kkb7D0dqAN
         /WbGny8bKgPoJmINB3HtMez9Gd28GPzhIfDN+nPvINxbJ+QIj8dkgDXJxEPy/XqqHxdQ
         COKVa8dj5yC1ih1NzcWKTs7YwR5F2j5oX5DMR7lVe1ySOAh4tK1mGlQj4jRCEOOM6Hfe
         gS8OKYA5zWMDUx2NrvI8tibSvl7OH8SW7cZ/gvCLF+zwclFS+z9we6MCylly+XOx90Mp
         75+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458073; x=1798062873;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
        b=q/lbmNILbHTFa0L4CcCDLrKkoD5TEasXFsWjhn9IgkH52QlFvTccNZ6HGYgoblSiK4
         EEyGvdi07641Ks1i4gJBt1GrXCsmCeJ6GlLDTUBqBhXuKxdw3SLNj3YQzbaHYk2OoHeR
         0Ov4dpvCIW51jTJtTzWrQ3TKIVZYAnJ134LsJAAAfcLErDklcmpXWUieDFDrfssm89xY
         9FuFdbsw2fPzYvDymDf/8EKqSrjgKFM8sIxWod+jmxhY+TIJQQkIK5APAhCIkCknLOaP
         JA/pvhJ25pr2XObKLSGAN8CTzeYPXbsrYT9iuGlc3CmPt9uxA2pkigqGY6TuZxE15pH/
         f7qA==
X-Forwarded-Encrypted: i=1; AL+hErHTq5fyNOjPOvbiQ+yQvzznHVjvS69105TSuf7YdaoTEJmIIDmC6RfChESObngbf9I29Zsxn8fp24yDUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRy+oeNn+o5E+ianuZQ2pdv3m2RKzuvKKHmFD9m4lyHCKjruTj
	kxSEpZhEHBavkgYscbCCiTNVWrK/8c3IbHASkw1tmMGic91ahOkFRjrybU39t+sOFeEKAcwjJdZ
	XkVQbMkrK9v+k8kmmXIz1W4PrMseJ7LsVINvczFhpze90/SrrLdi3bYaZgYfalIRrgw==
X-Gm-Gg: AZFdTZfpw+3oFGjeWlnBO8kIWmlfB9Znjp5A4fyX0gcUEJw5an+9sLds8FZqM7Tdv/H
	1E6Ddya6bMqPIM8M/BnaNC6LImmn0n2VJ0CONAWo1tlc/qzt7+FU9+l8I5Js+6alfioyzsq9Ny+
	OziFsURdZwt0wmMn2Rq1dCmvIKhmTChnQJY0BC8hUJgViueGxo9VagunTMMzSbWsLpB8O8GQxf9
	qPB97YyxNs90ioNFDHpe6kPM0bQsleEO6UKimFWI1VMtnUlS424RrBCOQvbprA8FeOxo/W99nY4
	trKjA2A9pWXCuxhi8O1vQb5HH8taYI6YvTIXPqxisg3lVVb1ppREXt3dVVEfOIo0tftbKhPeBir
	1zLGkV89mZ6F0aPZ7gU83XKSgsqY+/Zo2BggRyNjc588AP8lcnGHfk+PG3OYq5G/rw+U/Vcu0g4
	XkKba0nCHIHX/z2p0XLCklDsK8qZWQCHHy1qBaScMaBTHTCGU04NNGLmdbjVBvvsfyQy2OAX6t5
	fIZJbA=
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id d75a77b69052e-5603fe3a1e1mr60241001cf.24.1797458073459;
        Wed, 16 Dec 2026 13:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id d75a77b69052e-5603fe3a1e1mr60240581cf.24.1797458072912;
        Wed, 16 Dec 2026 13:54:32 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm225150895e9.4.2026.12.16.13.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:54:32 -0800 (PST)
Date: Wed, 16 Dec 2026 22:54:30 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Pierre Fur <piero.fur@gmail.com>
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [BUG] misc: fastrpc: use-after-free of compute-cb struct device
 in dma_buf attachments and buffers across fastrpc_rpmsg_remove()
Message-ID: <ayMIlmrIwHJdMIxK@tern>
References: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b23089a cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cDO-VHO7k4PpLMbyTd0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: MqvXqyUnRyaQPWOyJ0vkLWGOirqRy99V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX53Py4MIFVcRr
 6Ne/yc5ljgj1qVOYxaPcolGdjkhTmRnJQie+0u0R5pL8YRvU7NR6eBwjVbHboW76qgIr4TuuVzG
 /KSVfG8lASEJuJoDAj0S5jzHnDBkyK4=
X-Proofpoint-ORIG-GUID: MqvXqyUnRyaQPWOyJ0vkLWGOirqRy99V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX+2hl0n2UwXZp
 K2bcL2hsrEJrxNKj80bQQw22OxiBiOyZ7dbOUW6B6GNZ6hOp6hS7QUJFOXecqdytUWOhBUYP0vl
 lVDX2w+Os1KED17nLQ28lTtNH3VvA9fQY6+3B8v5qXwmgwa/2hqrvV47OD2GfcSRZ4dTrQTb8qC
 Y/Ib7NK6duIydboxChhKRJtUimOzuF7xlwSSthygMo5kcdwlWvrmOPpMwLZ/5fGdDfSfV3+FjFs
 k+wY1EVKuH3gIv6xF3J+Q05TyPCGC4SaQNucjrkoZxkdZcM6Zwv8uDhd4yCQiiJ6pHcFvHE/eUo
 gTSC1R6vL5W7nQjvSPE347gg/zIVLQCSpW/L4FiZH0WeeSQOwphUSunHCjaBlFg5jOX3YzBfezD
 MD6Kbk6iB40UheRkhC28LOxy/lbIe5I7Ibr6sk7W11KODn5ykadLCh8zR2k22iogIcGEP+zgORT
 4me/LADbNGaf97PDqtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160087

Hi Pierre,

On Tue, Dec 15, 2026 at 06:28:15PM -0600, Pierre Fur wrote:
> Hi Srinivas, Ekansh, Loïc,
> 1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
>    linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
>    devices via of_platform_depopulate(&rpdev->dev) (or
>    fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
>    linux-next) while surviving struct fastrpc_user instances, their
>    dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
>    fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
>    dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
>    pointers to &pdev->dev (sess->dev).

Thanks for the detailed report. Shawn's "misc: fastrpc: Keep compute-cb
devices across channel removal" fixes this: the compute-cb devices are
now kept for as long as the module is loaded, so buffers and
attachments released after a restart still have their device and IOMMU
domain:

  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

It needs c3902eece111 and d344069044e1 from linux-next.

>    Note: This may also relate directly to the active v7.4-rc7 regression
>    tracked against 5cb8f2410bee [...]

It does: that's the other half of it. Even with the compute-cb devices
kept, the channel is removed before the remote processor is powered
off, so the buffers of the invocations in flight were freed and
unmapped while the DSP could still access them. On a Glymur CRD this
made ADSP recovery fail with SMMU faults and a NoC error. I just posted
a series that releases them, and the Audio PD remote heap, only once
the remote processor is down:

  https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com/

> 2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): [...]
>    leak ctx -> fl -> fl->maps permanently.

Note that 5cb8f2410bee and 28b1f55cba43, which fix that leak, are
tagged for stable; without the two fixes above, they turn the leak into
the use-after-free you describe (and into the failed recoveries I saw),
so a 7.3.y backport needs all of them.

I tested on the ADSP of a Glymur CRD only. If you can, it would be very
helpful to test the CDSP stop/start scenario from your report on your
OmniBook, with Shawn's v2 and my series on top of next-20261215 (which
also has e1fc47d7e665, "iommu/arm-smmu: Work around Qualcomm SMMU-500
TLBIVAL granule issue", which I needed for FastRPC to work at all on
recent trees). A Tested-by on either series would help get them
merged.

Thanks,
- Loïc
