Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745594;
	b=IfJga4zcze2nhJkKcx/dJIeSbXsZUjEO7fY5xzXkN3V8PYMZGiB1WTpGRTQIuSr61vEQ
	 rB8KCDOJXRE5dyuejqnomV4u/JUsd/Juhy0xB64JfZB0CxAfavdfsEunybX0sj9oeiuMp
	 9Cmn3UnGVLH8B0i5aN5MIQhJ00IkPCCDbbix1UvpFiCO7zKewcoMtgiRDBTP5b0ZA2JSb
	 bKUDqhQ+nUVtTu+S71kBGqQtomAvhfbuYNKSyYpGIQ6g3Is2RBUCtXuxJm94SICEI/9T+
	 afXecscPOjyA4IfsU29jLrNrxZHqK3kw/GbMQHoFQH0zr1d88j5tBipP6mWvBQSUb5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745594;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8mComv1a/7+eIymEYi48rqqYrpdbNhIXBLPyBYsnjTY=;
	b=ORWnu8HFwCed7tEg3hDI4uYmCbOMJHZApWMR9kMUIYW/0WBeCb7Sy5uggZSSA0DslhUk
	 xvm3bGUJpxUzLwBTkVXISJ82ZByBNSfdcC5hxB0cexiRbzD28nowxRmnxBPuu5aLHm7z9
	 kiauJMExPqkjE7pknlH6lHAaEeuHSYxqVECP2MZWyvt0+rQ9FSKYGiz3ebRPlrvAhIpPv
	 5KX/DvPzU4CDlIehw7ZppqLuHI1SXhvdohmKYInQzuvQ2FRYNtOAec2eoL3yWMc8pVP6L
	 IkbexemDns20k4XtPK79hZS5UIxuuU0Gvj1f/1UsmjEH/C3XIUjZW9WZEyWcWq4wI2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjBS+lci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9A0606A31F
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 19:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjBS+lci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E961B1F000C4
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 19:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745593;
	bh=8mComv1a/7+eIymEYi48rqqYrpdbNhIXBLPyBYsnjTY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OjBS+lciRtc51XkyE7l3AZh5/katRMrll4aBEWbCaMD9ZWX/a7+MFfKk/jQrUN7pk
	 xiK1vnDkv3kgGEgOM61ZA9KfKpCt/4oi3TvyuH1+Y9gbcnEgawTkYbscsQ9IcbjclS
	 NriiEhNHEP0U/SnA6P17gw6j++3lC18zITkrW2a77Qjk5aqiH+xY9NetzKSOWiJoes
	 rAWF8OfLy9UVeuunZdtZ/GxVTeuXZoztWEfmEJLKx9vkPSTIfMGLj2U+eJF+puekBV
	 +1ZvIJ6y3FKaEfQGC/OrVwLnt5u4+K7hsbPadRIof0nT1oNwXrpsVjAJNNk9nYipGT
	 0haB5kMcqo7aw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso6815874e87.1
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 11:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVKaqx6MdX6Z0EcBt41zopQ7A/OTIpJDQV/D0vzH3IujaHI5OMi9+iczyzS5TNSq8D2cmHSYTW+LKdlg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEwlhuRIse5saqO7cyfhJ/ca9GRxOZhSeL8zrhVwZ9m8AW3EMVZ
	bctls3a/+Bt7mizi1tyqrynojs8HO6f2s08RbGeFX34Rnt1Y0Dq3NFP/rJq4snL+tFBnCGZXbXE
	rKAHjY4lj6IHMNsRJp1Luu9Q6NJgRJMA=
X-Received: by 2002:a05:6512:b07:b0:5c7:53f2:4985 with SMTP id
 2adb3069b0e04-5c753f24aebmr1763505e87.7.1798745592255; Thu, 31 Dec 2026
 11:33:12 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org> <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
 <aysuYwNC4RNZ8VVR@kernel.org> <CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com>
 <azRe543QHs_DKaTv@kernel.org>
In-Reply-To: <azRe543QHs_DKaTv@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 31 Dec 2026 20:32:59 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hSegFvrhgruX_o1iXAg5=uFc=v+0WYXi-V1YcspU85Dg@mail.gmail.com>
X-Gm-Features: Aa3M54qu4ywLOMt9xam7ng4yWopcJO0ZTFo6LwWk-ai-A72nWvdTTVizgPXacP8
Message-ID: <CAJZ5v0hSegFvrhgruX_o1iXAg5=uFc=v+0WYXi-V1YcspU85Dg@mail.gmail.com>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Brian Cardozo Unrein <cardozounreinbrian@gmail.com>, 
	Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org, 
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev, 
	Thorsten Leemhuis <linux@leemhuis.info>, Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 2:31=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 08:06:07PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Wed, Dec 23, 2026 at 3:13=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.=
org> wrote:
> > >
> > > On Tue, Dec 22, 2026 at 09:49:36PM -0300, Brian Cardozo Unrein wrote:
> > > > Sorry about the previous email, English is not my first language so=
 I
> > > > used an LLM to write it. Here is a short summary translated from
> > > > Spanish:
> > > >
> > > > On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
> > > > /dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing a=
nd
> > > > there is nothing from tpm_crb in dmesg, so I can't use the
> > > > linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).
> > > >
> > > > My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel P=
TT
> > > > enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, an=
d
> >
> > If PNP0C31 is listed by _CID, acpi_pnp_handler will prevent a platform
> > device from being created for the device object in question.
> >
> > There are a few different things that can be done to work around this
> > issue, but I'd prefer to start with adding a list of device IDs for
> > which there is a known platform driver in the tree, including MSFT0101
> > for starters, to acpi_pnp.c and making acpi_pnp_attach() return false
> > if the given device matches that list.
> >
> > I rather won't be able to get to that before Jan 10 though.
> >
> > > > points to pnp0/00:00 with no driver. Booting with pnpacpi=3Doff sti=
ll
> > > > doesn't create /dev/tpm0.
> >
> > Definitely a mistake.  The attached (untested) patch should at least
> > make this work.
> >
> > > > Other users on Intel 100-series boards (H110/Z170) reported the sam=
e
> > > > thing in my CachyOS issue:
> > > > https://github.com/CachyOS/linux-cachyos/issues/1200
>
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > Subject: [PATCH] ACPI: PNP: Do not use acpi_pnp_handler unnecessarily
> >
> > Do not build acpi_pnp.c if CONFIG_PNP is unset and do not add
> > acpi_pnp_handler in acpi_pnp_init() if pnpacpi_disabled is set.
> >
> > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> > ---
> >  drivers/acpi/Makefile   |    2 +-
> >  drivers/acpi/acpi_pnp.c |    3 +++
> >  2 files changed, 4 insertions(+), 1 deletion(-)
> >
> > --- a/drivers/acpi/Makefile
> > +++ b/drivers/acpi/Makefile
> > @@ -51,7 +51,7 @@ acpi-$(CONFIG_PCI)          +=3D pci_root.o pci_li
> >  obj-$(CONFIG_ACPI_MCFG)              +=3D pci_mcfg.o
> >  acpi-y                               +=3D acpi_apd.o
> >  acpi-y                               +=3D acpi_platform.o
> > -acpi-y                               +=3D acpi_pnp.o
> > +acpi-$(CONFIG_PNP)           +=3D acpi_pnp.o
> >  acpi-y                               +=3D power.o
> >  acpi-y                               +=3D event.o
> >  acpi-y                               +=3D evged.o
> > --- a/drivers/acpi/acpi_pnp.c
> > +++ b/drivers/acpi/acpi_pnp.c
> > @@ -359,5 +359,8 @@ EXPORT_SYMBOL_GPL(acpi_is_pnp_device);
> >
> >  void __init acpi_pnp_init(void)
> >  {
> > +     if (pnpacpi_disabled)
> > +             return;
> > +
> >       acpi_scan_add_handler(&acpi_pnp_handler);
> >  }
>
> LGTM, are you planning to send this to LKML, or?

Posted:

https://lore.kernel.org/linux-acpi/13049360.O9o76ZdvQC@rafael.j.wysocki/T/#=
u
