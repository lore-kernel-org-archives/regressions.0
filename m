Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547585;
	b=fHlA6XF8GUA4TZws7Wd9eOq7Wti2U9QSgl62ap4he1tE1F3kTokvwYKyeGyYV4r0E244
	 WsobqzsE2gNfynMcLKUsy4qAB1NCku0BuxWSYoArz3e7cwPlAYAxthZeSwL5OAd/iwyO6
	 4YJHL4dm4IJOveQgsvqCbjqAPO9XhXFxwzS41pLNup8THtD5UPtTfCB7S9wL4gUBBLMUm
	 2HlAWu/sgRHbGNT+F33wpf/Rk7TT8ZG8Bq4PEBIg2jYv46Ab8DCOW8No1FR3TJx+8w2m0
	 gTQ4vVf/dbKkgq+4yAAPboXWeu9k4sCOxTj0qITyHqR2I/x4U3+3Vt1cQ5ViudP2Zcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547585;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t2GhmksBJMaI3MxLxSRUjJg0i2M44i8ZlAHBG69ZlzQ=;
	b=MahMh643gf2K6wAMS3ARfI4Axb/xxF5Cn2zvmnC3aWt46AuEKuIbJlt2tMGlV8tWG9TV
	 YU9cXi/topJR/jK8v9rAAuHfEZU/Zod4z/yfR1b3M0K0ODSrDD/zPu6gVktqwSkQW3Bhv
	 99wJYGYBpgIh6bl758pRICnbrkvnVnSSQPo75YtfAUU+eSqCyAsspPYiLfsVQsmDiDw81
	 PuRn7gf1XJCuxAhju2hKjuAAzti68EdOZGWc3ahRj/ImmiUvgH69W5ee8F18Zk3gBSH0s
	 GjJMcfA0qKtvChCSdyfUKw1AtzPKgtccNXmmlX5QTuJpSGRzDT5PaOYRdMKTFgZdMRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="lBn/ZW1S";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208C9606A323
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 22:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 208C9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lBn/ZW1S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797547586; x=1829083586;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=t2GhmksBJMaI3MxLxSRUjJg0i2M44i8ZlAHBG69ZlzQ=;
  b=lBn/ZW1SjCZPMxQoTnDY9lb+UhjZqV4yhOI1/nYfH6oFbq7cp8EJ1K7Q
   7G6nqvroYuCLd2vF5ZDyB+YTJeMmDiZ6ogkBUxh71T8qah7671YhZ/udF
   UfuQdLIraoeJhYp9QTdLc8AnjuGpsZnuJ1p/AnANw4qbsRXt/3tl2MDGJ
   tVrExCxLCcDg6vVGO0ve9lT6NnZ6eA78t5Xqgu3vdk9Bjn7Nz6juLL3wT
   zw/Yb8Fy0vuFbfjyzYmxrzBC2zuwZAQIndcCx/0mYAhB6bZGFkB6ubB9J
   SigbSMyTL2Doy6F22STQbVjHByPLYls57CKy5O0SPaDI0BS6LrSNyrYsc
   Q==;
X-CSE-ConnectionGUID: 7Fk7nZLUTh6rniUE2yPmaA==
X-CSE-MsgGUID: UU9pq86URUWN7hMM2yFSYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6712778"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6712778"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:46:25 -0800
X-CSE-ConnectionGUID: u+2oMAvGQceOoJYKaU9opg==
X-CSE-MsgGUID: Sq5ZrmmJRkKaQO1wrlzLvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18105446"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.245.185]) ([10.245.245.185])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:46:23 -0800
Message-ID: <c073fdd2-478a-4a2d-8186-586d9f05d7df@linux.intel.com>
Date: Fri, 18 Dec 2026 00:46:19 +0200
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
To: Michal Pecio <michal.pecio@gmail.com>,
 Andriy Nesterenko <nesterenko.andre@gmail.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org,
 regressions@lists.linux.dev, superm1@kernel.org, leungantoine@gmail.com
References: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
 <20261217164910.7e56bb68.michal.pecio@gmail.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261217164910.7e56bb68.michal.pecio@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 17:49, Michal Pecio wrote:
> Hi,
> 
> On Thu, 17 Dec 2026 10:16:10 -0500, Andriy Nesterenko wrote:
>> On 6.12.121 a USB Bluetooth dongle (2357:0604) in an external port is
>> never enumerated. The internal Bluetooth (0a5c:21e6, 1-1.4 behind the
>> EHCI rate-matching hub) still enumerates. The kernel log shows no USB
>> error, no handoff warning and no "HC died" message. The controllers
>> probe identically on both kernels, e.g.:
>>
>> xhci_hcd 0000:00:14.0: hcc params 0x20007181 hci version 0x100 quirks
>> 0x000000000000b930
>>
>> The only difference in the USB part of the boot log is that the dongle
>> line is missing on 6.12.121. On 6.12.118 it shows up on the EHCI side:
>>
>> usb 1-1.2: new full-speed USB device number 3 using ehci-pci
>> usb 1-1.2: New USB device found, idVendor=2357, idProduct=0604, bcdDevice=
>> 2.00
> 
> A bit odd that touching xHCI would affect EHCI, but a buggy BIOS might
> cause any sort of trouble, I guess.

This is probably one of those early intel USB3 systems where OS wasn't
guaranteed to have a xhci driver, so USB ports were routed to EHCI
by default. xHCI driver quirk would then route the ports to xHC.

see  usb_enable_intel_xhci_ports() in pci-quirks.c

> 
>> Between 6.12.118 and 6.12.121, the only changes to
>> drivers/usb/host/pci-quirks.c that I could find are:
>>
>> 6.12.119 e93731c29f74 ("USB: pci-quirks: Release EHCI device reference")
>> 6.12.120 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
>>
>> Given the reports in this thread, 555040535119 looks like the more
>> likely cause, but I have not bisected or tested a revert yet.
>>
>> Mathias, I saw your proposed patch ("usb: pci-quirks: avoid writing a
>> stale xHCI BIOS Owned bit in handoff"). This box is a home server, so I
>> cannot easily build and boot test kernels on it right now, but I can
>> boot a Debian kernel that carries a fix or a revert and report back.

555040535119 "usb: pci-quirks: always assert xHCI OS ownership" is the likely cause

After that change we write the xHC OS owned bit, and poll for BIOS owned bit
to clear on many systems that didn't do it previously.

It may skip the usb_enable_intel_xhci_ports() call if polling
for the xHCI BIOS owned bit to clear fails with -ENODEV.

I acked Mario's patch that reverts  555040535119

Thanks
Mathias

