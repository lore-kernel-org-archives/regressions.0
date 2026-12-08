Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746734;
	b=Nz31n6EHQzyPZ9/VmSwkgQi2mu1iqkhBmegKIf/MfA2gbjF1Y5PkqXkxkElLwbluXs2h
	 WeYMsyCj49mJYJsLkTNQ2RrUjqLSJVJmobDBzM0+/azzsg80RJpU9r3fSDlFiW2CPT7AJ
	 wQi+OTsc/ZTzT2XqDn5iQDsLkpuuegA9qhhE25qOVflc+Jb0BgfojrLY1la61bbPDaPtS
	 kfxyAZtTiaCTop+71/Re9qtjChH4czmqG3TcvuW320EipdHr2P93bDFXtQRaE7BW81RZ9
	 jYjQRWzHbgG6ND8hpVOAGzVPYiklCMR1vvXBaVC7Xir+CgnxoPnzAZm+27tevUlHYaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b/RWYgphvCVaQv3AoZNnfg4ouMlw1aulB8XRfQLhq0s=;
	b=wMq6wUFgaAEURlPfb6sXg3uu/c3AZnc+SNdf5pU80inwFPJt+Vpu88YISH6RZAbWAEgB
	 S+RsvKtyRYJJiV/HytDxXYA/YZS0KKx5tJSF8SHfLIlmkf+sqFR0DEnG7+yHvYuNr5y78
	 8fkuicFalaGy8ysUk10YfWqO/7iv/H/0nJut1DruaQeL8Zj/eb3vmvOEKYIcdKTru1eNM
	 2cEVc0msLM+SisQJ2qXSvLj1fbZtPugXsngFAW7WdhchbUONqPQRWEpJC2yO/eSOskqKv
	 tdw2ZM0A+UqgyCy+1M7l3IFN1u1/P35nPFtgbK2WCaGwxEzWCTqd1TJV1uz8TQx1xAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAflCNbT;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E346D606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 16:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E346D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAflCNbT
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso3160098a12.1
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 08:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746733; x=1797351533; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/RWYgphvCVaQv3AoZNnfg4ouMlw1aulB8XRfQLhq0s=;
        b=mAflCNbTaedqBp4NeIITW74RIRFlPZZnw4D+wgnsKcjVj0cEznwQGUxIRCg9VschBd
         NMrUQ4HR2PGhQn3Hlrlo9Fq+NBjaZo9QM7AHhHkDKgTwY49q0nfQJyujUx1SABAm72Gj
         MB2bhFCaCeUsrBcatyoB75cM5dfqIKY1RA3sxnJ+r+MZl/MdH4mSY+bsDH86itl2AKoS
         ZZNloGcxZ2gwVAmEQwCKYVEBSkzuyPYAzv81j+8mKRbqGEpaw/cIeRDljJ9UJ8IHLOgn
         4l6fk4LfmBVkx7ZpAulpuhElyk2u2J6c/EDa6GFjobQWo5mh4nv6Sl/0vvtc6kdkvimj
         VmAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746733; x=1797351533;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/RWYgphvCVaQv3AoZNnfg4ouMlw1aulB8XRfQLhq0s=;
        b=Oo9lljFJHnXnYRiDHSpgZmhQ6lzEFYwjGqtTgAsPCIRRUlOLCP9eKyBni8tkIvR9ZA
         7HupIwfR+byOaDvwPqvi33aLgXRpb4zVOsBdAz3O4CUQCCGACfuThf+QOjHRU9A0S5Sm
         PDEXads3xjWnE6Wa7awbwunwJx/mF5ynKdRwa42okX5znmRYtQq8rnXKEDFKzITpyMGA
         PDbH4E3wwUpuaF7gDBcEAhFzLmWLFcxl0IRC/jtT4ewRkSP5DhkHmc4IVJOXLu5JhNIx
         YiW3EjOfsNbWUCDu2wlrHR1ACIr2JSudyybzVeSZqY9FxP1s7YFrL/KpC625LPVAfGVV
         6xRQ==
X-Forwarded-Encrypted: i=1; AL+hErFbrfPvdkgbA24xyp3PWgf0XtLiCc6IIOr1CaV2nmWl0uxCvNfl0lXgkynzDGuhMc/lSF8z9IMOcvdCYw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8wqFnIrijYYuwXJitDZCglqJfhk84F1+Rg3JHs7t3JtaKKpcb+
	aQSaLnIEyX18HgUjUAVSC3V4SXg3HXm4bnXxbtu/UGuDTtnnjxgGjWm3
X-Gm-Gg: AZFdTZe1+dJ7BTt/a5SihxuHdpxPVjB1+tKNGnVdLr2h0qP+CjnqiqYgEEoR4e5Eyjv
	o7woBvF4mg1IWJfM/RVBPRqlhtpD8hj+TdSYymvK2vpoShA8VIwT0ladEI5z7NuvgtmGBv0ZRzw
	qm2fYzztNeu35EONbReQunGur8vyY4G3H/XWaplwf55o6KKqwcLObYfb0oUP0DcCpTfVWGvyBiP
	rAF6GmZIg5PIENl+ql87xRAWekc/hsaLH1lUqVcgPNJ6AOazR/MYmvuTp02KHfIVCQz0aOt83dK
	P2JVzgtA4NTH+S1dhJiTnuMrXG+5FHnPqFxC/EXb9PY3XMk870t97wSxzs2SnsnDJDQ/S+IMf8P
	0e+Cfbi4StO+blxaGFJrxnLzRU9SmlRwHc3ysEg/q0q/m2BI1P/C7MNSJqQD5vONH4y+RW/6qM2
	oEa5b22MgBGjnLSOJuFdVjkD+OrdZ1Z+TaFZirpkyWvRAmslTWhtOAnN8iBmuV1JfkYwMI2Zh7h
	OR4sHqO9+5tHLNP2yu3W7zJaMr+bhzyFBIT6HwJBzKk86aB0qYNJsVnvpd3zOmu2x6jifjkPraB
	eD8jSEyNW5M6xOOSOx/v7d35I9OVkek1edvWXzL7Hz8t3hw1CSpEYNRESYnxVzFVO8FUsiDpDU9
	NrCa+fWtP
X-Received: by 2002:a05:6a21:398e:b0:41c:416:58c with SMTP id adf61e73a8af0-41c04160702mr838350637.72.1796746733190;
        Tue, 08 Dec 2026 08:18:53 -0800 (PST)
Received: from ?IPV6:2409:40e2:16a:5f25:7670:e158:8f0e:4a44? ([2409:40e2:16a:5f25:7670:e158:8f0e:4a44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1625bf431sm2175215a12.17.2026.12.08.08.18.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:18:52 -0800 (PST)
Message-ID: <fa326479-caaa-438b-b931-b666283f4119@gmail.com>
Date: Tue, 8 Dec 2026 21:48:47 +0530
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
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: Radhey Kalra <radheykalra901@gmail.com>, alex22_7@hotmail.com,
 regressions@leemhuis.info, ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/8/26 9:21 PM, Radhey Kalra wrote:
> Thanks for testing, Slex. Given this, Sourav's tested series looks like
> a better fix than a revert, though I'm fine with whatever Ilpo and Hans
> prefer.
>
> The root cause is victus_s_powersource_event()'s 0x29 power-limit
> refresh (from 6e4ab59b8391, v6.14, only tested on 8C9C): boards whose
> firmware rejects it get stuck at ~400 MHz, and dcabd63cd12c only made
> 8A3D one more board exposed to it. The same symptom shows up on OMEN
> 15-en1xxx (88D2), where David Davies-Jones posted "[PATCH v2 1/2]
> platform/x86: hp-wmi: Allow boards to skip the power limit refresh"
> (<20261122234351.278694-2-david@exultantmonkey.co.uk>), so a per-board
> way to skip the refresh may be worth considering alongside Sourav's
> series.

So, i was considering V2 patch for wider fix as well and waiting for
review on V1, Considering it again what Radhey said it may be simpler to
introduce a flag in hp_wmi_feature_boards and setup_active_board_params
to act as wrapper and call on required boards.

>
> Sourav, when posting the next version please add Slex's Reported-by and
> Tested-by along with:
> Fixes: dcabd63cd12c ("platform/x86: hp-wmi: Add Victus 15-fb0xxx support")

Noted. I have the board as well, so i had removed tested-by for fan
patches upon ilpo's feedback will add it for power-limit failure patch.

Regards, Sourav

