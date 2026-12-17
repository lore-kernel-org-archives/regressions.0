Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513126;
	b=BdgRiAn0o1mBFt0YHRRG2bjzSbfVUlyNKOauyn8Ws05Fdtcrvcuwv9t+DiQuAENRNAP6
	 M4NxeC5NVLlKEdIPpR2n8FCVuOBjLuOLdp4BgpaLmLKvRU5HSdEneR3rVpx8O76wJHvOl
	 3C212vi5yIWszXCvBynypm6UFUGIcpp/nulPaEnlmmEu/2FzEw8gdRdvfhsIyt5idQyhl
	 yAY54nf0OtOXMXg+SSMw2rH9CsFm0tGl+W2k/SDdZmwEpKlGS7UJ2RELTD+/PX+s/+ffV
	 OKYUfa4da3/AGhDvTxzh6blId4aOLIBH7VDTysUR9oCOT/gqtaT1CoRRfuP58f8Wywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XlYZIKFgjCKC+zplrmn91QY3GsPRkuyXCH6nLCv8i7U=;
	b=SZeT+08+jeQ4La8Ica7u752yt655Gp9c4o1iZf66yuXCLD3wfKJMFosit6edMo0KmIrG
	 8wCgBuRXIe7HWN0qetxEk+ukR8RF08TVk3yhFkVRihnJfewdnXe4hm/pZkxG1fx0ILMGJ
	 jr8q1Bf+pvCOpEHH46/SVL1R/DZ+vMVOo3JroSD5PsnKsiAkVnYONOfOPqwwn4iyVX75p
	 UAdrYkI84BV+AEcaptJaVZ7su+gl5Tpy2P4CCGLATW7RauKDIITrnMUVcVbnnt3RXhJ+i
	 lYwABI9DTkppuUhtpQwKJ4k1qfrckGvoxnxHMyINpfNhjm/fOQHK+Is4lA0jXB9BSLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dec+feLU;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AA1606A323
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 13:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AA1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dec+feLU
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso1111961a12.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 05:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513125; x=1798117925; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XlYZIKFgjCKC+zplrmn91QY3GsPRkuyXCH6nLCv8i7U=;
        b=dec+feLUobcuZw6bzQNQqgxpP/hv+cXleMHdtc91E6Ylx/nD7ybOSiLpLXZY3eMXck
         NXid71FD46HvNuFko/I7bn/DfSYa7jQtFm4PKdgCGRge0SoX7VxlCX7+HVWMghUnAWBU
         qboSV78WK91fe7omIT/UeNjo1wWFeyyMzoH4cn335IgOQfnjLAf2wNfPreLJTZQY8wpT
         T3dRjNIblbMo/gGgfgYwjESfglSUqfedjRzCnCfF/7bfO8vPAFgeFBwRb+JNNWxg2NQ3
         rhVOQ+9+78sjo0+ECgaRLQrq8y8ai6yjTsWvdkgxy8+8NXU/ZV05vYndOfBLatitQfNK
         me9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513125; x=1798117925;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlYZIKFgjCKC+zplrmn91QY3GsPRkuyXCH6nLCv8i7U=;
        b=kdCyLPOuPcsldSMm5JSO4ChGxMA6zSQvZYQ4UQNLzuw1lA5QItCzfGJeDPoMn8EeLW
         jo7khx0Exf+ZSvAPaeOJydkwBv9J3sXk9i78s8+C1LaMrDxP4n2ICH+7NUeymtsYEsSC
         +1pOnNMaTMSwiifKTan/TkGLMkY+P+VjzSOq/ThYLD8sw7MpO7oXY1sI6Qx4O6g4ZrVV
         l+XYx0H5VXjW7lpwXa2Bd4hs8gu3dsdjBNsdLkuxoxp4uBbMxyOiwAc5/nvdEuwkMs2l
         HR36Mo6vhNJeomeD53vUxF7S3tvSF+JOexn65IuIJxOhEQraydgo55xzgFWLsDhGvA/c
         VU4g==
X-Forwarded-Encrypted: i=1; AL+hErFjLU16sopA9Fg0cNdV7gzkkJpjJmDR+Q7ZkQr8EYHF/igVEpM1jxlnvGb1ae7psZd/WqvJmW8OVJKEbA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEu+O21UifzEj8Ql0c7y0wHOLxhhf1yjZ+B3TNMiwcAxWmFUKxA
	kcRdh/tv8CacJX8qdOI4m5gSUnsE9tyt31NR6dVIOFhFDalN9hsha1l6
X-Gm-Gg: AZFdTZcIoRCLZZfERtXa0+xmomashMF5AwSIcRnONXVG8zhShdPx5noiHFtINTVJrNF
	fa3qczUuTtAP8QOgD4NrW8RxpwUxAHefGxzsJ8/RWwfxvSTdPHj+6m4WTN6HCm12/tuEyhwjp3q
	NIt88gEon9oMqlPXOCVM5HePFyKHRhjfUdMBHepi6aanMgQttLYnTEzanAyfJvVKh/GbA+av1p6
	pAZz04czqssScdKZzsR9Znq7/ABSOm7/IxJoSKE+6KFP+H46pfjczD3jcF5akRmvb4OV4O3dYjw
	ueZtreKlDG3IaBHcFF+OcCE8bQk4ON9iE7R+0vmQFPumehKP5KW3XU/cee3NAMJttwG2DtmV+EB
	JK3Nz44sZR8MVgjye4Vxadx9qRaMJWBD3nq54U3/RMT8aHhFwJTgNHSSb4r0qe5txW9C/6I/V1g
	wxeBUwcOXSmcNQ9Qm+bfxC7t8tDCYmiHlc2t2GNKVrhyuYP00HAER8uxpv76pxDRTYGaFGIKsDo
	3G71zE4zP2bvezIBAptgqljQHvXw9GbWWdSdGH+XtFvBtUt2NPCmBKH5ZJY0llqkn1VMhomULuL
	J13lfmf7Ktaptw4eHkISTJpt4z6qhHs7R4lXkmpMpGonNsyEqtsNwcD7L7XQTfYI7gXDVLUSSGf
	U71+BV93DjlBEsw/ZJ2IfXkWx7dmNhPW7LwWnaYxUfbAQJWmoZQRqLXEYQ9lWxyeHqijnPPeWsD
	fkKksVjEHg+nKFzLvfcHbtc10=
X-Received: by 2002:a05:6402:13c7:b0:6c7:6604:5673 with SMTP id 4fb4d7f45d1cf-6cb34d8fd1amr1136414a12.7.1797513124718;
        Thu, 17 Dec 2026 05:12:04 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm2914861a12.15.2026.12.17.05.12.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:12:04 -0800 (PST)
Message-ID: <06dc9634-b170-4355-a1ac-dd1ddf711fec@gmail.com>
Date: Thu, 17 Dec 2026 14:12:03 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Ping-Ke Shih <pkshih@realtek.com>, Benjamin Berg
 <benjamin.berg@intel.com>, Johannes Berg <johannes@sipsolutions.net>,
 linux-wireless@vger.kernel.org, regressions@lists.linux.dev
References: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
 <5e72f496-1dbe-42af-b9d7-b8b47f52fc58@leemhuis.info>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <5e72f496-1dbe-42af-b9d7-b8b47f52fc58@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 07:54, Thorsten Leemhuis wrote:
> There is a discussion about problems caused by that commit including a
> proposed fix here:
>
> [PATCH REGRESSION] wifi: mac80211: also accept RX frames reported on
> channel center frequency
> https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/
>
> Does that resolve all your problems as well or is yours something
> completely or partially different?

Hi Thorsten,

Yes, I just tested Catalin's mac80211 patch on vanilla v7.4-rc7
(taint=0, unpatched rtw89) on my RTL8852AE and it fixes the scan-time
drops as well: gateway ping loss during Wi-Fi scans (iw scan trigger,
45 pings per scan) went from 45% (74/135 over 3 scans) to 0% (225/225
over 5 scans), matching the 0% (225/225) result with my rtw8852a patch.

The main difference from Catalin's report is the hardware and trigger:
his was on Wi-Fi 7 (RTL8922AE) after power-save, while mine is on
Wi-Fi 6 (RTL8852AE) during scans. Since 2e57a53c00d8 covers rtw8922a
and rtw8922d (and is not in v7.4-rc7), RTL8852AE still needs either
the mac80211 change or the rtw8852a update to work cleanly on 7.4.

Either approach could work well for me, and I am happy to test any
patch on this laptop.

It does not resolve everything, though: even with the scan drops fixed,
I still saw intermittent Wi-Fi stalls on 7.4-rc7 compared to 7.3.8. I
suspect the new P2P-device change (69628cef92cf) may be involved, but I
have not nailed it down yet; I am testing with it reverted now and will
open a separate report if confirmed.

/ Fredrik
