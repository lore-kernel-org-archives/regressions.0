Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095408;
	b=pVO9b473RgjMOI4xnlFo35bzxyWlPgDrabZHj5wiVfY+S8RBqCZ4GHyxCbcfMSF3QRS3
	 kOGlweRZHmSgk0Sqxr8pwZIJH3qdRxUp8vKCBoP/mlxpzwkZOaptHg/dEkvgOZYE+9/ev
	 K1354epTrWRL0KkgF+nJUJy88Mwa5je/q5M2IDn4AqCHC+66oA/xSsEaV+Fiorg7j6W9k
	 NKYjbSZ1Dn3No1ygMIjxXHvqMVoejY3DjnV9baub+EHMGF0ZQB3q8EiYPwNsyJ9M0hNSs
	 VXSskFwZpRpnA0DkFazf1l1m1RxlpK+d01Mtp9cXkkx9kGf8aC+J8M6jS7SVzEBNALQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095408;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=G+Nx0/ToOlWej3hMwQPadhRU+6jB281jJnWaI/+3I+k=;
	b=yq4RlNLwG686Md15QETpZwFtaOPfS2rMHYWdZBvgPUWWYgXCcOYO9N6OyMYtAaeBnZ+c
	 0WeBHWo4+VvQP3gl3WJu27+rgkbG61vDycLX+UmRdUuXCAVORsESBx8QKQo8EFGx94AGe
	 TmSZ6PhNPhyfCvb5bdXvBNFuIsup2E3Ap/5LqMTpm/FKmWjvmvUtF9XxHJANXJAUkCZWk
	 nnOfc4OHEHpKZPCD71FK54WWnv3vPt82xkCcCICEPlNc/gWOW2W1oB3j0KXzycTHywo/G
	 mlr4XPRUVyLZn41QWDmeXgkY8Wwt3EIvQMsCzf334MaYbTNI42rD+ELYsOiJx0Ki44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b="TIx/vPbb";
	arc=none smtp.remote-ip=95.215.58.211
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B74606A325
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 17:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B74606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=TIx/vPbb
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=PTrBDJOREVyckmMgCNGSlYnASB8PseW1/h0Ko/bkOEs=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797095405; v=1; x=1797700205;
 b=TIx/vPbbuj8PYQOz2/JB9B1RyCxxdGiBIS33C8mpS17Dch5bY7HctVCgp4VGz7L9AOJnXiJr
 D2dGKiPPj3of5IMBFthsh8br7us7ABnoh96SsG/s8rCiCwfk1gftnVB/tZYssLYiJHRhtQmSR94
 Kd1Qvbyp1kB7Z2x8EKbl6DYqInaZiesxIX86G4nDQxgjstDIWJIk8/iyUMMUY/9Z0u4njSFr2I4
 Z6RmwzrmRsnmimy7aMSBO7lQ0x38IBzoZpha0sA2Ep+fREygAK+M8IvkoKQtQy+Ojnqu3OEq2P2
 IESGzvHDAevVPSz1E4Tsdtoy2O/A5UHcszeSO7fr7zPvA==
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f2a3966cb28dfbe2;
	Sat, 12 Dec 2026 17:10:04 +0000
X-Mizu-Trace-ID: f2a3966cb28dfbe2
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
Date: Sat, 12 Dec 2026 18:10:03 +0100
Message-Id: <DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-tech.com>
Cc: "Sasha Levin" <sashal@kernel.org>, <linux-rockchip@lists.infradead.org>,
 <stable@vger.kernel.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to
 power off completely since v7.3.6
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Diederik de Haas" <diederik@cknow-tech.com>, "Sally A.haj"
 <sallysocial-int@yahoo.com>, "Eric Anderson" <ejona86@gmail.com>, "Lee
 Jones" <lee@kernel.org>, "Heiko Stuebner" <heiko@sntech.de>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
 <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
 <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>
In-Reply-To: <DNITPDG39IUP.197T1I5NR2I4Z@cknow-tech.com>

On Sat Dec 12, 2026 at 3:27 PM CET, Diederik de Haas wrote:
> On Fri Dec 11, 2026 at 7:21 AM CET, Sally A.haj wrote:
>> After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
>> (RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
>> completely.
>>
>> Symptoms:
>> - Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
>>   display turns off.
>> - However, the board remains partially powered: faint electrical/coil
>>   noise is audible from the underside of the laptop, and leaving the
>>   laptop powered off for 2-3 days drains the battery to 0% (observed
>>   twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
>> - Booting back into 7.3.5 and running `poweroff` powers the laptop off
>>   completely (completely silent).
>>
>> Hardware & environment:
>> - Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
>> - PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
>> controller)
>> - Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
>> - Boot: UEFI + GRUB (Debian forky/sid arm64)
>> - Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
>> - First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)
>>
>> Suspected commit:
>> Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
>>   128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
>> phase")
>>   (backported to 7.3.6 as 725b4ba6e592)
>>
>> In 7.3.5, rk808_power_off() was registered in
>> SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
>> local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
>> In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
>> i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
>> to power off the RK808 rails on Pinebook Pro.
>>
>> #regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516
>>
>> Happy to test patches or collect additional debug output (e.g. console
>> logs with `quiet` removed) if helpful.
>
> On my NanoPi-R5S (RK3568), poweroff does not actually power off my board
> with 7.4-rc1 (it actually uses more power then idle :-O)
> On a 7.4-rc1 kernel with 128115b520c6 reverted, poweroff does power off
> my board again. So that seems to confirm 128115b520c6 as the 'offending'
> commit.

Just did another test with 128115b520c6 restored and with this patch applie=
d:
https://lore.kernel.org/linux-i2c/20261127-rk3x-atomic-transfer-fix-v1-1-07=
6c94c07241@collabora.com/

That made poweroff succeed too.

Cheers,
  Diederik

> In case it matters: I'm NOT using (U)EFI on this board.
