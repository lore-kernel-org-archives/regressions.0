Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766471;
	b=jvLbr4X2YlzccXZCZszd3AINzv6REjxP7OQC+jvGsESEn9PlYACO9WFwSf4kxsWgTCUK
	 rnFoM47FAa21HPZEK1/RvwqUlE4f6+o4J320xnKCZIl7mIr0PzISEbWRlpCe3f9CXKr9Y
	 cVc35kxRYeLgZb0ukq8wI+S9BzXQ6vaXaVLqNmOKBdDuZ/HckejxP9Vvo4brKFNF49zDv
	 9+B+wve3yB6WinV5FfMV815BOSTlY+ad0zhOMpoz9nJ2nz6BlboSqWk7K7u9Pg45LOJ+p
	 KxI+61oZi2uaSXNOU/Eha2+i6xVnR0NEsA76bBo6api007bfDhioNmcQG5cw1R535DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
	b=bcxXZSQ83c+bYIkaIgkl2xfOWS1uHbtPfjwAeS1DkHL6Swz429cBBhWjGUfeRv62aQ3T
	 mbrz3Jf//hcrjItRMeBfBOwHkhiMtpDb+p+qpEr1IFhKtMDcU/Szujz3A4ZjzXhEcWg9A
	 cvy0WdCVAgDKNjH3dXTTKDiojv/bRHnmejuAjf332wX99azznM7EurERMY1gp9Kr1HQfn
	 NJHTZ8dguf2Kt9Afa3h/EnVS8OBLKEMUa/l13WR1LKD7sPa2gkP4PsUiTwn8C+5XSr+/B
	 WS4CxGCyR34i6tDiKqcestYXeUEoeti5NUgTMYyMvC6Ne6O1/GObcgZNDDhORWXawYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5cft7TQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73001606A31A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 11:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73001606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5cft7TQ
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-4b28d9537bcso1442288b6e.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 03:34:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797766470; cv=none;
        d=google.com; s=arc-20260327;
        b=ANGh01v/pGZYw9eXmNf8Gab7j0wFMSXUG7F1vu7jBi4Ij4qdIxKzeGbHCvwNJUrdMl
         4Qjv1UO3zhUhubajpn6l1ZmYpAN8CPnMQHmRlJqWYj3ycAHQjb+JbNOmbj7jiv+PFRj9
         NcBFc8UuNq7H4RJ/fxTeBXnoKEsIS994ZZ0l22ch+4ebp9Itvu/o3Y1IRbuNUnP76P/Q
         l03oI29qYJY+g4cpVFU/waHyLtPs7EkwXs2tXhMneyQsFGqSRrZpN2Wu5rV2ml9whiJy
         997HZ8Vi/MkniARfCOZbFrPTJwWe2EzOd1rDL55S5kZdPEmcp1ht2/CGzeqV9lWWYls6
         afGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        fh=oKgdy8aMI2qoShpoY/3NEH19hzdkSZKgJnztf47l/tY=;
        b=CubN/v5JLOUzJEZkoZZ16SkRvVP9nap9ekH2GRHSoVWglDHs6w41aA51ELMHmNWXOr
         S5mNlsyMSAHwLTaQ7/aULazEI9WHH01ZveWWb8Jwx0KzM1Ag6ieurI/gF+vsLHMX7moN
         7L3GFfjh3BOvnH1TeoMag4HesHuONNwvON4g0X9CukbEmHsj/1D7Gm691Dt2K310HbWU
         XMW8CHVVeqbqPDkJHGLjUmeFLcK5HgNIAyGQZN3Hb8Q/OMl9xUl86TpheESKR5E24Nt3
         KgQDI5CwxaCa3SkaM1NVSX1A0T2Ph/6b3L7+AKl9csqaafmdxRYmLGez0CTMdgu2qeV6
         xm4g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797766470; x=1798371270; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        b=D5cft7TQ8ttu4whx92ZjsPkQlo74/m7XRogFgulVHhrVUg3OcEQc/ErHPBwG3X8Gv3
         H1dkiByFNuUplNN93+202/+BqCtMgdjHBxXVLnSJHH5Es4f/1u9F0B3WCf8EuURZs9SU
         zP/n3FojmhnBAs0IFZ53x7uE9sff/5/dvOezb5C82S9gp5/T4baO9Nr4TsvowBcfLGAz
         4ITd/KTPxWSJskXcHrSOMGAu14e4DYXWtCeX5f5Zw9FxexgoVLcC9/IoS/yFGrRSCbLb
         FrGlIIJfPjWyXrnnTsA/9SzrlW6rem2+NAkc8G5pjoZDMzMoKFRoOzcvf025eoIarIGd
         ffKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797766470; x=1798371270;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        b=bUIOllqGb05dwgFuQqTc/G+VZtrMOENayKR3pr9Egq03yeDdXS5X4twg3g0xRQLWn9
         GuJbx/fAvvKuGrrzKBcAgryuZqEqd6TMaWX8q0SLyPeO2IPbfjMPJ9+TMHPuWuR/NssG
         6CINZ/ibUYBM39y9OPUl3V2ml7vXWFqMo/B1gy+STYljA2seovuVIGb59YtO8LT28xql
         phTxAMUzsFludLbxLMX2R3TUerCUkgBY1Ei2rkSO7yxhuI66EHLKu795XVtF7JA0Hy1/
         3E+MEvI/gJLcM1pO/9yZfSqTCSeHx3ED/rZjhc80V5PEHKsBtcovnc/gpXkbcjZic2BT
         5Sjg==
X-Forwarded-Encrypted: i=1; AL+hErGd8ZDuqdRIv77mOuXeVNigxBLafmpOk7qosAK1It2v127QVsIMRmssy0QX4CWna17txSy8/45rVaQxYw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF++R6gysYzHQR6FVD5KzQ6ikuq10DoUd7f6/TceFfWxXEr981V
	pfhSRK7Duud5PBnmXryqcAcdWYoVlLfvcStjtdVq3p5/OPWlj6lYy3ePecEDHxN2sKeUu1ywwDT
	Emc1BjSGnDwdPweNzLaaML2j58CiZ5RKf7xa5
X-Gm-Gg: AZFdTZeUySfjGdwoT8NZe+tBDfl5MnYixnChihNA5qEZVPvSzUhSt7lMrX0a4rwan7k
	6hOXJ6wflyvI86jWB0CpIHVqUxp3bAIlKjiKN6btOqJF09nOOB+AFIILQWyNWscgNruX9tt1lqg
	JghFOXWZq9xJ0oxD7tcv2BKL7O2DByYkJdUm6VYBdYXRSBbRO2WMnhFuVybd+i25rT/wv/agwDR
	+n5/3i8idvecYogMf4Dpoa3PdwjD54UDFBfbcFB0biSKzyX0pEgKNOZZhLJUS0b4RG+q0FlyTrd
	gbsiJ3ylU0xdxgYwF2Q8wn13MMRH+PPX+6SgZ/TJV8C1lFqc8iDK4DfR3MWzkv+njNNrU8s5u6F
	dJgpIKr1wVeuo8PiU0h9g+miaYd/L9GjJm1UA1OGAULHTdFUouLYG2mMoUcW6K8wrjb9aA72tM9
	+oesg6gCQxpJQ=
X-Received: by 2002:a05:6808:4f06:b0:579:f56d:2c9b with SMTP id
 5614622812f47-584cc74b040mr2925064b6e.15.1797766470427; Sun, 20 Dec 2026
 03:34:30 -0800 (PST)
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
 <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
In-Reply-To: <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Sun, 20 Dec 2026 12:34:19 +0100
X-Gm-Features: Aa3M54rnttKyfeBeJod3n11GqApmsjZ7Bd4hSYVNLk6348lojtg4qvLq-weFpNg
Message-ID: <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: Ben Hutchings <ben@decadent.org.uk>
Cc: Mathias Nyman <mathias.nyman@intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending in plain text: the lists rejected my previous copy because
it had an HTML part. Sorry for the duplicate.)

Hi Ben,

thanks for the quick answer. I agree that the underlying bug is not in
the Kconfig logic itself; I only reported it as a regression because a
kernel configured with "make olddefconfig" from a working 6.11 config
hangs, as described in
Documentation/admin-guide/reporting-regressions.rst. I'll leave the
classification to the regression tracking.

First, a correction to my report: the USB Wi-Fi card and the Genesys
hub are on the USB 2 root hub of the xHCI controller (bus 2, 00:14.0),
not on EHCI. The EHCI controller (bus 1, 00:1d.0) only has the
internal Intel rate matching hub (8087:07e6). Sorry for the confusion.

I ran a few more tests today with the Ubuntu 7.0.0-48 kernel (xhci-pci
built-in):

1. Unbinding xhci_hcd from 0000:00:14.0 just before rebooting does not
help: the reboot still hangs.
2. Unbinding ehci-pci from 0000:00:1d.0 at runtime (echo 0000:00:1d.0
> /sys/bus/pci/drivers/ehci-pci/unbind) freezes the whole machine
immediately: no network, nothing written to the journal, only a power
cycle recovers it.
3. The same EHCI unbind on Ubuntu 6.8.0-147 (xhci-pci as a module)
works fine, and binding it again works too.

So the hang seems to happen when the EHCI controller is halted or
removed, and only in the configuration where xhci-pci is built-in,
i.e. probed earlier during boot. Maybe the order of the EHCI/xHCI port
routing setup on Bay Trail matters, but that is only a guess.

Mathias, is there anything you would like me to try next, such as a
debug patch or specific boot parameters?

Thanks,
Giovanni Aduso
