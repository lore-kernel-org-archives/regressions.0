Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832594;
	b=BSItyRfQBp/RcimSOm5I/JwEpvZobC/1QVYAJyuVBRrjLT/VyOZmVSh59DGzk1U0QTBK
	 aav6vCBlFjgq7RBjgXvB5v9be3S12yB49r2pfMLSMViLnHklOy3ee2c4xEEkgyxftoncW
	 t8kP3attZyRa1jQzsTO5yqwKx8gbu1H76HqRH4BcNV6gKCR9CDVYOTqngTnkLHhZjpRMu
	 i36D0ijsyl1c0WZbjHbIBhrjxbNrYKK8cxmgyuOpA3h9uK5hv5JvyWTO/YA1HOedoLstA
	 reGqo8IuzLCYDaAx2OoKjeb5YwBU6D4MlOywmw1P22xK/71ymP1Mivi1ZqYPEEjE0fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=4lJRtu1YtT/xQVj9MJRuF+v+DgMI/2ofuIYbh0werFY=;
	b=y+kY4J0DiY0UIVPHq8sCnFL7ZOBD7WebHJZ8k6dX6yt2oWIF+hesLWSuJi5ZXsUG+YFt
	 n52MFOSXPbKc2coOnS+7qVv+heh13fbZWiKpORunybqyXFcZUYnWjmnJyQzUDw7t30tO1
	 OzMc/7czA67gbCKVkkTU/BVY++VtQivFMsstOT/IgTrEosmStow4vEtlPXyVENaLD45S+
	 ICgcqEZFpTmzMk/1P7gAH8ZVKmj2TelLj+5e281LoVEzxurKBI/oPSMEDUvxR7HMpk9lK
	 WpmrSALIC/O2Biwg7L3PwIrlvDPU5K3qAuIWiHAbXxex0UUoPF4spop+Ta9al1HRsVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=fu3ERhLH;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04690606A32D
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 16:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04690606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=fu3ERhLH
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jl12k2G5Lz8K14
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 17:07:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796832478;
	bh=BDmt00KS3mavMpT0hD/QGG7k1HniBF5PtCYHNRpBvuw=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=fu3ERhLHGbEj6kFJmYGmjbiaQg9FdI8U6E4w3f89peRDU8IcrqKlE2oB0p0oltvhV
	 AaDKzq0o/MxBX68QP/H8lJ5r0OJaJccJ3YscajEPNYB//FqbIORCKJH6iyL4Aql1X0
	 3IY79Ge+NrMlchdrhrQhnkZo2b3BgB/Wf9Z4rmqKVjr7POwc9POY3TDqtmlKKSUeVW
	 nWrt+1XOS8d5hZqWvZc5gXd7JaCvRH4Re5+4lnms76wSt/2iAC99GGATlK8+dSerT7
	 LyMNIcceWmRryZO4bBpcvXgZDPJhu6IrXpFUMDdriwWQxa1NEQW5vLqdKkUZH7Gnxu
	 yPgRmEEpYQBqQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jl12k1YJhz4xtY
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 17:07:58 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jl12k01GTz8sZN
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 17:07:57 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 69FC45F8A8
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 17:07:49 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <6c39df1c-1235-49a0-a209-22fccc414d3d@leemhuis.info>
Date: Wed, 9 Dec 2026 17:07:49 +0100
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
X-PPP-Message-ID: <179683246961.106373.4295692049724825658@mxe9fb.netcup.net>
X-NC-CID: G24xV6CJGPPwgRcoKT0WbveqSLyw1/QcuPSEZDc+NDTP3YACZ94=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.


#regzbot report:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
#regzbot fix: perf build: Do not use the mypy cache

#regzbot report:
https://lore.kernel.org/stable/20261207204041.9687-1-christian.poetzsch@kernkonzept.com/
#regzbot dup: https://lore.kernel.org/stable/874icvjqzl.fsf@netris.org/
#regzbot introduced: 4c20b872f666d0

#regzbot report:
https://lore.kernel.org/all/CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com/
#regzbot introduced: d1706f9da9f40df
#regzbot title: PM: runtime:  PipeWire startup delay of 10s

#regzbot report:
https://lore.kernel.org/all/20261206230214.67295-1-tj@tjozwik.eu/
#regzbot introduced: 0c2c928ea7d3
#regzbot title: platform/x86/amd/pmc: Acer Aspire A14-61M does not enter
s2idle anymore
