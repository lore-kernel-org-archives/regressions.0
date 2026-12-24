Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111012;
	b=r4egDEdgoamw/nqBlM4B1dMAGIKLSTfjHU+MupV4Q2oodXK0o5g1wNJ/Wk3hA85PUAsw
	 IJsuf3DkV4snJviiN2NQSCZRtSM97TKV4erMaPRO+63uYWj0rynWW2pNB214zBEvcg0l/
	 av4K6BKq3rY9tR71HxNHcw+EOrIoEleyRHhJtM4bSm/X4e5mG8SRIM0QGhBJ8SSlX1ChE
	 fhFGwoVfEjyb692pZ8Mb1Of2at/t12CWjvLu76NzA+2e70kooh+JOa3tIvRt+gAGJ56Av
	 pZXpDZEYluig8Jtlb+WE0VhKMepxK9sjBKlazXg7LqRiU1lz+J/MtamQ32UhVF4MLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111012;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-NC-CID;
	bh=6vudjq0rGqvhhkBFIhwTesLPuefHTqypbX0umWKzSOI=;
	b=KmVMylPEl5aEFcg5Rmsn7XHgulCEfnCMo8FpNWTaSH7urHGuQOnW7SjEMKPShFfviYhX
	 ZgEsKXFuEAdcAxf4cm/axy/vdQZPPvOnZr+COVEdm2HJT0hg5h1Xz51UpS1XOh1FQ0oa8
	 IxLnVl2C0UHnY4CVvXqEZbPrbefswjGN9+1GY7wAvivxjZZmmo8847IjxUumqCoHr3ptq
	 DBJvghTLZQCjjII7kMa/OOqFxFXzW/ZXzczQOy+793h4gAo6faJzrqOhx7mK4egPLMOe/
	 ojpTYGeEj2V5zUyXFKUpbYXLW0qFNqWwD21pwcCMqITMsesNXsqPmxaoARpT5yzMUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=jj4NJXYO;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB03D606A31A
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 11:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB03D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=jj4NJXYO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1798111003;
	bh=6vudjq0rGqvhhkBFIhwTesLPuefHTqypbX0umWKzSOI=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=jj4NJXYOj1psIbCNGhGwYF6kX6sU5a30pjSWEHqMDqbYk5WOydg1AeIIdH5sEFUyO
	 dUU6Zk9Na1+7Pxu2evnaEe3dmijiAqYfYWiQ/QMKMcS4/a0Q0YHy0Wu0j0yzswwSha
	 Ac7jPI+FBSnDFdRhW4Cuz+2T2Lm8sHi68jlzCb0kC1Zg/k2fXDJt86i7YXBuTheeUQ
	 eGIbp3zOFWDmsURaVwb9YxsHnIrsfjHLIMgTBn0ujoDOgRrBkqjkdRNOG1XM7Z4qS0
	 X4kEYglvchrhLqReBi/KYtPROLga/GrxWJKu5dgTq7OEHWBGFhNO33jfyBj4VdCqCu
	 XqLUi5NvUTjOA==
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jw5sl1CYkz499r
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 12:16:43 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jw5s43CpMz4BFf
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 12:16:08 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jw5s41Sl5z8sbX
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 12:16:08 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 4AD6B5F958
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 12:16:03 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <390c6115-f2df-4419-b879-a6f9f0487a42@leemhuis.info>
Date: Thu, 24 Dec 2026 12:16:02 +0100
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
X-PPP-Message-ID: <179811096358.1874169.123916553165520444@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Queue-Id: 4AD6B5F958
X-Rspamd-Action: no action
X-NC-CID: VPsbN9c+Z9AraymtZQP1UX3XAaATyaplBMNEJH2D4oHJ8Z0bY8o=



On 09.03.24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/fb0c84ab-5407-4a17-bbe7-832d8c4a51da@leemhuis.info/
#regzbot fix: drm/amd/display: Remove phantom streams that have no plane
#regzbot monitor:
https://lore.kernel.org/all/20261223081613.3010603-1-ext-github@cwooper.dev/

#regzbot report: https://lore.kernel.org/all/ayqmOrAOREbtzgdZ@GRAPHRT/
#regzbot introduced: b9e7cb89aac8c073f29d897dbf5bda078237ca5e
#regzbot title: net: pcs: xpcs: the new unremovable xpcs driver breaks video

#regzbot report:
https://lore.kernel.org/all/DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com/
#regzbot title: net: pcs: xpcs: link detection on Intel mGbE broken

#regzbot report:
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9872
#regzbot introduced: cbe565475988
#regzbot title: drm: i915: vertical dotted line below the cursor
#regzbot monitor:
https://lore.kernel.org/all/20261222141219.80706-1-kelloco2@gmail.com/

#regzbot report: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
#regzbot introduced: 2397c70f76451e3d6b8f85458229b8f93b1f5c
#regzbot title: userns: audio problems and lightdm-gtk-gre crash in head

