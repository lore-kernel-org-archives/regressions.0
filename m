Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796758937;
	b=PZsrFxA4iPdcAHotHVXDg71pmlZ8Qm2qb0wGumnVpTYCbP0j+rc+f+fEd6NcAcsDMqQx
	 KIVd+R2Znpbhz2d63VWE7eMYtx+ZGLulVkEd8tsTIFXlTf3gas8yEtQHpgsvgy7w8WBle
	 Y0HT4ZbkxCtJ00CM+uBFKLXS0YHF4hNhA2CXHn3do/qSFRblgcnQGxUwXKu1OiSgEv+nB
	 My5AjUDzlnlRDozW76qOl9jKQ1xiC2BysET9c2bkC8IJVQGpwEJZtO2eoPs6AVwrnEOyL
	 g86YJE5SakxiWfxnZTqeIA6D1rkT/gjgkhUUB3n1SouAD8QnAfIUFmS+LPk916MsPhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
	b=JVcKdYI+9QG4MKI/WZKmrkL+M70n/fQu1bkYQYQbn9fH3F3OGOPl9+aHqy3qKvRNFTvV
	 8eV2+UQAF187O1ht6RSbunMXGxQKEASpbxHWX6WqQDFG8T8XaGeXMzS4ZtKgbY7NoJVyE
	 mr8Jh/nRbBUHuQnuuDco1aZTNPl38yUhL1u9XuhUBlu0ASNbIblr88B9i3nDonSanA6Lg
	 szBZ0yUnLHagD8KPnleFlvuUkDIB9DhzNhdO8Z/3XFjf7I4ad9zlolAyFEbgjL6CbfOPf
	 +wJ185jaggWEWchFrBqc1wvp80k7B4mMTFKqvicpk69eYHgXqbO/xEv6+bmpu3TWDmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYUxeus7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA57606A32D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 19:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYUxeus7
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so346851a12.0
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 11:42:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796758935; cv=none;
        d=google.com; s=arc-20260327;
        b=WKzOdJDOv3vZSFUkAT6UllIwdKt7mY5IFb07UmqbSRFYglgzGuuLSoDb4FwYXUaE9e
         b6n23wSTmPWtRWobbLwPmxsAZ9PFRfCGoYUqwxmznvsdlDaNYbD28Ljr41Camr41VTk0
         VtMRskQDwt57Q0gVpgWg68sIwSuNAaogIwH9w5q1fIGJOOG7GlIXsctW79OTnLOyRNnJ
         1JhrqBd1GbiXSaF41YO8lQn4CXGwQnTLNdaRrVrzqZZanAuNWiYVP1kt2OPcevE1E0lZ
         GN2+yIvzGHmJke85cmJ/UPMtHhCeBN6rxN8wLTu6n3AiS6aQWBUdGld8v2efDWB6Wovx
         B8cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        fh=MqWekhLw5Y2ROCXjAygPUuWibIILt6eiwZ6MB0iv42Y=;
        b=MbneBNbVLc/dHLRs+AupuT0Vqd1kVXSgk2ljwc25aVkYODdPuwMN+vIb5ztbvLv7B1
         HEZJUkoEOKBAo3ITe0ybqYjpGMgOWTrzTn07+cy3szzMeCpaL/DooiPjpCPVjwQfrqRK
         ZspX21oiigDLnbClHFyA9UMfQGXqMACdQJpcoZrtSAEZwhxStXQ0/ufBJgGtMeuJfstO
         78UO2FxHb5aRQbrov7YoiscqoHZlNNDeLuvK0IdQRskL+MCta5C4YPtQK9WMpXdA9jVv
         nL3hFs8IPP80dqJOc4Jn+nWykK8N5r1JlrYaJHjTH6mk7AxJR8D9L5dSikL5YRCmFgOb
         g8tw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758935; x=1797363735; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        b=hYUxeus72bMi2RTGjr89tSH1NHguFpVj6MBllmDHJPdeBW7r+Kdri6kToYYxXPh+y7
         8IUpekWyzqITdBMoelx9QmWkw3SEtNvPg7Ov4+P/IaTWxeSE6/fGMEHcPtLAR5z9mrYx
         BgEClfIgNthYAH3ZU35cKBameWmtXFgxoCXpuQMCXQJFQyUUB+4nLGwDUsDVyMdk7X9l
         dHZSMcH+uNPQzf9A8JwCLeIfnGJtbEFy1qjv9MhJCFRsYi79eGyyXu8TxyubJzSDEugM
         kLAmQovByvR/KhNSMpAJfbDJwGhhxMXmYdVQOysDE+9ev1Ft9FnlHJuzMLbO4RJ0VP/B
         2Xdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758935; x=1797363735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8UWdm/5wQbsBnfwUPx5T8xeLtcmAGQM8U69T8xkLWI=;
        b=mVHtSRH0f0qR8AZ6W2p2M9Xt8v3nZCSbxxsPR85mqdS2XtSTQkmFmah+rhgoo+W4mf
         GFCUREcbS4fjKLRf4XtkbHFNAMdMxtpbJ0W0rfGRPEqJjAZ9X6aYVYS83NiKH7j0hvGB
         2dYj0WRcKedxEnFzUVSP+5vzJSHCcYNkcqkPR1Ot2n9/Nke9+zfqvD28oYiqzJUjnnaF
         TQQctmAofvq/bJVQqriYUMx02uS6lfzTXfAahOz239Zgm0ZpqOT3esUGwOf4O9kV0z9N
         ej4F/PFLzsSxQyxE7BiesVrCmfF/1M057E5bNJYlk7spFRYS+Tor0/r28rTre1uKF47z
         VmQw==
X-Forwarded-Encrypted: i=1; AL+hErHTLEpJuOhBY7dlDKKYPLuAsf/7MtPTHNysCSt98PXo5IUzZ7vpIfBt9kcR2b/dEEn62yf+FsAv+t4wcQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaashFtsBIY6hAGdwiwP5AzezzA8NhhQ3xXPWj9P5NH+6NF5Hv
	eLpBl8BGjk5fNfQlXHqo9TkEtNZLzo5aU5G0RQp9boMWO/JgkK4GK7LN0f9e1dckcdu7qpHQxeI
	qTQIi8+i7goYAaEQJSaC9L5gfkMw8y0s=
X-Gm-Gg: AZFdTZd95xe/Tc4C3KiKLXxkNbOxrK/yhRbn9dYWIYJj8jCYVxAprhkCE59RgNrhPE8
	vHJzBZou3JHuv6z+KVlix3CvDRCrim4hqjharHkdMD/9640Um996Y58jNZfsd8VVBKe+dqeK8ew
	ONwuXh0dDbQRALqwLv4LCjF/MKJzSQFWv8uIvtXUeT9xOf3jLYXJQ7gV8AuB9Ka3aavvclTA/dV
	09BhIPDHOnxDNfoi4hxJF5iByNc7XlmIQWjBZoTpKkhTHQe6QbMebNlFsr43kh3QKlmIcu/6hU1
	KA2REXkqfLzyMPXNhqNVaNBbO0IV+qDw/5FdFr6uL2yRHsvuQ9sVnc9EiHo3+4CRLSya7Cg7Fhh
	+C039DxDNlVt+8aR3oQSXbM4LX93ixE1WLtuqf7EcNUnWuvNN8cImccyutS1yQtlL78ldKw==
X-Received: by 2002:a05:6402:e8b:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6be65de827fmr136258a12.8.1796758935010; Tue, 08 Dec 2026
 11:42:15 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <aYNHeqYYa9ixrksM@smile.fi.intel.com> <e7a0d992-ed5c-4435-b567-e0b873360a48@app.fastmail.com>
 <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com> <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com> <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com> <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local> <179675379010.7778.4448134525128150564@gmail.com>
 <axhU0upicWj833pC@ashevche-desk.local>
In-Reply-To: <axhU0upicWj833pC@ashevche-desk.local>
From: Javier MV <javiermv@gmail.com>
Date: Tue, 8 Dec 2026 16:41:38 -0300
X-Gm-Features: Aa3M54pvfyVowm7g93H4h500mf_BlQIBUskvhG93WM6W18_Fzbip12QNXl2FV0o
Message-ID: <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com>
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work when
 idma64 is present in initramfs
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: correctmost <cmlists@sent.com>, Mika Westerberg <mika.westerberg@linux.intel.com>, 
	dmaengine@vger.kernel.org, regressions@lists.linux.dev, vkoul@kernel.org, 
	linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

No problem
--
Javier MV


On Tue, Dec 8, 2026 at 4:04=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 08, 2026 at 03:16:30PM -0300, Javier MV wrote:
> > On Mon, Dec 07, 2026 at 11:32:31AM +0200, Andy Shevchenko wrote:
> > > On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> > > > Two things I couldn't verify, in case someone knows or can find out=
:
> > > > whether the ITSS inverts IRQ 27, which would make the idle line rea=
d
> > > > as asserted, and whether the firmware routes pad 82 to the IO-APIC =
on
> > > > purpose.
> > >
> > > You can add apic=3Ddebug to the kernel command line and check the fla=
gs.
> >
> > Thanks, I did:
> >
> >   IOAPIC[0]: Preconfigured routing entry (2-27 -> IRQ 27 Level:1 Active=
Low:1)
> >
> > The IO-APIC treats a low line 27 as asserted. With RXINV =3D 0 on pad 8=
2
> > and the touchpad's line idle high, the line can only read as asserted
> > if the ITSS inverts it, so that step is consistent, even though I still
> > can't read the ITSS bit itself.
> >
> > > A missed one:
> > >
> > >  - Push OEM to fix the BIOS (unrealistic, I think)
> >
> > I gave it a try anyway. So far I know of three Lenovo product lines
> > with this storm on IRQ 27, each with its own BIOS:
> >
> >   - ThinkBook 14 G4 IAP (21DH), BIOS JFCN51WW, Alder Lake-P, FocalTech
> >   - IdeaPad Slim 5 16IRU9 (83FW), BIOS PFCN14WW, Raptor Lake, ELAN
> >     (correctmost's)
> >   - XiaoXin 14 IAH8 (83BF), BIOS LACN42WW, Alder Lake-P, ELAN
> >     (runzi.wang's report in this thread, 2026-06-27)
> >
> > The changelogs of the later releases (up to JFCN51WW, PFCN19WW and
> > LACN44WW) don't mention the touchpad, I2C or GPIO. I asked Lenovo on
> > their forum to clear GPIROUTIOXAPIC on the touchpad's interrupt pad,
> > and asked affected users to post their model and BIOS version there:
> >
> > https://forums.lenovo.com/t5/Other-Linux-Discussions/I2C-touchpad-fails=
-on-Linux-irq-27-nobody-cared/m-p/10056794
> >
> > runzi.wang reported that acpi_osi=3DLinux fixes it on the XiaoXin. On
> > the ThinkBook it changes nothing: pad 82 still reads 0x80100102 at boot
> > and IRQ 27 is still disabled.
> >
> > > >   - The same, limited by DMI to affected models, if a general chang=
e is
> > > >     too risky.
> > >
> > > Maybe. But it's already quite a long list of the machines and in some
> > > cases the IOxAPIC RTE is not #27.
> >
> > If Lenovo doesn't act, would a DMI quirk be acceptable as a stopgap? If
> > so, where would you want it, and what data per machine should I collect
> > from the people who report?
> >
> > One caveat on any fix in pinctrl-intel at probe time: on Arch-based
> > distributions pinctrl_tigerlake is a module loaded from disk. In my
> > failing boot it probed at 2.917 s and IRQ 27 was disabled at 2.980 s,
> > so the routing would be cleared only ~60 ms before the line is
> > disabled. It would only beat the storm reliably with the pinctrl driver
> > in the initramfs or built in.
>
> Hmm... This doesn't sound like a nice solution, but it might be the last =
resort.
> Nevertheless, I have one idea to test. Would you able to build a custom k=
ernel
> with some patches I cook and give a try in different scenarios?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
