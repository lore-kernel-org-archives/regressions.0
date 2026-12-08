Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756696;
	b=tCFnSEQqYySitN2AcLGrLKxrg31eon0r5VPeOfenwnhPRdfvaiusYkdaLzgo06JVwFVS
	 vt9ZxXf2mhydbnc4fGXAdZ5As4MUz3WmbippH3TmXWh+LWFXjwtpuyUfP/krRlJY2X8KU
	 5GwqKI5n4OcOYU+Vvqi5WHvZhRNj1BvzEqiPDcUNf02HZzLJFYh4H4Lic9WidgsLeVS9U
	 qmTs4xfq92SdCvrymSM38C36BqQevUqoWAVuNNAxJW2p958RVGaoj+z9ponbEGEZUV5K/
	 o7Bl2ItABtD0K3CZC8DVJqzLjCn2vlr8kC+TYY/1N8S8CYhvRxyPjmh5tIJcUWrWDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756696;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8c3tMNaD9K2fLkaoYpbDDbyOpaYrygNGYAEtCypVHzA=;
	b=1+94Q7EGiii0/WDOlbyDApJ6OLmTUc/Uv7BZgl0Y0312t/o7sCkM+WU1lMWfqSBl+9ZD
	 OdF4hZvQULCtBRL2FulROkc+GaeQDvGEq2VRQx2wywJd2YB+JQQcOO46RnP+HvQb0tO38
	 IrFSiAHPxNZ1l87WoW+axqtxoYY6Iuyx1Qdag2NUGeQBrk15CLUwLxAmOhOW8a9OWF8H6
	 fj29Ha1YSvZIi2ihFxxZKl9LzlaYTa96mYy4DFa18DxWGQkixmDIJpK8BfJVUvT1j4YDs
	 0NKYwemUa+rpbJiSFGTpigAXHlFUnFvY4PFgty2S286uU/NQray6crPOQgmVDX+3Aqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKULJ9VA;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D577606A336
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 19:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D577606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UKULJ9VA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796756696; x=1828292696;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8c3tMNaD9K2fLkaoYpbDDbyOpaYrygNGYAEtCypVHzA=;
  b=UKULJ9VAzS8nhS5EUgH1XnNfgLHrBHRqCSnjLgMGLclpNl9VhVWjIiPh
   X+xf2sBekEl/JfcSqKAJS8izwdBUVw2daal9ExT+Q49IdExrZCw03NZ7h
   xXkRUXxsTSTwre10Ma1MmbQc/AVqdu/eq2wGLMvox+LURVEfKO/sVdBHN
   MRPvMyHHNJZ/UJETCVuYhuuSHcO4IVm6Il/6N1yDVmqLCzL+o6OAT0VP9
   Aqu2oioG1CtvDc5i5loNVmc2BhAACX1MjEwK6HuNVzDhpNNrMOa6BUCkX
   PpffIUoNe2x+InuYmyWZ9lSyD07A5LauYcgXnEmhpqFM9nWqyUCXTxk5s
   A==;
X-CSE-ConnectionGUID: Wn1Enmb9SdKwi7ikBGj46g==
X-CSE-MsgGUID: TpMM8UoqS026IJafG0Uz3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5722075"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5722075"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:04:55 -0800
X-CSE-ConnectionGUID: z346gPPFTaGSlGIAJ84weA==
X-CSE-MsgGUID: KBgCX5fORC2CHe8L7MLkHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15005757"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:04:51 -0800
Date: Tue, 8 Dec 2026 21:04:50 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Javier MV <javiermv@gmail.com>
Cc: correctmost <cmlists@sent.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	dmaengine@vger.kernel.org, regressions@lists.linux.dev,
	vkoul@kernel.org, linux-i2c@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work
 when idma64 is present in initramfs
Message-ID: <axhU0upicWj833pC@ashevche-desk.local>
References: <aYNHeqYYa9ixrksM@smile.fi.intel.com>
 <e7a0d992-ed5c-4435-b567-e0b873360a48@app.fastmail.com>
 <72c71247-8b54-4820-b25d-34f659e7f957@app.fastmail.com>
 <20260204153402.GR2275908@black.igk.intel.com>
 <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local>
 <179675379010.7778.4448134525128150564@gmail.com>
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
In-Reply-To: <179675379010.7778.4448134525128150564@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 03:16:30PM -0300, Javier MV wrote:
> On Mon, Dec 07, 2026 at 11:32:31AM +0200, Andy Shevchenko wrote:
> > On Sat, Dec 05, 2026 at 01:30:03PM -0300, Javier MV wrote:
> > > Two things I couldn't verify, in case someone knows or can find out:
> > > whether the ITSS inverts IRQ 27, which would make the idle line read
> > > as asserted, and whether the firmware routes pad 82 to the IO-APIC on
> > > purpose.
> >
> > You can add apic=debug to the kernel command line and check the flags.
> 
> Thanks, I did:
> 
>   IOAPIC[0]: Preconfigured routing entry (2-27 -> IRQ 27 Level:1 ActiveLow:1)
> 
> The IO-APIC treats a low line 27 as asserted. With RXINV = 0 on pad 82
> and the touchpad's line idle high, the line can only read as asserted
> if the ITSS inverts it, so that step is consistent, even though I still
> can't read the ITSS bit itself.
> 
> > A missed one:
> >
> >  - Push OEM to fix the BIOS (unrealistic, I think)
> 
> I gave it a try anyway. So far I know of three Lenovo product lines
> with this storm on IRQ 27, each with its own BIOS:
> 
>   - ThinkBook 14 G4 IAP (21DH), BIOS JFCN51WW, Alder Lake-P, FocalTech
>   - IdeaPad Slim 5 16IRU9 (83FW), BIOS PFCN14WW, Raptor Lake, ELAN
>     (correctmost's)
>   - XiaoXin 14 IAH8 (83BF), BIOS LACN42WW, Alder Lake-P, ELAN
>     (runzi.wang's report in this thread, 2026-06-27)
> 
> The changelogs of the later releases (up to JFCN51WW, PFCN19WW and
> LACN44WW) don't mention the touchpad, I2C or GPIO. I asked Lenovo on
> their forum to clear GPIROUTIOXAPIC on the touchpad's interrupt pad,
> and asked affected users to post their model and BIOS version there:
> 
> https://forums.lenovo.com/t5/Other-Linux-Discussions/I2C-touchpad-fails-on-Linux-irq-27-nobody-cared/m-p/10056794
> 
> runzi.wang reported that acpi_osi=Linux fixes it on the XiaoXin. On
> the ThinkBook it changes nothing: pad 82 still reads 0x80100102 at boot
> and IRQ 27 is still disabled.
> 
> > >   - The same, limited by DMI to affected models, if a general change is
> > >     too risky.
> >
> > Maybe. But it's already quite a long list of the machines and in some
> > cases the IOxAPIC RTE is not #27.
> 
> If Lenovo doesn't act, would a DMI quirk be acceptable as a stopgap? If
> so, where would you want it, and what data per machine should I collect
> from the people who report?
> 
> One caveat on any fix in pinctrl-intel at probe time: on Arch-based
> distributions pinctrl_tigerlake is a module loaded from disk. In my
> failing boot it probed at 2.917 s and IRQ 27 was disabled at 2.980 s,
> so the routing would be cleared only ~60 ms before the line is
> disabled. It would only beat the storm reliably with the pinctrl driver
> in the initramfs or built in.

Hmm... This doesn't sound like a nice solution, but it might be the last resort.
Nevertheless, I have one idea to test. Would you able to build a custom kernel
with some patches I cook and give a try in different scenarios?

-- 
With Best Regards,
Andy Shevchenko


