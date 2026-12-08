Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745095;
	b=SZ65RZljz2KXEMQ1hY5EvXArHKyjinpEpuJodzLlvHvIm+zjGBwz0/H28G+qxjr4vv42
	 KGX7mn2U5SZVIPhKCQaUvK4diNo80G4ctikE2RG2uevBOpechSEjIkQZ+dobJOQacWln4
	 tMjbLl4IwdkzDhiufTmoWBeDX4d6M7fkhxUcCRDPnWkdRlv0USFuIReqEEC4svWkfqknr
	 OVObiePtYqt67fpVrQzj+DVNBYxZno478Alr/67k5F62yYudk3XdP7HMV97FggivOAKiF
	 yeFt2jnhGRjrXMjXuhQoOnu393RdD4ESaJriLaWGohdGkib4z7JZaVoX96eNilFfWJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=LUsB9Jevx+PRycdQWqt/r6qPQmu8262uvnfO1SD5E1c=;
	b=1JTE69DBH0O0P8EYA19lgQBJOvUU8bDrMap2m+VcCQAOs+IQ6ChmNV/rK+refYg7hha3
	 jsGS0va09Pcu+kQwru8iOeE0mTJZMmNYd815P7L85aben70MhpKbYPnCiEK+YAgQ/TuFk
	 nyzaj6PmT28zX2iofqGdGT5mOhDPajNd6LxYcWj+o8htHgBE8WZhm83PG8TmWIOEHuZud
	 G6saoqSTjtM6JTxBmN9uAUQVPK+3h759uAxjNMoOQ6z1esRwwUr7ASzJW/hKwCdiPN/uR
	 Apy6+J3K5M3gx4CMnrr1g0nP6NOqgqghQWwqGAtfWepGPZEbGjNHRQOQDchdi9WouXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaPNxPG2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F331D606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 15:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F331D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaPNxPG2
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so364918566b.1
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 07:51:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796745093; cv=none;
        d=google.com; s=arc-20260327;
        b=h5tOWW2g+X20wEOxTXcR007Y+Ux1cCab/bjENwLTQlUyGvpq7frQBz3sBZgrr5sS8T
         OKH+Gejf/cMgk4EZKCvRBbCG2KbvIbdqR0kW0dOcRQlGLVp28bCQRI6YRpOWe9HeioRX
         ydDPzHOVq4RLSxjRxRFNvD+64khC7Yfxvci0EkoRi8eM9BBluD1DUIKQeJJcqsF7X4j2
         ewgbC/y2P61NIpGy+y4mVKR4b6Bfz28VBcK8O+DDmPudYOg0xseaDYkIeHCi+3YPfC0K
         YlBDVq9b/mqHUVx2C/o5AmzyXKm1apB+WldJkonVP/F9okM317dvaaobu4P+Bym3bl2U
         zlzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=LUsB9Jevx+PRycdQWqt/r6qPQmu8262uvnfO1SD5E1c=;
        fh=1PjOjJytifX4v4hSsJpttpk1U5aQyLiERs+L0AmGUP8=;
        b=PODAaRJBruAhZ2mQvfPAiLhiA/rOH4WORFS6xZ5UWSBzovuHubRu0yHOuIpceIig46
         fftTEj7+b8PJxfxLxABBysiYEyDKsPiwT0se6dLYH3qzJKayvDwNPFi+YsVhsc9iAguZ
         0P5ldSz65W9PEBh2dMOL7LG0wwPWlXtFcY1zIM1jpzyRmhKEDhreAQ+TB3RJvtuGMWYc
         cK9GgOgMD3Bv6Xf/ldhCfV4G6x7IWz47D8detc2O4nCjGSO8KJkSF85abhcooVbUaGr0
         tQYMWXuYvm6UnRRNwsZBHf2EjmR22MedCmHAQfBcLPtyrgNYOLe8t8dzhLM66e6AiC9z
         eQ1w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745093; x=1797349893; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LUsB9Jevx+PRycdQWqt/r6qPQmu8262uvnfO1SD5E1c=;
        b=qaPNxPG2RdNAXn5gyzHFQXoUk5vOWIXKYVmmPnvj0PAilOJGayjDucZOYOa0Kn02eo
         z8CRpFqJa90csskPOpLJMJ2Kmgp7fYju9eHyQuyMV6BsQ5PML/U64ZQDRCmZPRGlD/9t
         3EZ/Aj3XX6KpQYhpBUPVu+8S7ADfz/AgNzDM4g3f4e3JHtuuvn4uqL0GHy3TFUm3F/zJ
         9afrsxlngIvbqF/vJszkYYDk+UadtqNZUt46Ze9iPnA4A4yNRFKaC/TLfgr7KXrr+uU1
         V2rOqIDzVh/uaY4ZhsdZ21VfLhZCNWMbhFV6bnFvK1EbY2hoiity9yBe+tf4+ROsO2mL
         hZxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745093; x=1797349893;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LUsB9Jevx+PRycdQWqt/r6qPQmu8262uvnfO1SD5E1c=;
        b=DrqYSjLg14XPuHJ9UL2RGNEmTybb4JFh2OW21QEswVm5sgWb4etXpmx0wGWfMfayRH
         D5b5kCJ2EXcTT0DIUL1o2ln/jbdusSfOPSN320sHOeeFin5QVhsC0tcF3Q5Y9feahO3J
         EvmgYIaY4NIhwqwyqfU1GTeI9hGbvjKfJVpM2kCaVdPeAGFtfzLFTLlmI42gIYpardEU
         NEwjP31mMmIV5WlMLr58TKxKJv7hm1z31Z99/LwUzw20PoqYGiJAoFOHApl3PdLX2gcR
         5SPPQpt8BiGRerwSu4VAwNE7QQ2VutQPos6i9nL59AY+wURKOEbMIi+eNu10v5iYUE4M
         Alaw==
X-Forwarded-Encrypted: i=1; AL+hErH6XQlmxE2hmw8280a+SQIm7ajbsIiuJP6hROchYmwMgjnZpTcLxpyx1twFWxqgrvDt/XKlBvHjAems7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z+ms8Yx/4shECV8xqiaF1ZVej8JYU7P1yfCxpT78kKNKDvfzT0O
	bnAFjBirNwyUISeP9pikHPhIseMxJSrjPPmcdccdxWizy6/oSCrSWkVzRED+O19w85oDcDezONm
	svKy2Mrd6PSkw37N39M90FtIvXtvriRM=
X-Gm-Gg: AZFdTZdsEIJ6T4T9o/i2yyq7nZ7thR25LmAgsDBJMkyjC0QP7GFNH/g7MaLXzT8xR/5
	SHATMErdbiXPF+MF5KG4cwAXUFPjfixUYe1DnzAAu2Oo+xkpBZs3dcPLRF5QyZF4X6Rb8/foGG2
	HRMQ0kPuBZY38ZIbw+pr9hoQs5ROO/+y1H6WPx46pXubVL/HSrWYH0i1KNogzaPpALKbr3T4GjU
	hI2C8guVGxSdJk54930UQ6OuUEGxE5QtPhi7i9FYhNrx6RBUbtOp1G5swyKAbQEtVq3w3ZG0tRW
	4LLFLsQOLgkjp+7Knjn6qH/ADY59Rg4q1hxW+I2Moy9uJSsLminzuJA6gIScF9XI64g6+l4kXTA
	uEXjOHYQ3pjQS5VSODhH0cUgFa5F9Qmn1NE6N55mazg6a+iku2G7W6iiLhD7kyH7tndfZJQaSkB
	yuTZg59PFtyrFZqQOm3UueCvcX2fsicqBRs16NZs6PbbbWOEXSJM+ZvZDTj3tdyfs5nw==
X-Received: by 2002:a17:907:d40e:b0:c55:8652:d129 with SMTP id
 a640c23a62f3a-c558652d633mr146474566b.17.1796745093233; Tue, 08 Dec 2026
 07:51:33 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 10:51:31 -0500
In-Reply-To: <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info> <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info> <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Radhey Kalra <radheykalra901@gmail.com>
Date: Tue, 8 Dec 2026 10:51:31 -0500
X-Gm-Features: Aa3M54oScb-_NnTf7Uw6WqX3BJ0Q-OcxfZe3UVmHFLqgI79dEXJK55FPmiwUgns
Message-ID: <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: alex22_7@hotmail.com, nonameblank007@gmail.com, regressions@leemhuis.info, 
	ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

[Resending as plain text; my previous mail had an HTML part and was
dropped by the lists. Sorry for the duplicate.]

On Tue, 8 Dec 2026 16:25:01 +0100, Slex wrote:
> So with the three patches the CPU is no longer stuck at 400 MHz on
> battery.

Thanks for testing, Slex. Given this, Sourav's tested series looks like
a better fix than a revert, though I'm fine with whatever Ilpo and Hans
prefer.

The root cause is victus_s_powersource_event()'s 0x29 power-limit
refresh (from 6e4ab59b8391, v6.14, only tested on 8C9C): boards whose
firmware rejects it get stuck at ~400 MHz, and dcabd63cd12c only made
8A3D one more board exposed to it. The same symptom shows up on OMEN
15-en1xxx (88D2), where David Davies-Jones posted "[PATCH v2 1/2]
platform/x86: hp-wmi: Allow boards to skip the power limit refresh"
(<20261122234351.278694-2-david@exultantmonkey.co.uk>), so a per-board
way to skip the refresh may be worth considering alongside Sourav's
series.

Sourav, when posting the next version please add Slex's Reported-by and
Tested-by along with:
Fixes: dcabd63cd12c ("platform/x86: hp-wmi: Add Victus 15-fb0xxx support")

It would also be good to check the low-power profile-after-load
behaviour Slex saw. My 8A3D runs on AC only so I can't test the battery
path, but I can review and test the series on AC.

Thanks,
Radhey
