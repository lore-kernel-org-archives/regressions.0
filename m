Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027137;
	b=4Boch+09oNCOfrm7YZjqPzHuLRONP9P9z7L42KqD5wWaaCO9newQSzTXMrTFCC/jqRZG
	 sj46CiE/pMuGCBwzw3acRD5VxqAqYSWDxrEoRt2wZT8YbGz2Q9GftGMYYsrM4NbmBXjzl
	 m7M4Y9Q5SxvOtV+o6SDW6zvrAUUDjyAri2Az6cL+q+hJRwDgieTZHPx3f+FyqAyP1Fbgx
	 FaAuI94cnL5pERsFf3VM8km+Zj6NBOQiumYjjcZV0qTYO7aqAjv1Exdlrlo+i3GcidGGl
	 1YR3EE6zvB2s9gF0Ad8F3lwRUzN5a7JOz1+sw5JywD/B48Rp5OGe2jZjtkiRfhQ2DfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
	b=uVWXvYs2KiPtjYUpKSic36mHCYh0RNjdima3ARl3aL9xsWv0tGrRy/k+c5a/gpkVb2Lq
	 OG+5+UEVVOs5gOTenl25VXVKc+GIsR5bTBeNumGd+4nnsLq3JzG9k10jj1ieI9ERwoZ00
	 hJkNuW0aBwN3N2PpmVHpw06PCI+smVdjiacMR2MvKv3+vDAN8mIT/NaaMOo0s/M5p4jRq
	 NR5LwwK5tybtXtdOLwXrusG2DoGfN0FLfztpE9HgPpEDCC4H8DVo57FsYKqA/LLERGcFi
	 U+Zv7yR/RBowKXbNZz3QckGhN+cNkhcnoFeu1n4eOfEk4E+1vKfahxJRqdxhdE3IyCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujj2OgS6;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA476606A325
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 22:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA476606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujj2OgS6
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so14219975e9.1
        for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 14:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027135; x=1797631935; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
        b=ujj2OgS6ecWllPy1assfJIA3xZmC1ACRu7KDmwf8CFdhD/1HuLHc0fo1Bdn5i9Gjcw
         ecdtwipvF8yqKCD56QhVTgJscVi0kxfbYXhD39eyJ5miw8x3fqgfLtZQxlY3RlVdPn9z
         8OdAwS+F+/Q0Xo+Yo6Lw+ZaS+hzS5u3TwspMLcJqEftdcJ1Jt4OHJYl5dVyVZMWHjP6Y
         XSVFjTtfZvx3B31qvgUulpThq0R0xDev/p0jWGJtKEioHMdgeDa8PvolLQpYzxFHtC5X
         szuDUt5BpAWaCLloi8JFsDfswmXwUUiTUj7rWlz8x5t67gWkkXcABhzvp15WpegBz9NC
         CYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027135; x=1797631935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJxbF0bNUBVN5qYeGL8oaCEF/HGf3hi9AW7wVwqcpVo=;
        b=sfOyteiV6TjrKcWGmQ/FBowory7lvT67IW+vZexcS9y/EsogqeFlm6Z3N2u0EG4RDM
         9TZBnq6+aUL4di650TFLZCXg9kgYUG+PavvG/VCle0B4eDwf5H4TCkN/+5IAkk4wsh2x
         nuc8JlbXa6WWHABcIQ52hN7k7GBxDoWz2smNXO1GyOUgdMaiQkxLGY0xqCrGFn/HwbJK
         Ec9O7GBvtbw4rOXNon3qwu4Cu5KZuGieH2GUI72SiK/N183rPQlDam0LTCIf80TEw3W5
         ameZAVJ3qT5i2cPYEKr7NbnjTfqqoqpNVdTDzq60MiFAbWSrCr9yNE/Xk+Bglr/K/+4g
         abng==
X-Forwarded-Encrypted: i=1; AL+hErFlA8NMbyu3vAj+LqzMz1xddtovbuxvbdq/0KulC1SqUGcRQl27C5egTeXY0KbuXkg/zNxI97zGBVvufg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8t7CV7tODNloaduKQlxrHDfclI1tV5UwKWsZgX0HVQ3LbGf5Zr
	Cx9/7iTUrdsTx+qlDw4VNssp3uBVQtEDQBcN/l7l8H4Ft0XWf1tjO2xs
X-Gm-Gg: AZFdTZf9c4dtDDrsWxw0CP99iEFP+7/cKBVwOiZjwHYSG3pgL4GEm0beMPxAiT2U850
	vYwRCONnZRNW5zJA+plpXhHsqjb/Ip7dfgtiy6e9W45MPfUbD6byymM2nyw8FCvnYFdo/azbv1B
	ncdF2ebekvM8Zj4QxoI2PB7JTqObA7C2A10Eneohe2oDVjcodYWSw5l4LCUU6L7bHY8wn3MN7CZ
	o6WOqQ3vjmfwIpnN5p46fg497G3MgnFcNQjjiQtFhS2cd0FDORoUdwvrkawGrnjy4aXJXgngfN3
	jayfA+8fHbhSDsfBkfP5OXkdAYtLnsXrv2KCfeaUgXZ7d+o7o45J1zISWNQgkk9KCHlHVUYCiKQ
	dwhiT96wJYEg1DEJAu7WcBdI6JpW97iW8ySTvg2qBU6rqgE9q1cDqFAl8jwWhk05Wp4PK8UG2R7
	HY2T/LxruQBBd7M79vRprh6fzuWMKCnH7vBnnWJyZyXp1d/Om8Q5JMilO/b/O4hsrrShlcBZHC+
	M5Yxmh+IKkgVS6pbJ30AbTLo2Z9oBdP76429SWdYGcmhhFcoG+U0lCRqKsXds9S0BVc5Cp0ArTT
	Tzb+u0oGfac1+crTFCfCh9a1w11+nPA9raegFc8ZJXWckLGXdcmS/MS1lo4D
X-Received: by 2002:a05:600d:82c6:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bc309e75a6mr30369065e9.8.1797027135120;
        Fri, 11 Dec 2026 14:12:15 -0800 (PST)
Received: from foxbook (bfi64.neoplus.adsl.tpnet.pl. [83.28.46.64])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm63066465e9.0.2026.12.11.14.12.14
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 11 Dec 2026 14:12:14 -0800 (PST)
Date: Fri, 11 Dec 2026 23:12:25 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Antoine Leung <leungantoine@gmail.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev, Mario Limonciello
 <superm1@kernel.org>
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261211231225.5c512aff.michal.pecio@gmail.com>
In-Reply-To: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
References: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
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

On Fri, 11 Dec 2026 02:50:19 -0500, Antoine Leung wrote:
> Hi,
> 
> A Sony VAIO Pro 13 (SVP13215PXB) hangs during a cold boot from its
> internal SSD with Arch 6.18.67-1-lts. Arch 6.18.65-1-lts cold-boots
> on the same machine.
> 
>   BIOS          AMI R1021V7 (2013-08-08), x86-64 UEFI
>   USB           0000:00:14.0 Intel 8 Series xHCI [8086:9c31] rev 04
>   Subsystem     Sony [104d:90b6]
> 
> Both LTS boot entries used systemd-boot, separate kernel and initramfs
> images, and the same kernel arguments. Both initramfs images were built
> without the mkinitcpio kms hook. The trace arguments were
> 
>   ignore_loglevel efi=debug earlycon=efifb initcall_debug keep_bootcon
> 
> On 6.18.67 the screen stopped at these lines, before mounting root.
> 
>   [23.147164] calling  pci_apply_final_quirks+0x0/0x140 @ 1
>   [23.167759] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7a0 @ 1
> 
> On 6.18.65 the saved kernel log shows the same PCI fixup returning and
> xHCI registering its buses. The machine then reaches login.
> 
>   [53.059351] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7f0 @ 1
>   [53.060053] initcall pci_apply_final_quirks+0x0/0x140 returned 0
> after 103361 usecs
>   [53.072092] xhci_hcd 0000:00:14.0: new USB bus registered, assigned
> bus number 2
> 
> Arch 7.3.8-arch1-1 also hangs with separate kernel and initramfs files.
> Arch 7.3.6-arch1-2 boots the same SSD. The trace above is from LTS.
> 
> The suspect is upstream commit 555040535119 ("usb: pci-quirks: always
> assert xHCI OS ownership"), backported to 6.18.66 as fc92d5c22a91 and
> 7.3.7 as 2d181665cbb9.

Hi,

That's very likely the case and it seems to be happening on other
machines too.

> The evidence so far is from the released Arch kernels. A single-
> commit revert would help confirm the cause.

No doubt about it :)

But the culprit is almost guaranteed to be this commit. If you can test
kernel patches, you could try the workaround proposed here:

https://lore.kernel.org/linux-usb/e40869c6-cc42-4175-983e-79527f888f82@kernel.org/

If this (or something else) doesn't work for you and others, I guess
555040535119 will end up on the chopping block...

Regards,
Michal
