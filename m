Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705013;
	b=1PL5oAwYNMUgpIoCZh3GOwUa9zq/9lQwdnqhYKOnCBK90rzFdUUfaDl+M5XLxTV7gVMn
	 KJ0wlI9fOBYNrR6ffasG/fziSSIu5+BdKpmjw+2PG2Jfnh9QbcMWRFpVzw5trjVzV/zZM
	 g2RLOWcX4oyz3W08CMzQycuULmyg8GvueEKtd8b5XlP8m7Q8f5v3FlfwqMdj3PFN2yeEC
	 SLBd5BuF6yejuNlvQ1kslwg1E4hXwlETTXgh1nmPABVPSfkejOs772TpkkaCNhWR1/s0G
	 o67Htrs/SfDl5uIT2YCrKFD5aciga6dZw9V2C7N6c7gaURwe9qpR2o+KfrCzE9SMJxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Rspamd-Server:X-NC-CID;
	bh=o5XUKe7i/xe353j9uPCL5vplr18Bgc2XVNqWoge7qdI=;
	b=vB9KqJq8tDQ0BW0e9dAYPbKSBuiitkUP4wtTWUcbCWRvjvlrDYjObtjomC5CmPR1mnwM
	 SSAy5U1vcB8DOzb5Q2ypS9ZOUlPaStx7SCdt3Cgpp6zdQoM2vvBshGDEnGhyurzmv/ZsV
	 PhjesNxUy7sxyqyV/chzCMYle5EZDzGMr/ffb2ZMK9NmSJ3PnapD51rkGB6lB6IRbw8T6
	 93e+32TwheSLCIgcnBEK6p8tNwG+dG+jCY6//UO8F0l+9Au31yOL4Me9Uot/wpGHU7WU1
	 QyjknDrRXJvsBjJLfTvdrESRjncQBeMQrOaKXpuS3HZa2OMItn1sCPnFbuAR7N8Sb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=cUgJSF3t;
	arc=none smtp.remote-ip=188.68.63.174
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AB1606A332
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 18:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AB1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=cUgJSF3t
Received: from mors-relay8204.netcup.net (localhost [127.0.0.1])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jsCk44Wzqz8l7P
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 18:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797705004;
	bh=o5XUKe7i/xe353j9uPCL5vplr18Bgc2XVNqWoge7qdI=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=cUgJSF3tBWoHeeJ6qis161Bsk0kCtnEX8ReYT/KQ9BXlYTgA/k6aWiv89PaVa9f2F
	 TQT2Amgj4RxGOi37AOOrkcJXekq/MsiLsVW2xFfh1QuGg1nNk6h2dVttHw7kbHHm1c
	 u9djiag4ZBdZoprN2sUXfJ5Mjsj3o6Hqp/PEIEGZibAieAN2UPTdWO4ezRsbDnfRc5
	 fQ1f/t5vdYqj3jXuowyin/LJVYI64b/mYXO5sNaTeLIcR04yufl4QTbf4ohgWgW78o
	 0B1DMz20KlngkwjSLpgdGXPhjcvi/j0on3CwisBz2843WnS4mj+PtRkn1/Fs93xzVL
	 hK49qMcs7+jrg==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jsCk43qYrz8l6q
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 18:30:04 +0000 (UTC)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jsCk421w4z8sgw
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 19:30:04 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 5F18B5F77A
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 19:30:03 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <8fbef1df-e62a-424e-8386-d0f528f3ce4a@leemhuis.info>
Date: Sat, 19 Dec 2026 19:30:03 +0100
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
X-PPP-Message-ID: <179770500370.3691374.947622673970822763@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: 5F18B5F77A
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd-worker-8402
X-NC-CID: 672UhcX/gUZwtNYguzArtmG9selvlNZHbHZsCNJ+Gw+fTGIKs0A=



On 09.03.24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.


#regzbot report:
https://lore.kernel.org/all/20261218190426.4108813-1-snoksrud@gmail.com/
#regzbot fix: gve: fix checksum state and gso_segs of HW-GRO packets

#regzbot report:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
#regzbot dup:
https://lore.kernel.org/all/179769954330.479296.1985115773266487084@kernelci.org/

#regzbot report:
https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
#regzbot introduced: c38f4e96e605
#regzbot title: cifs: buffered write returns EFAULT under memcg pressure
#regzbot fix: netfs: Retry atomic copy after source pages are reclaimed
