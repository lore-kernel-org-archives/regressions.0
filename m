Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331314;
	b=GwPa+o7McRUEsjaW7xRljis9oIgcO+YauRaFLsYAeE3lgBRBKVfY75Be7xhARr10js7v
	 d87hEU/isV+mI3+M01DWVflICmrOwsZ29pL+jrksH+0hxmUdWb42t+fxa1SE3VFMZz28R
	 jTvkF1M8hc2TQTy2/XIqtHO31d/roomU0ZYlj5Y80v7hR0i4FwIzMa9xYk/mbLlrcGlpd
	 m7Izw5Ju7RV/3hZR/ai/YPsx07+pUYrGbcvJtbWfpJ0wlNzextUY3hXKbs3Yu62tuw/o+
	 PbH1pBGSKx1DuR8IH9k0blzLXoMs+AZ47NwgiB3kookBMtH3pCtFzFXuuz591pyVBPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TjZRoejktZ9VUsRsCAgioLNA+941WmpbIx3Wyz0MAPU=;
	b=VESES7uJJBslgoj+FL9rYUr+g55HwwRIH/RIlzVG7m+6aEGT31GUfgVtQEA9In4CGgEy
	 7XN45xBJTv3wqW5SWMtCEUZgCd6R6k75SdPNUCjXQVHTSlBhuAJxTza7euZPCAdXNFlaz
	 jMW9huSXPCyx0+2e5LXSaOkVQUwYPAOTv9O+hfP2aky1SurMh8fpxPTdEveRtkNkj6nkV
	 yjGTVtiBrRXq22vU97MypA4QnrbHzkXkEgc8tAd7ITCUYvKvQLI31c+Lcy7aFmj9iiZav
	 F3McSnLlUKYr5ARf7w+0CPyjbz3zJNv37YGKYMscyekJtprYw7OPSYVRnPafG/CQx0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2ET5buD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82116606A687
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 20:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82116606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2ET5buD
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db6d4054eso278913d50.1
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 12:55:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796331313; cv=none;
        d=google.com; s=arc-20260327;
        b=bbm6vhy6vUjEPgZK+1tsGQRepRmxpFhS4+PgRtXx/dEWhsqZ5mqojkrNcVBJveRjMi
         TiawZAKPo5jjRG+82wgNS1YKLnJQrIHjXDGvYKjcU9H9HcjXoWkAugsBGDNLWP5AMrtP
         MzM71Perg2KPI3cLuW4IAla9m0w3jqSPznrLE6bawkswcgyEKczgO7wYvudN0a6qcaCr
         F9zQL0OJJJkFdUvLK6TKvaOcVDFmOqzS3SkA8KjAws6t1qOCNT+ZAmlgJsNH9h//0Qpa
         8baY5RR7LlFptYDQzjP/NhAezH4f/ytRHs3gxXgC+evh3CofAEzStuvaTo+5eUGCREhC
         /YNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TjZRoejktZ9VUsRsCAgioLNA+941WmpbIx3Wyz0MAPU=;
        fh=ycM6wlOzHvA9+wpdmE7WZs8TnxlO4LHknCBLvLpbSYA=;
        b=WgiGGZhGmPgsJXq8+QtYma/ny9Fe31p6E0AiiGJf5x5CZf/aocl9WY/Hy2Y41qF2yC
         paVNTn9pMAUoUrHb7g80R7hLY3o03tEUewBQ+k3riYkQ8Ohr2kyzr9CBLjEPydLDWYgI
         92pHPLVK6Pr+Om6UgYMxjCfgJLbeQNtbMWn9Vbl8ecI5m5h4eF6G2btT8wewV14dEAqm
         Lw3m4puDN1KpvnO7mcBmqnQoWOLfsTh1FKCUYBNIlylnD7C0kkNowXrIRa3YBS4IoZAB
         lEqX7Ce4piedoSvidvZLjLt008p+HzT+3mlwpm+N2Q5De3dlmey8l5kpi0luROaQ8X/T
         I6+g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796331313; x=1796936113; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjZRoejktZ9VUsRsCAgioLNA+941WmpbIx3Wyz0MAPU=;
        b=A2ET5buD7Gb2H/EOS7Ab+80Kee4I/ea56qDto3CxXhsaa4JhbmbBB7bMSHlucaz9LW
         svKYzXwBHhqIe/qR57R26WtiQ80KJcShuzWvqJmfx+tjuRP8odbZCZ6w67ClLy9iWLoU
         4vZ5rw2TeHc1yTrZawLizvja9qIgI+LgpTcfKuB1ID4TPEda9h1hfc6OTHCna+a++Yj6
         bgBrj+3Ppia9hsbQM0C4I2wNmYh31h5eY3XqINbQUPrVA+2Cjf2qzPrGQA7ycNMzQ7T5
         4R17pLWAooEOzkR1E2JL/IfrD+Y4bdTnii/zGAsC5VITBlygZ3Qhs7VvHiwrR961LUzP
         P9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331313; x=1796936113;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TjZRoejktZ9VUsRsCAgioLNA+941WmpbIx3Wyz0MAPU=;
        b=2kRPtYpWds3XnBczMQfCmFx+f+PJ0HI7Xvv0EvNPN2nuQmWhkThU0vvGmqGazND+YA
         X7O79wp6irFENgKEDcP5wlScoCmVZORf4gpuIBzcfUhQn7kLrPtNgKcLT9A+RgBsYxFh
         ieJfHlvnIrmShYtTNZcG2iKkY2p5dfRYpVWqOQm+GyOQwRxG42+7ffZRBqDwLDOAFiAT
         dRTP3ykypcploY6uJtXQgNvlF3W7xNlHlYiv9J78lj/gLCjXO/K/TOpv0qGbft/jSmwm
         22sSx+/RntdqOV/94lLd/ot2gMkBci55ndA29vp+P8wAS1u3wuuXzpbibyX+1XuQ+4jL
         BXQg==
X-Forwarded-Encrypted: i=1; AL+hErGNlFsHYMGqKLD5L4VvATPjYQdxXq4rO1yeDophp1U45WQl+nZI9Om/b3KWRGpK10R7V0PtitCWwBOUfg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/j+uKMu6Igzn42bJ2dPvwb+p4FPyGaGR3112ZRDQPXjaSc/u3q
	I3PTwViY2rUYOX2zCvX9BG2z3Bet1eMua77+/0Jmv22gyDzOxQMXB6m0HLOk3ZZ7L/Mef0bpV9k
	C0ZL/Tg+DK1i+IkwM8KAFCYVQBJiwW8Q=
X-Gm-Gg: AZFdTZe8QyXh626k3Nq6TCUSbWqBKciqnts7KN3DIEADC7Ru/PNEV2jO0l0RFrrtcFF
	B14XsPOcbZs/zYwK9HJypgxqTBRkR/kURifuw3JxQc8VONVwQQXQq8psKeEo/iz1L59VIGHX5Op
	2/RRzAjz4UgwvpsZoEdAxIoEyPI1UzzxHkPEsUAN6uURPAlSptG9T5uEw6MM4BDj6Fh4LYW0Svf
	C/sugRpUMeCoe0hsoLOHBFBI31QbY5fPfI+3pYlenhBT8UwHUZSJwFO59OMGQ5IwBXmmXJWBHyA
	gfHGHwwU6ADQa+OZmOXPeHcRlgXWTtr0sfqFUsebRcckqPalDoJZRZCbiA/bu/EEVZNBSbx1G/I
	uSsEuKWoLItBvZ146JF0qlMkbPZN5i0+uLLbqX8tLBJ+bOSzu08SeheLxLcSI5UWoC0OA
X-Received: by 2002:a05:690e:190d:b0:67d:b120:2ced with SMTP id
 956f58d0204a3-67df44590bemr23293955d50.84.1796331313401; Thu, 03 Dec 2026
 12:55:13 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <bug-222253-41252@https.bugzilla.kernel.org/> <CABhMZUVJjeNUwp_yT3kkyk1U+0MNw0_qF=RU39keKnypd9T2YQ@mail.gmail.com>
 <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
 <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com> <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org>
In-Reply-To: <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org>
From: Kameron Markham <kameron.markham@gmail.com>
Date: Thu, 3 Dec 2026 12:54:59 -0800
X-Gm-Features: Aa3M54qcBqnZMnm7aeJX20Wymc3HLni_qsRbAtKZYZbgVc24cXKDsWYRjvpt-dQ
Message-ID: <CACpBZmVZOZ8aP8GXTGbk2mNqPaL37wgviUHQ9n8WX5RRiGRasg@mail.gmail.com>
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
To: Mario Limonciello <superm1@kernel.org>
Cc: regressions@leemhuis.info, Linux PCI <linux-pci@vger.kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	regressions@lists.linux.dev, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, bjorn@helgaas.com
Content-Type: text/plain; charset="UTF-8"

On 12/3/26 11:22, Mario Limonciello wrote:
> Can you please test this branch?
>
> https://git.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git/log/?h=superm1/genoa-mess

Hi Mario,

Thanks. I tested it on the Dell R730 from bug 222253, with SR-IOV Global
Enable disabled in BIOS (the failing configuration). The machine boots in
legacy BIOS mode, so the E820/EFI part of the branch does not apply here.
All kernels were built from the same config and booted from PXE with the
serial console captured.

1. v7.4-rc2: the original issue exists. The second assignment pass moves
   the I350's root port window onto the hidden PCH thermal BAR, and the
   platform resets when igb probes:

  PCI: No. 2 try to assign unassigned res
  pci 0000:00:1c.4: bridge window [mem 0x91a00000-0x91bfffff]: releasing
  pci 0000:00:1c.4: bridge window [mem 0x92200000-0x924fffff]: assigned
  pci 0000:07:00.0: BAR 0 [mem 0x92200000-0x9227ffff]: assigned

2. superm1/genoa-mess (35c9c60ea8c1): it boots, igb comes up and the link
   is up. The second pass still runs, but the new edge placement puts the
   window at the other end of the free range:

  PCI: No. 2 try to assign unassigned res
  pci 0000:00:1c.4: bridge window [mem 0x91a00000-0x91bfffff]: releasing
  pci 0000:00:1c.4: bridge window [mem 0xc7c00000-0xc7efffff]: assigned
  pci 0000:07:00.0: BAR 0 [mem 0xc7e80000-0xc7efffff]: assigned

3. Not needed, since the branch boots.

One caveat: the branch avoids the conflict by placement, not by knowing
about the hidden range. Its debug output still evaluates 0x92200000 as
the first candidate for that window:

  pci 0000:00:1c.4: [mem 0x92200000-0x924fffff]: candidate 0 free
space size=35ae0000 natural_size=20000000 max_align=20000000
left_align=100000

The 4 KiB at 0x92200000 is decoded by the BIOS-hidden PCH thermal
function (D31:F6, TBARB at config 0x40), and nothing reserves it, so a
different layout could still put a BAR there. A small early PCI quirk
that unhides D31:F6 on Wellsburg, reads TBARB, hides it again and
reserves that range also boots on top of this branch:

  pci 0000:00:1f.0: reserved PCH thermal TBARB (BIOS-hidden) [mem
0x92200000-0x92200fff]

I can post it as an RFC if that would be useful.

Tested-by: Kameron Markham <kameron.markham@gmail.com>

Thanks,
Kameron

---
Note on tools: I used an AI assistant to help build the kernels, run the
boots and summarize the serial logs. I reviewed the logs quoted above
myself. Full logs are available on request or can be attached to bug 222253.
