Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741552;
	b=BaWuBznY2JIM4u78vxoIeDYL0hCGlJ/4dsBQgk/EIsD/jOJ566HRL+yLvKqlbJE4ejC3
	 VoFu2Teu7N6Pp4vjW11QRO3a+DivOrITbpa6p54wiqzRvS2Ag148iQEv5CTYm+t8ugAE7
	 ZtxakUnG3WWDg7f62YL6HYjlAVUzdcjZuSvIOjYIjok7mLZQQ1U/Ozuz8FqaCAqDNop2v
	 jOhycHBeHyvqL5vcFMw0Ee85sC0/gimZpiAabnCD9JMrg+Ir005QSXAHC+1mrmEudpDPL
	 2nnoGSDq0lDr/+0DxO0YkZKM/vfqHhXV1i6hRG++BmMQjV8Po/67Kcr+tga+637JuaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741552;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bKbFfGT54rTlzp6jIKKja2npQc1ASS5XtfkAltmGpH8=;
	b=3LjD/pn5wDOW32hHDlj4P2qMXTmykX3u7nKCZdDnYA5T1Jbk2QgoXMKwjHIuBhhYAQ2K
	 X0OCqTSzPhdzH1FtN9VwGhKAxbpiuYYQUPN/BsepAD+d9PqV2YGR/Vk+CPxU7k7tZwvRN
	 S3og+AgHvanOETvaK1fIeVa/DakW1HXby2EpwstWsoB7/peLHDsnI/McG7ByJ6d5xjsMm
	 qg2u16ig+n/o1QHxXkMXxwIY4OVKCaN7RLLJeUzmist2GgQYxHd+vx7UvoSLhTUCafGbU
	 6OHjZCcelnvuBtQdOAyJb/PO6FT2tD7y0YuqW4zc2d7uf1VcXsS9mx6s5lmf1SnjZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzRU7AyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBD7606A33A
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 14:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzRU7AyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A411F00A15
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 14:52:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741552;
	bh=bKbFfGT54rTlzp6jIKKja2npQc1ASS5XtfkAltmGpH8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BzRU7AyYdzu6AeEwe6A35F8VZlkMQO6iLQN6P2EHymxOPj4gj/JBmQN3jPlj1829n
	 NxhraqpwQ9KSoQe8II/aGjYXlZiVlqWBQgAJUvIrkTNNiSSkGCentQ5A5DdcRaUwLr
	 1zH8Fu8qts2bbGVgynDGXMOCrMHD7TIvNhrfYGVvhYjWyCnWIsqRT40CypEj9k2H5d
	 poRfRh4+TM97Z7KdQdy+XX5ATRanG6x4wZQrsR7ozTSel2r3JvrYLnwozUMZzYNJrg
	 myPcfZmD4h2dpkw+juA9W843pMOq/Xinz97zJi18ErFcP9pC14hR9sR+NOkYvKYMXc
	 6U3PTg3EV5A7Q==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so16378121fa.0
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 06:52:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEJlBJ3582Q+FF2DZTuCn6mvo19pp/aGJkipQsc5nfukliUzDnNm7zHHpHTl+bIobvYewmvYjQivCNXVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCYjZ6F0fA2qkecai+3pqQvdc2OiptN9yQve5FE1dzWNIuMGka
	N692XFkayk4khg1Urj3hjKiA1aoPHq0R27zihL15XzJvnK6hOEcKY3yMYFxsWEeV7udqSzArbSY
	5/cra7ZTnMl7oR5efi3qnyMC7hcbIY/8=
X-Received: by 2002:a05:6512:3d0f:b0:5c0:4cb:2415 with SMTP id
 2adb3069b0e04-5c386179abcmr3516130e87.28.1796741550631; Tue, 08 Dec 2026
 06:52:30 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
 <20261207221953.212882-1-acaringi@redhat.com> <fba8404d-d967-41b3-8b11-36a6daa0b40b@kernkonzept.com>
In-Reply-To: <fba8404d-d967-41b3-8b11-36a6daa0b40b@kernkonzept.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 8 Dec 2026 15:52:18 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gNZKoACHVHn2C-48fW-iHaSCY7brecgA=m4Z-AoahJdQ@mail.gmail.com>
X-Gm-Features: Aa3M54qtGQ6mDZyDFGvj4PXIJAbdk_4wSiGq8uKK7NW7iopxcvRgR4FyKZsDPbQ
Message-ID: <CAJZ5v0gNZKoACHVHn2C-48fW-iHaSCY7brecgA=m4Z-AoahJdQ@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: =?UTF-8?Q?Christian_P=C3=B6tzsch?= <christian.poetzsch@kernkonzept.com>
Cc: Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org, 
	linux-usb@vger.kernel.org, rafael@kernel.org, mika.westerberg@linux.intel.com, 
	sashal@kernel.org, regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:29=E2=80=AFPM Christian P=C3=B6tzsch
<christian.poetzsch@kernkonzept.com> wrote:
>
> Hi,
>
> and there is another one on a T470: https://bugs.debian.org/cgi-bin/bugre=
port.cgi?bug=3D1156709

That's a very similar platform though and I'm starting to suspect that
the issue may be specific to the 6.12.y stable series.

Would it be practical to try the newest 6.18.y kernel or the newest
mainline -rc on one of the affected machines?  Especially trying the
latest mainline -rc might speed up the investigation considerably.

Anyway, it follows from the log that you have two XHCI controllers,
one corresponding to \_SB_.PCI0.XHC_ (0000:00:14.0) and one
corresponding to \_SB_.PCI0.RP09.PXSX.TBDU.XHC_ (0000:3c:00.0).

The first one apparently starts in D3hot and never transitions to D0
at the ACPI level.  The other one starts in D0 and goes between it and
D3hot both ways a few times.

What probably happens is that on the 0000:00:14.0, the PCI config
space reads power state D0 to start with and it never
runtime-suspends, so the power resource is "off" all the time.  Note
that the later kernels would attempt to put it into D0 during PCI PM
initialization which would activate the power resource, but 6.12.y
don't do that.

It is unclear to me why it worked before (upstream) commit
2f4ddf2bd1ba TBH.  If \_SB_.PCI0.XHC_ starts in D3hot, the power
resource is initially off.  Turning it on would require another user
that for some reason is skipped after 2f4ddf2bd1ba.

I think it would help if you could send dmesg output with dyndbg=3D"file
device_pm.c +p; file scan.c +p; file power.c +p" from both the failing
6.12.121 and the working 6.12.118.

> On 12/7/26 11:19 PM, Augusto Caringi wrote:
> > On Mon, Dec 07, 2026 at 09:43:41PM +0100, Christian P=C3=B6tzsch wrote:
> >> since 6.12.119 the USB-A ports of my ThinkPad T480 [...] lose their 5V
> >> supply. [...] Reverting these two commits on top of 6.12.121 restores
> >> the 6.12.118 state:
> >>
> >>    5b9a6f177d60 ACPI: PM: Avoid initializing power management for abse=
nt devices
> >>                 (upstream b91ad39f29ce)
> >>    4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
> >>                 (upstream 2f4ddf2bd1ba)
> >
> > We have a related report in Fedora that appears to be the same class of
> > regression, but on a different subsystem and stable tree:
> >
> >    https://bugzilla.redhat.com/show_bug.cgi?id=3D2592640
> >
> > Machine:  NERPA ALOSO I342-14MB165202G (Intel Core i3-1215U, Alder Lake=
)
> > Device:   SYNA3602:00 (Synaptics I2C HID touchpad, 36B6:C001)
> > Driver:   i2c_hid_acpi + i2c_designware
> > Kernel:   7.3.8-300.fc45.x86_64
> >
> > The touchpad fails to probe on 3 out of 4 boots with:
> >
> >    i2c_designware i2c_designware.0: controller timed out
> >    i2c_hid_acpi i2c-SYNA3602:00: reading report descriptor failed
> >    i2c_hid_acpi i2c-SYNA3602:00: can't add hid device: -110
> >
> > The relevant power resource is \_SB_.PC00.I2C0.PXTC.  Manually
> > rebinding the driver via sysfs after boot restores the touchpad until
> > the next reboot.
> >
> > In the 7.3.y stable tree the commit that introduced the regression is:
> >
> >    29f3bb41bb31 ACPI: PM: Avoid initializing power management for
> >                 absent devices
> >                 [ Upstream commit b91ad39f29ce ]
> >
> > One key difference from Christian's report: 2f4ddf2bd1ba ("ACPI: scan:
> > Stop calling acpi_bus_init_power() early") has been in the 7.3.y tree
> > since v7.3-rc2.  Kernel 7.3.6 =E2=80=94 which carries 2f4ddf2bd1ba but =
not
> > b91ad39f29ce =E2=80=94 works correctly on the NERPA machine.
> >
> > Happy to ask the Fedora reporter to collect the dyndbg boot log you
> > requested (dyndbg=3D"file device_pm.c +p; file glue.c +p") if that woul=
d
> > help diagnose the 7.3.y case.
> >
>
> --
> http://www.kernkonzept.com
> ---
>
> Kernkonzept GmbH.  Sitz: Dresden.  Amtsgericht Dresden, HRB 31129.
> Gesch=C3=A4ftsf=C3=BChrer: Dr.-Ing. Michael Hohmuth
>
>
