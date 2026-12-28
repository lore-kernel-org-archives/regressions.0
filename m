Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475221;
	b=NcgKW8rkezYcoLrobxJjj7ITH1qBYhMYLKu19wAPDyuVBbHXF2Ra8DCMFuSElKO9SYQN
	 yoSHFrVdPOIDJYV9xGbJx7IcMxIK05/M1HKFCRiOwe781EG5/c+Dsz3hDwnLi41cvsdqO
	 /HBIXSU8h4ujqAW6zcLdWbmIhaf2kwfTEl/RzjMn0nmzlJ9Cbxrrh6Nv79XeouKuVJ9Zc
	 n4yMzKfjb27rHNnvFZM8mWReXKOTy0UxLj9Vrks28xGXM8RpSCdqwr4hPhNLWkk3RQ9eY
	 gUg1GWU9eB9gwSsmN/haUtcOtcMj7PqtGJLRW4KksViFvG+zw+eOWMnypEGP9s/WR1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=VxMbCwla07h3bwATWHB4pYKyZiKolIO7M0yOfr5Oc48=;
	b=gGdqlhc6Ts9kQQburm+c3G0y7Vza6sIiiAOhFodH7OOK7mZLeT2Fd0PTNzMMzwHO1k3L
	 3+KtWpnJU8ENLovLQN1BJ1dH9p1GCaJarAz/KZKG7FnMNXfvrInCFcZoC+ffILd6ZRNWb
	 XkEYPIdc9eRPi7ENDY0XYRKaiek7brHdzwe/qDza2MNCkwy7hBzQ2QaO8jugKqpfC3yqy
	 Gs1CoovPaaCgC5Z20kXAzshtD+FexTacLEh31C11QJcS0hxvjfl987y+SjKcG/Kfg0I3M
	 G5d48+thmfuUzpMGxX1ObM1mXE1VNjYwHjBhEtEPwGULGCUe8HT0S/omE1sTmQiVnSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VvDQKewO;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72871606A683
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 16:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72871606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VvDQKewO
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFnemv2747223
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 08:26:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=VxMbCwla07h3bwATWHB4pYKyZiKolIO7M0yOf
	r5Oc48=; b=VvDQKewO3mS/d8oAgPelmjllwjziYKB03IDNaUJey7kaTq7k4NPup
	vzJvXxqOGmck6pA+3x70P1SdTFw8Wh0XpTrItAa6v30odx5FPvDI49QG4H9G1be6
	YrAgsEPXZt4RqhO3evZd3e4M44WxrDFGXPb31Z1Z0nWZ0a9b7j4dVuCKF+Ar1wIC
	OXSqwU0I2K+tehZGeRX+Ijfl8VDPMm2IBYTxJYfRPC1SXj/YQBz0TgCxQo5cugOq
	bMJDAvOshUJVKpHshWGMBY5eGnR4O9w7oBr+QtpJlFnO3Gl3sUyT/MFcFA44v+xg
	7kaxoxmbutDZOfvxLq/yyFDPBv/3u/a5Q==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ju03hngeb-9
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 08:26:59 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c08b:7f::4fac) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Mon, 28 Dec 2026 16:26:54 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 61BCF31636CB7;
	Mon, 28 Dec 2026 08:26:48 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, Peter Jung <ptr1337@cachyos.org>
CC: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        <regressions@lists.linux.dev>
In-Reply-To: <20261228161632.188571-1-ptr1337@cachyos.org>
References: <20261228161632.188571-1-ptr1337@cachyos.org>
Subject: Re: [PATCH 0/4] nvme-pci: align small PRP lists on four more
 controllers
Message-ID: <179847520839.2224196.8332335151749613341.b4-ty@meta.com>
Date: Mon, 28 Dec 2026 08:26:48 -0800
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
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: SWEXmItBFi2xV3HiX9JcQWeh2EStW-aL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NCBTYWx0ZWRfX2w59zdymO2mK
 NZ9ohKCX4m/zWCGQF8txZC74zvC6kdhXJ8QPj/QUF17TX7b/fSvm2um4RY/QYSWc0j11EutB3mt
 XMGTwB6HQ85hO+/3hYx6Ib5rpBIauQ8=
X-Proofpoint-GUID: SWEXmItBFi2xV3HiX9JcQWeh2EStW-aL
X-Authority-Analysis: v=2.4 cv=QbDzLcbv c=1 sm=1 tr=0 ts=6b328dd3 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=B9ZAnnOdkmJnO3Kt-lIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NCBTYWx0ZWRfXwPiISL5q5Dsa
 7npznpm9XrTsB/UOgdmN9CaespMT5iGa6y2vUJgwnO3DgSjib6BfZhJLQk9eZjzP2/q40HVN1RI
 xHJ+Ktx9qkxGB0UH7mmrtF9NSQROKNPvmKXvHrrrfdaLDdpk3aJKUi690R7r0RezNIAVpuzk+7A
 XCIGaVq21x+FgbOUBdWSE0LQWaqXksaGpj5A3KoXtHfdCRThyUIFIcRDTDVQUnVOfaaMN6LdBKe
 pZRdcKorSkHuGtQNVP0uXCsdD8Hxs3Yffs4dYscee0MTBNo9qCKCqTy0rdPocRZnLY8sXScZG08
 R3ehRBRuQdarwem2gbiPUEHxqQkyB7e8GoIbvA0h95QR5Asd9ezLMu6F8cnhgii+/scrYDmXk3P
 cNph8gP79RbsyIMp3P0XuqBeSIpng+NVLqARmPDLzSPw1yFonBwfMurZ+VaxkyH758dscloRscw
 NENfcgt7ejQkVctGPyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01

On Mon, 28 Dec 2026 17:16:28 +0100, Peter Jung wrote:
> Following up on the 7.4 regression reports, here are four PCI
> IDs for which users saw the IOMMU faults stop with dmapool_align_512.
> Each patch adds one entry and leaves the default alignment alone.
> 
> The clearest trace is from the Intel 670p. All 60 logged faults
> came from reads with a full PRP list at offset 0xf00. With the
> quirk enabled, that offset disappeared and the faults stopped.
> The ADATA test also reproduced the problem with a 128 KiB read
> when the buffer started 512 bytes into a page.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Intel 670p
      commit: 901dc1539ee3304327a2ced16d1652124b98d024
[2/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV2
      commit: 7d5967489130b310b35b875042c995f280517526
[3/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3
      commit: bd8dbab18a758f0af808cda24c4c870d0e4a1b84
[4/4] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 800
      commit: 64e4446f19f661322bbf332b8f656e564fda1b18
--
Keith Busch <kbusch@kernel.org>


