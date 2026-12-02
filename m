Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796203163;
	b=rOEK3bg2qWaHs3FdHxqQoERXoqoKri906a0sfCVelyxhltBN664blDPce4iDTMKid+YP
	 JQ49U5vWZoCDwRV1PnmlS0U5pxsaz2e4D8kXal2clyTu4X/QsrNeVJuDJs2igNDYfPNaZ
	 tSm6R4yNOcYNrK1BQn7VNvLFpJB0c/WDfui+Hf07En0BL0P2o5c2HvHWLCl+hwQVdSIaH
	 1lPb9t0v+o53n4cFJggAWWAV3ukukelRL2BYBt8eCSqn/pAnFz/pnc8q5WAP5uIWf2qO+
	 e6R9XGeRlL5dUVdGYSE/YNxXNoerqe1gK7s6vlzgx57UKbFOcbTwe5bZYf/fojmgghA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aUVnyH3wll2iW1dnmVsvdnGY3qrmUmEZnRs38GjvulY=;
	b=SMy2YoDE3tOLicaKb0r6wlsBxBZRt3BmhFfyqD8UlRhWjMqVu1rzcyg4FBfEvacEenzC
	 nkwIryUqZUIP1cpkrOtjauN3mpBPDFSIZ1p4d92CXi9Ju+9QSyrVOkw6yiwb9z7ZzvRqO
	 OimARnqeKtBykgtj1VBKdbTG5GX4ekUwvg9DkkpCfdWBezRF42D7cTlKLqK4L2GpE8nsn
	 uzo5xTBydM+gAap2sOmRVPvOKNOBUe/fODCkI1OpdyhAD1rPZkoiKizKl5CfEhiUZDYSS
	 ACs2kFk9DVtoC+w/gZBXlghHLzAqlVbzX74dnbNHvekxMXIny6SfTQFHK6A+a2nv1Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to4SD7VO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CF5606A329
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 09:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CF5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=to4SD7VO
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04fab527eso95886055ad.0
        for <regressions@lists.linux.dev>; Wed, 02 Dec 2026 01:19:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796203162; cv=none;
        d=google.com; s=arc-20260327;
        b=Wb9KLw8hPk80YcwdE7h3wX2NTJdUfltJwCMkj3Jcuu8cgUFpjXsg5/voyVa4ZWVToO
         d2KowAxfzpilQX/fIZ/IgrTjVWvUPppymExCx4yEAFPJ9Nb1KTYvozvMixyzpfjW9/72
         cgnPTyZcB+1e1q/+se5CRPFU2rXlITig72L0uAlhBYLFx2l1OXgdkWRNWTutXxu3N1gm
         51fC4jxoVHWsw8LqJUNzROsC4hRLUritAIEXLiRt7ToYTD6i5y2DjYUzbzNu2xCzPb40
         BjTtBJuSxqbxv40tFLjsMxuPeRMcPO8XjpcNIZQDCuYvTSN7FB21dUAgeDJJd4xz6vaw
         Nqug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aUVnyH3wll2iW1dnmVsvdnGY3qrmUmEZnRs38GjvulY=;
        fh=dT98Hliq+bQfO/sLs23li9TTpmZfLaMa0WDVY49PKVA=;
        b=fbkX/byU8LJ9NsuEr/jFgTjnTcSnXBwznsprC2hOl7M3E32M2pIjX0t89PhV5bBQxn
         rwiu9BeWcFqAWgkM3HTzTz3yBkwbn5JS/nn3U8SAdkdpWIsRLnmfMCuAq2ihGnmzrGdS
         HGQ/gkHAaM89c+iNIII1+LZ7oU/MQ0WMaNjoSVuu7OVyEE02F2k6N0jZEPIyrLB1y7iI
         fyEWcS8/My9WL1R0TRSxt6qMJqge+JW9QA19jjJVx5bRO+PvhXXGe46YBsnLcgKPXh4+
         0Yy2FIQNKig2c+LyeFt5rmzu1E4uPDjRVe9ppgnmhIgQvzGxQ9mcaIziLxRpUVBF/yL3
         Wh4g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203162; x=1796807962; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUVnyH3wll2iW1dnmVsvdnGY3qrmUmEZnRs38GjvulY=;
        b=to4SD7VO2mb8PgxA70jqSQmeQ7yAdobWh3jSQ5+eZouQbiJqY9aiHB4SPJBKSoQodn
         SjHmTHSb/nwe979yxtHjUc/Pfnwg3TqhjyWm0uoepPkyRtP7tPxwWYFaM3WBVlaw4ctD
         5Un58ihgyApmLGL5AlkiHMORpAQmDZq63f3PamyflHdl7cMNJg4oB8TpVYTI1YrK8MU8
         0wRUmmVcbBG5b5n4FvlKNflm0Jj5ps68fwpHb7rX2k581fcBnUXSvt0Ck6Lv0HFbwv9/
         jo/C6uxmhrWbgGGA9ALNMUiq+2W6nkegT4jcMZaCuIOQlkuZ21yNuJF9jZ/a2aXlBhvh
         YwGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203162; x=1796807962;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aUVnyH3wll2iW1dnmVsvdnGY3qrmUmEZnRs38GjvulY=;
        b=HhZWqAqeZ6cI8fo+5QDf4OhFraJ0FULXZgkvUDI3ASvlOBqC3J3OnThKxDlL6M7vQ2
         +X2vLvu5D6GP4foNHN61S5A9ANwHG0AD4w9s3HG4GwTjxRW0Xo83ce9brjdEMKD0Ipcj
         Epq3+Vld489g4ptul2T16eggaKAYlTTqWXDu6puXJ5SfuZnNHX0D3SvgacETGmq7N97M
         sXWg44JW4o4uJpuEthirZqbvFWSM7Zyuy6EF16nJSzw7ImSScqNbADXvEDaoQ5c6zB0m
         CKmH87ETvYeBUGXTVF7DlnUF/PUON2KlROaN/siox7Y800GhXgaFrzwgLzi3XfaC/sTE
         h+RA==
X-Forwarded-Encrypted: i=1; AL+hErHEVdL9CISPagq2u8YjN51anK+ofg568LQ8+3vSGe/Q+hnVfdzw6IGr+BjGrX8jc903DOYRNwjp28HGOQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8GRk+srNPU1js6hLlHs8dtW1sEZi6JCu4V4ghqzrw2MlaItxqo
	vl7VfxO3LawGLl2nZURLVccy2f6+dLsgJyb0ke9/klsRcAHELdpu49SToxORofo0j9C8aIZvas1
	kDkL2uvfjaYTN1bVkXhUS0iCCKEU5JxQ=
X-Gm-Gg: AZFdTZekqdBXSOx/lA7bH4UEY8q6Gmnrb+TdDR6LHd5IGcjPBTlbsZ8N5iV9mEL2Hgp
	N63S4f33xg/JA3Rrl0kkbEZWBegk7jzOftJessFCA/o4ovoFxnHHsXliFnsPEQhBv+rg4ZryDwO
	XOG3SiWnxwR/VVDzvcluX5Ib/pSBtMoZ28iVitQSHc/1lmsT9LBNd7fBoiGEQhr/bDo5U2ugbmV
	X5eU70YzsOu7MEbAU1sEjGDMds/hKt1AASoZWmsidqYYAdbIuZVn6oyjv/kHYs8bdpmhB7Z2Teh
	My3wms13DDxsiwbpyGn/rF9NYENfKEHK+s8XjmOqz21ODDalYwfSoS5C/elZrr3bFAtdE2SaAnD
	XrCVy6icjXLysEBbUoT4CY8jfJpp5u2WurJsm5zic3ZC0aQ8zyu1kRtF2nOMWxs4FvN8=
X-Received: by 2002:a17:903:1c9:b0:2ef:ddd6:716a with SMTP id
 d9443c01a7336-2f03f24bfc7mr471609885ad.50.1796203161763; Wed, 02 Dec 2026
 01:19:21 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
 <20261125203211.76029bf0.michal.pecio@gmail.com> <CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
 <20261128064331.7324a947.michal.pecio@gmail.com> <CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
 <87mrqpz4bu.wl-tiwai@suse.de> <20261201133002.3ca8e13a.michal.pecio@gmail.com>
 <87fqwhyx2x.wl-tiwai@suse.de> <CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
 <20261201195139.2f68b98f.michal.pecio@gmail.com>
In-Reply-To: <20261201195139.2f68b98f.michal.pecio@gmail.com>
From: Flavio Giacchetti <flv.giacchetti@gmail.com>
Date: Wed, 2 Dec 2026 10:19:09 +0100
X-Gm-Features: Aa3M54oAGkSlbHEeXR_LLZpkES2vNOOC_z-qbH7aS5_hs1EsaItwfY4VhP9h2vs
Message-ID: <CACKiatcEpQctJdbxVxhBomWnKzTVpaD_GCKQsVp1wjkAd3FNQw@mail.gmail.com>
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
To: Michal Pecio <michal.pecio@gmail.com>
Cc: tiwai@suse.de, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, 
	regressions@lists.linux.dev, regressions@leemhuis.info, oneukum@suse.com, 
	perex@perex.cz
Content-Type: multipart/mixed; boundary="00000000000066dcc40661a32358"

--00000000000066dcc40661a32358
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michal,

I collected both full lsusb -v dumps on the Fedora 7.3.6 host. The X3
presented both configurations directly on the same USB port at 480
Mb/s. wTotalLength was 893 or 1245 bytes. Interface 4 exposed
altsettings 0=E2=80=933 in the shorter configuration and 0=E2=80=939 in the=
 longer
one.

I also booted Fedora 7.3.3-300.fc45 on the host. The X3 presented the
1245-byte configuration at boot and the 893-byte configuration after a
physical power cycle. Each descriptor matched byte for byte between
the host and the upstream 7.3.3 guest. With USB-device passthrough,
the guest registered the card with the 1245-byte configuration. The
893-byte run in that setup checked enumeration only.

I then assigned the whole Intel 8086:7ae0 xHCI controller to the
upstream 7.3.3 guest via VFIO. The guest used its native xhci_hcd
driver with MSI enabled. The X3 enumerated at 480 Mb/s with the
893-byte configuration. With stock ALSA settings, SET_CUR for the
sample frequency on clock source 0x21 succeeded. The following GET_CUR
completed with -2 after 5.141 s, consistent with cancellation after a
timeout. The X3 was still enumerated and ALSA did not register a card.

QEMU reported that no PCI reset method was available for this
controller. After shutting down the guest, Fedora reclaimed the
controller and logged sample-rate query timeouts of its own. Keyboard
and mouse input remained unavailable until I rebooted with the X3
unplugged.

The archive contains both full lsusb -v dumps for each Fedora kernel,
the descriptor comparisons, the whole-controller trace and the host
xHCI logs, including the "Event dma ... not part of TD" warning. USB
serial strings and DMA addresses are redacted.

The whole-controller test shows that the probe failure can occur on
upstream 7.3.3 without QEMU USB-device forwarding. I still don't have
a descriptor-matched good/bad pair for bisection. I also don't know
what makes the X3 switch configurations or whether the xHCI warning is
related to the earlier control-transfer failure.

I'm available to collect another targeted trace if it would help.

Thanks,
Flavio


On Tue, 01 Dec 2026 19:51:39 +0100, Michal Pecio <michal.pecio@gmail.com> w=
rote:
> On Tue, 1 Dec 2026 18:13:50 +0100, Flavio Giacchetti wrote:
> > Hi Takashi, Michal, Thorsten,
> >
> > I ran the upstream tests I promised, using the physical X3 in QEMU USB
> > passthrough on the same Intel xHCI host. I tested 7.3.3, 7.3.4 and
> > 7.4-rc5 in the guest. The host was still running Fedora 7.3.6.
> >
> > The X3 kept the same USB ID (041e:3264) and enumerated at 480 Mb/s,
> > but presented configuration descriptors with two different total
> > lengths. With the 1245-byte descriptor, all three guest kernels
> > registered the card without quirks. With the 893-byte descriptor,
> > enumeration alone succeeded, but stock 7.3.3 and 7.4-rc5 both failed
> > during the ALSA probe. I did not capture a descriptor-matched 893-byte
> > run on 7.3.4 in this tracing series.
>
> Could you post 'lsusb -v' for each configuration descriptor?
> Do you see these different descriptors on the host?
>
> Would you still see different descriptors on he host or guest, if the
> host is running a known good kernel like Fedora 7.3.3?
>
> What happens if you run the good kernel in the VM with the whole xHCI
> controller passed through, not one device?
>
> This could possibly be a bug in the host's USB stack, though I have no
> idea how any USB commit from v7.3.3..v7.3.4 could cause it.
>
> > The host's "Event dma ... not part of TD" warning appeared later,
> > when the device disconnected again under a new USB address.
>
> That *is* a bug in the host's USB stack, but it shouldn't be a v7.3.4
> regression - more likely it's related to known v7.3 problems. Though
> please post whatever logs you have showing this.
>
> Regards,
> Michal

--00000000000066dcc40661a32358
Content-Type: application/x-gzip; 
	name="x3-michal-descriptors-and-xhci-2026-12-02.tar.gz"
Content-Disposition: attachment; 
	filename="x3-michal-descriptors-and-xhci-2026-12-02.tar.gz"
Content-Transfer-Encoding: base64
Content-ID: <>
X-Attachment-Id: 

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
UrJQAohSh307MJnjUJd5UQBJsl6GLKqILfEvkfvR9T65v/ZSZRBFXFdhrtgMAs+0KTemPEdGoqhb
f25dOSRKZrnIj9OnxeKO/I5CGkbBRq8feNPW3kQBvPc+MZ9ZLyulLFVfV1//8J5evWXUYn5pKpRO
xnn/IqSovd/8OUYEkxJcTac6WYqCkPolhO6jrBkkYkArtFvse1yr6wRhva5UNVRTVFTrVxVJj5Au
vCBcP2OW59P1WlWp6uuYqNq61bWiQbVpu3crgw9qVY3HOK5pSPyXE1G0WglrClJqmq4oeglhXdf1
EtzLmOyM/x2HXtpefrqi93NKX5dLC/93ofzDv1uyyP/8srzwovxi4X8vPSuX/om8WCqVyoulUunF
H78sl8rfHJWeLf/3xR9KK88/Ky8sLJRKL5bKpTL/sbxa+rK8tLqwsLy6Ul5YXi2XFp4t/4/F56WV
F0sLpQVuSJ4tLy6UFkrPlv/zQqlcev7Z4lK5BKUXS4ulcrkMpRc8z3O3XHq+Wvnj4rNS6fnqZ9+U
/7jI//42/fvP5W/jv/+U/r1a/tNi6avVhcVyufTN879fSRr01erCV+VyaXVhsdR9sLS8UPpz58HK
V6sLf1hc6T347KvVha8XhAeV71ZXys9+XyqVPi/4X+nr1ZWFpd+j7JO//cPv+9L8zdf9Tz7LpPn8
69WVLzJ8vvh6deV3X4lpfvf56uJyebFU/qZUevb56uK/WV4p/W61VHr++eriSrlc+rs/l0qlf7u6
9Gxx8YvPuuIQqLK6/HeLC3/zt4ulZ8v/dXGltPRiiffwAiy+WFoqL/AfX67yAsqlUimRxcrqQnnh
y2fL5eV2qfz823KptPi89Gz5v3y1FOde6Mu08vfZTO/LQzIt9mVKqtrL9K/DMi3lVm/xDzzT/xpW
veXc6iWZ/t+wklZyq5dk+peFIZme5VZvCXim/zOses9zq5dkGlrSi9zqJZn+aXEw03Lcy/xHucx/
fLlaXhnWy//87b+WFzu5X3Dx5aXmovjnb/9lQUi9Ehey/GJpJVal5S9Xy18NK2Qhq0r/LaniykIv
02Im02KSaW1YpsXckngFF7JaEWeajhGdY5L4X+J/Af8TVFOqhoF11dAk/n8C1I//lXWjrkwW/sdj
W8/H/1jHXfxfwwqJ8T+S+P9eaBj+/0+LD4T/926P/0W4f2f8/3U//p85nP91ivO7rbwHdD8S5u5H
96MgYYlPHw6fSvwn8Z/o/61rapXDQL2uSPz3BGgQ/z2s/7emJvhPVyX+uw+S/l/p/5X+X+n/lfj6
aZLE/xL/i/i/hkhVrSOFYF3i/ydA5xELwvVaVV33TW0K2L9U7P/Nxn+ocfwHVrDE//dBEv9L/C/x
v8T/Ev8/TZoN/K8M4n8s8f99EKn1xX8YuFrTaqpel/D/KVAH/3PPv+dOJxJkrPgP7v8nCKkS/98L
yfgPGf8h4z+eLj6dDfwn/b8PRQPxv1iv6nrdqBMZ//sU6Cb8Nylv8Bj+3xoHflwLscR/90LS/yv9
v9L/K/2/El8/TZL4X+J/Ef9jrVYlRK8pSMZ/PwUajP/+yHyXOetR0Kw63vkkyijy/2Jd6+J/omk8
/gNhJPH/fdAv8eFSVVXVsIp+hUQTINGBDYiCJuB1jDbAZZ/gwj6/WI+P4QJ+jlZ6LpebnO6pQRTw
Y+auLkz79MK0Kr8AYKJUFdVABHc4Vy+8FhvC3mcBC29RgKpXDV0nWCsqIOZnB6bnuswMX/XzjpkZ
qIrVGjLqRcwKhVEfVlfDqKoqQYoxAWHkFaCrOiaFBdwsjHrCrF5FBkKGfmdhYNRf2YdWekldkvhP
4r9M/K9KqqqCNKLI+N+nQIPnv90//iO9/X9dxXH8L0I1if/ug34BjAxSxQZBpBBEFU71xiAswYqu
VxGuI7UQSYyAe/IKIApR6+huuMfoMNN1DRUjytuAQKzU9Gq9VkNKbTogECtGrVo3MFKVKRWgElLF
Wg0jMo0CHno4PDmS+E/iv0H8p2lEkfv/T4EIIvzI33WE14PQMz+ux4CQ2+NJob9C/KfVFNSH/zSs
yPO/7oV+IQhpWlVDo0CeEWZ0POimI/yCzxj14ElAwOElGGpVVVWkTAKVDC+hrlZVRUdEnVYJGKlV
TcFT7AeM1aqOeBFTK0GrV2uGPgL8vBmLYy3mZqjVmkKQcncwjmvDamvUqkhRCCrs04La1jrc1Fp9
EksHPLjO4Wcz4SquY7V2V9kaAreakTNiOiUDN9EbCG1gtYo2YPuSuSFYLQq/+MyiZsisX4Hf1cHa
gCGI758ADK4XQpv6IXhncLzVK48glGMDplVePUdaUypPybMP0yqvfm/9p1VruI6UwlV2oXaTgQ2B
XwhSdFzFhqpohSvjm7WboA43nRhYLbR0xbXFQ2urVbGBcK1wvimoLRa4aXkje9J9mZZX03L6ckrl
GXm9MaXy6uSebI2i16s1xP+9u7aRYdpmoKqqkckgg9wSdF2p4Tv60AhJuOEqqtcRLpypiuWhDKtt
Xa1qujYCLhhFHsNKUJFW1Yg+grW7dQlYr6pGbQSv661KGBX/S/+P9P8M+n94GA6W/p8nQIL/57fI
9j8GU3AAFfh/SA0P+H8UIs//vBf6hSAdkWpdRaTYO1Mw9yt8XtOJXlWJitS7R1GRYR4GXdGqGNfR
XdfsROtw0zRtIqsafWht61WjRurkrqsavcdNIXkRapPGtWl5al783rTKq98Tbk/L0/V7WrOn5dW0
+5WnQe5pXdkp7976T1WrKsePExi9wzxuuq5X1TpB+K6rfKPDrU5quHjvv7i2E9s4l/hf4v8B/K/J
/d+nQjHavzyzvfW2z3z2W2QHdsiCangVTqyMAvyvaKraj/9r8vyf+6G3XhCmMxAk8Z8KQtUzU9Wq
V4Z+qqsVca6OpyLTc0Pfcxzmwy/IRMqvG/Fl5g40PL/tJReTg44QHDHfZgE0Luw292Dt0JbtXMcs
lCqBH5kL5IrAGkE/NoOX8PPbxi7E1WkIBRjI0DdqlKFfYc1nl4Dxy7RGeAOhKsmr0cGH3a3dzUyV
jk8wUtPi8WBJGFlsA1PLSEui+GWlsvtuf/8Ezn0vagfQ5p44N9wAVKnE2Tmv0Gt7jnd+XXm9AcBv
WkcIV997fsh/bPD74vmPVxDfEv+973nh6UXUfAVbvn3J/O87E/hrrLdfgWqg/Qr/Iuc/np5CPxP9
FeyeAeqwehu1qCtcI59cAd9lHAXNC9t6BZgMcCQdjiTL8QNzLc+HozYz7TPbTJ52Gf7iei77dRSG
5O5VrHU4KtkqbkaW7XUZBK7F45TXafJ0mPT6GOFJMSKTYqSMKawhLDlkTFjWb6UiI7Dsyq3htVqR
a5vxkOoph2mZp9RsjcSrK7rGVgO2aEhvxUW5bQf0M1InxUibFCP91oyUDiO1XxF6Fuciar5Wh9sa
rHbya9n8P9k+c5hgDJphFDSHjdx+FngUFj3TSW5jOuvtV0D4pLD/+ooIzJTbMCMd0fT4qLfhw0WM
40rNNI6ejfWfPP/1oaj//FfV0PnWbc1QZ1ptJU2I4qVf5vt/n4X+9eSCfwvXf0TTar3v/2t6Ev+L
ZfzvvdDbd0fHp413Bzu7P54cbh7vvjs4ffPvj7ePwKgrlcPIdbmXkRsIH2gAkWuHG3ClJB6DM2o7
AT1j1fh95SfbccCPXAiYHzsr8zOkKSofdnbfnf54+O7kPWiV31grWg+ug5C11pO15wbwbBvQoC53
/iaBEKknVFyWvgLXA3pJbYc2HZamazHzgrp20KpOkfOPJ9tHx/HCWfmiEq9g0VW8ZEVXfNEKW4e7
H7YPu27aLyo/K6d81YhB5SgD9puvg/jh1vZR43D3/fG7w6PTt9s/A+bxwAgRdsZPw1MRZkjVVYXU
+WOMCOI/6ojULKSgGn9oIIU/VeNBhZGSzqZ1guMc/DtLovGnNaQZOlLihDoyUDPmx/8vTo/UJHX3
iUZUlJTK9/X4U/5Ej1PwX3E9Y641pPAzA5AecyHxc5rWo4b4LlvyLKlDwp/n5nVQknJJpw5K/A4j
nDzplmOoZpKHqIgSHLcepX83CffVJ21P3mt973WE42ed90rfexXh+BnCOG6rEtcBERL/zlCSAuM0
hZqXgscS8WYRfSCFnvIwkIL0oSmaaYr4StahKSgmaW/U0Fn6zOz7F6VpeF3OlBvT4Do2ivjgGiaF
ZTVv4GOmaawb6mOlaRjGuXwYMgnXFC3Vd0wSja0lzzGXvM7TkWRUGGl6PekzTIku1FlFXH8VZKHm
YF9ySRMVaZhyLcZJJGyixwlHhNRYbzvjj1dFSZ/wkZI+wSjW5I52JySWpsc6wxFwMmYw0moJR4No
aY5klPGyFYzjEjtlk1uUpPBQ0KQkaoxcknKLklTSbRMbtU2aIM/Ok2TMxU/SsvVR5WlgopmJfewv
u56O1PF5pxLkvGmSYhhvXWiJlj7paYaWlIbxyJpBbtQMLSNFXdAMsSTlhpIUsSSSrxn9JSm3aFNH
B8mNOtgt6YvK0fHmj9unmyfHb98d7v6H7dOflS8q++8OgOC6oWsGHEHD2+AuYnUDAV/EA6rzmR3H
03v6/7pZeKgqNMQsmbfEwJyhLTA0ECAd+AgH3nBA6OwMiKb1MukkZmkLLBVVeK3V+itJMCAq1q+v
knVNz1ZyXSGZ9zoaqCbm1eR90WGpKWB0ZMVnpTrqr2XvNY+AxUNqSXoVjOVZg1ovS10z+kXZe6uQ
pI79zeb/IcRrpCRccS+LZgwwFN7q2OhvNC1gWDP0/jYLbw1lKEOSMsQJQwKkm0XFg10tvtUGumWQ
IdFBMXp5FFIfUB7xtT6o4RhQs9stalZ5iKbqOsnTcP62ruZIkQiNFqWoGrqRL0XVqA9V7xu6RcN1
nN/PGsG1MftZU5GaX0NNVZSbGKZNVkHtZamhgcEiviXaTU0extBIRp83nGEd6+PUsKbUdY1o2Rqu
xxaiF1rSpn7ATmMX8umZ57doeOrTkAWnl+RSWXu5AZEbr3RCD7gjwGaX3aAT7wwC2mrzZRDPAWum
45kfQVFeznsBtbkvQHtkBWBlQ9kAM1mdn/M1t+2+btEruKROxII4Oizd9QUCa7YFWJkwAzw2Azxh
BmPnn2h2dez86mQZkHHzk4lmH1uBiDJhBtrYDLRJMFhfX+der8CLXMukvhXA+vp67KTa3DvaPD05
2Pywubu3+WZvO354dLy7t3e6fXCyv324eby99UVlIMwTER7meTUkwCM3MQ+B5I6yZhSAz87tIGQ+
s14BDQL73GVW/KLzQXMulwvT5LaKtgJAV7Hf6czEcGHacMn8gAeFoCtMECSfPgC66i5R+JrNwOj+
G0NyucSlBVG77flh0A2j2XYvqGsyC46iNvOPeMBorAOm57MNobS4EnY3FMCKtysh3XH/opL+SCJZ
N5tB6FOz2zbY9yzmdPJwteGpWp7FWgFQ14Ldo60DoBZth8wPuiqYNPwscpz8QNa+OFYhbxKsAHYQ
B/7SKLzwfPsfmRWXHwX0nHUSkxEK6v9ATshreu6ZfQ4YLihvDdjuJXVsSxBWwmMDCDSjEPgIsgOu
dcNZuN5A1kzi0Rs2UiywmidCJNSrVyEC1AkDFoY8D4Jm5HwE5lptz3ZD7rwmcRs6MmjRqzY1P7IQ
iKaLnMdohHKL04PFzGMUpY6gCf2faYiZRykqHSmJHHAVb0AYXm829tMo8M3GflqgKK6b48NVMam6
gTNG+8xnv8HaJXl9qbzcAOb7sI5xBtNH1DyNUdRp4EW+yU7t4DTuPo7EBE4J0orf2OF13CbbAkWZ
d/gu1wezBt/vaX3A9xOZxbnE6h35Pv+QJEY3Cbi5AARr67g+2aXBT9Tn26J/hBPXsT8y5xqCFnUc
uPScqMXr7Z4zWPsev3wFju0y6nfecMZREHotXtdL9vci01/4x/I7J/DLvm3Ce4deN6n5ET7EGX/l
LfmeB85dUge+B/Qav8aPokm4oEm37GF817x3WLZNSZQ4EeWe7bLx1WNu23SDftyhi++2Mp6SMBJZ
HLUZ/cj88bt4btt0Qxerd+jju3ofpiQRNRHJ+8b++F08r03K72Fy+w6+o3tnOrIgvfmuQdth5LNR
O3cumzOdjr3DxH9nn9uU5JjioC373A6pA7vu2Oox3w27QVG0O/T2XR2kUxKKJsCacft5XpuU38OC
FyX0IPWAjOXh6j+6c3Y8XO8P373ZPt16d7D9RcVnTc8LN+C994n5YHmf3C8qf93ePznd/nn3GFAl
jrTlIaKnh9tHx+8Ot7dmIcJ+Nr7/kN//PxT13/+o6ahaM5Cu1+X3/0+B4rj8+BCAyd/70yF04/cf
WCG6nn7/EQfm8u8/kELk9x/3Qem9h3UeFHfHM6pUfm8gwfGROXgCR38OuesnZq/zz4MK7zg8SPdc
U55nfDf7FdhW8pH790jFjP/53vesyAy/V4iuvoKmaSXT/vcYVetIKFFDhWcMTRaKCGXreef05rY2
CH3bPQ82YP/M/x6/gk4ryav4UAbqHMQi/r4ulFIrPlc8ZbMBR1ya8MahfG8ZflYENoZReOTyPnWj
M2pyEOlvQMNnNLQvGRwz88KNz1KAvTDpbYKqhqYjnKOZOedJ+azlXbJX8clRLFXLhJMy5mngnU17
AhbrbaULDNW81o5UNSxwqmvFh0x1N02CqNmyQ4j8JvxJ2YB1XAcaQuBap1HQPP0tYhE7bTPXst3z
Uy8K21F4GvnNoFtcTcHF9xikqxChLPSK7z96fAeyvsH3uRN167E1ELqjETE6zOo6/6bpVr2Fh/QW
rmLFQCRHxnwWPG3b7mmbnrPglPdSyDbgcG93f/f4dH97f+9d4y+wZiiGoSPjJbArkzGrx5vw8xPH
O0RuWACJwI7UxjtDbax4GaGcuj6eAt85oqZXtob0nLOPbyUyDY953PdYUTlCOQoaz4iMHLeTlEGq
SNdR/e6XSPQHhnTYY6OOtEJbP7H5MykxV5+nOn8mZStjt3a8+TMpRc1Tv1Hnz5SNUTjZjz5/6ka1
fsNlhmPMnwknVZnY/Jkw1Ma8EmDY/Blzqo1wCOTw+VMdc/7kxdUwyjMCt50/OVtDVYqvSh8FhHNm
dWWE+5bGrGO9ivghgeNdG3HDtGxoVYQVlIfmx50HEnaqNt5MPP7UGZejorxDfac6dSZl4zwkcyuR
qdgYb1yPP3Um5ZAxT74db+o0tGrNMKY2dRpatc6/MC7E6RObOpMSlWJMPYWpMy5bQajwGO87TZ1J
Kbj4Io+bp86UTb1wTTP61FnnfgxthCtdphLQyKugIMwX1CTv9OZ7qYJerSnaCN6c6VUB46qhabh4
ep9iFfilzRrOcx7cRxX4sqDOj8V5wCrUqgRrI4CK6VVBIVVF0VAx0p5iFWr8fGRECu3i9Kqg1qo6
N02FE9FUIpXjKmikamANF89M06nCQ3vNHw/Nxv6vPP/voaj//L94/1fX1LohB9lToPOIdQ6AT47/
M+rKusUC07fboecH1abt3rWMm/d/EdZxrW//V1c1ef77vdDX5dLC/10o//DvlizyP78sL7wov1j4
T4vPyqV/Ii+WSqXyYqlUevHHL8ul8jdHpWfL/33xh9LK88/KCwsLpdKLpXKpzH8sr5a+LC+tLiws
r66UF5ZXy6WFZ8v/Y/F5aeXF0kJpgVuSZ8uLC6WF0rPl/7xQKpeef7a4VC5B6cXSYqlcLkPpBc/z
fK9cer5a+ePis1Lp+epn35T/uMj//jb9+8/lb+O//5T+vVr+02Lpq9WFxXK59M3CYtqgr1YXviqX
S6vig6XlhdKfOw9Wvlpd+MPiSu/BZ1+tLny9IDyofL26Un72+1Kp9Hn6v9LXqysLS79H2Sd/+4f+
NH/zdf+TzzJpPv96deWLDJ8vvl5d+d1XYprffb66uFxeLJW/KZWefb66+G+WV0q/Wy2Vnn++urhS
Lpf+7s8x56Vni4tffNZtZamyuvx3iwt/87eLpWfL/3VxpbT0Yon33wIsvlhaKi/wH1+ucrblUqmU
ZFtZXSgvfPlsubzcLpWff1sulRafl54t/5evluLcC7mZFv/AM/2vYZkWczMtAc/0f4ZkWo7ryX+U
y/zHl6vllWH1/Odv/7W82Mn9Yml5ITc1r+A/f/svC0LqlbiQ5RdLK7Ewlr9cLX81rJCFrDD+W1LF
lYVepsVMpsUk09qwTIu5JfEKLmQlGGea+niXJEmSJEmSJEmSJEmSJEmSJEmSJEmSJEmSJD1++v9L
OHEDAMADAA==
--00000000000066dcc40661a32358--
