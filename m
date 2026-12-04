Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398134;
	b=TnCOTo1bz1rJB0OTq/e7+cROpMr4tm/xkCAj3bLzkeGXUdfWfqcPrUf9ss912Z6X3Akd
	 zKbaJAuqs9xouFVPpWrjKeXKwnDd+T2NW+UaZ8a86WHptCj3hSfqNr/FLjzZbOvbv0WXa
	 h+BOtcNFF4bofabzmzhjqqbPW/vgWdXQCpys941g/+HhtfEPWOuMMgfPuo8a/2jF67VF4
	 JUKYbICDUIC/0LUcT8y3Na6kb0fVkvUEXIeg10FMkK4RzimyKN6SjQ75NXgakrMr9NR7u
	 SnA/Ous2moLBGXawc1oKaP5BaDsZcNkYPOUeV5wd5mH93Mqh7EMdSyru+S552ewmAeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QNEsynuQDH04POZfVU7tNMhcRptx91w/Oak8ouJcOVU=;
	b=XfwtqSsoUnoDgDYGkNwfN14QJDag+2Mn6AXx6emzxI4tglEdkGDcvMC+Dpm4XfWIfpwl
	 +UVx+SmX53IpiNNr2UHL+UpJUEU4wFiNE4A/Z1kG5YPJsARUK+B/PpxfwFbSJS8QOqbhZ
	 A6/PA0y3NQt2qUsk6+Lt0Q4m1zPk9fKV4kjh49kum857Z5+su+i2sLL4F80xF8nJ/7U5V
	 +Llhl8anjVrhBAPBz9Ir0k98wk+dVtDlEJcRRl/JmHdnGPGAN0vup2wWaj5Jzsq0BSk2m
	 Ar+lY4VzwRyWrpR+gbFTu/oy2ojohu63TfIHqtWJI72srao3XKXrEICs9jLHzJKVh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFIowEi+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F65606A322
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 15:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFIowEi+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so7478545e9.0
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 07:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398133; x=1797002933; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QNEsynuQDH04POZfVU7tNMhcRptx91w/Oak8ouJcOVU=;
        b=yFIowEi+Cc1iHu+RBHmDBWBD6i9fl8xh9aOMuxE5BUV5IwIYkmcD0P+M5auJzsjX/v
         6CmV+0VCA1VY5I0sP9Y60Ri25+51ReEK1ENHy7IZ8rB40682Bpfsah9aTrDJ1CHAQ5PZ
         daW4KkYjwfH5vPzUapX7SjLWfRpWD+t3qPYTVe6vOL1BCmP/tgxK7D//Pz5Qz//c+nYY
         s3HbWquhRxiVOpOlzwBc/KSr+ZLRBdAztTkiLXfNnjbtyD88PM7EK0lnfJa5TH/GFwLv
         7Hu28Uj9AA7HORUkTnYs02ll9GZzqmy7OmnL84UxVzk5tLNeUP/h6eRq4LXwmrbI7z10
         6JEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398133; x=1797002933;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNEsynuQDH04POZfVU7tNMhcRptx91w/Oak8ouJcOVU=;
        b=Ovl3LknmLLu/xLdpH0BlP8qrm1jljHpqIwhHDfftLJXMR5ZM+kaHMmBzaT3O7s1zaX
         G7y3jHtuKrHrXaKbqU2/pu9ojoxsOyHqEnFqqQllrgDq+9SLlk1EpTh2sghsDwXZnfq/
         JaVZfZh2xdvwQxnRqnn8bEjcQQJHhetPSqU8kz8NlCcSUzffyRJ3kLmckyKr+XBrHHSP
         tXTzZT11lsXFvvg0MCo3N2WXmgfYf0fviGgVHnSCmBggLhwdRiGZzSA4mf9kq9IBAuUE
         HgBKxq39cRGUXp2FpTtJf9Ra11P2FOZ+DevePeQFUH5GL/8A9de8CanGTK279mu0k5GJ
         sgNg==
X-Forwarded-Encrypted: i=1; AL+hErF5fWnRJyvCAPavbswaiPR7VBvKi6Dg0Q/rg9gE69ErT6ifKsSiG460c4Uue/NLHZuE6gq3MTZaD2Qrxg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+A1ppwF0b1EhJayQq7Lt1OH/5bL8CuA4w9D21hQew6NO5WpKoF
	edSiRERQDLB2mNrLwpYD6Ihk7Kcb6MifSxa7MdIeedo9f/+81H9oXrjN
X-Gm-Gg: AZFdTZcFfFCzMPkt6t3gvLqo2N1lmQRuYES4qTqkJc7tJ4TxV0THUPHDMaG6dQJbq5E
	Mn970tGlgtIvR71Khsv4cKDKlwE1lUcpQ+KwRiMeRBSNtOBYP9Wy4mkhSRGLoZTFMgvnI/fDF/Z
	s2dfBYU4Q5VaEd0Q5+ltH+nGDSUv2PPpCUKcZMPYcUL9OybQU0mOyO4ElUbvnIDJuKktNKslemY
	zZn1p49pHSnrdyp2o0aOs3IvXFgh6ICtOMbMETyl34VSIws5utEAW4i5uSsdjanRIR+BLz8Ak7w
	gNyXTmC3XM0873ry+c8rhoBWGg2GPqGfknGTm5SLBioJuidWBRnj1p/1ctgv4Lh+R5+SpFulk8d
	QxRqiaHudDdcwSlHAZfdqDXj0iIVwFFeQDBLaQHPps859aNc1uobXQ0f36ef5u6VbtCoW6pt8YK
	0jP7/TN2UlnTlHMq4K2kGUIwPvH/LRT0XZdQcbZkvhyGn5tl1RgZyRyEad58lX9+1QbWgOetrOl
	H+djWFeEL5AzQkWDd2h+cjIWTNRoh3+eSjoLqnQGLT3BWJVVOHQC35rIT4uIqzc36opDexGwPFb
	WFdnsF3iIqXJoV2kZAEIThvi68/yNSkIDv8rdy51EDlUAuJu7lgK92Zpn04O2R0evyAsTCQotR4
	18vN+evk/xUFR637V0fLVyC27eeg=
X-Received: by 2002:a05:600c:4f4d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bbeb8f5d66mr56907225e9.31.1796398132538;
        Fri, 04 Dec 2026 07:28:52 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm5663010f8f.54.2026.12.04.07.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:28:52 -0800 (PST)
Date: Fri, 4 Dec 2026 16:28:51 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: Andrej Picej <andrej.picej@norik.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Francesco Dolcini <francesco@dolcini.it>, regressions@lists.linux.dev, tessolveupstream@gmail.com, 
	andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org, 
	Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se, jernej.skrabec@gmail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, marex@denx.de, valentin@compulab.co.il, 
	philippe.schenker@toradex.com, alexander.stein@ew.tq-group.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Teresa Remmet <t.remmet@phytec.de>, upstream@lists.phytec.de
Subject: Re: [PATCH v3 1/1] drm: bridge: ti-sn65dsi83: Fix DSI mode flags for
 stable LVDS output
Message-ID: <3upzghkw3iuxw4xxwdhoiwrb4kzcrtsoneqv5o52stl6u6nwfz@y5ozjdsjskh3>
References: <DMTXMG427D7Z.MVUAQQE9B08W@bootlin.com>
 <20261127124012.3664549-1-andrej.picej@norik.com>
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
In-Reply-To: <20261127124012.3664549-1-andrej.picej@norik.com>

On Fri, Nov 27, 2026 at 01:40:12PM +0100, Andrej Picej wrote:
> Hello Luca, Francesco, Ernest,
> 
> On Fri Nov 13, 2026 at 9:15 AM CET, Luca Ceresoli wrote:
> > I hoped to get better info from Ernest. The commit looks correct so chances
> > are that regression is caused but other bugs (incorrect timings, inaccurate
> > clocks, etc).
> 
> I see the same regression on another board, the PHYTEC phyBOARD-Polis
> i.MX8MM with the PEB-AV-10 adapter. This board also had a clock problem,
> but with that fixed, the display is clean without
> 4af021a97773 and glitches constantly with it. Details below, following
> your list.
> 
> > * accurate description of what hardware breaks, with pipeline components
> 
> i.MX8MM LCDIF (mxsfb) -> samsung-dsim (4 lanes, video burst mode) ->
> SN65DSI83 (single-link LVDS, LVDS clock taken from the DSI clock) ->
> EDT ETML1010G3DRA panel, DT overlay
> imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtso.
> 
> > * panel timings (or, better, panel datasheet URL with that info)
> 
> panel-simple edt_etml1010g3dra, typical values: 72.4 MHz, 1280x800,
> hfp 72, hbp 86, hsync 2, vfp 15, vbp 21, vsync 2.
> 
> > * exact kernel version (upstream kernel tag or SHA-1)
> 
> v7.4-rc2 (9d66f26fefac), and Frank Li's imx/fixes (acba37c2e2df, based
> on v7.4-rc1).
> 
> > * clocks used and measured on the lines
> 
> Clocks read from the registers, not measured on the lines:
> - LCDIF pixel clock: 72.375 MHz (video_pll1 144.75 MHz / 2, set by the
>   DT fix [1])
> - DSI: 434.4 Mbit/s per lane (samsung,burst-clock-frequency = <434400000>,
>   DSIM PLLCTRL 0x0155541F), so the SN65DSI83 runs its LVDS clock at
>   434.4 / 2 / 3 = 72.4 MHz
> 
> Without [1], the pixel clock is exactly 72.4 MHz, and the panel shows
> line glitches even with 4af021a97773 reverted (about 12 per minute).
> That is a separate, older problem of this board, which [1] fixes.
> 
> > * difference observed before/after the patch on the cables and in software
> 
>                          4af021a97773 applied   reverted
>   without [1]            constant glitches      ~12 glitches/min
>   with [1]               constant glitches      clean (50 display starts)
> 
> The glitch is a missing line for one frame. The SN65DSI83 does not
> report an error (register 0xE5 stays 0). In software, 4af021a97773
> changes the DSI mode flags from 0x2e3 to 0x283, and DSIM_CONFIG from
> 0x1670707F to 0x1610707F, so the HFP and HBP blanking packets are
> sent.
> 
> > * any other detail of your investigation
> 
> I think, but I'm not sure, that the HFP/HBP packets don't fit into the
> line time, because the DSI link runs at exactly 72.4 MHz * 24 / 4 =
> 434.4 Mbit/s per lane and has no headroom. As a quick test, a 724 Mbit/s
> link with the SN65DSI83 DSI clock divider changed to 5 by hand was clean
> with 4af021a97773 applied. That can't be set up properly without the DSI
> link-rate negotiation discussed for patch 2/2.
> 
> Unlike on Ernest's board, disabling burst mode does not help here: with
> patch 2/2 applied on top (DSIM_CONFIG 0x1210707F), the SN65DSI83
> reports CHA_SYNCH_ERR (0xE5 = 0x80) and the driver resets the pipe
> about once per second.
> 
> [1] https://lore.kernel.org/all/20261127093953.3541816-1-andrej.picej@norik.com/
> 
> Best regards,
> Andrej

Hi Andrej,
Hi Luca,

Thank you for your detailed report and investigation.

I finally did some more testing on my side as well, and without a revert
could not get past this issue, exept for hiding it with a longer HSYNC
period. I could of course increase HSYNC but in that case I would expect
other panels to be affected as well.

Therefore I sent a revert patch with all the details Luca asked for and
some more investigating:
https://lore.kernel.org/all/20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com/T/#u

I'm still not sure what the root cause is though.

Kind regards,
Ernest
