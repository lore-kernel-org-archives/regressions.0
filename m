Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473689;
	b=ciZCXSDfsuATLXtYqFwHfdkstB4Moo8dZutxH5+J9Ocv5j61fxq/Mr8hUa3r5+Sc2dGt
	 puW+/ofX2Q18iLFJlE7ewR0O5z3rtAAxmQaFmSFRZCKHcomk5++k9riVQ5Uvaqu7b4RZw
	 /NmevSU6zbxRx0W+Qd0siOz083i8kfgx6TaQSEChpk4QAfIM+t4Tx0BCxW8GJFCkakyf4
	 s1abBfKN2slUbTHqO2vXFvM82qB4Xcu4BriNHie0jwzyuJJvyjfd8BUB/nP8muPbz9v9O
	 lLaxkZQshA9IfswwJgZgQ++JDB6OxIsezEF1sxpcFbzfdvMZrhPRtn02HlCg4o+Qb5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473689;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kdThVbMaJU7X5ViB9VhYuouPWbdN86iL1Bf90r1ZP+k=;
	b=WLOie46yR4UqPBzvVr5bRzZNcO+siYJEuHqZEEM7KmcoZvaL5QtaL47JcxC2Z4n/TnLW
	 NR7qzc/KKuYAV/AfmDIeMvN9TxG6nZ3xElMNxCWjCapHxpmzcjR9wPXZyVzoqE+/0qw2D
	 Xa7EPTHk5v7D4DbCG7zRrhjNKI/uwLdzCb8yOEnzhpd5t5E6/Rn33t6l19uJ53X9OTrgQ
	 Qg7PxKX+Dr+MLNXSWEuxf+lhZzqS0i1lZEpqeKkJY0UAyyo94tKtd4iusPHOi8M11t+Mx
	 4B6NZOhQIrEa+JQkGxU/GLEbT5iZouc1wVD5SmCJghx4fxj66kfg+N2Qw6Gq0Gf69Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cZ8EkIgI;
	arc=none smtp.remote-ip=79.135.106.97
Received: from mail-10697.protonmail.ch (mail-10697.protonmail.ch [79.135.106.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95139606A335
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 16:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95139606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cZ8EkIgI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798473686; x=1798732886;
	bh=kdThVbMaJU7X5ViB9VhYuouPWbdN86iL1Bf90r1ZP+k=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=cZ8EkIgIom9fI9AYP8JvuGail6xvBSLcqcXGOcfs+BDHLC2MFnV+nEwiGkYROuHcL
	 o72akT3uh+9rRk2IyWMe/VSIpAODP61P5k7zEbFK6mlDQR1KTvNJgILvQFGkxcJ5Ai
	 jRy5brz3wWquem0hD2AGU/oBiATrMSZJ1J/Vp2cLzylRlohs6N23ybl5TydbSxqXqk
	 sdwuzByGzpIebAgvt4Tnt2owxVDhS4q5gMAbNXWFCM3HmXJEUtMTOZKGa0SqlJmY8P
	 +VqrECRa0Q2N39R8wOcCvBuJZGQlf9KB6Vuu1pV+U130P5/6zTTnFnwnTll8YDUUWP
	 u6H1XD9ZcvMgQ==
Date: Mon, 28 Dec 2026 16:00:52 +0000
To: Karlos Abel <kabel@voidship.net>
From: CKMz17 <CKMz17@protonmail.com>
Cc: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, Henrique de Moraes Holschuh <hmh@hmh.eng.br>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, "ibm-acpi-devel@lists.sourceforge.net" <ibm-acpi-devel@lists.sourceforge.net>, "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>, "sashiko-bot@kernel.org" <sashiko-bot@kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Sync initial switch states
Message-ID: <2k2eIBI1Roojs3A6fAVtqh770YbDkNe2pFFD2h7ldMmKV7KcQt6c6DvO5nRbOrbVnPtgue5Jw7uZzpkw1z9m-edJsk1fHvO2EAKI4mmb3Ok=@protonmail.com>
Feedback-ID: 244945115:user:proton
X-Pm-Message-ID: 482df925f7b3236abacafd5236d118c8416fe8d2
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

This is a reply to the patch at
https://lore.kernel.org/r/20261014014409.14579-1-kabel@voidship.net/
sent as a new thread because my webmail can't set In-Reply-To.

I hit this on my ThinkPad with 6.18.68 (Arch linux-lts), which already
has the backport of c1d13bfdb9c7 ("Input: always accept EV_SYN in
input_event()"). Radios soft-blocked at boot get unblocked once per
boot. Xorg sets the keyboard LEDs after login, and that first
SYN_REPORT delivers the stale SW_RFKILL_ALL=3D1 to rfkill-input.

I tested the same fix, an input_sync() right after the initial switch
reports, on 6.18.68 with rfkill.master_switch_mode=3D0 removed from the
command line. Writing one SYN_REPORT to the "ThinkPad Extra Buttons"
device from a text console no longer returns anything, and Bluetooth
stays blocked after login. Without the fix the same write returns
EV_SW SW_RFKILL_ALL 1 and Bluetooth gets unblocked.

The input core change is in mainline now, so this patch can go in on
its own. Could it be applied? It already has the Fixes: tag and the
stable Cc.

I used an LLM for the analysis and the reproducer. The test ran on my
laptop.

#regzbot introduced: 0cd587735205
#regzbot title: thinkpad_acpi: stale switch event unblocks radios
#regzbot fix: platform/x86: thinkpad_acpi: Sync initial switch states

Thanks
