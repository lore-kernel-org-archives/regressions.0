Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604757;
	b=Fd1Ct4by1WqBm+dYaFdpqP81uIrsxD65jp/SBTbbsVK0Nx9F7L26ND072XNYZgi2wIZ8
	 pXPeLjpbwDnXZLgYcRJXjHyZqmSnxWQdIs2YH5esCpxTJw7fWeZYf2PsMliXJFaIdnPNR
	 Atn2lxiGGl28zKVVPM2s31YzOsw477pMgD9aZZ+oOgmYustVcvP6QyF/rLiKxgfcwZ5Vi
	 hqMo0PPJHFxgmYA9oySV5hBVfQyC39SRr9jDTkrIdYjFiToS/TSIIX/S+ZZwJ53+OzXLo
	 TC92X+uulDavCg0LNlaD+LEhAjyzGis/7J7akU7dGMkFETrbi413KK/hmHT7doXKK/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
	b=BnHPzDmtHC7b/koH1URvf+XQmlXh8FKfBrx8wv+YtUe1j/3KKqPoFXEZxsOIt2rMKUkf
	 QZIOmbLJpcQ8xj+gFwPlD+C5IueIPcWBqvO/ItTX1hxxDKeTobfPJ7MmttQr91FjMLL1D
	 jQB0KxJht/i5xoVJj7tJY1T2gy8KLLGN0lvaPea1G19X0UAmfNCsDgImxwhIm6nQ0Oqud
	 bpT1q+wM8+cXg7AeVwLhZsUSzoo9NDFoA25jpyhMroQEm1/R2j3eoAm3JPUb9waoMfoNz
	 MioVX2ffJi7RWq29dfsPERxJSddx76ueKQrLTl0vpOzKw4KiAmv7FcOWPD0wJIDExcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSNys7Ud;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B034A606A331
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 14:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B034A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSNys7Ud
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15321325e9.3
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 06:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604755; x=1798209555; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
        b=HSNys7UdQToi2LDbfHxAckTzX8BoFRf9HxODsSDdxsA/kQwz4u3p3q1+AuOLgRdpuL
         J/VrJa70K4gm7fGsLvy3ttlXCMNdjt0Gap7mGazSH7vSd9zXWY1v7NZKi/CQRVnGh/Da
         CQwvtuxaplHWniUgU5cp2Ws/eEiGQ/yweW8U/35irCbSRYLAEAkXFLQKVAiQa//jtdSj
         6E+6mNQjvvv1VNDGk3lCs+J8xOZ/dEnLVfToKTcwD1HJVf09OQ/mWe5kR6LV8lfiWRHp
         O3mIGuCUxKsJKhtuEXu4VdAI2AYvT7jok65PYI3ZLTyCWMkbDHCrrweIx6+dv0MCQ2Mb
         cnoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604755; x=1798209555;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
        b=R9y7Hwpqn0L5/OjYoomY4IiSoLJWrmmhfjCxnfvIHYFLKx7b1E5dKizkiRA4zgw+O7
         Wzlp5Tcd0HcUGUq8l6magIXhjZ5fXETg/ymtL/UnDPU+71VPUDaZ7sy78NfnvxtzVbuQ
         8l472SSBIh+7NZwtHSrtXC5O+Y05icxvWnDt9b2D0BsfpIEUxAxbobL9kpMN5ZHndAkn
         rGd54EeIJa4BGETml4KMUuupv1EIUYS2Jt6flhO6XajkM5bL6BMek/ThPXzj0u8MAP/6
         CA5gIRsvEYkuirFAP+l8SpA2gmZOMOvUIaqXtkC4B4gJtnIgTgdfGYXNlRZ5U7CQZAal
         Nkvw==
X-Forwarded-Encrypted: i=1; AL+hErE62TJkihRbwDWTKl8hdK3YSsayQANiuBoETYHAMgdRxiWDUdHuo7Hj/oLcQckDtxXYNMaFEIEELixUjg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRInGvqD62D6dBxT+B2NO9SpuqZJCu6s675NIoMWClvYnFPYYw
	t0KbtQ7DwvLT3St/6ow97NlCe/xs1sO+cs3VAfMCE2qSMroOI0fTbHwK
X-Gm-Gg: AZFdTZdmecdky0pUS8X8HZwaDqCxZPizHWoTOJ/Q71hZUmUJ0UCqD0CP0ztMB+KSWrX
	Hv4q7x0VRzu91ghgXoQmioLsgcft7R7A5PfoIrJAgwsWc0CWq8NYEvo27CnsquAzUN+unuEh7xP
	AVYXSRAKZiUVJ+8k8Wm9Wly+7shqkUKXfhZkaZbpIl+9PWDud/9RrYq+u9DVPIc2M0C7Y6a/QgH
	unQQtG385dmjBEg4ZYumyl5vT8v8HaOgn78JnhyQ2jiNTwBvAlco2DXdfcLS1s3Jr9GIcTbpXnc
	tZGk435rstkdsYTeC5/CQwFnPUPEa2K5QzCtePwuCEfksSiEHQttjXfeyae1ZSdR+wP+qC7JbDY
	uniUJkSV1oD/YDgnorLGapjSkZcXTfl0ptD383R2yYCf0M3D268iPzCDaBTqMI7E2aMh5jyQFOT
	v7VsUbU338usxlLxIFZ9lUtP01btUjV4ucsGzi58uQEIWlDPqgDgT8j+60pK+/AGpFKqh8faayn
	6etX0FDMcydT5AhD5SEt34Qx1s9U4jXT4iN8Vje0xsuXHdZUySwafK6RHHoueiifV47vDVUtw0l
	Ahp8Aur366aLF5xp9sYrYlSgSVqIhqp9g0uzTHMRoj9To+8SDyh8iICjzQ==
X-Received: by 2002:a05:600c:8b32:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bda5f440f0mr41675125e9.7.1797604754770;
        Fri, 18 Dec 2026 06:39:14 -0800 (PST)
Received: from foxbook (bff8.neoplus.adsl.tpnet.pl. [83.28.43.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm15139965e9.1.2026.12.18.06.39.13
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 06:39:14 -0800 (PST)
Date: Fri, 18 Dec 2026 15:39:22 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>
Cc: superm1@kernel.org, acaringi@redhat.com, bhelgaas@google.com,
 gregkh@linuxfoundation.org, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, mathias.nyman@linux.intel.com,
 niklas.neronin@linux.intel.com, philipp.plocke@delta4.net,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261218153922.7c9ce73c.michal.pecio@gmail.com>
In-Reply-To: <20261218014519.33726-1-jearil@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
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

On Thu, 17 Dec 2026 17:45:19 -0800, Colin Miller wrote:
> Before this comes back, here is a problem with it that isn't about
> shutdown: on AMD 800 Series chipset xHCI [1022:43fd], UVC webcams
> stop receiving any frames while the system is running. Reverting
> 5550405351199 on top of 7.3.9 fixes it, so a fix that only changes
> the shutdown path would leave this broken.

Hi,

This is absolutely bizarre, OS-owned bit was never supposed to have
any effect on transfers. Are these controllers functioning normally
except for USB 3.0 cameras?

If 5550405351199 has any effect on your system, it means that the bit
is initially clear and we set it. Could you check what happens if the
bit is cleared again after setting it during suspend? We want this bit
to be set *at least* during suspend on some AMD systems.

If possible, please try this alternative patch on top of the revert:
https://lore.kernel.org/linux-usb/20261217181101.62faeb4e.michal.pecio@gmail.com/

Will the cemare still work after a suspend cycle?

> The camera enumerates and VIDIOC_STREAMON succeeds, but VIDIOC_DQBUF
> keeps returning EAGAIN and no frame ever completes. With uvcvideo
> trace=0xc98, the driver selects alt setting 8, allocates 5 URBs of
> 32x9216 bytes, and then logs nothing else. dmesg fills with about
> 1000 lines per attempt (stock 7.3.9, Razer Kiyo Pro on 0e:00.0):
> 
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068670 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068680 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe0686a0 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
> 
> The same happens with a Logitech BRIO on the second chipset
> controller, 10:00.0. Kiyo Pro: directly on a root port, 5000M.
> BRIO: behind two hubs, 5000M.

This looks like a known bug of ASMedia controllers, discussed here:
https://lore.kernel.org/linux-usb/179751008263.7.15277554674109182992.1869300770@yasunobu.dev/T/#m46b22cd10fd593d3389cac5536aaf18e15b45a53

I'm shocked that it would have anything to do with USBLEGSUP.

A quick test shows that clearing the bit on my ASM3142 and ASM3242
doesn't solve the problem (the bit is already set by BIOS). I will
later retest in an old machine whose BIOS lacks xHCI support.

> No boot logged "xHCI BIOS handoff failed", so HC BIOS Owned is
> presumably already clear at handoff here, as on Philipp's machine.
> I can't read USBLEGSUP/USBLEGCTLSTS from user space (lockdown under
> Secure Boot), but I can run a debug patch that prints them.

That could potentially be useful to know.

Has the BIOS enabled SMI on ownership request, or is it purely xHCI
chip firmware madness?

Did you see logs about quirk_usb_early_handoff taking long time?

> One more observation, which I can't attribute: on the revert kernel,
> the first Kiyo Pro capture after boot timed out on SET_CUR probe
> control (-110). About 30 seconds later 0e:00.0 died ("xHCI host
> controller not responding, assume dead"). After a PCI remove/rescan
> and re-plugging the camera, it worked as above and hasn't happened
> again. This camera is known for firmware hangs, so it may be
> unrelated.

ASMedia controllers are flakey like that, probably unrelated. But if
you still have a log of that glitch, please post it.

> During all of these runs the kernel was
> tainted (P, O) by the NVIDIA 620.85.02 module. I can retest untainted,
> or with a vanilla or mainline build, if that would help.

I sincerely *hope* that NVIDIA drivers would have no effect...

Regards,
Michal
