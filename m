Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798362564;
	b=ZzU/cPuL3NLwLbf+06mn7iqD1JZhM46cluItyRwOsUuFdWt9qfcBaNDtx7Q3eP1Korh6
	 Kq7fwb2gEMsNqEbBinLZK6ZlmPPpF4N5jkbGP/zJC65ULTIJn2El1LBG3u6o05pRlqSfw
	 gcYrHSWeGtPCqRr5T0QPLmrXUQ6tMa94vIy3lCR3dR3l2Baf++ZA5SXftuqYzKBXx+Wwe
	 1QKdFYxMuBS9wxhNcaRIr5KGx95Cr9t6T4mOa75H4gLpgHaZdqh23fRkqRCGxf8E7LyOY
	 6/IgHZTiWxfKIVwVsdL3dOhcCiwbncfjGM4CBlzHl/QTYGvFwW4yzH7wWHmjupH4Z3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
	b=u23KMmxybgpVNauQoMMNqQEg6fRu3lwV+Igi14ovU53C9e3VeBzXemY+lDUuaUWN/wZc
	 WiSQdZK/VN1l/sPPFPitMyyAC5JhGUfbKhSmsfyTzc8O2uPd54bNYXgxM+tRMvYJvHGTY
	 pNpeKaS01JAs3/auBSKlxzkIEnQ3ZU9xkmTcFEamsYmHG4CoaftEGqbTKufQTJ3YC2I/W
	 Zek6nLDC/L7yIH4XUZ9cTt4sd5DsfOV21Ltg1fehV7lB5tUkhdE0nVvYC27/LkK96hcAr
	 YwKgjmmgNVW2sBYoXIElBWXcVDpSVT8w5R8m1y0kgMBE1P6a8SIxBiFp6J3VDgiVA/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVdfzSmI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0184606A320
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0184606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVdfzSmI
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86672d0adb5so2945654a34.1
        for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 01:09:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798362562; cv=none;
        d=google.com; s=arc-20260327;
        b=SebWRzFpeivG9FYLKGwywdZUTKK6tRb+bqeykKOtKLEAfxOoa7RugFNYuk5CvlL7bd
         4q40loSRlnZ45gYfNzu8vvTAilRTgwN2MF7LufyJxKrSbQTQCcS467HAJZQSihwwqxXW
         9knCkSGGuu4ds1JolAX3Vvg66tcT44+9BHMwDm0aW/8b/ImjBVISlXLnGgcIE/4sMmnK
         RTdrZuHKSkAtwIa7l45RvhjGmihE3y7Y6orR/E4ubTQ+piZIlzB7/5sB3Z6XT9P/0UMF
         sUn6fFS4lLaRJ7BmjdEtwxLQjC8jgrJQBrbmfOV4ZA7GB/yT3IcwTtSMgMkxC+u8/X1N
         dGrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        fh=MFUctJ2HvxL8lkjoADC0yRpekzbSdkway0o87DjtZjQ=;
        b=sYpYYqLCedGsaanIginArxEHN0FYyyoslRoFjSs6hxV3QWR3NX4aPFHB9elu8FKPiT
         BOGHTwCEEEG+/EIN2pjwxjh1UyGSTZbyKWpxR5FVEHDsgPNcuZq1ZfkdHRLEoKFLSztl
         x4UUIjZZww5iuA+4+7awtCVsypQAYWObGjSc6agbb+IO3a6HgAZJP/Zw5IV/EHcGKVs+
         ND23Eqi5P5roMAyJR6x6Kkmk6qoGm06ZRSNqqRQbDkp606lzgtj2P6FNhM5j0UVd4CjL
         22rBQrsQ8rXkrMQ97TAOFrq8Vz9AGE9KbofY4Wi4fj0uXmJMmMlrej9cs4sHHeGVlar4
         DEoQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798362562; x=1798967362; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        b=BVdfzSmI+bYw3MeJWYL5n81IToEXY+LTYsO7jDMFQvDWN9YOrSjvZTq0u8LgGDppoG
         SfLebW2Vw5hFHACNbA3QLTVem8RLIqVP2POM+H38KxYcDrJSqNH0x24LNOkILFbuOcjy
         xxqxJDSnyOxk+C6OEc87tSM1aq5m+NSo02VPt8OkiDG5UkE5UmSBLU8jFuHIJDBuiPFo
         Hxb444T71PXV0rKCwPO/Y59ROxNaUDvaDAatb91f91oSKm79n5ByfFT8/WcAcfI/EBLn
         DIrSzTz0sZ31szHTQNkIg6JzTPvJRs3/qum1L929eTqWRudY5l8SGh1eqgmBAkvZrF9S
         YZRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798362562; x=1798967362;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hdiX+uqmjPkrFLQBgW4z4c6INPgdZHJtJuTEqDC8o0=;
        b=dIG43KqwsxLYuOi8+ltYZZcu+anpp4fQEjAche48rA2ZY8xSa5iatKcPZVTV7I35t8
         q8Ft3TxKx9wXzQYTGwCykHfvHtONOQH0ZvhwGa5WOQHNrBHzLgenlQfSRwDh8l1oRDAq
         3mqiqdJC47i7zNY+nKQpnjGwCxKCHSeyNEv+opIHa+2xv9ZaZhTPG16/r55shUOK0cyp
         jafviqsO5a3fZ2Izs8eN1ENlQBDSE9ccQ7VoKRnlaPnD29x3SfkW5Tp8E818q4bA6l2+
         9z+dcZYm5GuvWtC8Kr7Teg7i0TsZLDMndc4ZZq/PGtu07UWzvisgqxI9EIXsa75/8rPw
         eh1A==
X-Forwarded-Encrypted: i=1; AL+hErGdHBCdPjWz3ih7W0fqa31GH6PqcSAP9HAOXLSuHLKoRrCSZeVzATZPgk9HEjbzuv5ikjYReeCpP2Z78A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQc7ujRRUSz9P8U1d5/dx5ODKDvQPMmCwWixBHspvuTRUnUME+
	QT1v1g+TgHkAJv4KRrh8LjnSI3e5G+0xqVAEcfdvePthZ6HaF/zeMlSEK3j5/EZ2yKH4BgDI5k3
	gZ3ArRKhxysW4B8JFce48RAjekttV1lI=
X-Gm-Gg: AZFdTZcNlSSJirCuq1BBzvXfTBJ2gvGF+/Qg0NQJBycwyVyfNF8LMCNobFHc9fDp14U
	YYlwRSQAQ/WXi9W9tA/mM0O0g4kQ2H7hNdQHHJUiz1iuZYyJ0XUeVlAx6eHjfBQ6A+uY1e1xmyG
	kb/X/c/2T/G/8+ba/AVFAo9VZmjk+KEvoC36eDT1EO1DDFTDAhxmtxTC8K7rzy7bTwxkY76KR3l
	NeKtKV7Yeqn1MwBvoye25oFi/kntaLLHvyrI4nKNgdN+WSH9woh/KvMeyIhr270o3A137aaEsvR
	4yrPCf3PiGUZmB+RJU4M3s5qjXgRygzSIUpe87WhCsOOsN4ynSbetMHzhxTLUwNOstjWXldiMfV
	J97aLA/u774FFz74EmY1obof/1HZ7yU8U6Yh5dP3RogLuaHjERGqcg+3yYHCXSGXcc0+xx0Yiv6
	Agj0F/3Qt0tCs=
X-Received: by 2002:a05:6808:1902:b0:4d6:90d3:e189 with SMTP id
 5614622812f47-5899d3b462fmr14028965b6e.50.1798362562517; Sun, 27 Dec 2026
 01:09:22 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
 <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk> <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
In-Reply-To: <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Sun, 27 Dec 2026 10:09:11 +0100
X-Gm-Features: Aa3M54qlOTEWeKg8lZ62acfimGyvxajMQPrwfi8oTFm4cZ17rNrlo8BUJMApBbQ
Message-ID: <CAJ9Dr-ROp9Dpy44==wvMUgaAOkBRSthNWpr7Q8UuHCNpFAP-Ow@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: mathias.nyman@intel.com
Cc: gregkh@linuxfoundation.org, ben@decadent.org.uk, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

one new data point, which partly corrects my report: the machine has
now hung on reboot with xhci-pci built as a module too.

It was running Ubuntu 6.8.0-147 (CONFIG_USB_XHCI_PCI=m), the kernel I
had described as good. On the scheduled weekly reboot this morning
(Dec 27) the journal ends with "Journal stopped" as in the other
cases, and the machine did not come back until an external watchdog
cut the power 30 minutes later. Nothing was logged after that point,
so I cannot prove that it is the same hang, but the symptom looks
identical.

For comparison, between Dec 17 and Dec 20 the same kernel completed 27
reboots out of 27, each within about 35 seconds. The visible
difference is the uptime: about 161 hours this time, at most 31 hours
in all the successful cases. Some user space packages (glibc among
them) had also been upgraded half an hour before the reboot. I have
not verified whether either of these matters.

So with xhci-pci built-in the hang happens on every reboot, while with
xhci-pci as a module it is rare but apparently still possible. This
suggests that 25f51b76f90f exposes an older problem rather than
introducing it, which is in line with Ben's comment.

Mathias, I can still test a debug patch or boot parameters on this
machine. If there is a way to get more information out of the last
phase of the shutdown, I am happy to try that as well.

Thanks,
Giovanni Aduso
