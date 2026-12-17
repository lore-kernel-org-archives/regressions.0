Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496624;
	b=jGCKPnpcMYXKpvBX8K9auX0y9fsSS7l7Ux9wBBi/Ex0n9TKfKesbP74xIlvkEg1gXS+K
	 pQnVZ+Fy1iJxxSR+552X9OKo5CNM+HGJawGmjrI/cz83cZMWo1/YDXSJZVc4redq8kg6J
	 e80dB9VDGVlYEsdgdwHgWMb3q/HYhGpjs5XMWuH/Y+zmNoHzW8p9THCE6pNcK+Hg/9DPJ
	 WClwfNZDeYyaqbXKuQSBh8ag6yCbmMlCQpkh2Z1fBTT/nY4zWuv9G1da5nNdBkGHaVEeK
	 Sn1qOqZ3ky+k3z8W86AlMFwzXWC25im8Rz9RVcl0mvAgOmOjsrDcVmDr8bxUUUPyUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=dntYSe+cjWYMr65XlnrfXeCADFsgDFBLHb1m8e3JsHQ=;
	b=mn9PBz8sCDaYAXT0zVcIeLRZnxfdPoXPYtfZ/3JQ4xmMPvpK2d+R4nIwN0geS+SJK+WN
	 bf4QyIoQe4sMYZQ4SXlQb0PJPbAtjxCei3/HIIe/fmWAf23xstlsbH19TSxoqcD1xVNDE
	 NUWkPvbOhYSCZKTLjF4x2Fckl1EyD/yRQqLkr0tEl/yJOSqlYPs2Qyvm3d8b2qwvIDJke
	 9m4NpzPeLErxlpryUu65lcGlm3PamzUsLCbSK9kspeAQRNj5A8jM8gg5X17ugQZFp+6SJ
	 mXo0Z7pbz64w+pdDZx47AhlKPcENpSc7ByI0cCKpCNxRjOQIu/kD7o2vKFl/2xHsNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Lm1EQ+ZG;
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA284606A32C
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 08:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA284606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Lm1EQ+ZG
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jqkf05Y4Sz6PV5
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 09:36:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797496584;
	bh=dntYSe+cjWYMr65XlnrfXeCADFsgDFBLHb1m8e3JsHQ=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=Lm1EQ+ZGFLgZmMYkOWm1FtD6BBIzr/0CSpVUPu/jTNF51MeSSdiuLjT5tIkixpKSD
	 hPDNd+FZQl1xZwp1li6hg6rz9ynUEwly/5urNNnILyDjmSCblB7QOVnvCTJHJH7bN8
	 NodC/LFQA/8tXGYqcu6pQI/NNpZ5bgnSu+GCfvBAe+6OolmqCGKISNIc6+pocm0H+K
	 /qm0DDRDY6qSpJjhpbY2YEL/1vwLdszt2NxS/0Oevr1muOzOaSpoNk9b1NYyu3BtX5
	 v+PkU3sWc6+aSmkfdd3H91FgJ1dqP6G7zuOSJoTNna9pZoUK87TUll5Ztgb1LsE07X
	 3iNimK95iS1aw==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jqkf04mx7z4wdv
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 09:36:24 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jqkf02y94z8sb3
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 09:36:24 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id B70785FA41
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 09:36:15 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <b0828837-9cec-4ea3-8978-983788c0ee44@leemhuis.info>
Date: Thu, 17 Dec 2026 09:36:15 +0100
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
X-PPP-Message-ID: 
 <179749657595.2015186.10025192480140810737@mxe9fb.netcup.net>
X-NC-CID: uVxQpBbZH9JdwbN5j14HQiaZbV5vCscvVAQqyoQbdzv70sDuTvw=



On 09.03.24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/stable/8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com/
#regzbot introduce: 9101e54f1b5c
#regzbot dup:
https://lore.kernel.org/stable/0220a556-d06e-4022-b16b-b0886a1a0973@gmail.com/

#regzbot report:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
#regzbot dup:
https://lore.kernel.org/all/179744394323.319132.6736295120924687413@kernelci.org/

#regzbot report:
https://lore.kernel.org/all/CAEKsbxKYQzZNjzYvpCptTtgz7%3D%2BhxA0sQJU5tU06%3DivTCLTo%2Bg@mail.gmail.com/
#regzbot introduced: 5cb8f2410bee
#regzbot title: misc: fastrpc: fastrpc_rpmsg_remove() destroys all
compute-cb platform devices
#regzbot fix: misc: fastrpc: Keep compute-cb devices across channel removal

#regzbot report: https://gitlab.freedesktop.org/drm/amd/-/work_items/6311
#regzbot introduced: 0b0ff65d3ca19a
#regzbot title: drm: amdgpu: black screen

#regzbot report:
https://lore.kernel.org/stable/323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net/
#regzbot dup:
https://lore.kernel.org/stable/CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com/


