Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669093;
	b=MD4M0osE1DqLUYUzmmB6k3P1Lc7Ko7k7rYlsgQeIeYqX12kNV9d0e5tRTh9S/eUEFCWb
	 EiwyJXU+WRcWziMYHg6HE2Mt5I//y0JQ2itB8Qu+1xA2zeaXc+Dk6ha5QqVFmxIsPOu+T
	 C2N9RsnF+vHX16ojhINiPS21RuZHh7wX4YOIw59z6h65hXZJRit6rTeiZUb58hn0itH+2
	 O20PdmbW+a0KX6ipaIoZjK7n/5rVx+leMJ1uSnE6b/gSft2eohxjr4kJPGFsDBVxGPIQJ
	 dybvEiEFUJ6XYwOrhdt3Ki6lI44ghimDdLEST3N8WFn5iv5CzUrgjiW0bh/lFsQ93xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=gYgfnGpk67eapEJReHvEhLbnByaaMWXwnXNg8Iaujp0=;
	b=ak/BsCEBCJ0i10VkPtyK3NJ0A5Mk06XIos3aelXHbuu3n9x+K9SlgELSFO35ocB+3oo3
	 cUfCXRJDt5rH2AV315fxnFBNyosQrr1o9Vn6EGrBxosW+LQ2ed99Ol+dYzdyc+VgYcxJQ
	 WvHzuL0S3gE9q6XSjcpN7OSiAB7a7pjmrfha6xj1hxwhqYhKk4hlqedz/orxv/5oWolE8
	 Z9TwgjUC1vSTauJ9jjqUxbNwAH4SQjgNzF8eItHa2GvwaxKGB6EZsA9pDtvU4pHXLw8bD
	 KdG3bWOSx/VYg3JtpB2GL2p4/VvDFTt0m4/FVOIAwYkq50AZ1rpJGKXcotHrWZJ3n1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=BHpLIWbi;
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B50F606A333
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 18:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B50F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=BHpLIWbi
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jjrcf1Xldz6X1K
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 19:44:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796669090;
	bh=gYgfnGpk67eapEJReHvEhLbnByaaMWXwnXNg8Iaujp0=;
	h=Date:Subject:From:To:References:In-Reply-To:From;
	b=BHpLIWbiO/MteI069Tzu0n0UBFfJwY/g1R7TiSH5wHUSX4Vzc3j3+85RdPcVdLGAl
	 NaV2UCDq4HFkzzk5y85I0Rgv73KnLbuDTjhNeIfSpraEdHo6UNEfJmjvrAL1QIYltP
	 M2T2KlBsGhMrpnwdMjo0ikZ/Xzp4kxS++EKrkS1VY+ssPyhW6cPUjDneJ91sU+pSZC
	 /fBtQnQ4SXGSQ7heqOFnzHLhi6bo8Kv/iz080YVVnndSA11YzFq0dVCsFgrZT1xKud
	 23yVdqfeRYCLRNEDWzuHKt5YqJhYcLhFjZH2pXXx5wMG41vLobcVmDBWdDLNsnJYTZ
	 u3Z+h9ZVf6b1g==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jjrcf0kZZz4yhW
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 19:44:50 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jjrcd64Rgz8svJ
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 19:44:49 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 106E15F9B7
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 19:44:45 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <e1e5bf55-8067-4446-93dc-b8b3b8158080@leemhuis.info>
Date: Mon, 7 Dec 2026 19:44:43 +0100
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
X-PPP-Message-ID: <179666908525.89147.8643435438581244219@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 106E15F9B7
X-NC-CID: 2Ao1t5PZ2lKglEFkenOfMA1DkONC501duLkFE5egsf4lmq/LvBw=



On 3/9/24 11:18, Thorsten Leemhuis wrote:
> Hi! This is the start of a thread I'll use for updating minor properties
> of regressions tracked by regzbot. Consider telling your mailer to
> ignore this thread, the replies are unlikely to be of relevance for you,
> but done here to ensure a public paper trail.

#regzbot report:
https://lore.kernel.org/dri-devel/CAO7JX3mskTrStdbiLGAoCAfvTEYiuGF-1_nFvvGhZ4WyG8nHyA@mail.gmail.com/
#regzbot fix: 107c75e12f1ae2

#regzbot report:
https://lore.kernel.org/all/179619168710.49678.17788537403657229665@lamco.io/
#regzbot introduced: 9036bd0efcb6
#regzbot title: PCI: xe complains about not enough MMIO resources for SR-IOV
#regzbot fix: PCI: Fix composite resource sizing

#regzbot report:
https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17997
#regzbot introduced: 9e7a9295c90e28
#regzbot title: drm: i915: WARNING when system wakes
up from sleep
#regzbot fix: drm/i915/cdclk: Ignore the DPLL0 override bit on
SKL/derivatives

#regzbot report:
https://lore.kernel.org/stable/20261201180905.2170289-1-jbaron@akamai.com/
#regzbot fix: 0f4a57e44c243b

#regzbot report:
https://lore.kernel.org/linux-wireless/20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com/
#regzbot title: wifi: mac80211: wifi stopped worrking with an 5GHz AP


