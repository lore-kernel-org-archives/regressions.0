Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085678;
	b=uVJxZpjkNnr6mlmcKIIP6h974HkwquXe11fD1uTkcAnxoibPhZh8MnMKq9mKvlIqU0Aj
	 f8ElFjljpagZA7xBv3CjbvxsV56NJGICzQ0oJg+m1xsLdc6dtrmEETdsPrVXRohp7ZnZm
	 RPl5ivEDUjJBSJ46l1aB7M5B81UKtmNgfFcEkPYR/LLl9Jut1lUXnUAVzqMm0rE8KZePz
	 6lDMtxo835uKmbVwYIBwjWMe5qUeRGz7e1YZitsIS4qss0NSEipxx4PbyrCOXit0PgYk8
	 R0exsd3jKHORlQggc+AZhvp8KsZcpDbKT8xkDt7NUYxKd1eaEg3YfasF9NjVnKjrDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085678;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To;
	bh=RGj810eWP7DC0bC/eJUt5OwaoIQo+SHRCJuPEOVjy5I=;
	b=rtk7xPwEb4K7KZfJ7NbwVhlbT2x6RoOpXeDffpx8ugfOJojiEeYZTMcIqKevhf2g7XHa
	 0EBu0pJleP2KnyCx+J9kMl0az5u2jX/3IuK49zjXgZC4g7L+5kWlmFjEB8/4FJtHa4ve7
	 /31IjZDv0OJXcakBgt7o570aaTPzW89fB8zC1N6LBhVy2pMxBXm0EwGNEr46/yY5dcgrs
	 AXif6zcrNLFoRkNXACkOQchPTn8SilqKUmPQqLg06DPx0ZFXSJ2uewVIsaDI4vpvNg6uw
	 isSYOMX0nqfu6jI0XtN+SmMSapkrmla8OnsAoWZKVlB1ZuAf+W93udRZfDkQrbkVILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=c7ZbD+Q8;
	arc=none smtp.remote-ip=95.215.58.39
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4A4606A31A
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 14:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=c7ZbD+Q8
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=FvExjAh/OEdOnHt0/dwJT2K9luwXGRbqX0ZiPSu0GrY=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797085674; v=1; x=1797690474;
 b=c7ZbD+Q8c2VJbVojxi8X/ZrcmJL21QWM9mOUtpcub3z1E5l59K0beZ6wP8w9KmGiYeYr/vGH
 wFmSWakU97iELEPQZywsoPuWyPZHfzh7M/o+8mKKggSrSnjlV3KCMvTbi/D7YkwiP7miGocKD/k
 9e+ziKF43tuchcAxwmNQdCCWktyE4PdL8vjtFNg48TswXFUGqTkHu1XuCvV6RfYLEjr6yHmEp9K
 vjp8/j6ntz07UAnyESBRpzpMdXvWOL5m7DVp6tShczr4AsUriTduiywdGwyQHG1lfux4Zn8E+rB
 U1ltRTYI3N8evDTQaPrqxBjyJ4T3vXIxt6kZyEfpAQJKg==
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 03507c364a4b3dd6;
	Sat, 12 Dec 2026 14:27:54 +0000
X-Mizu-Trace-ID: 03507c364a4b3dd6
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 15:27:53 +0100
Message-Id: <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>
To: "Sally A.haj" <sallysocial-int@yahoo.com>, "Eric Anderson"
 <ejona86@gmail.com>, "Lee Jones" <lee@kernel.org>, "Heiko Stuebner"
 <heiko@sntech.de>
Cc: "Sasha Levin" <sashal@kernel.org>, <linux-rockchip@lists.infradead.org>,
 <stable@vger.kernel.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: "Diederik de Haas" <diederik@cknow-tech.com>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
In-Reply-To: <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>

On Fri Dec 11, 2026 at 7:21 AM CET, Sally A.haj wrote:
> Hi,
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
>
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

On my NanoPi-R5S (RK3568), poweroff does not actually power off my board
with 7.4-rc1 (it actually uses more power then idle :-O)
On a 7.4-rc1 kernel with 128115b520c6 reverted, poweroff does power off
my board again. So that seems to confirm 128115b520c6 as the 'offending'
commit.

In case it matters: I'm NOT using (U)EFI on this board.

Cheers,
  Diederik
