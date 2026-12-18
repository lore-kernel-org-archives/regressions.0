Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578692;
	b=YAkKCn/l9JvvRJQFL4gy4nGjoo1A5+/o/11iw4UJIkgn203JmbgczNCTA2RqhBeZEsfj
	 gHqtp4j57l8iZXJUcni3U9CX0at+vtACHcChs9fCsvpHPQz909H6gICrKHOmJoUQwA28S
	 bXIuTfYMVMSYq3YRJIk7A2tMJDUVn27OsCs4BN2uddsZHLWd75TXDW1WGcZEI39odCmjs
	 l+I2s5QppoIHxV0wIguuLt183r2yj8W+KeueDoolwhOpZ/o+/7FybXBD0LSVbltRv1G6O
	 mjqwgz7MNqBOI0Cc9W+QGCR5JrZYOGRH8tl/NPC96Bx/ekSZMWkDAnqI0z22cMhIBvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=4nfyWJFlcegAM1q9NmD5sV5KbCp4Q4D/SvRxKqwf7Lc=;
	b=Ikvmnf5g8QO9BisBmyiFmUDko8Oeag4FA244x7cX4RJ3lgTd4AN1oDSPKM0K8q27+YHl
	 BL7mkfZ3dgB90jWgUiEri12xSx+VHSQcgUKMJzVNmzLiH0WKYdbDISBF0y7QDUZjO1bNZ
	 kW4DOdyYY4Ck6TSP0fzptgmpuJjrwTsKd9G5UK4LvNEOenksalfsbFt4Ahj6qQqbhEBjp
	 IfNouzxC7v4S4LG9c+QtHOAOR5tw6cB69iASHFFzA/Hicrjni6MxnPnUDfZpuqNjgfF4c
	 GVSCxpNQwyT9A6LedLqr7wASQekwkHrOeq2B0dHAYjx9ltKjjDw8/2xedNHsQEI8A7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=hCoTfZb1;
	arc=none smtp.remote-ip=188.68.61.103
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74392606A33C
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 07:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74392606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=hCoTfZb1
Received: from mors-relay-8403.netcup.net (localhost [127.0.0.1])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jrK080Z56z8Mnc
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 08:24:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797578648;
	bh=4nfyWJFlcegAM1q9NmD5sV5KbCp4Q4D/SvRxKqwf7Lc=;
	h=Date:From:Subject:To:References:In-Reply-To:From;
	b=hCoTfZb1/fWTHGdJq7S1Ot/xVY/YeYLc7cjXB7xKYutTnkwaMlMRuxZAOJiscbUGW
	 7DVlZiGFNtBv4htQ51mtGN/0YxAGiaSfaGFiBT/yVXz5KeTxvEYqb3ypXZYTloK2FJ
	 Txkb/SPNhdxnUuXlcI45FBt7ErxFNTbDksFmoUewFW0ab3GlmzXahBMgINPMi5LuGe
	 Su25Ezp8uFfwHJny99RQatg/2zcWAubuiaaziuZSUunxoEWsJNjiIP4MI5DUNoiWOA
	 5SituY0C3z8eUiOO3x326qsbvyhbcU1Yl99mKs9mlWOOlUYL5q8VY7aNSf/S+rEXG4
	 cniRh7tsbmxWQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jrK076xqyz8MmR
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 08:24:07 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jrK075LKBz8sb7
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 08:24:07 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id C35075F8BB
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 08:24:01 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <cb2246e4-5c9b-4944-94b6-e01ac0360016@leemhuis.info>
Date: Fri, 18 Dec 2026 08:24:01 +0100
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
From: Thorsten Leemhuis <regressions@leemhuis.info>
Subject: Re: Thread for updating minor properties of tracked regressions
 [consider ignoring it!]
To: Linux kernel regressions list <regressions@lists.linux.dev>
References: <fb0c84ab-5407-4a17-bbe7-832d8c4a51da@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <fb0c84ab-5407-4a17-bbe7-832d8c4a51da@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179757864205.625722.5826574585081636335@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: C35075F8BB
X-NC-CID: vh1Gw/do87q/gNZ92Z/BC5LqqCsxIDNME3YO/1uQkaK0b0ygrC4=



On 09.03.24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report: https://lore.kernel.org/lkml/ayLK_VgvwdSZITco@monoceros/
#regzbot resolve: was already fixed at time of reporting

#regzbot report:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
#regzbot dup:
https://lore.kernel.org/all/179753394376.375020.10948290744845791217@kernelci.org/

#regzbot report:
https://lore.kernel.org/all/20261218010636.260827-1-kernel@fyffe.ca/
#regzbot introduced: 8a3c76523e44
#regzbot title: r8169: transfers topping out at about 12 MB/s after resume

#regzbot report:
https://lore.kernel.org/all/ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com/
#regzbot introduced: 6d531b9af16e
#regzbot title: wifi: rtw89: 8852a: Wi-Fi 7 mac80211 drops

#regzbot report: https://bugzilla.redhat.com/show_bug.cgi?id=2592640
#regzbot introduced: beec6b0a30da
#regzbot title: i2c: designware: touchpad fails to probe on 3 out of 4 boots
#regzbot monitor:
https://lore.kernel.org/all/20261214035628.2306816-1-acaringi@redhat.com/
