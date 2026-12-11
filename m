Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992537;
	b=nrqml3/3A3YaKAxOWi2Tx8ygQczCnVq+0s1Z2i0OdMa1jb4sCI5OH+E39yFTepHRusfm
	 R0NrKmIdn7qWrzM1/0ICRPy2XuU1rmrb4A/YccdtNtu5s5KxDHCcry/KmcBSWPn9GKD87
	 v2LhTFSNiSlUC3leBLcYIOpb03KZrwRmMQFwLTnl4YUYsDTJQEDHsXUAhp8B0fkO8Ir64
	 TbofovD4L5W3rn8YTvCYMV4BolKpkSI2v9M6nsSsYY7qR6qbI7YpgC7Y5+s1Lh3mRapRt
	 ro8Ydyf6H1Z5qQGZlr3boRPW/lB4GWQ1Ir4CVHrVnTNzaGrpggjrGQI3CudPxA7CEtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=mUCE7EcsKuYEMDM4vdOXkSYzwcvv5LUdlW2C9/ghz6E=;
	b=oR/8DEeXxxGZqqzIVSiqK/jOs7i0JpvNChsR3r+bwH26Bd5JsU69bph6GNvozhxq/mz6
	 0krac/KI/TESXzR6VAeKjKIW8/d3GvM5RMdATz143YpLn9DuvjQceIAu4HNqpbpSPfD/M
	 KeU6hdkdKjELXJmsti5tPmWsJk/A6mKg28VYa8IvjCLZ2MNzG3oXfzyos8zwoob7ZMVM2
	 uMZoqwLECi5uYod4fhoBO/yu0rvq9J6p838LEUqoIcpbGZxyEvmiMLWV4reftoX/0faSN
	 iEWksIEqlCos8Z0YY6fKeXU6SjORo8LX8pJWLb5oOPgRHokWnIM4XsGCXHmWogtdxKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5eO9naP;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18D6606A330
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 12:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18D6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5eO9naP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796992536; x=1828528536;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=mUCE7EcsKuYEMDM4vdOXkSYzwcvv5LUdlW2C9/ghz6E=;
  b=P5eO9naP/YKblcqXTZ43MjlMle7uZywzGy1jKgN1/VHBz2l68cIDPg//
   lMYEnj6NpN0NXCfEpoRHufa9KwO535nGnhRAaaPOfaXWJRVML1gLGpiDv
   aGndhlJ9BLYjhLFPjcHgjPN6sZ/3yVWqw5lMKyWYl5/WooAXkQPP/4YMT
   +50Mr+/ZwklMJFml8BXWwmf8ly5ELQAEeh1k/bm63OKy5nAyTpmtLTzJC
   Car752t43WnTcGcF4YWuqZ0o6mcC65hkdQtz0FQbk8NO2sg+2aKyg3H72
   89b9w7LrQnknZmhWiXHGBAUOlEfDf38Jq8N5l99HSsAKSG5xpS0oZwTk3
   g==;
X-CSE-ConnectionGUID: 5S4XrxEFQ3OPGJEF+RCc9Q==
X-CSE-MsgGUID: ewff4+NcS2+KuExpg+WWWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6084462"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6084462"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:34:32 -0800
X-CSE-ConnectionGUID: 9N906TvjTn2mjP3tNLad5Q==
X-CSE-MsgGUID: sYQlFzReRwepLUUJNVRgKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7351143"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:34:30 -0800
Date: Fri, 11 Dec 2026 14:34:28 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Javier MV <javiermv@gmail.com>
Cc: correctmost <cmlists@sent.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	dmaengine@vger.kernel.org, regressions@lists.linux.dev,
	vkoul@kernel.org, linux-i2c@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work
 when idma64 is present in initramfs
Message-ID: <axvt1Omu2s-thviH@ashevche-desk.local>
References: <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local>
 <179675379010.7778.4448134525128150564@gmail.com>
 <axhU0upicWj833pC@ashevche-desk.local>
 <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 04:41:38PM -0300, Javier MV wrote:
> No problem

While I'm still thinking on a better approach, can you test this one
https://lore.kernel.org/r/20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com
and tell if it anyhow helps in your case (it sounds familiar, but the
case there is slightly different, I would like to sort out if these
are for the same root cause)?

> On Tue, Dec 8, 2026 at 4:04 PM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> >
> > On Tue, Dec 08, 2026 at 03:16:30PM -0300, Javier MV wrote:
> > > On Mon, Dec 07, 2026 at 11:32:31AM +0200, Andy Shevchenko wrote:
> > > > On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> > > > > Two things I couldn't verify, in case someone knows or can find out:
> > > > > whether the ITSS inverts IRQ 27, which would make the idle line read
> > > > > as asserted, and whether the firmware routes pad 82 to the IO-APIC on
> > > > > purpose.
> > > >
> > > > You can add apic=debug to the kernel command line and check the flags.
> > >
> > > Thanks, I did:
> > >
> > >   IOAPIC[0]: Preconfigured routing entry (2-27 -> IRQ 27 Level:1 ActiveLow:1)
> > >
> > > The IO-APIC treats a low line 27 as asserted. With RXINV = 0 on pad 82
> > > and the touchpad's line idle high, the line can only read as asserted
> > > if the ITSS inverts it, so that step is consistent, even though I still
> > > can't read the ITSS bit itself.
> > >
> > > > A missed one:
> > > >
> > > >  - Push OEM to fix the BIOS (unrealistic, I think)
> > >
> > > I gave it a try anyway. So far I know of three Lenovo product lines
> > > with this storm on IRQ 27, each with its own BIOS:
> > >
> > >   - ThinkBook 14 G4 IAP (21DH), BIOS JFCN51WW, Alder Lake-P, FocalTech
> > >   - IdeaPad Slim 5 16IRU9 (83FW), BIOS PFCN14WW, Raptor Lake, ELAN
> > >     (correctmost's)
> > >   - XiaoXin 14 IAH8 (83BF), BIOS LACN42WW, Alder Lake-P, ELAN
> > >     (runzi.wang's report in this thread, 2026-06-27)
> > >
> > > The changelogs of the later releases (up to JFCN51WW, PFCN19WW and
> > > LACN44WW) don't mention the touchpad, I2C or GPIO. I asked Lenovo on
> > > their forum to clear GPIROUTIOXAPIC on the touchpad's interrupt pad,
> > > and asked affected users to post their model and BIOS version there:
> > >
> > > https://forums.lenovo.com/t5/Other-Linux-Discussions/I2C-touchpad-fails-on-Linux-irq-27-nobody-cared/m-p/10056794
> > >
> > > runzi.wang reported that acpi_osi=Linux fixes it on the XiaoXin. On
> > > the ThinkBook it changes nothing: pad 82 still reads 0x80100102 at boot
> > > and IRQ 27 is still disabled.
> > >
> > > > >   - The same, limited by DMI to affected models, if a general change is
> > > > >     too risky.
> > > >
> > > > Maybe. But it's already quite a long list of the machines and in some
> > > > cases the IOxAPIC RTE is not #27.
> > >
> > > If Lenovo doesn't act, would a DMI quirk be acceptable as a stopgap? If
> > > so, where would you want it, and what data per machine should I collect
> > > from the people who report?
> > >
> > > One caveat on any fix in pinctrl-intel at probe time: on Arch-based
> > > distributions pinctrl_tigerlake is a module loaded from disk. In my
> > > failing boot it probed at 2.917 s and IRQ 27 was disabled at 2.980 s,
> > > so the routing would be cleared only ~60 ms before the line is
> > > disabled. It would only beat the storm reliably with the pinctrl driver
> > > in the initramfs or built in.
> >
> > Hmm... This doesn't sound like a nice solution, but it might be the last resort.
> > Nevertheless, I have one idea to test. Would you able to build a custom kernel
> > with some patches I cook and give a try in different scenarios?
> >
> > --
> > With Best Regards,
> > Andy Shevchenko
> >
> >

-- 
With Best Regards,
Andy Shevchenko


