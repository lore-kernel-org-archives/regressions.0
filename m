Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.247.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967326;
	b=lI6hyQOqOydsb3qVscNHd49EDd/c7JQoktT1SxTGxSOLdE0tyb7Owc8Mt3a0PWIBK8ZE
	 8utCtVLTSZo0bIcGloGmXUKJa9GTs+FnhXB0VyzkqFdCiksJljhIGp+zbtUiem4mMyl/M
	 otXZ63QYLMzlletiotV9JNQ/2y08D/FvWg7Dmf7T9k52GJDRn4EbCebibaasuLTEUpWDJ
	 wxxMe+I0dVye2xz+eiwE8kx06s9JJaG5drQc/BTMBgkmO/NnJbWUZEEHXakSpG07wGMGj
	 TEaQLAOM8LV7KlLDnqMjCDCjlTWaAdiiDbS5oZVJEotZhD4OQlBPOKiVnRX5L1Hi/UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=mRwjnSH8Sy/O0WCbR9evivYwJqh9gMCytHVKCntP7i8=;
	b=Q/9q3+C6pKzOdSpVvRQahK5JBiSEO8UqdfBp5/KUUtaKPljw2L/8/RGxP4J7pdjuGxcI
	 5zIlmzkbXScdMyvrjEwi0USqM81M4CeJLxEHfE9hcyryq53GHuMXfV5EPw8q5r0dhyFj2
	 BrsWz9WLC2jYO5e6ltkM/wItpe74v2pfyvYt/mjxk3aPTbIBwd9m+AqiPky+HDVAnJ7Ns
	 LsVrHqg1rJ7lNaXlBFAqG7wvfNpPfN42ebp/KuYJmBb+qwuhy109CclRnqrOE3VLoKXKp
	 yGNhyazJE9+c8LpKodOhbtMozrpKF6PJpaHR4XUMuvH1EObAkRxdhswJ38hnzeMYCqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=B9l51lBy;
	arc=none smtp.remote-ip=46.38.247.119
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [46.38.247.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E558606A325
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 05:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E558606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=B9l51lBy
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jlyvm5Nn9z8Zrv
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 06:35:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796967316;
	bh=mRwjnSH8Sy/O0WCbR9evivYwJqh9gMCytHVKCntP7i8=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=B9l51lBy2gfHq98wOy6ogTd8kmxPeWhPzJpoDkXG/IKDSXldSj4j3i8P9tbsjBnmD
	 BnlqBXwQXPZIYNhXh4mso9fteMlxR7vNNdgnyRoQYgMNd6bMr4YMQ2SrKoXa8rQ75w
	 JvRwJFvJZhMxNLi9T+kNhMIFQO8veXcEsREZxxMsz4Q8GP/m5E+w2+30rU42i0ALvd
	 6Nn/57Qhn2EEwp/FDOrA9M5K9XRDnrQGggtKHCVOf1DDd6CeC6XV4KGpU0BXXYL+ez
	 fMrDhmn0eIpPVEFvW/fnt5OkSUBhEIgwDxMHpqJ0L8djBlL3qOXF0o+Jds470HgSzR
	 SK7Bil+/CD4qQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jlyvm4gmyz4x8X
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 06:35:16 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jlyvm36PMz8svX
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 06:35:16 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 3A6A95FB7A
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 06:35:09 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <f3125674-ef82-48f6-bc6e-3f8f2e2dfbf9@leemhuis.info>
Date: Fri, 11 Dec 2026 06:35:03 +0100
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
 <179696730941.1761948.17386835947122941705@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 3A6A95FB7A
X-NC-CID: GKVOSLk5V42PotlwDtdcFV2XinR+1lsNXyeC6rD3KzPRyW4gepM=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report: https://lore.kernel.org/stable/874icvjqzl.fsf@netris.org/
#regzbot fix: Revert "ACPI: scan: Stop calling acpi_bus_init_power() early"

#regzbot report:
https://lore.kernel.org/linux-fsdevel/20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev/
#regzbot dup:
https://lore.kernel.org/all/20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev/

The following is an assumption due to lack of feedback from reporter:

#regzbot report:
https://lore.kernel.org/stable/CAGyO31tYkSetfYtH3pcziC3=jM6mxVYEsw1BieUxv9G_theY0g@mail.gmail.com/
#regzbot fix: ACPI: PM: Avoid initializing power management for absent
devices

#regzbot report:
https://lore.kernel.org/all/179696154328.17893.3151886396219953252@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179580954555.221446.8765451637967038515@kernelci.org/
