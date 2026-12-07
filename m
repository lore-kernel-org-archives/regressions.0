Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644505;
	b=TsHN5MXB7L5YNI1xhOz65JCX++qLR2cgrwXdIJB1BIrf7mkK2FxQ6S2GUt8/HGTSFUta
	 bALx7LmvoJnk3XUHXrEw7v1k7dZBhjvY3UOjhkJCg0DgrFcYwuu7WQk7ctTuCy2NsTTZs
	 soO+f0ueJ3eXzkKfPN9tCmVO3DWqJPOYNxk9nVKlZ2BFae+vnLpXKdwLxxukSJeZG7ouH
	 nTDLfrZOl+D9V72ysgknYUBXvqGka36EE3eHjYR2qyOuBTS3A8uCffOHL8NKTuXnE3U9z
	 BkUO1Zgeqvo0oPJzPZO4cgAyn4f/dYfrPfN0oBepLCI7r+uSNrFJmiZvOuA4qkK0/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=HQxRT1IlaVW5ZgA3VEPhu1BPVszuAlgzBRGKKZed4GA=;
	b=2lx5hiCZJjP3g0QDaI6drWELou6chhySX0LoGcA8+x20MfIquQgFMhs4dIJlVwbdKf3b
	 18hv8yz8jvhKCgbUKZY1tZBZt+okw7YRlHmzrZjGDQTv60RnPNGOQQlOmuy3uDcR8zFMD
	 i/qbOdC6Gv2jnqksc88U4PIYgnddUTigcNDwpf9ZJpeMqtvdF6P8aTsxmtdeDRS1yNZYj
	 f/QqJvNIcRksFn8d7QryCOxj7icxcUUFesyeshUz1uqYxyUDscZ97amwO2UEDq5Z8Gwv8
	 TItB3y44Zi91ZByGz0ePMXE/5mZjnw4dQZVkW9fj0AR2fn2spVFpvMIcB4nT6ub2MAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="CAvtG4/0";
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ACF606A31D;
	Mon,  7 Dec 2026 11:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8ACF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=CAvtG4/0
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jjgWp5Pzkz6SWM;
	Mon,  7 Dec 2026 12:55:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796644502;
	bh=0ibFP5Ds/kvmaNBHf0kruwqyltqMnCUh5eoLR5Dr/nE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=CAvtG4/0acdF8HGvjgJAauoqjgTlOabbUWFi6YzTgtTFMNhzmMJRenU5wHH0B0QpP
	 ht7OvmdFF8vFmzjG8vC8tXv+ijwf5qwlsXOYe7B+MUyNHSkzvoP2DxZQjJ5i9aAhLR
	 wVYJnjjjlZhTujhmXJf4eBhUlc41AfMGESIdUuZnSTUJO4+Qdb07HfTMKX8QZ+1Gix
	 +hazVLGTYyV4FbBG3IL/4hc9vsildWl70rnFYPn4DiuyK7FT8gSfRvzaZpb3McAgiN
	 YdYeYaR+Cgz/KA6Hx+k4guZyfonnH+vP9tu5VHJXJCl5k+NegE88UMzE9OreIXdcfk
	 4UWzwvwr6yyCw==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jjgWp4cWWz4ycD;
	Mon,  7 Dec 2026 12:55:02 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jjgWn6VWpz8tb3;
	Mon,  7 Dec 2026 12:55:01 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 4124D5F9FB;
	Mon,  7 Dec 2026 12:54:38 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <ced87b59-65a5-4061-9658-4b34d8d1adf1@leemhuis.info>
Date: Mon, 7 Dec 2026 12:54:37 +0100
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
Subject: Re: [REGRESSION] mainline/master: (build)Error in
 /tmp/kci/kernel_build/tests/shell/lib/attr.py.mypy_log (te...
To: kernelci@lists.linux.dev, kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
References: <179615514331.437299.7293676207604131092@kernelci.org>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <179615514331.437299.7293676207604131092@kernelci.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179664447853.1828515.15270881495606141020@mxe9fb.netcup.net>
X-NC-CID: YYVjgyO3wBSjTAK8JNkWGT5EjLMP8zLufWtPMPtSe37TML+xPxM=



On 12/1/26 20:59, KernelCI bot wrote:
> Cc from: regression/mainline.yaml
> 
> New build issue found on mainline/master:
> 
> ---
> Error in /tmp/kci/kernel_build/tests/shell/lib/attr.py.mypy_log (tests/Build:110) [logspec:kbuild,kbuild.other]
> ---
> 
> Log excerpt:
> =====================================================
> make[3]: *** [tests/Build:110: /tmp/kci/kernel_build/tests/shell/lib/attr.py.mypy_log] Error 1
> 
Sasha looked into and fixed this:

#regzbot report:
https://lore.kernel.org/regressions/179615514331.437299.7293676207604131092@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179642874371.608835.11538435914421459315@kernelci.org/
#regzbot dup:
https://lore.kernel.org/regressions/179589234320.273234.15340882774679334017@kernelci.org/
#regzbot fix: perf build: Do not use the mypy cache

Ciao, Thorsten
