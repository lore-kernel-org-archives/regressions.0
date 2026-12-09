Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821931;
	b=mJYnuc69JL17FXaYaHV7MAihGjl9yiAkZ/iST/HEavmHKaQv0nzH8SYcViLRAPeYVZb7
	 VctbzJE52xZfZy4qiiTvfQZWZdW5PKwAInBa5/svPlvHsQmocO57Y7xvzbsjZl5zr+4Oz
	 0UHIkP4kRv9+OLpzdXgeWtPHnP3ycbmU2gFdeRhpmAqkBvDx54o3l7Vo6ZtfSo0dxC2cD
	 balSTgg0Qcl+dKoIruEUlVfqGE5BSqNnJsCPiWu29pHF67N8pktXvxEIYPnQRLD5pOvZv
	 5W64g35+4cQ/R4lHAqzqypJI/wBt1Mp493sVQAcjhWR76n2DdjYczF/9F47B5EnahkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821931;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:From:Content-Language:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=QGpOSRykaSk5IbNIWkVnd7vsOocANUQx1DxVjomycj4=;
	b=hqBiGFOJDSHxUW14jiagJVa2Y5LGA9wdBwNe9Yih+YK6KbRuz3YGVD/l5sT6ntYhgiNh
	 xpPiS0q5udR3Nm4ZpLnaH6UfG2FOyNg4ixd9vZzZFOTwKASM2cVv6SvEZ0+QCam9917u7
	 xToDfT7h+olIltGpFqczU5o+qpWPKjz1XeZB3LTtXATU2LHk189OuoHblgADp5jKQMBp5
	 B1ATgtgcXIVmKRwpGytu3AzIkdi6RjXbyOpNDeEg+kmyzM+Re93CJv+xhKPOvGwvNd+bQ
	 Ige0G9eTi6Zhv1m4zI57D44pW6AxYE0U7TlC6lDixkXH9nHR+/DZUN0ZgAXAmNpCOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=e2MYg+Nz;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D9A606A32D;
	Wed,  9 Dec 2026 13:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=e2MYg+Nz
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jkx5p4tmZz445C;
	Wed,  9 Dec 2026 14:10:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796821822;
	bh=YWZgB5LwR7BsAJEffi7wJppmCq8WdeXu8ifyFFB2Guk=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To:From;
	b=e2MYg+NzjIUKQw0/DdZ2ttI2aDDctDgAp8vgM6FJSAaLnagQt6cOvO/gZIUI7UUAh
	 5ztGW9SQFqO4eq7dRAfyeLwivf2OvSpQFt56hO1mbinipUjCfO8lzrlXmwZZALo3Lk
	 bNNrqGXA5yvHvNlAUFWE3pSrC+AASaHp7QilR5Peqj3O5pUhdGTusbu0f58c6Y5FC0
	 gWZwKCmffs+qFLmBKPCLl34QWMG70Tlz9sa9VLci7wAOFqqZKPGSZNSQOgjosZ1JSt
	 AbsDH/NNuS45S0/aRaLIQB9gK3ekEnv2Fg/s+tePKohhOAr1Znt9MF+z3FNBsVt2k+
	 yAEGHvmx/JXow==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jkx5p48wpz441Y;
	Wed,  9 Dec 2026 14:10:22 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jkx5n5Xlhz8tH0;
	Wed,  9 Dec 2026 14:10:21 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 644195FC56;
	Wed,  9 Dec 2026 14:10:01 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info>
Date: Wed, 9 Dec 2026 14:09:59 +0100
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
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <joshua.crofts1@gmail.com>,
 German Pacenza <germanp1982@gmail.com>
References: 
 <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
 regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>
In-Reply-To: 
 <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179682180195.2456707.13161757381939767110@mxe9fb.netcup.net>
X-NC-CID: ehH2h37ki05NEBzHe/Xe4wilUmhu+5eZxLVMVi9ceJtlcJr9o1Q=

On 12/8/26 19:01, German Pacenza wrote:
> I've encountered a regression in Linux kernel 7.4 affecting PipeWire
> startup time.
> After performing a kernel git bisect, I identified the following commit
> d1706f9da9f40dffe8621cc0ee03b847f41f1d6d as the first bad commit.
> 
> The regression manifests as an increased PipeWire startup time (about 10
> seconds) when booting with kernels containing this commit.
> Reverting this commit restores the previous startup behavior.
> 
> I'm happy to provide additional debugging information and test potential fixes.
Thx for the report; CCed author, commiter, and a few lists.

Not my area of expertise, but FWIW: There are various fixes floating
around for that commit. I wonder if any of those fix your problem, maybe
some sound like they will and thus might be worth trying:
https://lore.kernel.org/all/?q=nq%3Ad1706f9da9*

Ciao, Thorsten
