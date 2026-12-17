Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522545;
	b=irjrqzAu8JsGInKKfhr7oYrug71GwKWIudgOpheTfKIBgD1NvnzYAysVUbz4oXkCiIya
	 KF5SXI66waOfYdXdcb/YCvzaQKTkE4lPRqj1CVh4DToMELOzyJTs08YvHxa8aFqxIAsUD
	 Hl2kb9OoKhXGYW2kutwahG62+NbDN34tK0isbSoQcCIMVoWuNGveZni/65oBh4AxtiUBw
	 Hhm86wqD5/bKcfY7h/v/scIQC50eXP6PkW8I+rv9OEo1Z56wCXzPpNzfV1T/bUnE44GuA
	 1g139IYJSMd8+LR5sHEi2vmiYSw1vrCFSaRzOM+3hlZ/loFloC5Hn18vMdZ+ZlG/mCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
	b=5qDhCP2rbnrZtRW0nHw25lxg0KNyzr/EPKEPNNLcZfyt/zD4JsGgRXpHDbBoYi3G+WgC
	 uKr4s1db+O3Tj4qhmzxMHt+rFTyzVUE+Hm8R/QfH1FwBGBQQuPRV8kuKx9vs64qxTgiuB
	 K14xGAjuEm6MfUNmLPz9HrohuqCLclZItYIRYzXRfpzngSmgb2PegTtHmlEnK50zET52d
	 yg4RLojgKJmzCG6jNwpSHsIaqt0YZDiJqjqSTdx5rdh4F0Tfk0vXc60+EFQXLFzc6e/XJ
	 T+r8SzzBys61TshdPIpUZK5Z2J4H8MEM2IczesuUjnPuuUStlSaMduTdtrrBrTlPkSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xE/SaPay";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35512606A31D
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 15:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35512606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xE/SaPay
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc28257948so7464995e9.3
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 07:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522544; x=1798127344; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
        b=xE/SaPayEHDBQq1FbsoRPxfrDBC8OxGn9BCiuSo2AFcjfKuCRIAmKGDM1rmrRmC8g5
         E8lY0qUUabHfbu96QOe7nJZQXpUPbhnlyPu+dNiJyb0MY8jGAraSy7PVqxOm3Dfj6bCw
         NtKEadTwGVeS0SJj0BFXUyQ/jZvVnkM/u1f/YnnicML61Co9+fdwg3jxkVGGcYyi2Jov
         xCCCQnkDxPhFR2M23DqNcrOkhNATn17TlpoHlhPO5QY+8riEOnwl4WDP+1zKGhfBWTDs
         l68ekPmZY8b5KzJyKwoAfMZdjzJzDYAsE5j/QlQ5dEvkZ+x1G+sFmr9+r4r2a85qI1bD
         De8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522544; x=1798127344;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
        b=Lk84mmcO+Te7gLaw7myEVIfks7wfDoKnpXilGgeJzM28ZGBwitIzpR5yyayNxQXT5E
         E6NqwkaIgReYtvjOqNqXovagjlEeRi377iZCrJa4UYjeT/IJonA1o1rX6iBQZf/mOO/9
         5h+k/JCrSfa8e2zq0/UiT1enSJZGr0IHg2nsL6zO9gEZ0xpcxex+XqlKYaGZe8MMChJS
         nWRwVo+WIT5iauWgt53RyDhWIry9CyBSKTCI7P/gXBi70CSxsGJFV1unFBVFvYooK7Fo
         j9/5emCSx+oGj/3yzUlxrLdzZyQgGIUiBpodefGEo6ZVGXkbibzglStcUhN7judaSEwm
         C6ew==
X-Forwarded-Encrypted: i=1; AL+hErEtoIaicoYNoAfqIn/VK2xvF5sOie22QmHaU1hcbiCyA9vio2sYbbqRF87bFWozZNJJ5upe80rvKgyE6w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHNORRbyzlv0hshOcQLibaKo61GXlBn7x7Dyk04V27Wc32fL4CK
	JH38hLZC8hnGO7HaEKIgIjpONloBC54AlxekaJiAcJnxAOWJn/HQ8LNr
X-Gm-Gg: AZFdTZciECX+aZ5rhInriXARP9ln6UPM0wXoZ8wYtyQS68UXDOuET5LaBRrt7EQRGda
	Efb46waQMNDPrQL4L9bSqOhmKG+8MdC/O213PuM2segSaGL5r5AALM0iftRyRZ+GxvqfAXiKWS9
	CGWMOOT9t2yI0bMhP2yZK7rYCrbDXAakPExF8szjOtpH0RaXdMlpd1qRNzjcBGJfk0eKvJ2A1k0
	B6e2Ae0p9/iuCUjEJTwfm07FroNvYSWc/QORdHJ8H5eeqCLNCiml2/D7Fw3qfDfte7fOJIZoeFb
	o4luPJRfM7uVWiYW0CjQ9UUfEsUWSZSnb9sX4M093paNwG53KDWcwZVpHn1R7fIktCDqmgMHGZ8
	eEuxn7OILLu5dDOmy0kHLCq+3MB+QZUbuKwxlnqtKQeH6w/24ellgdGEL0woaz7cXpYpZqbAyPs
	LwIXVi3ZbiHRLvoanYrDFTR/5OYCIHuRTMQ4t3+4g52aU9vXSDbiVYy3RGXsy/bxjFVRslfmTMH
	KWatAATwdCdYsc/EHLY0w5hs+ARj9xoTVbN88EelcaZhj008mk90+PbfTPVrA43zENEcCzpAl3k
	Ra4aCrBRZWlJVn12U/uEPGyf3MXUgJzMM57wLUGYyB0fzxHoi2AebWx0HCNqgC6mDTgR0D+AVB5
	rAvr4UjuB
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr42355955e9.23.1797522543552;
        Thu, 17 Dec 2026 07:49:03 -0800 (PST)
Received: from foxbook (bgt136.neoplus.adsl.tpnet.pl. [83.28.83.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm252936985e9.8.2026.12.17.07.49.02
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 07:49:02 -0800 (PST)
Date: Thu, 17 Dec 2026 16:49:10 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Andriy Nesterenko <nesterenko.andre@gmail.com>
Cc: mathias.nyman@linux.intel.com, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev, superm1@kernel.org,
 leungantoine@gmail.com
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261217164910.7e56bb68.michal.pecio@gmail.com>
In-Reply-To: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
References: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi,

On Thu, 17 Dec 2026 10:16:10 -0500, Andriy Nesterenko wrote:
> On 6.12.121 a USB Bluetooth dongle (2357:0604) in an external port is
> never enumerated. The internal Bluetooth (0a5c:21e6, 1-1.4 behind the
> EHCI rate-matching hub) still enumerates. The kernel log shows no USB
> error, no handoff warning and no "HC died" message. The controllers
> probe identically on both kernels, e.g.:
> 
> xhci_hcd 0000:00:14.0: hcc params 0x20007181 hci version 0x100 quirks
> 0x000000000000b930
> 
> The only difference in the USB part of the boot log is that the dongle
> line is missing on 6.12.121. On 6.12.118 it shows up on the EHCI side:
> 
> usb 1-1.2: new full-speed USB device number 3 using ehci-pci
> usb 1-1.2: New USB device found, idVendor=2357, idProduct=0604, bcdDevice=
> 2.00

A bit odd that touching xHCI would affect EHCI, but a buggy BIOS might
cause any sort of trouble, I guess.

> Between 6.12.118 and 6.12.121, the only changes to
> drivers/usb/host/pci-quirks.c that I could find are:
> 
> 6.12.119 e93731c29f74 ("USB: pci-quirks: Release EHCI device reference")
> 6.12.120 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
> 
> Given the reports in this thread, 555040535119 looks like the more
> likely cause, but I have not bisected or tested a revert yet.
> 
> Mathias, I saw your proposed patch ("usb: pci-quirks: avoid writing a
> stale xHCI BIOS Owned bit in handoff"). This box is a home server, so I
> cannot easily build and boot test kernels on it right now, but I can
> boot a Debian kernel that carries a fix or a revert and report back.

If your distribution offers such packages, you could also test .119 and
.120 releases to narrow down the range of suspects.

Regards,
Michal
