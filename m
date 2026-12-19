Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667103;
	b=uUIydWMGwiDtQrFISSzVlM0oGtwhD8HDsHzGw1sE/qW6j4BZTAwr01M1sOnxcCLNuPA7
	 Y1hd5SD0Tw/7R/kYfJ8YiLlbgCb5F5ym0T5Z3gg5+2co48A+WfaYj5/L1D2Y+QtmgdUXC
	 1LiQCoX5L2s0/BXPTv1msRR6Qv7q3ayGrx9dxWqfDrTX9QEIAwnbKR3OnKpqVyu4AvbMm
	 3saMBczuNsSj5KiPqBsGaqGt+cguvi8x1u+iAVeSzEZkROQ8ESQr7CqCeBL+Dq5r7z215
	 eAa34x1sLhg6Tuv0oWEtS6q4c/mKfvXFe4wH25Csx5/C/8icnqJr+kQksPceCwYgNPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
	b=T22amIMGm43pqjIZxFgTaFTYCglce8aRylEabz3UXiA0DPZwYNKN6P92vvtBWHItpU+O
	 c0oBdwJ2WIskDKTZEtX0O9nL9c+QGZsvssEg96rfRHM1cl4dJ6suPkeodGREKRDFqYm9f
	 YqlUbKbEHZCWc6vKUCjJktjKo25EtDxRjBNRJ45PWFHaO/nkb+mQtax47jF8C6g+aBQEe
	 XeeKoaxRxdi4R1JaQnE+5Zo6tYO+/0hqd2CJnfqo6d3sF8kjO7ftRzYMJ8IAbJ6FdlqOn
	 uYGzemW8NCyN42/AfZxRwCBTEgRc1hsawR6YLs5/ZgdBLwDkeHMqTb+Xv7vBx2C5Brw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2tQjVKB;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6D3606A32F
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2tQjVKB
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso676747f8f.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 23:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667102; x=1798271902; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
        b=U2tQjVKB/4Elp3on8xRVVOGIQT7GOvFv0nxpQ0vJRdJg+FS7Bi5JW8AFM0qwHhJeNk
         ISsoXtD9EVsFkQ53OADErFxzDVNXiH//H0HUak5jMwr4IdmFUea7roaiwS1XZBC/I4L+
         MjT6iHaDeWpJBvcXyhsLcd8t/UiM6dZSptdqtpnTCuNfrDCYoEzQyFLV99PAOsRB1Cue
         EbvVsTrUxrcaYWEW8+J0nv4EGfrfOX7Pb7AZBh7vKXCsMPHOqlYSDiXTNHBLz1Naw9Vm
         rhXkd9J2Ig6OShJxzcCI6bVl9n5a6RHhfx7+AYh0xC5jrXTHVsMrWr5PZ0S9IuhzucsI
         5v1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667102; x=1798271902;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
        b=G7blFi+Ky38JyzT+EJpbmyKBItXavrAg338Q3gNR6cH0uxMalYLwHJOVGddOObUAbx
         7ohQVnsvy0NhmLyu1k3OH6LBUJfaRW9F/n4ufTWI+U7FH2nQ6T9Mc7rw1IiHYe8oOrLj
         bJHHoPTNC4thjh3Wq5/sFTUkAM65JpBJgUjRDDv9bcOvGynka9CSnFVbbshm/Ei0b6Zy
         BL1a4+PwRqulpgl1Ksw0uf4y7/2N7x8Cu5Q9po8Ocd+OiXd8W3HfE/6y/k14Qb/yE4bv
         1epwDPLLQb7/5kS3dkHFT6CSP9nDgze+vYTfLF3OtyC7SYBxNvupld1YdN+VCQa6QzAW
         cleg==
X-Forwarded-Encrypted: i=1; AL+hErEMrtz8rJFwdU6BdL4aZ/E8Xgvdic07Ee1F8NBzbATM1ciUF+ALbMPYMnvq72jJBLouI4kxzAz1cLOCuQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGaonSxQB8mg6NZpS+PbVNsV2NWcaU+YOwIQrXnhdAcvzgtX4xB
	j9OVx/gnq5u0MgdEK7iERIJMkNa/YOnqhkKqc4ZPdZSFZsV+XwnHbKWi
X-Gm-Gg: AZFdTZexufs5W+ler9yqx4COSnwxJP8DM7cazWkmGtxhnVvva7WDOZxA91L7y+dx3bx
	jq9uH/GtMjHEJYsa+Bu27BmMg5FrSGLA48kakHf5gl36URjRlQqNEMqQj0PZ2vQGrgDTlUSS3zr
	OOkHRB7wWrHT1RdbeDBU8w/s1oEYqus0STpUdCRZ7Dp5jpXwNZpkFMyMNUgIi0tdfI31QnjYCrI
	lMyYFFA60NJ4XeCZlij7zHC1M3CceBAc3El83kYDqGF803fcc0488cSxJ7ghbKRNtGxQg7rDtQ3
	oA6ByFlNTUuN3j17Z3MoeQTjpQi929vP/GmOs/c/PTqR1WRgFVVEQbNw3Zq0VHdfAf0fiaKvDZd
	s7QeT7R7g5REr+hms+yupA+UO43isRe9wTYeR8m8T3auxD0XGlHP7p3z89T7gaS8GQt9G8dwQnj
	1mebUCGsnIno5CGwl6O5F/t8qTDIHeWvRetin4R9Bp7iPsmPYzbZ+TuZNGCL5a5Abbx4gRZD8yf
	Ab5ZgkYvUoJFywAjMY9/geej0MLZ/YHyNnRJL62+IOsU0kBTlmeCHeAAhsszRGWqL5uG8h2cE3Z
	fyGGddqtHhiCsRIU75HaV/4DqN5ffCokjUGHL+fQSxIYN5PmDLKOxBMfEODFHA==
X-Received: by 2002:a05:6000:26c1:b0:4ed:3542:562c with SMTP id ffacd0b85a97d-4eef34a0905mr1191112f8f.3.1797667101512;
        Fri, 18 Dec 2026 23:58:21 -0800 (PST)
Received: from foxbook (bez169.neoplus.adsl.tpnet.pl. [83.28.37.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm212258f8f.21.2026.12.18.23.58.19
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 23:58:21 -0800 (PST)
Date: Sat, 19 Dec 2026 08:58:27 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>
Cc: superm1@kernel.org, philipp.plocke@delta4.net, acaringi@redhat.com,
 bhelgaas@google.com, gregkh@linuxfoundation.org, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, mathias.nyman@linux.intel.com,
 niklas.neronin@linux.intel.com, rishabh.jain1198@gmail.com,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219085827.17a9423f.michal.pecio@gmail.com>
In-Reply-To: <20261218195629.18104-1-jearil@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
	<20261218153922.7c9ce73c.michal.pecio@gmail.com>
	<20261218193937.0d289b7b.michal.pecio@gmail.com>
	<20261218195629.18104-1-jearil@gmail.com>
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

On Fri, 18 Dec 2026 11:56:29 -0800, Colin Miller wrote:
> On Fri, 18 Dec 2026 19:39:37 +0100, Michal Pecio wrote:
> > [    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
> > [    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000  
> [...]
> > I have utterly no idea why 800 chipsets don't display this symptom,
> > until OS-owned is set and then they do.  
> 
> My 800 chipset controllers read exactly the same values as your
> ASMedia chips. I tested your set-on-suspend/clear-on-resume patch,
> and it looks like the bit does not have to stay set. Having it set
> across one S3 cycle is enough, and clearing it on resume does not
> undo the damage. Details below.

Hmm, OK, thanks for all the testing.

And by the way, are your webcams usable on ASM4242, does ASM4242
break if OS-owned is set?

And do you have the original problem which caused "always assert
xHCI OS ownership" to be written, namely failure to resume cleanly
and "xHC error in resume, USBSTS 0x411, Reinit" message when this
commit is reverted (or on old kernels that didn't have it)?

It would be genuinely unhappy if there are motherboards where no
OS-owned breaks resume and OS-owned breaks UVC. If it's the same UVC
bug that affects older ASMedia and Promontory chips, we could work
around it with something like:

https://lore.kernel.org/linux-usb/179750761244.7.16958346693573846025.1869202912@yasunobu.dev/

But I don't feel good about it, because OS-owned clearly has a side
effect of "breaking", "downgrading" or "reconfiguring" those chipsets
in some manner and full extent of damage isn't known.


Mario, any chance somebody at AMD could look what's going on here?

And if there is any simple tweak we could apply to older Promontory
chips like B350 (which has always had similar UVC symptoms unless
patched as above) that would be nice too.

Regards,
Michal
