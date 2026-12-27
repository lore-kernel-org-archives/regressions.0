Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798398392;
	b=xDrhcm0f6bXh3b3LLMqtrYigxNBNvp09jgSVp9ITGqBxbwtPnbqPQIqkIXQvZdeAMzHU
	 Hg2PNMcSY/orCbzJ2OsxkDFexyU64YgtH9/Ow43kJiYsVhUnVV/mcf9Q5Rkzal7H+7asz
	 2rkf/nuCnsqB4Dk+YiNULEL4mUZywy0hgzOCQujvhFxeWcBr/vbdoxsdSBtcbd3HXRF9g
	 ApRk/9JPLI02WD5Unit6Gx3S4GXv9iI2vPBeMGpNTvlqEbeDDDsLJ7V9qFWXV8Mv5fJ9o
	 OsAJyH/z2Z8aCPBhUWRLzw7L59+wb+NjYBGITwl1be9Y3iRVRLWAyCenEnjsa7svOOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xhOg8UNWP211rTmN0317jHRGyY+NnrRkmWTpfL0vkqY=;
	b=tnDHDzmnitxxjdPvA1M3Nj6dKdpgXNeBfhxzSOZ8KdWUszCqEMosRTjEhoxmVfvae6DY
	 ZpYAfoKyIaUKOk8M2I0L4TbvAtNtWWY2KxvpBU0U/OO9kOI/g0yBtfsSZegww8kUsiYMG
	 3IS7y0Nj+W9OG5aKkT8dWLoLlwn874dOGzmNMMGcZvj0mzLR+Veq+OnZkVFtXXxBW2/Oy
	 fv86zmeCt+dk9Wz2RvR9tUqKteoiHoIt4MIYV91o6vGVGzu+uIBj6AFLAcXjkCXClZNLw
	 NBSE6mnZgeO0XanfNJr90jJCeSRe4+sMfO9JgOtnDCDSDg5NztUFrbAWOKjy4I0wirQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=T0lAtuDF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6900B606A31A
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 19:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6900B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=T0lAtuDF
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9248f394562so54992786d6.1
        for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 11:06:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798398391; cv=none;
        d=google.com; s=arc-20260327;
        b=mSOVndGEDHb2CeWFKhgmT+VL2OazKPnyeOad4odACkbkKOhKDhUioPjIkJx6TJrPfl
         7noRP0/2G0E07x0SjFE/4ucD3A1FHkQiArMJ62UK2Ld6GWrtTTneA0964fEN41kTVpgE
         YiZU8A/tfeav8UQs0cQoULeSWE5PBCKMhtmHlpq5DN80xqg5/iwUzrXwtOtQXVGk8HRe
         LQ+z4cf/yBHJ8N4s2i8uqu/guLozPKrmYkvvQrGGO4p39pf3wDz41tWUNLIoeBXWswY8
         bvLdoZJa9foVKBjafv2DY7c+u5HgGDEKkHSaP19UxdPZT+tkhqTH+iC6M3imNDeR723r
         f9Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xhOg8UNWP211rTmN0317jHRGyY+NnrRkmWTpfL0vkqY=;
        fh=seHHuFmj/JXRWiS57dtJBf3AdduZPnHXwaUz1Ged3fY=;
        b=JhzL9JgGPWoxpPat8y8vmLG3kexur06+g7yUS7WfhdF0Ap940Hzt02TGRnkwVEdIFV
         jiMYWpFCm5Jw0aqJPSnxuqWjoeMmfckCMAeaqhoSIgJXwBZnTs+D3LqEX+hu+4BcGgFC
         R9rzkMlzykmr+650QQl36i1B7xRf/VJE4RL771TEUgxXc7AIaXadHdl4HJ8BLCQ3SCBs
         cVAgsdGq2mkVetdda0MP+/TxfBqk56TN8wCX95ODdtpaOonuW54UWSO1Kouvi/xdNePG
         DzOl3zXTAi0N9XUzo6hvZfMAB0tJQL4cbBYNi8N4UPHCdxJnDv/svggZq4bAiT3Pmihd
         ty5w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798398391; x=1799003191; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhOg8UNWP211rTmN0317jHRGyY+NnrRkmWTpfL0vkqY=;
        b=T0lAtuDFrlEQUQY6bDUmTVNZqE8GZHyplkTzBAproaYSyW9Sw6aEttYemlu+ufS2cl
         sIiHkxui1ID6nvn9z0Unld5VHWlLwrH8eIjrwHYAbwnQ72RFbG80uJjRRQBPeg17XQfT
         E1UJxcOBMbBAcq4SykjV6pJKihGXXHxOo82ysIprwHIA5U7Dben20kLhb1FXx01c3J2h
         xUfAaj1Y0Tyb1QfyaWMz/0+AfHaB1nso6eWhLzI2mEWXqcTvwuJp41wudl/JDC46P6Co
         FV6FKJHdRlu+xQpexYcj9Y6iqFo4h2WtV+Xfe5DEHxv8hRnpyzGP7HlUL+t1bEpi4CsG
         ELAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798398391; x=1799003191;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xhOg8UNWP211rTmN0317jHRGyY+NnrRkmWTpfL0vkqY=;
        b=mn7X/RNd29PcOr2cBNFhMnnpA3csg6H+6e71extEcex7sWAqAvaJjY6LImErZMzJa9
         BCkRL9SOilk4X4iWthxiMcZlsQnfU9xRK6IipBlqawo/nzQU/XPH85ZqFl7q3hs7Lpip
         6m8yq89xqB5mJSr+fm5ZEnPFSQkmoV64oPzUa2WeD9tANqQ+/7svO343KZw6yZqkxADs
         7U1mKFJ3llsiXAVb9JqUdMv0rE+AJMqI2+FbtkjgKfeuDNsoz+cGLseFMxdW2yZiUdZG
         4oyd1cQzQcgubUjtnYhBwHdjml+3zfPZ8+KtoTXsqgfaRwUYVkg0trfYLICVjLoI/D+/
         HpIw==
X-Forwarded-Encrypted: i=1; AL+hErE+anMdkqQvqcpYzSaG2Bd7w6HzZ8BK7FDnbsWldywW0CXELIRhaKbRfjnDiWUsvQEy4ScAW1IWhxIxxA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXmqHBOSNXW0oMRqagJUQx3JqgCbh2w3wKlFKjl/Og7YykGZmN
	2ertXfzgVvwbZfoHf5n0VT/8oZc5Ve6daXs6NzEpjgMfBHsd1kEK/YALtqgg1D/31L0r8VFXYN6
	lv10q8ZaWkIw9CGuABCXt4yGLFuRv71g=
X-Gm-Gg: AZFdTZfPba9xE8GJ7DPkVH9TJM0agB9V2QCUFWe+dPG5fUpCrqbDtZtAc9rUVqZTA/r
	0gvHD0vti5U0tSxemRwpSL8kmkYJqXbhDXfTL5Cw4K1fTglvo+EBhya+eykF/28hWaHwExShKf7
	B5ywZ2WR+FrIHq8cVGMaQifCOO1Yb3U2pXZjvhHP0WE5N6seEOuZfVCK5cV8iIWvZfTtv+g/p7s
	gLgGZfcj94zoCutoflpD8Ov87IJdrC3UqEHbjQ11KkRycN8rb5alNQfpGnbLv5+HSGCnwjLTDz1
	cyea8+wZ5ECiHwaaQqNsMSemIr/tKUTYgp8oh2s579z4n2pj7MFvWYoYGE9vkzE0184Lm5w+eP0
	UY7/XAdznexzGApprQNnnEgjToXNO0Dvz1mtzELd7vHRwdQQcoU6mD+rQUCMWSZSByrbIlVj9B8
	+qo0SXTJA1t2eS5feIwdWDFZMrpdGnBeyzl9JNUVXgv7AUwjNbit04cX4t17310oBkA5YOmtM=
X-Received: by 2002:a05:6214:509d:b0:921:db80:45e1 with SMTP id
 6a1803df08f44-9249fba21dfmr334097666d6.8.1798398391158; Sun, 27 Dec 2026
 11:06:31 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
 <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
In-Reply-To: <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
From: "M. G." <matthias.g104@googlemail.com>
Date: Sun, 27 Dec 2026 20:06:20 +0100
X-Gm-Features: Aa3M54rcCHoywtKmi-Y1yP26vC_0qNp2j08DPvTwXPdcq4uIfTXK9T9j8ONfgH0
Message-ID: <CAEF3JwgvCRkSv9g5T51TYg=01VxRPcN4WgLmQfnyqeuA46J7oQ@mail.gmail.com>
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade G5
 (2646:502a) since 7.4
To: Peter Jung <ptr1337@cachyos.org>
Cc: linux-nvme@lists.infradead.org, Keith Busch <kbusch@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Peter,

thanks, that helps a lot.

> I'm also seeing this on my WD_BLACK SN8100 2TB (15b7:5050, firmware
> 830ZRR0A), with 66 IO_PAGE_FAULT events in about 23 hours of uptime. All
> fault addresses are page-aligned.

According to reviews the SN8100 uses the same controller as my drive, the
SM2508. Do your faults have flags=0x0000 or flags=0x0050? The reports seem
to fall into two groups:

  flags=0x0000 (page not mapped)
    Kingston FURY Renegade G5   2646:502a   my report
    WD_BLACK SN8100 4TB         15b7:5050   [1]
    UMIS RPJYJ1T24MML1AWY       1cc4:6c14   CachyOS issue 1257
    KIOXIA BG6                  1e0f:001a   [2]

  flags=0x0050 (page mapped, but no read permission)
    Kingston NV2                2646:5017   CachyOS issue 1257
    Intel 670p                  8086:f1aa   CachyOS issue 1257

In the Intel 670p trace you linked, the fault address is the last data
page of the read, so there the drive seems to use the last PRP entry as a
pointer to another list. My faults look more like a read past the end of
the list: only 3 different addresses in 9 faults, none of them mapped.
That is a guess, I have not traced it.

The quirk is reported to stop the faults in both groups (Intel 670p and
UMIS 1cc4:6c14).

> There's also an interesting investigation from an Omarchy user [5], who
> traced all 60 faults on their Intel 670p to PRP lists at offset 0xf00.

This may also explain why my USB test found nothing. They got no faults
with only 4 reads at a time, because offset 0xf00 was never used. My data
check had only 8 reads at a time. The fio runs had 16, but only 4500
reads per drive and block size. So my 0 faults without the quirk say
little.

> Given the growing number of affected controllers across different
> vendors, I'm wondering whether it would make sense to default to
> 512-byte alignment for the small DMA pool instead of continuing to add
> individual PCI IDs.

I can't judge the performance side. It would cover 2646:502a as well,
which is not in the mainline or CachyOS table yet. I still have not shown
that the alignment helps on this drive. Has anyone tried it on the SN8100?

I can repeat the read-only test from the USB stick with many more parallel
reads, with and without the quirk, or with a patch.

As before, I used an AI assistant (Claude) to compare the reports and write
this mail.

[1] https://github.com/omacom/omarchy/issues/24182#issuecomment-8073211582
[2] https://github.com/omacom/omarchy/issues/24182#issuecomment-8116459380

Thanks,
Matthias

On Sun, 27 Dec 2026 at 14:53, Peter Jung <ptr1337@cachyos.org> wrote:
>
> Hi Matthias,
>
> We're seeing quite a few reports of this on CachyOS since 7.4.0 as well.
>
> So far, we've received reports for the following drives:
> - Kingston NV2 (2646:5017) [1]
> - Kingston NV3 (2646:5028) [2]
> - UMIS RPJYJ1T24MML1AWY (1cc4:6c14) [3]
> - Intel 670p (8086:f1aa) [4]
> I'm also seeing this on my WD_BLACK SN8100 2TB (15b7:5050, firmware
> 830ZRR0A), with 66 IO_PAGE_FAULT events in about 23 hours of uptime. All
> fault addresses are page-aligned.
>
> We've already added the alignment quirk downstream for these four
> drives, with positive feedback from affected users.
>
> There's also an interesting investigation from an Omarchy user [5], who
> traced all 60 faults on their Intel 670p to PRP lists at offset 0xf00.
> With the alignment quirk enabled, they observed zero faults across
> roughly 243,000 reads.
>
> Given the growing number of affected controllers across different
> vendors, I'm wondering whether it would make sense to default to
> 512-byte alignment for the small DMA pool instead of continuing to add
> individual PCI IDs.
>
> Are there any performance concerns with doing so, apart from the
> increased memory usage?
>
> [1]
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8059598070
> [2]
> https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8049493302
> [3]
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8078315322
> [4]
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114913
> [5] https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910
>
> Regards,
> Peter
>
> On 27.12.26 11:31, M. G. wrote:
> > Hi,
> >
> > since Linux 7.4.0 my Kingston FURY Renegade G5 logs AMD-Vi IO_PAGE_FAULT
> > events. 7.3.9 and 7.3.11 on the same machine do not. It looks like the
> > problem that NVME_QUIRK_DMAPOOL_ALIGN_512 already handles for other
> > drives (e.g. Micron 2200, UMIS AM6B0). 2646:502a has no such entry in
> > nvme_id_table, neither in 7.4 nor in current mainline.
> >
> > Drives (two, same PCI ID and firmware):
> >
> >    04:00.0 Non-Volatile memory controller [0108]: Kingston Technology
> >      Company, Inc. FURY Renegade G5 NVMe SSD [SM2508] [2646:502a] (rev 03)
> >      KINGSTON SFYR2S1T0, 1 TB, firmware SGW00110, root filesystem (ext4)
> >    0c:00.0 same controller, [2646:502a] (rev 03)
> >      KINGSTON SFYR2S2T0, 2 TB, firmware SGW00110, data drive (ext4)
> >
> > Results:
> >
> >    7.4.0    9 faults in one boot of 3 hours, all on 04:00.0, normal
> >             desktop use, no stress test
> >    7.3.9    0 faults on 8 boots (Dec 21 to Dec 26)
> >    7.3.11   0 faults, but less than an hour of uptime so far
> >
> > All faults of the 7.4.0 boot:
> >
> > [   83.621013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xffc0c000 flags=0x0000]
> > [   85.598025] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xffc0c000 flags=0x0000]
> > [  991.113034] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 1746.010067] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xf74c0000 flags=0x0000]
> > [ 2723.930043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 2985.051043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 3280.084013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 4505.691010] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 5678.170042] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xf74c0000 flags=0x0000]
> >
> > Every address is the start of a page, which would fit a read past the end
> > of a PRP list in the last block of a dmapool page. max_sectors_kb is 256
> > on 7.4.0 and 128 on 7.3.11, so 7.4 allows the larger requests described in
> > the UMIS AM6B0 commit (2e8e30b3cf9f, the revert of the max_hw_sectors
> > clamp).
> >
> > I could not reproduce the faults with a synthetic read test. I booted
> > 7.4.0 from a USB stick, once without and once with
> > nvme.quirks=2646:502a:dmapool_align_512, both drives unmounted and set
> > read-only, max_sectors_kb 256, sysctl.vm.mem_profiling=0 on both boots.
> > Results per boot, both drives added up:
> >
> >                                        without quirk    with quirk
> >    fio randread 128k, 3 runs/drive     0 faults         0 faults
> >    fio randread 132k, 3 runs/drive     0 faults         0 faults
> >    O_DIRECT reads of 32 pages          582646, 0 wrong  581431, 0 wrong
> >    O_DIRECT reads of 33 pages          584199, 0 wrong  582676, 0 wrong
> >    O_DIRECT reads of 34 pages          582669, 0 wrong  583038, 0 wrong
> >    faults during the O_DIRECT reads    0                0
> >
> > fio was --rw=randread --direct=1 --ioengine=io_uring --iodepth=16
> > --number_ios=1500 --iomem_align=4k --blockalign=4k. The O_DIRECT test
> > runs 8 readers for 30 s per drive, fills the buffer with 0xAA and
> > compares each read with the same range read in 8 page pieces.
> >
> > So this drive does not seem to have the 33 page read corruption of the
> > Micron 2200. An access past the end of the PRP list, as on the UMIS
> > AM6B0, would still fit: it only faults if the block is the last one in
> > its dmapool page and the next page is not mapped, and my short test may
> > not have hit that case.
> >
> > What I do not know:
> >
> >    - Whether the quirk fixes it. The test shows no difference, because
> >      there were no faults without the quirk either.
> >    - What triggers the faults. The test only did reads, each run was about
> >      3 minutes, and the faults in normal use were minutes apart.
> >    - I have not bisected.
> >
> > I saw no I/O errors, controller resets or ext4 errors in the log.
> >
> > I went back to 7.3 because this is my system drive.
> >
> > System: MSI MAG X870 TOMAHAWK WIFI (MS-7E51), BIOS 1.A82, AMD Ryzen 9
> > 9950X, NixOS unstable with its 7.4.0 kernel, IOMMU at its default
> > (translated, lazy).
> >
> > Similar reports for other Kingston drives (2646:5028 and 2646:5017):
> >    https://github.com/CachyOS/linux-cachyos/issues/1263
> >    https://github.com/CachyOS/linux-cachyos/issues/1257
> >
> > Does this look like the same problem, and should 2646:502a get the quirk
> > as well? If there is a better way to trigger it, I can run another
> > read-only test from the USB stick.
> >
> > I used an AI assistant (Claude) to collect the data and write this mail.
> > The log lines and numbers are from my machine.
> >
> > #regzbot introduced: v7.3..v7.4
> >
> > Thanks,
> > Matthias
> >
>
