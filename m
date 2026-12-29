Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798566536;
	b=jLHEk0eUPxz45ipckvf9hDN5O/DMuhJ7R4/LITjwFaCnK9MmIqbwsDLmaMmyhHwB9OBS
	 HANLsW2UT0LVR4lWLr+/P1P2txPG09qMruBBOwPfVA5MdEN/xSMDmq2QKmBPEKhPX5UWE
	 Ck5gv/LnjoRPLULxDB/1iPBJfI44RPY2xkr6lIx1tdszHgHLWHdIo8RoV/v8tmqQDGONR
	 37SpWOZzc+5oNNyyoOsbzM3e0bPFpw8eTh8YYdaP9I/SB/dXMSiTUAwGtgs2VLcvVcjPf
	 EhVSDp+Lis3oIc3seDF4YNw4hN2wtcqhc9cfaEamEft3n3ix8Syc5DipD7JA7ukIOlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566536;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=c0eFNNE5vV6JotUow9JC9oneq5CGmhZc+9pFEs7lucA=;
	b=oBm1Hz5hanbUMgzO7Zpo1TWsdp6ELhF/tuU8aXkVCRxKP5kGu5Xb9j2Yej/PtBWfBijc
	 jmeRIMrDk5/z3cxX38MSIk9TbSQEQY09JSON45AL1Mw/FJb4Ei4WsHmeYKGhQ90ovhxWr
	 7HnZN6HnD9xpEgby4GGvfIdd9hBzZAkMJWf1G0EyK2O62TQavG2vzUgdc6X9OkNqcjzeB
	 I91Q60kswwBNAotA4dC/iY89l8ezYSe3zfh62HzQAPe9NSozJpsYtHjLPfg8fWGts6uzW
	 dJ+osSHaeWIXE8yO+XtAqvrAz1kJGEDCzlKmrCIlHD7xwtCQ63Cqe6umUbrYbLgC0Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fXX34JvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5654606A31F
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 17:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5654606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fXX34JvK
ARC-Seal: i=1; a=rsa-sha256; t=1798566528; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bg27vykuo8WXTQF3aZrdGU6CZFmiiFx37LFcW01nvm2Po4Z5ER9zrR12+07fdFK2jpVvFoC1y4J3Wm0H4Fdn4Xt3S577hBfOV42Eo/FAeuWwxWSUBZipK68h3th2BqyMyp1pd+3MONK3/8uDIm8ziCqv3bbulPIwczj7Y4FSbrg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798566528; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=c0eFNNE5vV6JotUow9JC9oneq5CGmhZc+9pFEs7lucA=; 
	b=m9UfLZOP8gKz3Bh90JzoBDAAS9Q8BsLsCNUTFiie7gj6meyJFYivKXIi8wNwwSWxNRTiQvOM+ajbMYj2BBmTmf2JDfpMBQu3ROFTVbTfEO/O3ydRpEBTKKpPe8ZSNWwOmhycGbDn9bL7uhAfKhE3aNqZIQrQW8ljMdNUav3o7EU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=fXX34JvKPIVlaLGuEMJWpSsAhXGn+rzYed/bBpD/Oe1Bre5IDdwCYHvUj07T4hfygrcaBh/p9Je3THlhe+gceX74z7KlzjpWqdThJZy1MhqD9SEgxWx6BiFZ8gx4ns7cdqeTp1KsLZY5Xb5wM7vk1gGqKGHthGpU+dX8A/JJKZivJI8bGyeKET4cIlpaPKo52uQGDdKD4cEIAT8biSgYjI6IjpsJybt9pjQKlmKh/cL5E9ChIM9V27XEt7WtnUFppYqv0OCb1urirAxJBZIHKvonhWibgjphpU2ors5lVhNpc3pGVjqC05NYpCAoO2DmRap7IVpZRImEmNKCZS2z6g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=c0eFNNE5vV6JotUow9JC9oneq5CGmhZc+9pFEs7lucA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798566527188544.9001220090684;
	Tue, 29 Dec 2026 09:48:47 -0800 (PST)
Message-ID: <3862174935121050f8ee30a0390cbc4c2fa6fa00.camel@rong.moe>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Sync initial switch states
From: Rong Zhang <i@rong.moe>
To: CKMz17 <CKMz17@protonmail.com>, Karlos Abel <kabel@voidship.net>
Cc: Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans
 de Goede <hansg@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Mark Pearson	 <mpearson-lenovo@squebb.ca>, Henrique de Moraes Holschuh
 <hmh@hmh.eng.br>,  "Derek J. Clark" <derekjohn.clark@gmail.com>,
 "platform-driver-x86@vger.kernel.org"	
 <platform-driver-x86@vger.kernel.org>,
 "ibm-acpi-devel@lists.sourceforge.net"	
 <ibm-acpi-devel@lists.sourceforge.net>, "linux-input@vger.kernel.org"	
 <linux-input@vger.kernel.org>, "linux-kernel@vger.kernel.org"	
 <linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"	
 <stable@vger.kernel.org>, "sashiko-bot@kernel.org"
 <sashiko-bot@kernel.org>,  "regressions@lists.linux.dev"	
 <regressions@lists.linux.dev>
In-Reply-To: <2k2eIBI1Roojs3A6fAVtqh770YbDkNe2pFFD2h7ldMmKV7KcQt6c6DvO5nRbOrbVnPtgue5Jw7uZzpkw1z9m-edJsk1fHvO2EAKI4mmb3Ok=@protonmail.com>
References: 
	<2k2eIBI1Roojs3A6fAVtqh770YbDkNe2pFFD2h7ldMmKV7KcQt6c6DvO5nRbOrbVnPtgue5Jw7uZzpkw1z9m-edJsk1fHvO2EAKI4mmb3Ok=@protonmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 01:43:40 +0800
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi CKMz17,

On Mon, 2026-12-28 at 16:00 +0000, CKMz17 wrote:
> Hi,
>=20
> This is a reply to the patch at
> https://lore.kernel.org/r/20261014014409.14579-1-kabel@voidship.net/
> sent as a new thread because my webmail can't set In-Reply-To.
>=20
> I hit this on my ThinkPad with 6.18.68 (Arch linux-lts), which already
> has the backport of c1d13bfdb9c7 ("Input: always accept EV_SYN in
> input_event()"). Radios soft-blocked at boot get unblocked once per
> boot. Xorg sets the keyboard LEDs after login, and that first
> SYN_REPORT delivers the stale SW_RFKILL_ALL=3D1 to rfkill-input.
>=20
> I tested the same fix, an input_sync() right after the initial switch
> reports, on 6.18.68 with rfkill.master_switch_mode=3D0 removed from the
> command line. Writing one SYN_REPORT to the "ThinkPad Extra Buttons"
> device from a text console no longer returns anything, and Bluetooth
> stays blocked after login. Without the fix the same write returns
> EV_SW SW_RFKILL_ALL 1 and Bluetooth gets unblocked.
>=20
> The input core change is in mainline now, so this patch can go in on
> its own. Could it be applied?=C2=A0
>=20

Usually the most efficient way to push others' patches forward is to
reply with your Tested-by tag.

If you can't set In-Reply-To anyway, the webmail interface is really
really really bad. I'd suggest you pay for its paid plan to get SMTP
access or migrate to other mail hosting service if you are interested in
contributing to the kernel.

With that said, I will check the patch and review it.

Thanks,
Rong

> It already has the Fixes: tag and the
> stable Cc.
>=20
> I used an LLM for the analysis and the reproducer. The test ran on my
> laptop.
>=20
> #regzbot introduced: 0cd587735205
> #regzbot title: thinkpad_acpi: stale switch event unblocks radios
> #regzbot fix: platform/x86: thinkpad_acpi: Sync initial switch states
>=20
> Thanks
