Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210972;
	b=CZ0HDMYeodC2XgJ2Aqpi43K2y+3L88QDTsFZj3FPc6rp9Ot2kN6K+8VZT4JP7I3LiJXP
	 Z9qAiOaMvmSwxZQeA1GGxjS8+LFaI/TPwkFsjpw3q57WOs/wxUXnwUhPkC0aU+c25W2Ic
	 HO5k4xgwyUPOGjTCPGdxPXJSqa79gZReei2TbzBVO8zZVujUvGi3YO7XsOQ7m6UpoMsm+
	 5iGs+m1PYMFdfsynF9BuLnXd/srl4IFRtabOBkh8S0fMI+5hnogMNm8TtnUvDtpHnTfWp
	 kuuIHqkn/eOzQ07st1audqHJ/dWPoh8V66tk3GIOZ9LI5kWcIJUzb7zG1xvt7KisMuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=N/r7BBovtYTzw6i1F7wpNMIR9clOpym6mIl/aijFsw0=;
	b=vFWP5IVq2bvbQvzy5n7jRZFpDjx/Pv6OvqLYNXO4tR4/a3zxxifavgcrCA6ykRR3RpSs
	 +Tb8uuDhi1in4meuNglR/7MhxhakuhC+XlmcJUa1jRBYRIWRvsDP57WPAUOQZq0gkPopH
	 I9OHjTPqPipytOjMBzGJqsWCQ9DS/I2qwFYk6BrYR/Qbpo4LvYGY8v0Ae0MPSCY3UWdtO
	 th3p411Ehled3fu2Yje39b063euEH8ATaW9fjNWxOx4mvMdaJt47rJlzd5FuBBGAZMKaX
	 Sipe3vQlU3qRO9xBe9z7S4ZT2ZPZc3YhAmiVV2Aorg1u1JlJfim4Ntcw/JT8uy+vs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=PlEAwXtB;
	arc=none smtp.remote-ip=188.68.61.107
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876B7606A322
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 11:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=PlEAwXtB
Received: from mors-relay-8405.netcup.net (localhost [127.0.0.1])
	by mors-relay-8405.netcup.net (Postfix) with ESMTPS id 4jfbBX1LCFz7FRw
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 12:29:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796210964;
	bh=N/r7BBovtYTzw6i1F7wpNMIR9clOpym6mIl/aijFsw0=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=PlEAwXtBGHsu66UnWYpQalOCR0QJR2F56i1Nc3Ln0Ll0ThERcZj/Obm1xRnS+8WPu
	 m7i8gkdE8X5yi8tIyLcV5mE39fdc2P/hoOMmlRwoVscGIF8J02JWcjTXhnCkEZTZXn
	 e+jphbRHVJUgB32znnfZrnyGS6cSRBDKKR4SYZ3j3au1I3YK4ZRP/CTnOpTX81PZXG
	 T5+8s9MH+jV5iXwcch3xM9t6gMtu6xTRoKerH4zrDpSOJ59/PiKcQqnDGRgR8mecOT
	 IRTnhP3WFMBrB5Pfnvaff1c0rmW63QZ/ci0lBiDgUofGb5PMF0hxYjasFEOe7Dmocy
	 sfXA4nr+EQy/Q==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8405.netcup.net (Postfix) with ESMTPS id 4jfbBX0dh4z7FRt
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 12:29:24 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jfbBW3JLMz8v3q
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 12:29:23 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id A8E1A5FA54
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 12:29:07 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <d25ca18c-deb1-43d8-b025-264164d294c6@leemhuis.info>
Date: Wed, 2 Dec 2026 12:29:04 +0100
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
Subject: Re: Thread for updating minor properties of tracked regressions
 [consider ignoring it!]
From: Thorsten Leemhuis <regressions@leemhuis.info>
To: Linux kernel regressions list <regressions@lists.linux.dev>
References: <fb0c84ab-5407-4a17-bbe7-832d8c4a51da@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <fb0c84ab-5407-4a17-bbe7-832d8c4a51da@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179621094788.949751.15988752069801082506@mxe9fb.netcup.net>
X-NC-CID: gRwRkeNKlRVa750bSeI71Xh656BPM62asPnRF/5GwHDfZv94kFI=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/linux-nfs/SADPR02MB57477008DD7FC05578586D9C93E84D2@SADPR02MB574770.namprd02.prod.outlook.com/
#regzbot introduced 246a90a5109b
#regzbot fix: NLM/NFSD: Fix lock notifications for async-capable
filesystems

