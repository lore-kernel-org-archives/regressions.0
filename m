Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423326;
	b=ijbwDBSDsGuFF8F3nncT+F0YImW9DiTooFd2II67E9oEAa0/KRD2oA75ezrICtxTzLIv
	 kAKTJ7EciLFPlEIFe/NXVkwA3YTNMErRKUvoZmcfh4PzgEBazDp1DgvWH7v9aUh7OCrpE
	 qyQ7R3DmCueN38XKs7DiF2LaW3qSZ8WDAls9QNjeOE7vFatRtZOQQwbTjAK1xzibYJ3it
	 yFPG083g0WiwO/urpiEuUQ2TZneYkPvrmOvWLsTPW8ubcSvRuC9h2Ky0JDjiH1cx1o7ns
	 adJrHj7z4/+d25ze/R6wfd2rGSLA4fEepZcRgAhn5cerRd2ZCrMiniAKvpgvI09jdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=yM6HC29B8l9tMPRKtoWNAdEA2hyKusGEFaxZEs81h44=;
	b=JBlQVP41aEP9q/PGRmIyOVqM6DMzMqbIJh0QmQUwQVSNnG8mk9VTtynHdsZIH4Yn/LW7
	 AM4mM4fA/VNxj4ebh68Wf0rmrB8JO9tFChvTPdcOBa57DWUjr/MjGZm7V+EvH7HGbVftg
	 6/r4342uTWz3rN7AxcSrj0iLihNLPMKssq3h9Rq4zFuE5ESZv4E572cIL90q67SAL0Y/n
	 zvH30pVtRmWpqL8Ciqc3nOT1dFmNQyYHY9oR4VtguVn7vi0s8LOj3zwtfsfPmRoLGmE87
	 J7he2IF32SzYAku2/D03wIR3QjvOAubRent4gT9pqhjAxIZxP9/m0l7qlqY/mHaA3vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=FWjjdCfB;
	arc=none smtp.remote-ip=188.68.61.103
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D58606A329
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 12:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D58606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=FWjjdCfB
Received: from mors-relay-8403.netcup.net (localhost [127.0.0.1])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jqCY21fKcz8QHt;
	Wed, 16 Dec 2026 13:15:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797423318;
	bh=IVx0dVAsGyJllcrR42etP/swasnIG3Fw/SdrC1hIDJc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=FWjjdCfBq0IKPrc6wAze/wrGVKcUO91QfaV8slLHquwcSAqVFwBKMuIqzDM6znyzR
	 wrAluo+WaUCqHVkuBE2wQ2KXXxdA5nCXL26UeOY3uCzmWbEeENBqyFdw9KYjFvoqzh
	 QU9vaEQ3Z68Dg4ulGDIYDfQNpMnnVQ9gqMRwOpRkW9xlJlCyEdCKdtUOcpwnubDzm/
	 oqx+HwJ8ObVuTIjZh3V4N06sQsO84v1hJUI2JxEmdvTBA1upXwqm36txxR/rvM62ug
	 oZiAKI7FHc1LpR5af9zlbYUDXKUAOkEFaP7mnNHNZbhMyBh6UR7AXbotYhbdnwc6cj
	 jhnx9maVZGatw==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jqCY12fwYz8HPv;
	Wed, 16 Dec 2026 13:15:17 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jqCXz1t16z8sb9;
	Wed, 16 Dec 2026 13:15:15 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 5A8165FBAF;
	Wed, 16 Dec 2026 13:15:06 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <3396a2d0-13a8-4405-bb0d-4e4ed1b29b5c@leemhuis.info>
Date: Wed, 16 Dec 2026 13:15:06 +0100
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
Subject: Re: [PATCH] platform/x86/amd/pmc: Don't delay again after an aborted
 s2idle entry
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>
Cc: =?UTF-8?B?VG9tYXN6IErDs8W6d2lr?= <tj@tjozwik.eu>,
 Hans de Goede <hansg@kernel.org>, Shyam Sundar S K
 <Shyam-sundar.S-k@amd.com>, Daniel Gibson <daniel@gibson.sh>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261206230214.67295-1-tj@tjozwik.eu>
 <19158dbd-ad05-4d25-8b64-790f16654b16@leemhuis.info>
 <02befa6b-0137-8027-615f-b40ebe33e13d@linux.intel.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <02befa6b-0137-8027-615f-b40ebe33e13d@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179742330688.3537284.4877904360023666632@mxe9fb.netcup.net>
X-NC-CID: WxAY0+GFs2NiNL3nmUOuk3Qw0T9mZT7E2kkiaV+XQ+WvNoaNEDo=

On 16.12.26 12:44, Ilpo Järvinen wrote:
> On Wed, 16 Dec 2026, Thorsten Leemhuis wrote:
>> On 07.12.26 00:00, Tomasz Jóźwik wrote:
>>> Since commit 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate
>>> cycles with metrics table"), amd_pmc_s2idle_check() sleeps for 2.5s on
>>> every intermediate wakeup.
>>>
>>> A wakeup event that arrives during that delay, such as an EC SCI, makes
>>> s2idle_enter() bail out without entering a HW sleep cycle. After the EC
>>> event has been handled, s2idle_loop() calls amd_pmc_s2idle_check() again,
>>> which delays again. If the EC raises SCIs more often than every 2.5s
>>> while the system is awake, this repeats until the next real wakeup, and
>>> the system never gets back into HW sleep.
>>>
>>> This happens on an Acer Aspire A14-61M (Krackan), whose EC keeps sending
>>> UCSI notifications about every 0.6s. Since the above commit, suspend
>>> there no longer reaches HW sleep after the first intermediate wakeup,
>>> the fans keep spinning, and amd_pmc reports "Last suspend didn't reach
>>> deepest state" on resume.
>>>
>>> No HW sleep cycle happens between a check that returns with a wakeup
>>> already pending and the next check, so the time since the last HW sleep
>>> cycle has already been covered by the previous check. Record whether a
>>> wakeup is pending at the end of amd_pmc_s2idle_check() and skip the
>>> delay in the next check in that case. Every intermediate wakeup that can
>>> follow a HW sleep cycle is still delayed.
>>>
>>> Fixes: 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate cycles with metrics table")
>>
>> Wondering if this fix for a 7.4-rc1 regression feel through the cracks.
>> Merging it now might be too dangerous for the problem it solves, but I
>> guess it would likely be good to ensure it gets in for 7.5-rc1.
>>
>> Or were there reasons why nobody looked into this? Is this maybe fixed
>> already in mainline and/or next?
> 
> Not fixed.
> 
> I've waited for some comment on this (mainly from Mario who did take part 
> in the earlier change discussions) because this area has been tweaked 
> again and again so I don't want to act hastily to add to that pile with 
> something we have to change in the next turn again.

Understood, that' how it is sometimes. Thx for replying! And with a bit
of luck this will get things rolling now, too. :-D

Ciao, THorsten

