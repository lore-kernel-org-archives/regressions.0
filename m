Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862589;
	b=dhRWwWkZWYt0cu6N3DQ4m4sIptwPomPPlhzFph43TicpSfyrcuJROjSY27pbrfDzQc0N
	 svY4oWNk+/YK9YHQ6Dv0xcZ3BJ7DUv95OHRnTLpEyr1bmW7otpOk18pCGrwk1x7HyZhq8
	 AK2Rcj4b+qUotVMVqELcZtBKZm7D+/oNv9r41e3rIzIu+5W0I628lcvNNP7UUBpucpqOW
	 ueyx0RqIXDiaj891nzmt1W5ZOAvbWIyutBmi6kfpfMBEgS0S2tYrDmFZnBfXXQKnUyrvT
	 OZLrleMLGe1nsFm6EnX4g4WODzucUT+voE6WsnoJm8uQW7IkBbR/lQ6rp3oX0T1IYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862589;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ih60QEUHc/CgXeSPxD6B0Qw4mk7fjE2mv4KITO6DvXI=;
	b=zq+awyTRvlkOa0oGwf7PFMAUJBqEMzv8UnDddDTRfNEahU8KzNdneKqCfSnGUXbeDJuv
	 suZRt/sRAbFS3GmwgtszmQ/R5MjIZExUEo8R2old70jz+3wBvJp3ZzBKDf8F+rcIzTzmR
	 0VOR2pkT1xmsacYbpRzSwtXJMbcJRgUl3U9NXlynJSOGHuOHAODZ9Uk6dP0xgWaCzHUYH
	 97nyNFpVQGNh0FO8R0UasWi6cUFt+jfCr+tMUlW23gkO4oTvKPRppllifyrZf6KAbbegf
	 eTUU8vONghd9FtO65iV9CGmCrJasrJm1KbtlDbbovLyURFSF7HsNkAexIlSzW38DE+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bv1icnaq;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B563606A33B
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 14:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B563606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bv1icnaq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862588; x=1829398588;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ih60QEUHc/CgXeSPxD6B0Qw4mk7fjE2mv4KITO6DvXI=;
  b=bv1icnaqhxDdgs1nW7jisXaDi3Xadz7Y0DWUpL7XPAZQhmKQgSGS6JMw
   hISqPNIYFlxW1X2oXXz8Fkj9CKpGHpoSAWVOTCal4VguJUyiDbeT/j5DX
   tvTGynzuHl/MNrqPI+mqCMZGDoRimBWawZiAHSbPOlI8oUlKO7/C/nmrO
   HewjHhb5AMYtMhwpQr9TraEkQUMdeJt4iqRdG/WvFaMc0AwRBlv3dC3De
   FH+K89oHdpq25Qek5ZMsDoeP8ilCQBk9I0uZauzx7BYLVQgHZtN9o4OKn
   zXx6hQNkl8/ivAOm6wVKzoq1T3RDHPFO1FY1WVNNspovmZZWqxLpr83n0
   Q==;
X-CSE-ConnectionGUID: qqubN3hyQK+HySW6dat2bw==
X-CSE-MsgGUID: WOTjj7JmRhegYoy8g6OKRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6833272"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6833272"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:16:27 -0800
X-CSE-ConnectionGUID: orcSG6AaSbW0lzeEx8wIsw==
X-CSE-MsgGUID: /hqQ/3j7TT6aT90kYRSbWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18623858"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:16:25 -0800
Date: Mon, 21 Dec 2026 16:16:23 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Javier MV <javiermv@gmail.com>
Cc: correctmost <cmlists@sent.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	dmaengine@vger.kernel.org, regressions@lists.linux.dev,
	vkoul@kernel.org, linux-i2c@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [REGRESSION][BISECTED] Lenovo IdeaPad touchpad does not work
 when idma64 is present in initramfs
Message-ID: <ayk0t0kDuwCifiZ-@ashevche-desk.local>
References: <0d13a547-5f4c-4d5b-83e2-3530469d36c1@app.fastmail.com>
 <20260205103129.GT2275908@black.igk.intel.com>
 <1654dd48-c86b-4756-82cf-d1fec5732d60@app.fastmail.com>
 <179648820320.14288.1822100622136732138@gmail.com>
 <axZ9L7RaWLgN6yt8@ashevche-desk.local>
 <179675379010.7778.4448134525128150564@gmail.com>
 <axhU0upicWj833pC@ashevche-desk.local>
 <CAG6q6aXQvkFjXvVHjy6ZfNCBjqOWKzB6hOx8WD31AoBcqm5S5g@mail.gmail.com>
 <axvt1Omu2s-thviH@ashevche-desk.local>
 <CAG6q6aXzyYWfUnO_oQCfai1Ch6UGHBgVGUKe43aV7kQ7pc25+A@mail.gmail.com>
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
In-Reply-To: <CAG6q6aXzyYWfUnO_oQCfai1Ch6UGHBgVGUKe43aV7kQ7pc25+A@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 01:57:27PM -0300, Javier MV wrote:
> On Fri, Dec 11, 2026 at 02:34:28PM +0200, Andy Shevchenko wrote:
> > While I'm still thinking on a better approach, can you test this one
> > https://lore.kernel.org/r/20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com
> > and tell if it anyhow helps in your case (it sounds familiar, but the
> > case there is slightly different, I would like to sort out if these
> > are for the same root cause)?
> 
> It doesn't help here, and it doesn't look like the same root cause.
> 
> I tested v1 on vanilla 7.3.8, without my local workaround. Times are in
> seconds since boot:
> 
>   boot  patch  pinctrl probed  LPSS probed  IRQ 27 disabled
>   1     no     2.921           1.023        2.518
>   2     v1     2.789           1.059        2.741
>   3     v1     0.947           1.095        2.779
> 
> In boot 2 the line was already disabled when the patched code ran, so
> it doesn't say much. For boot 3 I put pinctrl_tigerlake in the
> initramfs and blacklisted i2c_hid_acpi, so the patch masked the pad
> interrupts before LPSS requested IRQ 27, and nothing reconfigured the
> touchpad's pad afterwards. IRQ 27 was still disabled, after about
> 100,000 interrupts, while IRQ 14 (INTC1055) had none. Pad 82 still read
> 0x80100102 at the end.
> 
> In Timur's case the pad interrupt arrives through the GPIO controller,
> where GPI_IE masks it. In mine, GPIROUTIOXAPIC is set and it goes
> straight to the IO-APIC, so GPI_IE makes no difference.
> 
> I have the build set up, so I can test other patches. I can also send
> the full dmesg of any of these boots.

Can you give a try of this one
https://lore.kernel.org/r/20261219083932.1005277-1-andriy.shevchenko@linux.intel.com
?

-- 
With Best Regards,
Andy Shevchenko


