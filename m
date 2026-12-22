Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935926;
	b=AxfXpnJlG5DyyoGmBJjNBvUYJm/InqAERoMsOTLHeq2gg0gSzYGs2qfqnNArLmOd6btg
	 un4YFj5u/fG8vVUrPLBFGwTfqypGYgByK+fnXSm0bMKkhSfmRsodLRlSu+wwSdIHoS9Sf
	 QUCjlxuVilIhbPWFaFslrG+gwNFKE9VjXCSzJJ23/1anQOxHJkyB9hD9+KNnz8+3LfWMr
	 SLBzHs3ugbew7AjAT72guZF/yUENlRUS5oCkaP1zoRE+4xjMvukax0uhV+sl+7kV8kXCo
	 vKbLL4qJCVEDvH5TvG+Nca40qW3e7P0fVcMRMXQzhpXOIHQTcbLBpKeDN7CvQFPAyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:From:Subject:
	 To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CWnJIUwOcqO46O9ND8eGfzdYB4B+VU/2H1WFO/bMfhw=;
	b=0ZMYiLemf9i6Gym3bVGexUf61REgjqLpJ25hTbJsAqArM5nO3kOcwQUb/Cf/PJRwOPnL
	 VkyR2OWsT0JZ8R8kjqhx/o3lpbFk4oO6vQHvZImQZTO1JdmNBOUXUo3hhg9NXt/lBjZg7
	 hlD2QVFX5qFFmMub/yjisOmNOoO/SA8+hB7t7LXiB7fLSq3pNACzbLuIPUapxHGI7vpRy
	 ILmiDUFdUKppCwTaOr3vV/avhHyZprnVQfZk/bi2/fPZSQ85u4YeiisOjjq5K7dPCl2t1
	 C4va0vZPBVyUaOPkMVWRxC72+0dhpRkaUMtUb7bwsYzvW1XkD/iHg84oR5vGxaRXV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gdfc475n;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B72A606A336
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 10:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B72A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gdfc475n
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso457482a12.2
        for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 02:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935926; x=1798540726; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CWnJIUwOcqO46O9ND8eGfzdYB4B+VU/2H1WFO/bMfhw=;
        b=Gdfc475nrr3ny+4scfmlHPqwAV69B3qXKZPqZye01BOc1W2nR4b44bisRKhpOqDER+
         3u3p4bfym1gMkee49ZlCmokBAPo6TrjVJWcGMFAMEQM8q+jhp3u4uN42O3GB4VNEQ90o
         NlHUAPtNlazKjfkdXV91Ug39YJCvuoeSU1LuxGi521SsYMOtOqsWBujdAEecDEPhbW9U
         IZ/QiCEmG1wKmr3jTpcM2VElt1U66YFFNxPupPHxj5jQrCVZATyTMn0SytzMao2VvAm/
         IKVdvhLGZrZn1WAjlrYc6C9I7gLaXb4WMySye8MqO8fCwEv+qBxhwMPUHEC8K8W4ckzc
         JR+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935926; x=1798540726;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWnJIUwOcqO46O9ND8eGfzdYB4B+VU/2H1WFO/bMfhw=;
        b=ItcoIr1bsQ/CW5TgAZHJ6WbHWLqdu9emt1YGM0hG69hbjbN3QPySH889BZ+NGWjVjT
         gLi+sNBFsTidb3YLNILUDE6n/mrOBnxabsl6cZXniK8ySuU2S4G7QhMktJzya8JDWO0+
         HgsFy9vSBr+LHK3i8XHjhS05PR417WqrDkVu78v4AyIAigqq1ZKjU59+V3Tg+75aaQvr
         YW/dycswsTMXGnDtSIkw+r/iQ89wOBWz+bnRvRUFeL5YvEZ8IB3xABMmlHWUQ9VpsLBM
         OQV/qHVb7OZ41HXvSmwf75+ivlby/yXeedQvT7Tb03bdzvck0dA11SWaCCYU6oG0917x
         JahQ==
X-Forwarded-Encrypted: i=1; AL+hErE3yjL3Fb3NPG7BCh9qlXHS7ExM5j9BxEXSNSz9yKRlZMBD4R+Q8qcZENrRa2155p9wR2tjICUY41G1qQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHnXGR2O6MxMGWu1siQN8T7c3tSRQ9L9mT4IODuuTozd1p10kx5
	b3IT4v0MgH0CXMfxgoQocfZU9kk0XxKQyMvUdQmsONOxw8WKQ63XyAwt
X-Gm-Gg: AZFdTZeL8RHzmZNVjY/hpxH76mr8wFOosfOqhIv5Yq/eyvyDIQ3s/urjYCNpW0OlW+L
	r4tLKumO9dlQZ2BJq4zw6GFC06wnMuM2dp/6HLcKOMfkmKo6ncZ/7Tm18t51japYRuOGMFiGLZu
	XfY9OGYY8B6+ZVQ11FKsBu/g08Br3f0ZQxM1wRzEBaj++dajArj50n3yTr0Dwc632LPVsFzcSeN
	Hkar8KlrFSZ7STBh49MnmAvj3NPM6HvcNONRvKlX5bI5HWidmWN8draDng0hCMr1l+53/6Woh1y
	AfK7EGYGvN2J5dzS9F7o+Wnl4MMcxBbTVazDaWkMsAKBvpICwpqko4fzLxytki9UniMoJUXABUz
	trDm37IFFKx+qdFQLtAH/3XC7Dg0+QvOJybli3O8KtZPGoFEiZ3wVhJwoAQkMbh2NMjhAbt+juG
	GtfElymZV2xE9fpb846p2wXrCN/K3n/yoSwCBTFgVyTMCoDaD2t9xoKWYAALYjtY5S1NktKBL2s
	xHofQyZAfH6Feo5yL2Hpcu0IwfV4YnO1UcNqXwG7rjRCWrCM1gBiTQaJu1MzucinaVthPC6Em9n
	OAucw7QNbq90YzFRBhCaLSOjoszrY2rWO5rNIRLtLQ/Bsvadu1uOD5pQPL/bYmO8lnvOTfk23f1
	a1i03+HyvhYwWpApBH/AyYChyqazfOQ==
X-Received: by 2002:a05:6a21:8281:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-430dffc7450mr1722371637.51.1797935925616;
        Tue, 22 Dec 2026 02:38:45 -0800 (PST)
Received: from ?IPV6:2409:40e2:100a:4791:d8cd:8142:feb:5e2f? ([2409:40e2:100a:4791:d8cd:8142:feb:5e2f])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm8492748a12.23.2026.12.22.02.38.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:38:45 -0800 (PST)
Message-ID: <12d4f7f1-3954-4403-bba0-6bb45dbcf120@gmail.com>
Date: Tue, 22 Dec 2026 16:08:38 +0530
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
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
Subject: [REGRESSION] drm/amd/display: brightness control broken on BOE 0x094D
 (HP Victus 15-fb0xxx (8A3D)), since 7.3-rc1 (CACP)
To: Chenyu Chen <chen-yu.chen@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <linux@leemhuis.info>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>, Aadhavan Pazhani <advnpzn@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

backlight brightness control on my HP Victus 15-fb0xxx (AMD Cezanne,
eDP panel BOE 0x094D) stopped working starting in Linux 7.3-rc1 and
remains broken in Linux 7.4.0. It was working fine on tested 7.2.13 kernel.

Current issues seem to be,

 - /sys/class/backlight/amdgpu_bl0/max_brightness is exposed as 512000
(Aux mode) instead of PWM range, and actual_brightness reads a bogus
value (860806595).

- Also seems to be not responding to any curve writes, setting
amdgpu.backlight=0 also not working that required on 7.0.x or below
kernels (as i only used those before moving to 7.2.13 kernel that seems
to mitigate all issues)

this commit '7b0cc3085216' ("drm/amd/display: Enable CACP on Linux")
seems to be the cause merged in 7.3-rc1

- This makes any panel with dpcd_sink_ext_caps.bits.oled=1 set as panel
type oled in the amdgpu_dm_set_set_panel_type() function, which enables
the AMD_CACP_SUPPORT making it skip LCD type check and fail to CACP
feature support check and returns false as panel is not type MINILED
inside function another check causing this issue (correct me if i'm wrong).

From initial investigation i think it also affects other boards like
mine. I also tested a fix posted recently and it seems to fix it completely.

- Fix:
https://lore.kernel.org/amd-gfx/20261222-boe094d-backlight-v1-1-df358bca0677@proton.me/#r

Tested-by: Sourav Nayak <nonameblank007@gmail.com>

tested with 7.4.0 released kernel with HP Victus 15-fb0xxx (8A3D).

If possible can this fix be merged for 7.5 as a regression fix? and from
looking at code merged in 7.3-rc1 could adding a fallback to PWM be
better than setting false for brightness control support?.

Regards,
Sourav

