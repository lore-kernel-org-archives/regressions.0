Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008287;
	b=yMvx1UMuLnYYHWQOBOjGEegg0hi0OEDtIxgu1uaYOy+ePU7E5I8pfsZW5RciZjLXioKc
	 avzrHKEzCRSu1ZvbuYmvexf9YXMrFvUP2wDPVR64mDJCRVPsI8wEyt0Xo1xvlOs0evT9S
	 8izcZbOk7NqFeXzMOrp/sYbVyobX9yu7FxT+i752EqiRR/GuQX6oJt/YN0LebB1+31Oss
	 k/PFSysgn0+znNhgr+L4qUkBqJn7qV4ab69r/8+N1PD2MlHit1FDOTwD20+mO0onR0sGZ
	 Dc8uUaW7umqPUn9irFjXYFHkAmCh0/sCe38YKZDlW4QEdBSvs703xFKC9DD6MnLIgow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
	b=jvjZavphf5MoF/Vg5rcdrMwaVAYvGKNJo6h20ZXoyaihY3m72Hu7w3gVvQTu97VP3O1f
	 mrZmt3LokAZAdGLIn94Nip6mJ5SN0vDN1T1SprPSjrwj8MwOnKx4AKo7th/ALV/9B2cEp
	 x9PeGwActiaU1lLP/2q8W3JzOOxmzGLu5bxVG3eCW/PLrReaa18mDEkNFE+YYaAzCgDAY
	 24ot8m2rLbMSEAVdAmiwvSrAREQ/FC+c3flIGLOcKievu4jVqSMQMf6Pn0OE8E9TxjGXt
	 urlqTUmAVD2YuKOj220xFKCvPW/GJIflMxmfwg+6ZTa7MJ+K9LZeqGXcXPlnzCuniyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CF5Av2jv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4439606A32E
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 16:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4439606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CF5Av2jv
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1230534a12.2
        for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 08:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008285; cv=none;
        d=google.com; s=arc-20260327;
        b=NGMCRol5QPs97e3vr1w+0xCq7ulplxzjmvyky2k6vXUCMdisGV/3a3dnvtPO885j/u
         QmzPIW0jaTP08hIkY7yXDZ+PgIp0i126xQKJxn/+35isrxp+VOysYSXrTM7Eq89OzcOV
         TLnoGfRhqEK0A7r3dJ5XaddKs7xtA2IMdBZ4rOI53yT89LPdyeo+gl9/XAivmbxIlV0d
         hQH3qLj19WBOcPMWVfpLzc0aAlB61RlPvxYFk8kwdbjNeKc5RFRvfvI+12t5Z4m5B+Be
         b4Rv3hZcilIvvxxqa+nK/LQldwMekpDUtcPS7W51VY8BJNUIOi7dFqkVCOhOm3lQg7v4
         ZHlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        fh=Vv1q3yn1KZB13jQv6K7Ioo4XpQ0lxsVL36aLtPmtF7E=;
        b=fc3KjDfzEf73XZCN9wG56O6MxgUgux6iPoVTRoy/9pOOSJWYpeaMGwWk88X7s0ANUo
         sVR3lByZITArHW8H8ylNECPET+kaqiNUOhB6wCFjkD+0lVE9ERG9mKybdS2/eTTDanVB
         G4KMXIbq6zmDmu6n6lByFmMKna10RgXZfclVfEZRiONSvk4pCwwVOfVYTyy7Xo3vorPx
         hU/L32+AEQMiarLbCsV9qip5yoII9hRW1CNLyWbAJ2jybXKRhMnAqCBObT+V/n9X3kva
         DsylQy45xiPpj/rWVP4BFm6Tvj/pnjWYI819F5xe2NpMbUfQBwOvPXvCc6EhE0HnVXz9
         xs2Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008285; x=1797613085; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        b=CF5Av2jvD+qnkCDOWYOSji2Hg+vAffqmL7QIreZleOMwTJ7nWF4EPMt0O6fZhlb5qF
         jvO9X5Eogb2GesGAFfzOjwgZBQRLzsxwakTP50GOoiWrXOmFYCm5Tr9CMujfQlXttWNh
         O8+PD9z+nFyXNFrcx/i59he3YzQkTY3+wCkU/+D+ugz+zrBYgPOJljd0D1lM63dgWqjQ
         CxaNLy0gcXQ3SWpYCf3pJGwOrFQKlFoVKAId7IGz9//UeE2uBRQ4B+OLLyFJMnG38ICH
         X7t5UO2g3CAyP7XgL16JqrKBSkoN5dSE0400WrFcd8BjBflFaIbDnEMPau6gJvQn1Nc6
         iXXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008285; x=1797613085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HuJnN3PBw9kRJsiIHpaN5qnnJ3AhGb3UM6yxXBi3JMI=;
        b=Kngf96Nk0Z0Kew28Mvr4HrbJR84fVfGDRqNHVtk4wdE/gjcu99eo3Tr9PUeeu90H9o
         jwf5PZgWpqkIPYrJZODbcg6TDXGwtFsRvB95GSIeJBG5MAAgCutiINP2qTlHplQH3Tzx
         gHkw1K6dWfVLkRSM4VQ9TvYMl4LyAzW/pu+baBk353AAnAyYwEvI05Mzh4j1jYXHk7OI
         sWsGNELEYXsiLGK4iPniNSpjJYJQKq0+o34h5bn4dCr97bdh4lpaSjo7n4kRhhoT94jg
         LYy2O1yevIGhQjX7cwQtOIWhsS8d8EL1gCpVch2qXYrNCIJoIAYzl/uGkvtJWYJPrmyY
         w+0A==
X-Forwarded-Encrypted: i=1; AL+hErHG6DwofZ1FKARQ0CVCxYNHlOrzT4xU9DCDQF7+CDMZBpYvYLZSGmOhOTqxjHV02FuQSy5J9lK9e+kKMg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHYXa1X2/U4JA1oe7q8C/08719KxazYiMYUMXLvUAoKDD6PRXFx
	gpsZP+n4TdRvTTmhMSFBv/z4EJQXtFxE9GPZA8tmmbrIBe7FNHLKjOwftC/Xc0Ote/PuayCFfGv
	f/IC46jgd7kJ2v1OkTHMfQ/lAZ5Bf4tQ=
X-Gm-Gg: AZFdTZe6jr8SpvagUyJ8yzX7vUB2ZRexSZmOyJ/cAxF9L7xgWNL5bqwEA7/9QVZJkDV
	nlP98BC3D1Ii0s1SMY7f/hVZOvLevLawxHA4cdCkdGh+BpABPMb5bxu20vtJ00QyMlUwhhLvVWS
	XK7Gyq7ReP+yhst9CfakmdKOSbJY5ulZ2q+0qDt7BAalQ3c7rnBct1lA5CB7jTgRkwHpqG4J/sC
	sJM7XaNH0fPdMAUil3gL1ysAKWYUywnf34Jg8QIdur+eiHzxATL0+7bPGgQkgcfwCbV+8PeMSTX
	fk/tprG9YE7le4OPm9xgIMRePULnGE1/cX8JuJOVPj7CmxQK5Z1MBixrQh6JnAmlBR45j9nWWd5
	PAIytheTQozfQxSFWmr9/fNk81pcm1B8M+YELwBIIV4UIsM+xEzXQBtfyzNjbR1iYHB7dvyxTmm
	8lN9cQPC7qcwMxQZY=
X-Received: by 2002:aa7:db5a:0:b0:6ba:6667:a330 with SMTP id
 4fb4d7f45d1cf-6c16c7bde14mr1597258a12.30.1797008284972; Fri, 11 Dec 2026
 08:58:04 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com> <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com> <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com> <axZ9L7RaWLgN6yt8@ashevche-desk.local>
 <179675379010.7778.4448134525128150564@gmail.com> <axhU0upicWj833pC@ashevche-desk.local>
 <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com> <axvt1Omu2s-thviH@ashevche-desk.local>
In-Reply-To: <axvt1Omu2s-thviH@ashevche-desk.local>
From: Javier MV <javiermv@gmail.com>
Date: Fri, 11 Dec 2026 13:57:27 -0300
X-Gm-Features: Aa3M54pJP7aQ8d3pfN4tJVfeXTpnuL0-dagkXkmBDVYDkuhOKPQYdBlpR_CK3-g
Message-ID: <CAG6q6aXzyYWfUnO_oQCfai1Ch6UGHBgVGUKe43aV7kQ7pc25+A@mail.gmail.com>
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	dmaengine@vger.kernel.org, regressions@lists.linux.dev, vkoul@kernel.org, 
	linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 02:34:28PM +0200, Andy Shevchenko wrote:
> While I'm still thinking on a better approach, can you test this one
> https://lore.kernel.org/r/20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com
> and tell if it anyhow helps in your case (it sounds familiar, but the
> case there is slightly different, I would like to sort out if these
> are for the same root cause)?

It doesn't help here, and it doesn't look like the same root cause.

I tested v1 on vanilla 7.3.8, without my local workaround. Times are in
seconds since boot:

  boot  patch  pinctrl probed  LPSS probed  IRQ 27 disabled
  1     no     2.921           1.023        2.518
  2     v1     2.789           1.059        2.741
  3     v1     0.947           1.095        2.779

In boot 2 the line was already disabled when the patched code ran, so
it doesn't say much. For boot 3 I put pinctrl_tigerlake in the
initramfs and blacklisted i2c_hid_acpi, so the patch masked the pad
interrupts before LPSS requested IRQ 27, and nothing reconfigured the
touchpad's pad afterwards. IRQ 27 was still disabled, after about
100,000 interrupts, while IRQ 14 (INTC1055) had none. Pad 82 still read
0x80100102 at the end.

In Timur's case the pad interrupt arrives through the GPIO controller,
where GPI_IE masks it. In mine, GPIROUTIOXAPIC is set and it goes
straight to the IO-APIC, so GPI_IE makes no difference.

I have the build set up, so I can test other patches. I can also send
the full dmesg of any of these boots.

--
Javier MV
