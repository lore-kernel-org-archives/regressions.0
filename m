Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272473;
	b=y4eLpt8EdiYlV5hL8Ks6tkE7dXgYP3Rkh2LgZ28Cy6j/gdsQbMc2Jj0aqUlA1dYE9+Mf
	 XwBnEcJPmtylh9k3t6viT3qaUhYCyMndP4/K925DYScOpWDiCH2lq/GpnLrB1AE9fAXT1
	 B0nQQ7OElw/acuFe0rCH046tzWjg9ReCrLCelIp3TPYEmdWerZLPrpcFxYQ3i2ucXLMtd
	 t2Vhgiq5leKzrYdftCZJd5T+f4+AwlpmPr/RyPVnVVMlDL2mru3SkfpuZLtIPRmWXVjAb
	 zV7XLQ9aaJn0r98FxrNjbzzDKKllFmr8y0xPVaVDaXtesilAoQ3JWMDQiqKEdwwigKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
	b=C9iRtWZ/KEPkbN2vfeKi6l0wdNcFu17t6CHt/9kxTl3AJGR8NKHiadUFO/y3Ya9RMlzV
	 uE0A88k6bBAuluRt1qNDLMvWjJc3vZXo2CTB8J1TUWq0QCcNAIgiI9lNF4supTO/YNKgP
	 iNmvr7Dd7xM8scQI2A7ZMVwwUaz0J4pZEKW0OGM/04q4dYqwZ+vSNUCQa1HAcv8R6vQ2T
	 FaaKjprlpLajkQ2Ae9Jmys8wvTw+NHvZ4N5WiCrbB4eLwyG0ct/OcnCiDComuZaYRNeMz
	 hnVr+z6r0D4+Lr/nOGjC2AjPAV5Q2xCvuu6FdzgSrKubUpFaqPZ+yqZHcep7lqiDtGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhJuG2gM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06838606A687
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06838606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhJuG2gM
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7a47e4595so629397b3.0
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272472; cv=none;
        d=google.com; s=arc-20260327;
        b=sLVZO+z0pTPhlejh7YXYeI1VHLQURcfvfDjtM7lpt5UQosm4Wi6/qlB33m+WoqQHel
         HDm2LOBmWicNvihLK5gao0TlpWwb2neFbPoA5yFSxzv0zum4brFJ2iTglgRYHpssmNhe
         PQmqZcLGrAUynYE3LFxpi9gN24H8Z5mbJpEIFyMEN//uzPj8LqTScV8IZIrCqoA3gYuV
         Y03rNHF6TLS5/a1y7VHhl+nlgb41DMjbw4dGodo7GRy+AvdWvVpaf0E+f4jIa9EDk0SO
         hih0UlTBRkKMqxWUMBqicKDoLzN0lEIrkjNPX8U0SlVRatsWIevExl+HDUxm/758wf7T
         WwlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        fh=1A/TQDl8IipAn6EjeLcMnK4HA08QsCC+mk610Ly4RYw=;
        b=eJOui0wvqkybcFsThNNb70e9jJJ6M6cLDmaMqQRoKqjiurJwnAL3GdQsmoymysu+id
         DRUTu6proSX+mNdzAHyZ/Q8BTGa5/NBAlCD9uwpOb1L3GSPd0Ix6Ho5SY8TkoXX2/zzu
         Yh7Ql/NNYRr5Hdq9obyvXr34Czg6BV61KUSYC43A7H66k0+OtlFQv9tx0lhNZMyFyrAK
         YpyoMg2Q0Sh6x1Ou2eJnxMyLTZBoEbygBtKl+bk0gnf/9s0R19i6sQ0tAv5/ez4FxtYo
         Eib3I2vA7Olu2/0wssxnvzsgA++DgvigN/ffEroDqiu5nvk4pyr0+wibUQuqyuV4OHVz
         Ay4g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272472; x=1797877272; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=qhJuG2gMKSU3W7X9+9KQui4kaNooDq9DMLi+RNI2dcYkLhVnsY/SgsJUmDQc7czWoj
         CjLN+mcQXjO5QPLGXhkPy/Jl+ZD44AGoOzSBlR+6A/4h4gms/zpJMe2aFQe+5xHp+n4I
         MX172Xtdk+dO+LoGBL7NSikpIzuMb4SikVIcQ2eAg4CyVinyosRzRGRSkXxiL8Tm2JY7
         QWEBSYZaz357JWb6/Ebx2yZOVoS7yY/Ef0bH8CSbfiaRG58JOtPzgcUcnisu+dgGU44v
         92kq9QgDN6PDgQncFif8s6SlWZxtVYJtRvYpJCj0CKgn0Ctd6zrZcOYcpvFOpemcW3+w
         jWFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272472; x=1797877272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=NkLtoPKC4I6gsY5prjekxQhX54VtlCD0XGbSjeI+uZryidlBa0rDiNJSypEDbGXsVD
         5O0F0cvDsjaUkXG+w5I3agZlzFLUbQGELd0RHTLpc1INK6zTb669C7pXmsB/MErg0CXg
         IeCizST3TxphgPQf+Hm//zZeIPM7KKh5lgLBq7RnU9GVW2/BwjvzBGYk6lp7OC15FNOA
         uTRyBZPadHcwPi+V/gULVu9Cbfe/P3Aj4JABXkD5zqsg6BT2OLHaER2jnAQpDuQuAVdo
         qp+OKi2WjxzL4SS9aIydj6WMA+9qZ1V57H9peMTQgWxN3FTg5GQEUsp4yyuO+FpxP7b4
         1UpQ==
X-Forwarded-Encrypted: i=1; AL+hErHzNieLaB1VtGTB/rjNL/njMcsg7bynnYekMGIGbeLwCAV9PogRZrgzRmDCW2U6BKur6vSiM8jgi3peVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKAIo0vo+JJhpzhc9XN4JZviLf3vRS9c5ojAUQHc6knTIGjFuj
	rF0EJRVYVF5ouhFCJ3u1JnFm2Zs9tH1ptsQOEQaoHM0KbWZmds5eH1J+ZnpoJ8ohy4wt8fBQ2rR
	//EZa+C2rB4Q8A0qXG4XK5rEHR+Est+4=
X-Gm-Gg: AZFdTZeYVLDMrD/tK9/5fgAZJhmUtrsPUrUYiiR67O2q0kBcBcCHGrTpS3ZRKnwotXi
	XAQ7DqVREigiPLggZOUXvrI1OO4vLpQRziotf5WG/ngqXISEwsOc1DZ3Jni+srpfYitzo3LPox/
	KxRaZscRJQJ4ZYdCU+CFEwiHnY0DR6lL333T0K/Sm6VLQ5a8A6PraNqONYG7uBmjzNzS5f4zSQX
	J13qKdTQrgaG8WJgYSAWeai2bH/usr3XPFN2J+DSTX8mHLC8sF82ybuukem62Cc3PlZRb0lyFe7
	X1DBXKRAtAn3F6bYE8i8lqKxhb4oc6E9al3qbEnRnZq5rIue4vIHXvIrorta+1jV5i2Q6wo7fig
	jGUmazCCVJelD7tPBAbLY4TPxpDiClRVZ/Atk
X-Received: by 2002:a05:690c:4d04:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7a0c9ed72mr3590887b3.29.1797272471886; Mon, 14 Dec 2026
 10:21:11 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de> <20261211230317.809355-1-lsobala1@gmail.com>
In-Reply-To: <20261211230317.809355-1-lsobala1@gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Mon, 14 Dec 2026 19:20:44 +0100
X-Gm-Features: Aa3M54oUf-VU0oOq8C3CwTkHKrXtVolXjdh_K4L8Sd43sAmW8V_6dpeBwJbEiPk
Message-ID: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
To: Tobias Laas <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: Laurence Oberman <loberman@redhat.com>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev, 
	Johnathan Chan <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Bart Van Assche <bvanassche@acm.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
integrated graphics is enabled

Hi Tobias, Baolu,

(This refers to Baolu's suggestion:
https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.inte=
l.com/
)

Since the early return is being reworked for v5, one more case could
go into it. Some Haswell CPUs have integrated graphics but VT-d fused
off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I can
tell it would still log "Disabling IOMMU superpages". The same goes
for intel_iommu=3Doff.

iommu_detected is set before PCI enumeration, and only if there is a
DMAR table and remapping is enabled, so this might do:

if (!iommu_detected || !intel_iommu_superpage)
return;

This is from reading the code (with help from an AI assistant,
Claude); I haven't tested it on such a machine yet (but I can).
It is only cosmetic, so feel free to skip it.

Best,
=C5=81ukasz

On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com> wrote=
:
>
> On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> > superpages early during boot with a PCI class fixup when a Haswell
> > integrated graphics device is present
>
> Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
> Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
> this patch, booted without sp_off. This is the AHCI case I reported in
> https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbu=
FLbxAJBQ@mail.gmail.com/
>
> The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> superpages"). There were no DMAR faults or ATA errors using the fio
> reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes on
> this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
> ext4 corruption.
>
> Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
>
> Best,
> =C5=81ukasz
