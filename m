Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753914;
	b=WsoEKkWjqvLGYejmdRlsgQo5Njc170tik4UIYfH8Pwu8p/H+oQMDZTtdkPHC+LdZXh5A
	 hY7xTLfB7reDTjFXWTeRR+A+0YqEcm57Z530n50H0FO9LoELAVt29yilux8HhEqotweYB
	 BZw5Fne1JeQNxXB7JD/yBgBFIHbqznT+80MrrutlKokfJkgA/wA36VfXxu65bzLaNkZeS
	 3xUnKqmvk5p2x2fdVPFdnU5bTcy4d235QySVpk2XaAFkYIVNOiwQGnD9/U4PdpoWq65iz
	 NW0nD+pkFq9qSOjs9hPJxgvR3By92tibLv7SUhGKMOsVDHRtpe4diCvr12PsyUm35DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
	b=xXl+z1nedFH3aQnJSQccWBz44uPRFTF/XJxpYFP8Bdv9aCqtxE3+Xu28ZJfewe77BfNj
	 TA8e+vPC5oTK9SBLB1/zh0hnSwU16VhW8Z+yg4yKWbmS40UtBXRCbkF7z538vabpjrfb+
	 4BqchUq/MApNdlvmxd4xvttucIhuFnPriKaXTZmwtfylHNVaj03GLXC2qnw2fHg7CAprc
	 +n+CxsqAGJAwcwZOrGZ61IZu7Eo0+vEgmILipm/PmxXmKKYV/HmoHviHjVC7Yy7lSgjTq
	 upXvUML0mVLhoqDR44APz9N/pkSE3dIggV9FYWk68iVn6sN8OaStozYHUbAaru1Xbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zd6i9E5X;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8B1606A32D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 18:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A8B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zd6i9E5X
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b6b22be970so55681b3a.1
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 10:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753913; x=1797358713; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
        b=zd6i9E5XwGOq8wtCUfUnYUaKOKUA378hDrw/q3W2Ohl1TSv2QVqg9t7BlKbxI2h8eU
         SSR+31vsVfrmOolCCsxOyLEWqMGCKkUh+B1p7nLNGQGJ6S1s/zh9eQlNHaM3bVDWpI93
         OQLjw0Mtf9KnH6HLMEser9vnPHPT2hP+TSDIPKU0VAY05QK7cme+3XgpOhX4O92glJgc
         FH4Ez1Ne2O2AXHIBcbWr3zSrQrQHrsNWVr8ejVF5zdmZmAgDf32Q+iyziRgSJfkGLm9B
         sL69sAfdrkn8c8S2iCIGGtUT76+7t3NpzhSyP6ptFCEqyJ/ms48tSYeUMYb52p/yNDN7
         DA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753913; x=1797358713;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yp5E0om0urD2ApjNKrS/+mNFncSv8N4/2hyCE/8XeA=;
        b=Tk1ah/jU6XCCIBLeckrNJkPCzJjNRTygiBMxwaebwRWBSHcfP2/ZbhVLOecDElyiS5
         K5ENZKhckVWHQjtcKXIR54oh7PbZZfe18jgSUN15JPtaVvICFpP2dcMCWKuXfLxidz35
         S7Fnk0g7aa9zqzew/TvhHjCYeZo5N+UdNfQbJfLHkEGkWrcshVtKq2RseXdXH/twRfCD
         lmJHV1CvSyj2C+PqkqhqzHMrvbXfe1UwSn23+4XCxQcsBYfD0vozydiK+z+yk9uwfWyf
         YPWs9XqVxOOFR4Pc1cHPxvaT28IfooyQudjK1n/ZdzfHX0AOJYM6aWK475s4F6bhtbYm
         5xdg==
X-Forwarded-Encrypted: i=1; AL+hErFJrl8GKVhMQ2NqFcEHlhMyl0zz8ev4AB7rn+iAuQED97/Pja+Ro9JvES40GF1tG56sjHkE3h7pHxh+Rg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHGiYvj5yG9cPRPp5rGFHgOXJDSh/qponaRmt3q+dHn7j4UX09g
	K2WSpZ6owsuKOJBf9eXOjrhY+xF5ArajGQthEaJeh3HN2wuCN9o1Ilia
X-Gm-Gg: AZFdTZcUit4QAbZVZKY0Z2REYtmD2ft8CxuqL6WHpCi5t+Oc5cu9Q5im/dQzQw/nwM6
	KYf9Fec4zC2gULXoU4IoM7h+QU6rdgVitqrLcZvGA2Gdufr6NOJfi6Z9M6TqIadeQocqHjrlLez
	Co+7QTTWIWUkV9lVDrO0QU/ZGAXtZCpxjSyMel/ECs53dOE0DVQyMLXV2N04fkqC0/2ddmUpZDT
	9Kf7eXUc/MFuvlE3q0fmQjs7UrNhtLC8vTxos6sBU22p+9q7P8kKA+fkAdh9fqbDhlIUNd6Kt4r
	FjS90Y/BYtz0gs6d1RjcM85fWdYcQf+wihzApEp7gggI0ilpo0AzMVy0PHGyXml5ZhVD7RT8IDA
	IzzxDclN16P2AkQGlW/Zs3GGyd7rT2212T8OUAgQ4k8aimzmXk49JY/rajDtMrswGHi4kgT8pD0
	xXy0CWt2f4xx6ThRWddK+YUrI7GPq4vP2oUAdNBN4kf/oS9p2I95ZtvOCFFITbuDt8niNxesCMj
	p7sYOgU8yKM8vMQ6rB+pPZ9HzjytCr9UdWNbv1R10lmEbqFxeNokjkTkb5RCZGsQKqAG8S3UP3n
	RGwcPWJgQCvBiB9AYQySOJAEdbiastSJRVv92eqZbFxTZdfLnr5ne5yU198=
X-Received: by 2002:a17:90b:6cf:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b86f6f7d82mr397909a91.29.1796753913215;
        Tue, 08 Dec 2026 10:18:33 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8703a6915sm277046a91.2.2026.12.08.10.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:18:32 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>,
 Mika Westerberg <mika.westerberg@linux.intel.com>, dmaengine@vger.kernel.org,
 regressions@lists.linux.dev, vkoul@kernel.org, linux-i2c@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
Date: Tue, 08 Dec 2026 15:16:30 -0300
Message-ID: <179675379010.7778.4448134525128150564@gmail.com>
In-Reply-To: <axZ9L7RaWLgN6yt8@ashevche-desk.local>
References: <20260204123107.GN2275908@black.igk.intel.com>
 <5ed53c66-69e9-45e1-9b89-e3d555ff412c@app.fastmail.com>
 <aYNHeqYYa9ixrksM@smile.fi.intel.com>
 <e7a0d992-ed5c-4435-b567-e0b873360a48@app.fastmail.com>
 <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 11:32:31AM +0200, Andy Shevchenko wrote:
> On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> > Two things I couldn't verify, in case someone knows or can find out:
> > whether the ITSS inverts IRQ 27, which would make the idle line read
> > as asserted, and whether the firmware routes pad 82 to the IO-APIC on
> > purpose.
>
> You can add apic=debug to the kernel command line and check the flags.

Thanks, I did:

  IOAPIC[0]: Preconfigured routing entry (2-27 -> IRQ 27 Level:1 ActiveLow:1)

The IO-APIC treats a low line 27 as asserted. With RXINV = 0 on pad 82
and the touchpad's line idle high, the line can only read as asserted
if the ITSS inverts it, so that step is consistent, even though I still
can't read the ITSS bit itself.

> A missed one:
>
>  - Push OEM to fix the BIOS (unrealistic, I think)

I gave it a try anyway. So far I know of three Lenovo product lines
with this storm on IRQ 27, each with its own BIOS:

  - ThinkBook 14 G4 IAP (21DH), BIOS JFCN51WW, Alder Lake-P, FocalTech
  - IdeaPad Slim 5 16IRU9 (83FW), BIOS PFCN14WW, Raptor Lake, ELAN
    (correctmost's)
  - XiaoXin 14 IAH8 (83BF), BIOS LACN42WW, Alder Lake-P, ELAN
    (runzi.wang's report in this thread, 2026-06-27)

The changelogs of the later releases (up to JFCN51WW, PFCN19WW and
LACN44WW) don't mention the touchpad, I2C or GPIO. I asked Lenovo on
their forum to clear GPIROUTIOXAPIC on the touchpad's interrupt pad,
and asked affected users to post their model and BIOS version there:

https://forums.lenovo.com/t5/Other-Linux-Discussions/I2C-touchpad-fails-on-Linux-irq-27-nobody-cared/m-p/10056794

runzi.wang reported that acpi_osi=Linux fixes it on the XiaoXin. On
the ThinkBook it changes nothing: pad 82 still reads 0x80100102 at boot
and IRQ 27 is still disabled.

> >   - The same, limited by DMI to affected models, if a general change is
> >     too risky.
>
> Maybe. But it's already quite a long list of the machines and in some
> cases the IOxAPIC RTE is not #27.

If Lenovo doesn't act, would a DMI quirk be acceptable as a stopgap? If
so, where would you want it, and what data per machine should I collect
from the people who report?

One caveat on any fix in pinctrl-intel at probe time: on Arch-based
distributions pinctrl_tigerlake is a module loaded from disk. In my
failing boot it probed at 2.917 s and IRQ 27 was disabled at 2.980 s,
so the routing would be cleared only ~60 ms before the line is
disabled. It would only beat the storm reliably with the pinctrl driver
in the initramfs or built in.

Thanks,
Javier MV
