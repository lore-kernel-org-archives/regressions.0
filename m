Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558366;
	b=qt5s6Pg2YlcLIrl9QgiMVpXfwZ38OuxeAg0wBGneccdZmv3ylguc+VCkMK7LeeSmehzX
	 9jLsLYxqKaVnY0vnRkObvnQ++sf0adymD1iq23HMzUBpJPO16D6/uE/Ho2geo8USsxAar
	 f/v5ycqRCowK0HcaXM4iW3wCN5AVxyJnvpZCBXVSe4bXam6Xl4D48OTKgvZS4Tuplmlyb
	 /pMNDpOox58ImgKzehCnNZUmfyicLA0k/Xr8XHAWouqeIrXco0dB++rwkQLZsnhYilPaj
	 nrXywLd7o7jjj2sv1osr/93i3aWCw9Jxs0UgDH6GAie7Qjqs4kNw+jnz1UOBX+eiE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
	b=sz4lHJ2POox0XBLHCwizcGkR6yUYYHWhe+yQuqw/NU80kkJjQPBI6GuWIJ/Xv5N4pXmT
	 FllO3EEf4LTjYZ3VUD6Mt6zO9BRrdhckEp6KLxPpxqXp5eMLzAczaBHKv2b9x/ezBxyEP
	 3ppRhGow7S0DDm3FcZjD2AHQlYqvqlvpOeo4/SeGjWZlvLvV8GI4Lnierz5DcxKyvAmiK
	 K0BUeC1xlOA3CI2vc+u3JVYGxcN6gvpSMmja665N2GX2mTH3EdHLLr0tslApsUfwB1MXb
	 Sh4jRY5QLbFQNuWKEPGFUn0Z2GmIsPbctC4mwuket/Q625i78HtJcRHKl7vCpp+lJsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7KWv+Fg;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B0F606A32C
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B0F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7KWv+Fg
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so3953383eec.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 17:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797558365; x=1798163165; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
        b=C7KWv+FgpUm4pCu4C7mhKw7eS+w9eiZhyvMPGzq6/T5tmVLN9MgdJZ3rAMfzgKIi3/
         m2DXuyDSpcE79jig2521V5P/8jeXKifUbluq0PTypccqhjLGkCFst92e9DsHKKLVMupY
         KRVWBBLNLxN2kGtGO19L8ysxmAQcLIuRQp9UuURcR4YSj6hih2Tsm6SpQYw5HOdTySZu
         qlUbihVzcJsJlkF2mELiElsLlAzlzzV6mUBlu3hGn8brqBm1cryNNQ7PJj84w+N6+vmf
         nUKLCZa5TqOedh3UKexsSjvXmIFAa3YMjkIYSugF/4GmoSjuzcNFXkVoNU8XP2KyBEWk
         Mpag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558365; x=1798163165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
        b=VI+G6LRWl2Uu68sDoIw62kQfl/hVbQwPFLcOQnWGesKJz0j/iYqQ1GmMrvqp/rMEYt
         r/M8xvaReJY1J2cbApKH80ENg1ov+J9Rj+mGDLq18G2f0zH20ILMm5Ft5nbopoxdM6BV
         hIf7pzD1ljjn3rPkL6uPqblZdvNQSk8J38qNCCWesboWaX7qpJajtByjF549FZESTc3A
         6I6eCMXbAk4P2ySiiaxdVx4UswsRRSHjjo/9/gM5MAqqFSQdzvgcOiLC0A6scVps/tFO
         qKfrPhrd7hGxyZPCja49k6nagv3da7PjYjZGogyx83y08cxp1wkGoiiBc5bTn4kb/GQf
         xeOw==
X-Forwarded-Encrypted: i=1; AL+hErGQcYtM9nd6eA5/tJ21tFi74trN49q2ANTAdWAZrNxizMFcgkbvAHxKOjjg+wwevhwKr2B2f0h6ONwvgA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3qK0vkj2wrHpPE0dC7KttBO0k0VfZQjuuJGpKdE2TaTLNtKUF
	pE0I+c8uA7egIeCtRK5nd0UzDk26WF+QyN3k+GBcDHOJ71wPMwiKgapC
X-Gm-Gg: AZFdTZfREsJIe2YqjDx36vnySFq/LWhpe8S85x2ZlkjWRHYDPaPVqxrdPxqPqisqqrJ
	LVZKstUuQ81/HTYiIPe8KD3BmGpje5nR+XmnxZVMAqJuENI++bNHnG+c81MN85OemTYyjUo1sSg
	JqXwYYnCL5PeYGFbch1v54rG2COHJeNgUONvDhNpeDzdTkdAnLwcpj2G/vgoTLlbQ6ZK//V3ISc
	VIRkSphdkxHFWZKwHIQnLaLqJBYWGk2QO5OAwBZghiZgNqBM7sD2qLZoYh8+JnVu9Ox0Om+PXMX
	4/v+BwgTbn9eAen20o+VSebQVIs9CJ/LR+DSP19Zkn/t+G5tcPJAuBYcT2+LF85aUd83IG0ugBE
	Sn4J2OVY6sFco6Bl6Z4qWV/ZGUdAsq5obc88FxQUnt2zogDSg1cPUPAAlok2wQ4LJS3l3jKlaMT
	+TaXHROY1sKD33PL/m2qwuo5rp3Q0aGX628/KoaVXo2Vu47mCG2dV36pTeOkESPrIiGb8p5od7P
	QE8JpkzPYlH7KWrTJIKBgaRhss20Isr6yAPTRRA+CIuRaCv6HOXgXT3OVsoDsSPp2oe0wsrrg55
	F1ypO1GquCGHtd52GstAhJtbZ+umTALlpbDCXVVvSD6dzB6co0Kg31o5sCxcS2UptoAJX2c6d0z
	+Nx0TLMHTOSt9ve6iNOLIckwf+C+3Q7RTilNcS6JuenI=
X-Received: by 2002:a05:7301:5f05:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38a72669091mr5235559eec.31.1797558364751;
        Thu, 17 Dec 2026 17:46:04 -0800 (PST)
Received: from glass.grouse-hue.ts.net (c-24-6-210-195.hsd1.ca.comcast.net. [24.6.210.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm11986322eec.23.2026.12.17.17.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:46:04 -0800 (PST)
From: Colin Miller <jearil@gmail.com>
To: superm1@kernel.org
Cc: acaringi@redhat.com,
	bhelgaas@google.com,
	gregkh@linuxfoundation.org,
	linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@linux.intel.com,
	michal.pecio@gmail.com,
	niklas.neronin@linux.intel.com,
	philipp.plocke@delta4.net,
	rishabh.jain1198@gmail.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne since "usb: pci-quirks: always assert xHCI OS ownership"
Date: Thu, 17 Dec 2026 17:45:19 -0800
Message-ID: <20261218014519.33726-1-jearil@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/17/26 16:38, Mario Limonciello wrote:
> OK so we still have a refcounting problem then.  But this is basically
> the direction I think we need to be looking to take this patch back in.
>
> We need devices in D3 at shutdown *somehow*.

Before this comes back, here is a problem with it that isn't about
shutdown: on AMD 800 Series chipset xHCI [1022:43fd], UVC webcams
stop receiving any frames while the system is running. Reverting
5550405351199 on top of 7.3.9 fixes it, so a fix that only changes
the shutdown path would leave this broken.

The camera enumerates and VIDIOC_STREAMON succeeds, but VIDIOC_DQBUF
keeps returning EAGAIN and no frame ever completes. With uvcvideo
trace=0xc98, the driver selects alt setting 8, allocates 5 URBs of
32x9216 bytes, and then logs nothing else. dmesg fills with about
1000 lines per attempt (stock 7.3.9, Razer Kiyo Pro on 0e:00.0):

  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068670 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068680 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe0686a0 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660

The same happens with a Logitech BRIO on the second chipset
controller, 10:00.0. Kiyo Pro: directly on a root port, 5000M.
BRIO: behind two hubs, 5000M.

Reproducer:

  ffmpeg -f v4l2 -input_format mjpeg -video_size 1920x1080 \
         -framerate 30 -i /dev/videoN -t 5 -f null -

Fedora 45 kernels, both cameras:

  7.3.6-300.fc45                        good: 140/144 frames, no errors
  7.3.8-300.fc45                        bad:  0 frames, error flood
  7.3.9-300.fc45                        bad:  0 frames, error flood
  7.3.9-300.fc45 + revert of 2d181665cb good: 140/144 frames, no errors
    (2d181665cb is the 7.3.7 backport of 5550405351199; my revert
    makes the same change as Mario's revert patch)

Fedora went from 7.3.6 straight to 7.3.8, and the backport is in
7.3.7. The revert kernel is Fedora's 7.3.9 source package rebuilt with
only that revert added, using the same config. On the revert kernel I
also ran 3 captures and 30 seconds of 1080p30 with no errors.

No boot logged "xHCI BIOS handoff failed", so HC BIOS Owned is
presumably already clear at handoff here, as on Philipp's machine. I
can't read USBLEGSUP/USBLEGCTLSTS from user space (lockdown under
Secure Boot), but I can run a debug patch that prints them.

I haven't tested whether it's the bit staying set, or the write at
handoff, that breaks streaming. Michal's set-then-restore variant, or
setting it only across suspend, would tell those apart. I'm happy to
test either for streaming.

One more observation, which I can't attribute: on the revert kernel,
the first Kiyo Pro capture after boot timed out on SET_CUR probe
control (-110). About 30 seconds later 0e:00.0 died ("xHCI host
controller not responding, assume dead"). After a PCI remove/rescan
and re-plugging the camera, it worked as above and hasn't happened
again. This camera is known for firmware hangs, so it may be
unrelated.

During all of these runs the kernel was
tainted (P, O) by the NVIDIA 620.85.02 module. I can retest untainted,
or with a vanilla or mainline build, if that would help.

Hardware: ASUS ROG STRIX X870E-E GAMING WIFI, BIOS 2004 (01/28/2026),
Ryzen 9 7950X.

  0e:00.0 USB controller [0c03]: AMD 800 Series Chipset USB 3.x XHCI Controller [1022:43fd] (rev 01)
  10:00.0 USB controller [0c03]: AMD 800 Series Chipset USB 3.x XHCI Controller [1022:43fd] (rev 01)

  $ cat /proc/version
  Linux version 7.3.9-300.camrevert.fc45.x86_64 (gcc (GCC) 16.2.1 20261029 (Red Hat 16.2.1-3), GNU ld version 2.47.20260726) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 16:58:35 PST 2026
  $ hostnamectl | grep "Operating System"
  Operating System: Fedora Linux 45 (KDE Plasma Desktop Edition)
  $ uname -mi
  x86_64 unknown

I used an AI assistant (Claude) to help analyse the logs and draft
this mail. I ran every test above on my own machine, and the numbers
and log lines come from those runs.

Thanks,
~Colin
