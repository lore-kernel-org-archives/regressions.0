Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991723;
	b=l6OOm+SMtTk3K+x+Xh+SJWTGvhkrgLCXWZ6k43BsJOrKiydGHtW/0XAuEWE1fGORat1w
	 rCFcMdDPeyulUpF5oMqLoAtyvZlMQFpE2Qd0TrbAA07d5JbwDlGFxvjMGvTiDPhP0UfGM
	 yEp/Rtjj0w9ooXFJ/1i57VoAlxJ4xp5OQ+WGSlxhs8pVu5ErFuye/VkbSzr0xmXWEprh3
	 43yRyqGkUCSCdL30GMp4rz7VG9gmhDPV1YPqgBOHdXezCv2ml3f8ayBYSQ6+XB+8Pu/rD
	 rbWealP6Yk584i9RVLu60HVQABYp3L17FeZ2ioc6ZatRRxGOo6wQ3OpwVAv+BYHCjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=zotSfzKh/QSKY85pxIXYMjpDGr7lRCg23d4kcwq50OA=;
	b=bfALrRbIU/tzHFvw/hD5U7i6sRwSQHSz6I2N/NUHrjZte4yd1EgDFy97f2FlmkcssyGI
	 ZS/9cIIGkuoc8nXY+LtOehuRcopPOMNtJgF4vPQ0z+14wZRF1cU9UU5yAGH+YqmcpFoms
	 HLZj3iulfr2v/4ClxdBksGL8XSN5JWllOGojeOQZdB8tsVz6KLNEHsWOGX5/1KfV2JQgk
	 m0XQelyCtGwhzlc2cgAR6zC4rRMid2q1Td5XwpiP1BGIAGv7fc7ZElXNUQJa1Z2IDn7iX
	 Kz3yGCxV1n20f/9b18WEE/PE7tfxU71SKpySqBu9uc9KKXq3DYRX3VhP4B0ctqWVvZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=RykYl0jz;
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E874C606A31A
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 12:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E874C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=RykYl0jz
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jm7wx5nlvz6QVM;
	Fri, 11 Dec 2026 13:21:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796991713;
	bh=NIARvfK3irzZEpNxrFVTF5RpB92nM53d6kMHUVBQxx4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RykYl0jznrgFW2xtgZT0Apnwifo+N+4AjWrXbGGd7okbZaX+YwmSkaLc+9/7X4ZO8
	 NC6PaF0gymPARorxNqsGLgVHr/nDTnL32Uht3QGguXMjcN+VJGU2xu1/U8qftM0w4g
	 tCtTc1H7WRuqZNQjdhJA15DYF6viT/MbsYyzMtXHIOxYYN4ZCPW3+HtWH0pKb1sWZH
	 qg1mvUPNhUvLB/K3K6Jmaj1Le9zYxGY97zIM91mx5Byosoq9/OzH5x91Jnvey9IxKE
	 DsQwmPfBVl/oUt1VmqaY4FgvG7AiFZD3O2fe/1vGX3UhmOE4mwWcRPA1kRQLqihoZ1
	 B0hEHTVI6UPPg==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jm7wx4xxKz4y0M;
	Fri, 11 Dec 2026 13:21:53 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jm7wv6ZPpz8svJ;
	Fri, 11 Dec 2026 13:21:51 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 663265F791;
	Fri, 11 Dec 2026 13:21:26 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <3f537a73-0167-4343-a000-24eeb77c2890@leemhuis.info>
Date: Fri, 11 Dec 2026 13:21:24 +0100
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
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
To: "Sally A.haj" <sallysocial-int@yahoo.com>,
 Eric Anderson <ejona86@gmail.com>, Lee Jones <lee@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org, Pavel Skripkin <paskripkin@gmail.com>
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: 
 <179699168688.2547393.11830410467236300912@mxe9fb.netcup.net>
X-NC-CID: byNtbafttdMX0f+M1DgNTKSiBSQ8kGRBxgGGzKHi8ql4aARXzf8=

On 12/11/26 07:21, Sally A.haj wrote:
> 
> After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
> (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
> completely.
> 
> Symptoms:
> - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
>   display turns off.
> - However, the board remains partially powered: faint electrical/coil
>   noise is audible from the underside of the laptop, and leaving the
>   laptop powered off for 2-3 days drains the battery to 0% (observed
>   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
> - Booting back into 7.3.5 and running `poweroff` powers the laptop off
>   completely (completely silent).
> 
> Hardware & environment:
> - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
> - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
> controller)
> - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
> - Boot: UEFI + GRUB (Debian forky/sid arm64)
> - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
> - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
> 
> Suspected commit:
> Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
>   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
> phase")
>   (backported to 7.3.6 as 725b4ba6e592)

Not my area of expertise, but FWIW: Pavel (now CCed) submitted a fix for
128115b520c6, but that was not applied yet anywhere afaics -- and I'm
wondering if it might be related.

[PATCH] mfd/rk8xx: fix sleep during RCU read side critical section
https://lore.kernel.org/all/20261029192223.462367-1-paskripkin@gmail.com/

Ciao, Thorsten

> In 7.3.5, rk808_power_off() was registered in
> SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
> local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
> In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
> i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
> to power off the RK808 rails on Pinebook Pro.
> 
> #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
> 
> Happy to test patches or collect additional debug output (e.g. console
> logs with `quiet` removed) if helpful.
> 
> Thanks,
> Sally

