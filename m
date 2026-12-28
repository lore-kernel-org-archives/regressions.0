Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461084;
	b=vyY3tTL3h+7Lm3Xk5NXgUCGAWar24Lfz4Sm4Xh2Lv6KjxR/mQXPw1b+KYsW2WMkkIVoh
	 7f2sYGaIxE2ix1528JNPUjmJQM1uh38wWRffSJHVTTH7IDO/b5CsXXKG+jkb5Cn5RqSag
	 dqCiYmea9bYQlmFmWxsJpEUfBGodRpetprIAZo902ytGGIl85X4ADDc9ffHhNRq+YGOwE
	 sB/P1A5FsniBBRZ7934MefcbRdaN8prBVBB1F8Is7wk76Fse0JxRFeZtXWE6gWTaoKfus
	 NhvgTZGusbcVzRQSN+oYi9msaSeMDvy67PlvoNK/f6WcFP4zZ91lY1/KR9msV8Bm2Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461084;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F05YNjd5ScvHvzIjFIHpCCRiZ722WbG0ODWFyC+WCoc=;
	b=yPFeDK9g/bkrJpnfj/QJNRnSAivVtEO7uDkVaG/1du0wZucoDFay66wHsn0Xy01zWIxy
	 d2vgETfe8ESF39RbWQwde/rncb7mVLzyZZ6ODk/b5Eop6VIk4jR9qB2XhDdbRlkU60pVd
	 lE17DoweeS6RTf4g387u13bIy+PCXVT69UJFnrZlJZNrnm/3JsbV+PPHOYUAU8jdd0UP9
	 i7qu29nWVD9KWnErK88jwTSUgzdnjWbUK63Pg/kgGdxZjJVhGDDWz0wAYmt35XhY59j8B
	 SCgw0ssQPtlqZbTgPfwy2+Ic/ct+xG7Pou7y7bUynzsLVuvjN/yyLnBjT6afP4aA73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b7/slu4h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A5E606A31F;
	Mon, 28 Dec 2026 12:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7/slu4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBA301F000E4;
	Mon, 28 Dec 2026 12:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461083;
	bh=F05YNjd5ScvHvzIjFIHpCCRiZ722WbG0ODWFyC+WCoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b7/slu4hSIISX5Qy5bHDu1P6xri5Mi0dZCi0+ZM0VBV9PgsNuF63Yq2iDuVt3oL9q
	 fyMmp7oozsfXg+Kuh02HUfPykHbFU6mRPtL5beee/Dg+pJP8XX5FZ3Zkd5ZyZOSuxd
	 JZE36GjETTrgnjqo3XQkpGJSrXbh7wYRLUFgtQaV/LYDOOoxridZ8FCMedxwQE2nbm
	 9F0NYWk9DhMHRjzAZaQ7HgLsQ3bJ5ATk3QlsXlsAR29bV3obqJUz63yq6lwbHATuSv
	 7Eo3n4oHHcchpAOHZMn8vF34jvugjkF4PnbinFGsiNpZjusvlc367BEwkXfX0IdJP/
	 NRHh9GLIRrYEw==
Date: Mon, 28 Dec 2026 14:31:19 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: Carlos Caiza <ccelc7@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	linux-mtd@lists.infradead.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume
 since v7.2
Message-ID: <20261228123119.GA6652@qnap.lan>
References: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
 <DNWB6BXQ818J.M1Z4U51WV9EI@kernel.org>
 <20261228120732.GA6557@qnap.lan>
 <DNWCXRGMBRNK.1A9IFBPUPJ9BD@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DNWCXRGMBRNK.1A9IFBPUPJ9BD@kernel.org>

On Mon, Dec 28, 2026 at 01:16:51PM +0100, Michael Walle wrote:
> On Mon Dec 28, 2026 at 1:07 PM CET, Mika Westerberg wrote:
> > Hi,
> >
> > On Mon, Dec 28, 2026 at 11:54:01AM +0100, Michael Walle wrote:
> >> Hi Carlos,
> >> 
> >> thanks for the report!
> >> 
> >> On Sat Dec 26, 2026 at 8:14 AM CET, Carlos Caiza wrote:
> >> > Since v7.2, my laptop freezes for 5 seconds on every resume from s2idle.
> >> >
> >> > The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). It
> >> > reads the status register in spi_nor_init(), which also runs on resume.
> >
> > Hmm, is there any reason why it does this on resume?
> 
> I guess, not really. This particular case could be moved. But then
> again, it's not really the only code accessing the flash, depending
> on configuration.
> 
> >> > By then the driver can't reach the Intel SPI controller: soon after boot,
> >> > the firmware moves BAR 0 back to its own address (0xfe010000), while the
> >> > driver keeps using the one the kernel assigned (0x4f800000). The driver
> >> > reads all ones, takes that for a cycle in progress, and waits for the 5 s
> >> > INTEL_SPI_TIMEOUT.
> >> >
> >> > BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
> >> > move itself looks like a firmware bug, so that would be a separate report
> >> > for the firmware provider. Also, I could only test this laptop, so I
> >> > don't know how many other machines are affected.
> >> >
> >> > #regzbot introduced: b7b63475903c
> >> >
> >> > Tested on mainline kernels.
> >> >
> >> >     Stalls:
> >> >       7.4
> >> >       7.2-rc7
> >> >       7.1 with spi-nor as of b7b63475903c
> >> >
> >> >     Doesn't stall:
> >> >       7.1
> >> >       7.1 with spi-nor as of the commit just before b7b63475903c
> >> >       7.4 with the read moved to spi_nor_scan()
> >> >
> >> > A plain revert isn't possible on v7.4, because later code uses the cache.
> >> >
> >> > The read move could be a fix, if the cache doesn't need a refresh on
> >> > resume.
> >> 
> >> I'm not so sure about that one, as there are also other reads on the
> >> resume path, eg. for locking etc depending on the configuration and
> >> flash. I don't think this should be fixed in the core.
> >> 
> >> Mika, we could do some checking in read code for all-one reads on
> >> the accessed register (HSFSTS_CTL?) and return EIO. Though this
> >> looks like an awful hack :( Funny enough there seems to be a macro
> >> for that: PCI_POSSIBLE_ERROR()
> >
> > Typically if a device falls off the PCI bus it returns all ones but
> > SPI-NOR is part of the host bridge so it should not happen. For this
> > particular system one option is to fail the probe completely based on
> > the DMI strings of the machine or something like that. After single
> > suspend/resume cycle the controller is not usable anyway.
> 
> You mean probing the SPI controller?

Yes. Fail to bind the spi-intel driver to that particular controller
based on the DMI strings this machine has.
