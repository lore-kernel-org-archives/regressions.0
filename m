Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142652;
	b=YU5tOE5J+M32KEYY9q/sxEIzHuG4oiwpkNPJB0ePE4i6mCAQcD4eZqPV34WgVWx+SS9F
	 P+0hO2MojpfZHBkKhc8IkNVAl7OqaNSQ8P+Svk4c6Ni7qHqGypuzYdU9zJIWU3LDwZ/0v
	 qX1FnRKcBGhbkzjNSNMPM9JYVYsgn8XhxiLTd98eFQL9/R536797JFa+c4BNd4KsvX9pR
	 0PyfQnk3HQh1O5gBMytYviT1vBEc3eQjGsfIophVkVAxKlhI61N0wQZvX+RIOpzCzoojl
	 Au2GGdGzCCFFMUisjvs7VrOz7xJZSwtFvUHgo9XkJfhLMOZqhaCZ3xN0kOF430xL/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=MjMiWanflYfrLUq+tXOCqsfLYzbc43CCVLycEYpRSIs=;
	b=yFDfbPWx2octmPgHiNg+ql2UrH3S80xk5VxqdnsdqNePDPKa0D9nBiLav61DRjm05t0K
	 H6XJ68zgWAR7c7D+umvBPgoNpNXLNlNAqVEFQjZ30eRdegmoliQyroa7oimUXWKZdXq3A
	 QVwlzcZQt+yacB0PwEa9YKFWRXFS8ijrx4P1VI5X1TtjuNcWQv7ICeWRg8tTJH6GwXGfs
	 JlKwpBk0CeVSPKAfY672IejESZzmY5IX8sDGqaevZTIIFFLwYr4eRUXbLNI4BfftaZTxV
	 IWfh8qtAyL3/GNB+m7yA3UEDCdLugMWuxpPSdGC8hqfqFWsHzt+8oroJWzfFuioGGRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=BFRzU4pL;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70890606A31D
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 06:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70890606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=BFRzU4pL
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jnClP1CBXz9Rvv
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 07:17:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797142641;
	bh=MjMiWanflYfrLUq+tXOCqsfLYzbc43CCVLycEYpRSIs=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=BFRzU4pLySYsJ/4FnY4LH9GYN+eixW+vJbN+r/D8Hm784Hetqp0p2ghhYI99R8BdE
	 Kzho9uXuTzExURX/mTmzCbkVA5tToI5GwaF5gyFTVjl5FqrJlTA37v939jz3VW0120
	 fpryWNo8rSa9LuEIqMF/5CCPoQeejxJo6W4nJ3ZRpJImvjBr/ewdeG/1r9zV44PW2J
	 IhpM/rLKTEIQsMgfLttqcjd3R7Cxv8PuV/fvnHaQhM5MRuPxq9Ru3oPj+Ew1oi7gos
	 muiXH0SXpsqWG+KAFotrCcrigkg9pRGTcjt332nW5vgbS4q95zwG93zgpZGPE9RwtC
	 t0onQClR5cpow==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jnClP0VJnz80ZR
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 07:17:21 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jnClN3Vdpz8v5X
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 07:17:20 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 97A165F989
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 07:17:14 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <08efd6e3-4bde-4f22-a360-c8660bb892b7@leemhuis.info>
Date: Sun, 13 Dec 2026 07:17:14 +0100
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
X-PPP-Message-ID: <179714263479.2153039.1365778135350789831@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 97A165F989
X-NC-CID: ZQihv2eZfMexxOKUJOoPcJDgeznK0y0pJLJWGWboSCvLzTuZnEs=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com/
#regzbot dup:
https://lore.kernel.org/lkml/HYhMd0Klo0XE_yiVY7XmsgyKKFDwKHfKRy22KrycLcYd0V_ykA4xdbBMJXkA07YX3os6qK-NhMIVi6ITo-CkNIIF0e-GcI0UwwZmdDhAJ0I=@protonmail.com/

#regzbot report:
https://lore.kernel.org/all/TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com/
#regzbot introduced: dd214733544427
#regzbot title: Bluetooth: L2CAP: MTUsig (48-byte) check breaks Huawei
FreeBuds 3
#regzbot dup:
https://lore.kernel.org/all/CAO+L2eoKQOemBKE+DpT+a5CsREhrmW16kGamN0CgtaRAAXM_ug@mail.gmail.com/

#regzbot report:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
#regzbot dup:
https://lore.kernel.org/all/179713074388.122585.15353400990382575943@kernelci.org/
