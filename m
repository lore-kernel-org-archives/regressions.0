Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798476704;
	b=t0L8lkK2RKpyh1pbav72lzT3bkdDI++GhZwT+CTvBa0dFBBataDZvP5xh6szzZhsWHHz
	 4bsORoayARYXRN72/JycTdtYBrdlVK9oxfUV38df2tlCxDhSezbDnTnXCwmZblTMRWMpV
	 NIl6w6URmliUpZI9N5tDcdJ1kUd9K7c9c2wDUEUle0VZwYCUJ9wo3w+H9UQcLTtwvha/2
	 q7eZuCV/WN6KCRLfBcUq1x0Xyb6hHqbHPw7VQtGNYFKWrU9CXiyHL00Zp6hxs/bg1W7dB
	 7ebjcAuBEeivQtb52KhWDTx8M2UOsQwGYe8PyOeBxVaEipPpzpYaektfJH/HWiJE4wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
	b=gNr10yWVbQ08aom9gSo5S3U5TubrEkn+ta+Jt1Kww7bW9VOK5p1h45jYCgpxfcLmaMed
	 5fxuvGYbH2a1ZGlZ+/zImGHgyIxdxCYZj0hv9OAigbFb60FuglgCYzm0uKTlZTpLSe7BW
	 /8vMWE6Qko5U/DmYT9tRnOWpHzXzrxESaGpB/2mepTmyueWL77mxy0syP3Ou/3UzjDyet
	 /bG6YyaTo58QbHVEnzW+ZTG771JCIsFzMUQv0oqihjYcAn53sAF1N4kiJM/k1gXH2Ope2
	 gIs2PE9HGSoNRZv4SIFwzsHOyNg8+1KSjbJxbBsjcYnpN+O5oTDGas09DQTry3XEU5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mdUAeO8x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AB0606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 16:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mdUAeO8x
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFmntU2373693
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 08:51:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=qv96egcWj0A
	w4zj8C+wEPmvF0Acgn9si79tE3ta76so=; b=mdUAeO8xbigCJQMipoCwicFFbQz
	0zAjyevpATsDCctTcXI1mWVLAjr2L96/PAQXJIuXFenOk4wVJsAStvMPoEqJLmrF
	tITMVnuaCqXjLoHIVWTk73BfjKUNh0YWhswtPr4mhfWD2I7s5zMYqNiHwz4XqOAj
	ftXGiq+CMaWA91BpSfdyeqNMmtIJqeBfA3O3OUY+TQOScWrY+vHerPnOxHGuZqsY
	Pa+uhDTn6e4pYr9Mhf4kmjQZEnH4vWO3BqQzb06hC8xJEbGzdE4/cvXOVvyAMkJt
	8Vsw4jZCDL7KMLdTdDelyT3QCZmjHowOAcsuD2shWr076zPrnLH2OxIy/8g==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ju32md70a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 08:51:42 -0800 (PST)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86629c38626so2593073a34.1
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 08:51:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798476702; cv=none;
        d=google.com; s=arc-20260327;
        b=j0TNbYABkHc+F4aepiFoCC7RCcv5IzOQsPlKzl2MuzIC3aE8jPDbI1J9V5BYqLc6hN
         Zs2OHRoQw2mGSCSit3k13uvhJP7FPPf4qcMuQmHDcCaIFCtcBbdyKhHIwcm4nL6hxvK6
         yRfn1ABodUCFHwws9JUcl9vFf7JfMjGrUx1NgwODtQvRz3ci6rIxEcCVCW/lbhEL95bx
         uzfdTr8oDHvYTVYGTHI1gKCI17ucc2NHiIhnP8wk570ZffBsXCMhjVoA8bQIeTxY+fME
         e/mbW4eyQz32EGfwJLnVrmoccTvDL35QXA7V66iBpzntth6hWmesOEaAjy85ewjXN3n8
         yIXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
        fh=2dV3OSyBfxby5+KW3Fg/NoVAKTXg4EyCZRGouMvn6YE=;
        b=hwknsWBjcDEEHQS9eg9CJORcwha32fbAuFoUl1nbndieT5ltJzDC8tcjFwz3JpVItm
         S3aek+2u5hRx0D+edxS4V9RwDaBtCaHXAtZ10k4m92PtA2CZGv9xcst97ttElfu2ZSsW
         Ib45zyUCSHHLbWfaQWwyphWQqniAwTzkWpUTmml8ZchvmY4oFOtj3PLDMCq1i2jh7cfx
         Pzmi7JfLvhcnyF65CFdq6GnZqSpf27gSxyC8TksK7db4MFvSWnQLOoJ5xHuxMaisFRwd
         Fs9VY2KWe9BKDyNCpzqFzaEUj2YDKVITKBCet6NR8MN06lorV/jkDaP6g/ddSvU7jQJ4
         NLtA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476702; x=1799081502;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
        b=Taa67ndUtDhORBCh1LbF1xrQBm8CLy10FpfTtxlm7kr5cEDJ6pxCblCwB36rT/zT4n
         RMrQ/TnGbT8mn0AB52udVh5pNSVaI4QOCRmSYSchaFs1srN+uvwRSmX7Be3wcENLn1Hx
         kHN986xmh/Xvjgd6e9RBFXaEPj99WTnxIvaNXVAcY/Bg62GBI/EYT7cQgvbjxZ6JGZ5Z
         rGXH0hZ6k/n18abOO/FEj+2wqhrlzwOV2eEolVWTrJzX7CzL0AJQ67Pgm6ksNon9n3t4
         /200mIi+wk/QAtF1RTfZFJTGg72FMlDTXeL0Ux0vAT5cV/PAcfpmpvlZR99R19u3qYds
         nN3g==
X-Forwarded-Encrypted: i=1; AL+hErFryz48XN7JRqk4OQgd1HUBqKu9Aa+2hJMT2MAQsgETQuYn7aMUw/9gaITIoSxcfdqJJGxCP3tw/YIeuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG89Z4TcjS/r7EQ32oAK269IysODVZDU9Hfcw1luuZSyOFYXroJ
	6hQxUCHhHObPZEuIPINIiUwfOAy5Rd2ZhPOq3DUsiWkiW/eAQEN6xlCf5OWmqj8AoU4eRB8+pQk
	c3MfSKcTEt0yMG+ruZLFV+ts69PfwAVkASTS9Qi2j6WtwM8mrtvNIY3W1IpURHdWem1iCDTAVPo
	gU9Sr40Kv1BbH2UTLLFRK0l44jLMqHlCasShmz3Q==
X-Gm-Gg: AZFdTZe/5CPszjx4qP8++9vcv90XWgBUNUlmSKOxFSDGpAiW85VSeovpAKqw7R1NlFL
	6CqMFKLxavSeWgytfZ/XC8RqZ7pXpNo9DkXG//aJiSQG1C39tQdmcr9qnZw3x5scHOZHVNC+8o/
	HQ1FZUnixqJgHPYQztsTMX+5A1OyNaj83fc+Iws7nLd7PbNFVRhpVWgzli7TaLJbIk0w==
X-Received: by 2002:a05:6808:bce:b0:4e5:2f2e:45b4 with SMTP id 5614622812f47-5899d8b0da1mr14897638b6e.21.1798476702001;
        Mon, 28 Dec 2026 08:51:42 -0800 (PST)
X-Received: by 2002:a05:6808:bce:b0:4e5:2f2e:45b4 with SMTP id
 5614622812f47-5899d8b0da1mr14897602b6e.21.1798476701533; Mon, 28 Dec 2026
 08:51:41 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227035219.91079-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261227035219.91079-1-danishkhateeb03@gmail.com>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Mon, 28 Dec 2026 08:51:29 -0800
X-Gm-Features: Aa3M54pTd-AXPby1RVoIFj0emBmB8Km1CMAbo3oeL7lBNnd4qL9nLYSK9CYSZgk
Message-ID: <CAOqJK27NQgtqEBTMQ2VXrhQbvSd81vt3GonJU-t8wNMY-qyJGA@mail.gmail.com>
Subject: Re: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>, Gal Pressman <gal@nvidia.com>,
        Alice Mikityanska <alice.kernel@fastmail.im>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
        kernel-team@meta.com, netdev@vger.kernel.org,
        intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=PPyaavqC c=1 sm=1 tr=0 ts=6b32939e cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=FOH2dFAWAAAA:8 a=ZdOJq5TVHUfLlYI95PwA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NSBTYWx0ZWRfXwSvW83lIUgVN
 cj08Iy52ljCrMg62ubsv7XIBunSLqWJxHqdvgubnx+cTj3yNBRYabp4F06RCpmiiaVZma95RZhp
 rPZCAOYbmqu5pVv5QBoLk9l0c6dhKVpplWVsPHrsdXrj6AdVUlaPtetm0rHkoSbsBXHLM+IEJ0A
 cGjYawu5L6trnPqLiLyXrJENGEbL7TX6KR63krdJkKjz7SHlVg8d7L7lyyzjUCeFJxLmFmxCYH2
 /wil7w7sRmIitltAAqvghJe/mEtHY9eiaUtwfqyIb+7CB4jKMC1kB6bQ6L/TgzzwGlPg+i+Xw39
 xDGe06Wg0YyDWDeAhTvzjmnVjpI5qnJZTPWlk7GlZEr7YfWzu5E5NtZVxEjFjRhE7YW6jJzTc3V
 KiOYiWlC2KdE4YGxCDC7LMmd2D4mYgf8cdoX7mCmzWWI/EPo95xH5ssxY/ir7eIzgkwN5+htI1T
 1FLKW6TrtVxmeNOuPFg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NSBTYWx0ZWRfX8ujzWMutsrBJ
 K8S0TW+1whZifeE2ZjNMTg6jK+Xtj2ZRkVfrY0y3IMR6P5epD+Cp2zQFVGB2v2uJftFE8qmLs6G
 y0n7KdXEiFPSS6l4i5RIKaQGWgTyk5c=
X-Proofpoint-ORIG-GUID: YmpDpL6FLkviiF4KKDUjmAAWYadJK-51
X-Proofpoint-GUID: YmpDpL6FLkviiF4KKDUjmAAWYadJK-51
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01

On Sun, Dec 27, 2026 at 09:22 +0530, Danish Khateeb wrote:
> Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
> length for other GSO skbs. mpnic relies on the changed checksum, so
> adjust it too.

The mpnic change matches what the device expects. Its segmentation
engine wants the L4 checksum seeded without the length, as for TCP,
and with this patch the seed covers the whole skb, so the driver has
to take out the whole L4 length. fbnic already does that for UDP, so
it needs no change. It is the driver that currently sends the bad
inner checksum.

I ran this in QEMU, with the mpnic and fbnic device models, on
mainline a79543c10b20 with and without the patch, and checked the
checksums in a capture of the NIC wire. The traffic was UDP GSO with
inner IPv6 over VXLAN with and without the outer checksum, over
GENEVE (mpnic only), and without a tunnel.

- mpnic: every inner and outer checksum is correct with and without
  the patch, since the driver and the stack change together.
- fbnic: without the patch every full-size inner segment has a bad
  checksum and only the short last segment is good. With the patch
  all of them are good.

> - csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
> + csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);

On the Sashiko point about padding: it can happen, but only for a GSO
skb shorter than 60 bytes that never went through
mpnic_features_check(), such as the last skb from a frag_list split.
mpnic_xmit_frame_ring() pads it, and the device then sends the
padding as payload, so that skb is already wrong before this patch.
That is a separate driver problem, and fbnic has it too. We will fix
it in both drivers separately, so it should not hold this patch up.

For the mpnic and fbnic parts:

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
