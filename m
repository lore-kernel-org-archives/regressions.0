Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641441;
	b=JLIRNg8tYkXFxUqqngEmLTssSS5HJ26X+0bel7Ik78YhJR2z+pXS5+Vy7M1SYH2h7du/
	 xJ20knZhcMcEmY8wS6Dus6ZLyCy+BW85RnSWWVR9YrBZUGNSqCYNfyaBemVp398xITPmG
	 GtXYhL0YtN/ZVhWkaLACfdG45S10CBrBk04YX2Wl/UF+H9lmDe5dZPs35+1m1Yipdemam
	 ug9SPQjx15aeFRmHEfcM3+4Oer3NPClK64D2rjyd1LgJCVfX/2/RHiVi19zQZAJnysxl5
	 n0c9o9fbuvyjSrfq4KX0oUYq2fvCX0Ca88tzKT6GdmW7Ffo4t0LbUW55/xn4YjEQGzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=cRf7Te/4O/qjOUXxjGPZ4bAkRGk+s13ctlpkBVe/7kg=;
	b=av2LXIga21udnZIDu2rEn5DCk/ro7yyVKjlVOV+UONOuuxOOHDjngPmXJ6cnU8hD99Ci
	 5jfxQ5kYqhemb9J9Dq01QiEWUxR2ZAEEDAfnAwYfHtA5sOBq+FbJR2Wrv9diHZZv6C/JR
	 Z4q+4xY2jDc1vPBBTHWDR5WPhOxDQ54l84TakgL4s2iP11lZi/2pmTXALUGayTSwxjjJ+
	 wTprtw0epbqkvmhk/4ujBR0yEu+b4nCoJfPnPHU/k3MEX7L01wfVXfKXiyXgCA3vpiAqA
	 vZXrNtgAVSEa/j+f/awyAV4xr/mSNnLgLgVtsAXUhU3G8qxT1Uq5nOCW4Q3FB1u8dCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=MLMvrwbQ;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB9F606A334
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 11:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB9F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=MLMvrwbQ
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jjfMG3PCzz8B7B;
	Mon,  7 Dec 2026 12:02:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796641354;
	bh=qeEi1Dkz53cFWXDobz+lB7e3+BETiSngdUop4qm60Qg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MLMvrwbQU4s2Vr2NIlJqNfr5lIJZGBLqyZgyLuwcJL8XsMSRXhYawP6y5FZU4kB0K
	 pc5wbuMhTT7NvR1fiLLY9Cw65PWrSH+t8tGIAI5sA2ie+GEQH0FVka+xM9yGmeP+e8
	 Y4K5nH2O+rmxWeue8UEqj1bEOXsK9igw8rWq4X6Yx93cQImYNR8w1gDf9HBOeA5Q7v
	 N++5mnsov1WfVi8G4TuST/jN6E/eI86qud4sR+ZSB2Jvt27of21MWeQr21cyTFLCgx
	 BqfLu+jfB4vrCqkD6zB4Wtd40lPrAYWrhknTMbG7qXeu2eN0ESAwiib/OxeQnHGkZU
	 ZXAHCTl5VvC2w==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jjfMG2gyJz4y5s;
	Mon,  7 Dec 2026 12:02:34 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jjfMF5j2vz8svh;
	Mon,  7 Dec 2026 12:02:33 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id ECFA15F9E6;
	Mon,  7 Dec 2026 12:02:20 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <af9f6c53-51e1-43a3-8f6b-6cb989477fcf@leemhuis.info>
Date: Mon, 7 Dec 2026 12:02:11 +0100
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
Subject: =?UTF-8?Q?Re=3A_=5BREGRESSION=5D_PCIe_ASPM_L1_disabled_on_AMD_root_?=
 =?UTF-8?Q?port_/_Intel_switch_=E2=80=93_Intel_Arc_A580_idle_power_increase?=
To: Seylon <seylon@gmail.com>, linux-pci@vger.kernel.org
Cc: regressions@lists.linux.dev
References: 
 <CAP-Sd9_iAujzVgXyGV1bW1nzU8T0LjNnpDSMmSb0Xmk8jUdc3w@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAP-Sd9_iAujzVgXyGV1bW1nzU8T0LjNnpDSMmSb0Xmk8jUdc3w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179664134120.1717273.8990250680323697032@mxe9fb.netcup.net>
X-NC-CID: HOcE5zMy3KnpHA6J8icmUADarHn8o4/K/yMSIIBy+6j5BpR2RWs=

On 11/25/26 09:54, Seylon wrote:
> 
> I would like to report a PCIe ASPM regression affecting an Intel Arc
> A580 connected through an Intel PCIe switch on an AMD Ryzen 5 9600X
> system.
> [...]
> The last known working kernel:
> 7.0.14-16-pve: ASPM L1 enabled by default; GPU idle power approximately 5–6 W.
> 
> The first known affected kernel:
> 7.0.14-17-pve: ASPM L1 disabled by default; GPU idle power
> approximately 40–45 W.
Unless I'm missing something (which is quite possible) that sounds like
both kernels are based on 7.0.14 and it's something Proxmox changed
between -16 and -17. So you have to talk to them.

Ciao, Thorsten
