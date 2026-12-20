Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.228.185.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771463;
	b=BsUZO916mDcGKImQQAONYSmZVmSPFLQjAZ4eWvcNwnR/XGYVp1A3y+RqCYYquN9VZD1R
	 /N1HGurJSpobf4JPDZwMOQJAkiNZUuoL/m/mc54h/vuIQquI1VWviPyNCeaMnYg8KMiYr
	 i0nuHElS41o+i+n93kMx8AiTUDriXTkKQlDZvi+cN/3r3dYzDEF/+u6d5x+6Jxpwzr/t3
	 C3XGdj88IhEwH5Xu9h1jB/g7s7fYDVcKJYmMx/OUYgxWDnLJAm2CbuRplekysoxGNydcx
	 5mMEEbrUUD+ycTQm/A5Jgat+1YYtgTUzQqsLXm7b79W2bVfkZqH1mQKePxZaRoJ1BHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771463;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:X-Smtpcorp-Track:Feedback-ID:
	 X-Report-Abuse;
	bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=;
	b=T2iUyQaers1kuQhp0CXayQRu/eqeNE2FDyTRnvKRwSuxYo4U2HnbpRtB4bALalyLf1pr
	 bDPa5zJgy8sjylNsyMvrZMvkxIdlsnjUpHXByDTKqZKxqIV0nlyPZCvK9131fuBa/t3Nl
	 qYGB4Su0MFhb9uY7Ar+4WpSxuTk1AIqXUyVK/EuERgH2wml5fNe92807lSct87pjmwdBu
	 GSUNkI/Wmc1XQb90fbndpz/sA8FFxV1TF7DVfjCkKoGhbES99VSTrFimyCcjpf7Uzhgqb
	 MHSmpsS8DItm8bVK9bEjm62nDhxGsD5q4BR0QefkTTaWRuWHDWziHW9KSsv0ruCCALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=lh7fP1BP;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=iPo2gSoP;
	arc=none smtp.remote-ip=43.228.185.178
Received: from a1i434.smtp2go.com (a1i434.smtp2go.com [43.228.185.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF424606A31A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF424606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=lh7fP1BP;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=iPo2gSoP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=smtpservice.net; s=mi0c40.a1-4.dyn; x=1797772362; h=Feedback-ID:
	X-Smtpcorp-Track:Message-ID:Date:Subject:To:From:Reply-To:Sender:
	List-Unsubscribe:List-Unsubscribe-Post;
	bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=; b=lh7fP1BPKPv7fud9M/23OM+7JV
	pFOc1wDApcvYOfcbh98W3EuW5rMokvpMWFbR8YeWtBX7pn56MSeyRI7N1H40mctSBejYw/Z3QUQrI
	0UraB7R2s0LuECxNmwxAic77hDW7zu9yN35c1hbJ4etTjVtr44G3e/IGDGRY0wbZGLMjhHEhzD/5m
	X8aG2d18ttgVJVR1Ofhu7TgauGgZjL8NCZ/T4+RnacR+hqKQoSTAocYIoXGvP6HWGFJXkhW/7LF0d
	UYasxSEoOXsa1cYzK9DFiIQQLUf3f/7F7LiKQmzACfQYxwN5y5Cr237+h4QoTfOFwE+rgZPtzz3C0
	LYVTe9YQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1797771462; h=from : subject
 : to : message-id : date;
 bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=;
 b=iPo2gSoPUKrxQkHH5CTG2PGsJ0jFaPn8d1NBpkmbZaCVK7rEgHdpgHIudZh4WwSXv3oK6
 JX1rVYHcxbkohDsvWvdp3Bis17laBv8rC5OhFWc7cymABBMiCWniorMUtwcBaJ7HFHepve9
 bae0UpR4Z83GgDrJlHHzUX/WqBSFhN5MGk8v5rJR4aFesLaPDkZlPCM/rvccRUGziIbIXTr
 SmUVIcsqUZRlOteweGJwpmwQJAHlROY+Qp7dpsYiI/5by0zfYurSYkFVNbsAdMK6SiFREfL
 mrwV8Xk+QCSbmZuLWy/Id5FZ9NQz/3B6m+TTD6slkLS7cVer47jtNOc6t26g==
Received: from [10.45.33.53] (helo=SmtpCorp) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.94.2-S2G) (envelope-from <hskim@dilluti0n.com>)
 id 1xfGTP-bD9kkG-PP; Sun, 20 Dec 2026 12:57:11 +0000
Received: from [10.40.244.132] (helo=dilluti0n.com)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <hskim@dilluti0n.com>)
 id 1xfGTO-4o5NDgrrXY8-eqkz; Sun, 20 Dec 2026 12:57:11 +0000
Received: from localhost (<unknown> [10.42.0.2])
 by dilluti0n.com (OpenSMTPD) with ESMTP id 44e7dfa1;
 Sun, 20 Dec 2026 12:57:03 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
To: Greg KH <gregkh@linuxfoundation.org>, Linus Torvalds
 <torvalds@linux-foundation.org>, Linux kernel regressions list
 <regressions@lists.linux.dev>, LKML <linux-kernel@vger.kernel.org>,
 linux-usb@vger.kernel.org
Cc: Thorsten Leemhuis <regressions@leemhuis.info>, Philipp Plocke
 <philipp.plocke@delta4.net>, Augusto Caringi <acaringi@redhat.com>, Mario
 Limonciello <mario.limonciello@amd.com>
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
In-Reply-To: <2026121915-grant-food-0328@gregkh>
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
 <2026121910-collapse-unbeaten-104d@gregkh>
 <2026121915-grant-food-0328@gregkh>
Date: Sun, 20 Dec 2026 21:57:03 +0900
Message-ID: <87tsk8p0tc.fsf@dilluti0n.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Smtpcorp-Track: MSUXB28wfa7A.tgnVEl3ThgnS.eOTJmw5SWDA
Feedback-ID: 840244m:840244atORciv:840244s5EMniRu6s
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>

Greg KH <gregkh@linuxfoundation.org> writes:

> From: Mario Limonciello <mario.limonciello@amd.com>
>
> This has caused some unexplainable cases that the system warm
> resets from S5.
>
> This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.

FWIW, the reverted commit also introduced a boot hang on ASUS TUF
B450M-PLUS GAMING (BIOS 4622, Athlon 3000G), with xHCI controllers
[1022:43d5] and [1022:15e5].

It hung on

    EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
    EFI stub: measured initrd data into PCR 9

and nothing further was printed.

So I added the following command line

     video=efifb:640x480 earlycon=efifb keep_bootcon fbcon=nodefer printk.time=1 panic=30

to get the messages on screen, but with them the boot
succeeded... much like Schroedinger's cat.

The sad part is that I had no way of knowing this commit had already
been reverted before spending five hours on the bisect
(v6.12.119..v6.12.120).

Anyway, I'm glad the problem has been fixed. Thank you.

hsk
