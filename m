Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.59.206.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736228;
	b=0OUeqqIQ5LfUQzTueeZNgG16Ufi2gDUFiOiMT3WwYU44HclS8Be1ZKKinsiMd4ubL5hN
	 3t+DrKhvRdrYLta94BqkaeqcPFdAFmgYAIZ1xWo9qS3ETVAhnsrSt5kafNnVzi18T+T8W
	 V04QtYKVni3zLo2EE/Rxf0Q1cgvTSiUpG1QcTZ3cxaaVIpCyRtQ4luIHQizyv8uJ5Ct/S
	 NgFlHb9b7XxxWHET7jQwUOR1qIMBR+hEn1vaGYGhflGGX+LXPqfkFSXaX0GoytRDcP6yK
	 UEiQVu7L3EHJ/+hDoNivhi4HNhMtHMjep93Ro/syJZ1keYK3GM22V6JrHweZ2zn8mWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=G8tAOsskpVRBTPTZS9uUILeYn2wHwifoYKEF5fW6LCI=;
	b=vY0ganqqnCbuTkeMsJFgT1VT3ciP+4H4qjkPSE1n2Zta1XdDOB8dCB0YLqZHTe1WtHZL
	 IuBFSyHmc3UdpYJdtCYFubZzRNZOXmGmiGWUdOrjPIx8f+Omo5vi0d4ThZ5wX5q5ytAwy
	 /M5ILQDSv+kU6jq9kIna8U3RZqnOk7hD3ka3nf4TRKjq2Qz2gB2SC5jn9OfXxAXl0FROr
	 HcG3PgkD22cnzfMMYq39fTNE+jQ521LErf6KeSlxk492wyYkQ3SKdAmPHnImKRR46Tq+4
	 Fu1Vn2kyGhedXD6cplZOyz8+aU8LdDtKnFkcDtKDX7X3mHosTeXQ08ia4KPnNgO8gZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=jmO1pldZ;
	arc=none smtp.remote-ip=194.59.206.189
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [194.59.206.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492F2606A33C
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 13:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492F2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=jmO1pldZ
Received: from relay02-mors.netcup.net (localhost [127.0.0.1])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jkKRK1twKz4LMt
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 14:23:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796736205;
	bh=G8tAOsskpVRBTPTZS9uUILeYn2wHwifoYKEF5fW6LCI=;
	h=Date:From:Subject:To:References:In-Reply-To:From;
	b=jmO1pldZtn1Vzmo0PKF0/4nFbdDPMW7CeMDHadXnRHk4PjVPiurm+LGxZ5Lpp1uVj
	 kdWWY9JxSdk6fAciXSVM2f/fl6AGKYHLNfxzbRVYxzLHR2yZExsy7VVPE7WotAoOtr
	 X/jI8YblC/gdYvx0Zgnf8OQwAsIUdxnApDC/+plAnJ79j6ERCO5bCpul542j0X/RxK
	 6h/0QcXFPii3hctbGjlztupi604wX3ytGGkE13RDNVEJijG1lUtWCa9QRW+FPM6FMs
	 kGtsd5yKGOBAchxUrFlF1AYQXp8CisZhoqmxBqwlpviItR0Phs2gB4ntN5gJRLjARf
	 Y+/B0cgA5WKVQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by relay02-mors.netcup.net (Postfix) with ESMTPS id 4jkKRK1BPzz7ylr
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 14:23:25 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jkKRJ6qjpz8svk
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 14:23:24 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id D53AA5FA80
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 14:23:12 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <997861d0-b36e-46b3-82ac-c707c0047edf@leemhuis.info>
Date: Tue, 8 Dec 2026 14:23:12 +0100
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
X-PPP-Message-ID: 
 <179673619304.2508565.11083072775369566541@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: D53AA5FA80
X-NC-CID: 7LZVbJ/n1fKGCDL66dzKofzadjGMdwJyjwkuYQ6+XmnUX74JUwI=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/all/20261207204041.9687-1-christian.poetzsch@kernkonzept.com/
#regzbot dup:
https://lore.kernel.org/all/CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com/

#regzbot report: https://gitlab.freedesktop.org/drm/amd/-/work_items/6263
#regzbot introduced: 924dda024f3b
#regzbot title: drm/amdgpu: first compute job after S4 resume hangs

#regzbot report:
https://lore.kernel.org/regressions/179589234320.273234.15340882774679334017@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179591034358.284355.6200921531953760761@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179623794408.488375.11376087660546252777@kernelci.org/
#regzbot introduced: b3e9c396d0ac

#regzbot report:
https://lore.kernel.org/stable/20261207-em28xx-fix-v1-1-aa6c332ed31d@tuta.com/
#regzbot dup:
https://lore.kernel.org/lkml/CAK8Z4SCRhWcbL5i6NgwiLWDCX48YbMfcJ_%2BnFrGxKMZiN1vG3w@mail.gmail.com/

#regzbot report:
https://lore.kernel.org/lkml/20261025122411.14550-1-marcin@mennemann.net/
#regzbot dup:
https://lore.kernel.org/ntfs3/6adc95fc26efdd1658b01fc5@mailersend.net/
#regzbot dup:
https://lore.kernel.org/all/43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info/

#regzbot report:
https://lore.kernel.org/platform-driver-x86/GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com/
#regzbot introduced: dcabd63cd12c11
#regzbot dup:
https://lore.kernel.org/all/20261025073406.10085-1-nonameblank007@gmail.com/

#regzbot report:
https://lore.kernel.org/lkml/581128204058725416570264.8152.2026119193410@darioackermann.ch/
#regzbot dup:
https://lore.kernel.org/regressions/630330232567670562275469.6204.202611921938@darioackermann.ch/

#regzbot report:
https://lore.kernel.org/regressions/308d8c8a-263b-4576-980b-f89cd9a9afe5@leemhuis.info/
#regzbot resolve: fixed squashed into the original patch
