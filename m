Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798481003;
	b=orUoVU37wJSTetdZI4sMhreS3sGzHG8qximp0QChsVdijD8MdMPHXnZxesY8Csh4kAVx
	 r1MI86QJJCdsc9rw4T88WPkG+K7b8o6muR702O4Z8g4ETBGrz9RhZ5BPK7fgWAx93f0+l
	 3Tv2kPcVXwX+1A+mq0FqKw6CzOFTayMiEkwjRJsVaopF2s4FZQiE+bfS1lIxLeKQen5Mc
	 fcr9EEsSgj6tq6ap6+2LhFUOTcWfTjObye1enqR3U3VRA9rR7dx6ix7ITPArUXxAr9YHb
	 ySIkyYVkbzKNQVPgx7yCN3qjgcoXkLbI0EFnDeCM3/X4/MIEPGqgI5HWOQn/yLBRrUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IM4KyP0Tg8xO1n0Xd56jiCo/UgtmK/GRqbA4nu+USo8=;
	b=xnn3pJgXDnPKUtsPoWHgGQX7BqxeWxcD5cIEyLv2scGuhC6X8JCikPNf1RJuhI9LXI+0
	 R4UmBKU9eoYsckHDFimn5eRcfxydbQU+uXmo2bFHdiRGYMeaQf3n3nmD+ab8ju/Ow5B6W
	 8XIdR/P9RE44r+cVQMLwbmRgN1dw2eM+8MJM0IMOv5KgMGphS5Pg/jf5Lpmsqfx7ulfML
	 987ba8oN+JFA0C1N5jnZjj8hxW76g+p6ygFpCvCPw3AgrgdSJhbuUUvUi8et7w0xz7Ziz
	 YMkpatj7S/1s6ou8iFBo89GjK3KqOhkU32H3Sy8zJTZh8RThW/D78QFwI86+OHs6JZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=YJtT0Z3z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54A7606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 18:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=YJtT0Z3z
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92483006dbdso58708466d6.3
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 10:03:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798481001; cv=none;
        d=google.com; s=arc-20260327;
        b=YMyFg8N4ND2qXCkPLL/pn6L2a3+atiz+Hofj67aHhb0AvGQzTOrKzlIPt39e4rfRrB
         ETsrPQk23CKh4vPJwK+obxcbi4YsMAL/Yr6qQ0aBW7DcrIrqOJuQEhq70CE6ntORCpXR
         jqi9LQkCKu72dAe7WEfNGP+ruc7FPRfdleP1dECILEugZbLbwCclG91lMXcKY9/6Xwv8
         23mOd6uNxu+pcFH21+ReuN23wxB93QMHK/FlAmKoMT0zcrpUyQT/M3dRn2bJL16+J1WK
         Nd9BUlfdFJ9hAlzv2ypa/HzfzV8JlUIswpxrPfHjsGJWOL44rZYKhwFzGCO5w6wWKz15
         +uSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IM4KyP0Tg8xO1n0Xd56jiCo/UgtmK/GRqbA4nu+USo8=;
        fh=kD21xulVg7Ut7b0GyxFtDfDxI5MDbuMLHSZ7NotBUYc=;
        b=gm3cHgwaBVCbgwgo25FcJc9xfXFWla2r8Ful+uHCoVJXDQYmLySIBW0QjPcc0wlNYx
         9zipgQNk0ESEGvlU/3F6bpB2b4OQ8KLFOaurWZQEA/yG0WraHpFIFoP3+mDg0uGCQiLI
         LNwi20g3iA3knmLN7gvQRdoLugjFuKHPLwg+4jBnVeVF1wOO1Oug49S+LNnKq1yZ85dd
         qbba2jy0iG4h3oSXbEP0bDV3REwFqCDlsbvsnRhj+bfUup3eSpsXotgrJiXikbgoVkg8
         h6YVqkMrnHNNjVn+A7jzf5tLLwOGg6s3Icvf8s2mbJyCdUwashALaozIags0JSTsycs1
         O96A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798481001; x=1799085801; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IM4KyP0Tg8xO1n0Xd56jiCo/UgtmK/GRqbA4nu+USo8=;
        b=YJtT0Z3zToV+CgkXGCOj/s1DV7/eTRKgSVArzk3oZ1FuagUFWl6zect/ojSY8yUitH
         eOlaXHgg3btOrzVo9WdNJ1vFFiziQp4RUsTMcCFDX6E1MFwoedWO1cj9dZPl1BfBqnW3
         PnyZGwGxzw4YrI5hIAY3H2AKdKeQ1yfhv8mOuM3eIVdi06i1NfzHDvRcukDfhDduS+es
         qG5YguEZRYIYKkkUNnDSem747USdsIBmMxD96HyccoJTl6Jzr3jmFfYQLjorATogENwy
         KftmShLV9uO1HrtHSxdPxKIAm2eG7lewUTdI4+iD8LRJ8nW+ljpATKgUDFlcA3312UOx
         u4Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798481001; x=1799085801;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IM4KyP0Tg8xO1n0Xd56jiCo/UgtmK/GRqbA4nu+USo8=;
        b=mSfKJFdHCWWIGtZvOI+KAXMxsvpYXescXqELYfQrZOBjeo83ugNaGhhAx2PQy2x+0k
         EN0nxJ41xXOA9+33aRwlbSdn8x/3FF9I8CHn5LEwl3le+QWtWiMorPYN1MbeJlOebkZf
         2YXuBYXjxWs2sw+H1NZAAG9Ibl6jyWh++s1yGYtRKHqDBHZ8p0jf/fegdd+WW+0Gv/Ts
         5kTlJUImjfxAvN6e6op0s397zdWrzpR40OKt2H0Bjstap2kABf7R9q/fr8YL8GfWMngJ
         LhVz1aE7IN5q+2CPQvMXYAVdlXy7vS2NvLHijMCfQfOxCKl4tZ6GPE56wOUlp82tmPWw
         20Fg==
X-Forwarded-Encrypted: i=1; AL+hErHCTIn9LwoL3jwQpmSlMpqbZ9x7c5SUYlXy8mZt29iw4FwMWRXUbIb8wQOPagJNPsYGt6/J1gNH0rqljg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1lQh/mYWZo6/kvp/28t70NO61J+3BU1PXTMNNJgSNBE5qeCbg
	/5wAVOxxcXr3zfaSrZDgkELog8/Eo+uUWo45sa1ZHyoZFpF6pUNwj16QiEkA9K2A0RYURiDXHeX
	dtz36HV+fKLKzbqNKQhsrYMPKRPZkpb4=
X-Gm-Gg: AZFdTZdzjJIXkRUrkj9Pna5zwU6Il++Bvq2qTOrA9oIhQh/5hEqrbs/2ZGZAgrfsVEe
	zGQVyEf/dhxTk8x8FYrd5n+NBkz7NWehHK02si2PSyaa4LFlyKTPPu6w2xoMugUjQsWp0/DpKbA
	jQJ+TI9TsB9/7VDnNFaRGy0Pztw/UabrSzmj4DcXdGvuXQ4q0Zxp0XF5Cz9YZBQhSMPAgsOQ4RR
	2Kow4NwcXSyQVQKKxcMCfgK+nfXkqsg3eJPppIYSOkdQMRUixAG/zA/UAE1LOSOCU9wV+ErA+iT
	J2ibcveF/M7zInigAyH/zopgIw5J0p5I6/PbK2Mi1lbBfR1aW2P6/cSeZc+poW+8Q10XerkFze4
	DoC6E7j/aPd5ka5s2huneEdSy7peiSn3Ee+AFPCBIjAcDFwfg68SmjgOzViujG48FWMLoOehCg4
	fWRXGM4PzA/cULgxRcXYDMflvFVUEdnevJt6D1oYPQZUZiTlp9c/XYJ96UIbsoB0hjC520ytE=
X-Received: by 2002:a05:6214:dad:b0:926:55ff:d4ad with SMTP id
 6a1803df08f44-92655ffd632mr292043976d6.52.1798481001421; Mon, 28 Dec 2026
 10:03:21 -0800 (PST)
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
 <12b37283-4300-43d1-86de-16431369d010@cachyos.org> <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>
In-Reply-To: <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>
From: "M. G." <matthias.g104@googlemail.com>
Date: Mon, 28 Dec 2026 19:03:10 +0100
X-Gm-Features: Aa3M54pyZm0eXfoT4K9kiiVSj1U3FbqHhaK3k5ZXtb0RAUygBQ93HL0_z3p74JQ
Message-ID: <CAEF3JwjdVn2vxsvR+3AkTD4vPd8e7-ww6KZt4OTTZ6JkOZ+NgQ@mail.gmail.com>
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade G5
 (2646:502a) since 7.4
To: Laurence Oberman <loberman@redhat.com>
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org, 
	Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Laurence,

thanks for the detailed test request. I ran it today, with and without
the quirk. The short version: 0 faults and 0 wrong reads in both boots,
so I still can't show that the quirk helps on this drive.

Unlike your Intel 660p, this drive did log faults on 7.4 (9 in one boot
of normal use), so I don't read this result as "not affected". The test
just does not trigger it.

> Could you try this from the USB stick, with and without the quirk?

Done with your fio job, unchanged, on both of my FURY Renegade G5
(2646:502a, firmware SGW00110).

> Please boot with nvme.sgl_threshold=0 for both runs.

Done. The drives report sgls : 0, so they have no SGL support anyway.

> It would also help to repeat your 0xAA compare test at 33 pages with
> that fio job running on the same drive.

Done, with 32 readers for 300 s per drive while your job was running.

Kernel 7.4.0 (the same build that logged the 9 faults), max_sectors_kb
256, read-only, both boots with sysctl.vm.mem_profiling=0:

                                without quirk        with quirk
  1 TB (the drive that faulted)
    fio 132k, 600 s             66.8 million reads   66.8 million reads
    fio during the compare      34.8 million reads   34.8 million reads
    compare, 33 pages           402723, 0 wrong      400696, 0 wrong
    IO_PAGE_FAULTs              0                    0
  2 TB
    fio 132k, 600 s             30.0 million reads   30.0 million reads
    fio during the compare      15.6 million reads   15.6 million reads
    compare, 33 pages           169443, 0 wrong      170737, 0 wrong
    IO_PAGE_FAULTs              0                    0

With up to 1024 reads in flight, offset 0xf00 should have been used all
the time, but I did not trace it. The NV2 and the Intel 670p are reported
to fault within a few thousand reads of this size. So an aligned 132k read
under heavy load does not seem to be enough on this drive.

The 9 faults came in normal desktop use, minutes apart, on the system
drive. Two things there were different from the test, and I don't know if
either one matters:

  - normal use also writes, the test only reads
  - normal use has few requests in flight, the test had many

I don't want to run a write test on these drives, they hold my data. Would
the NVMe Compare command be a useful stand-in, if the drive supports it?
As I understand it, the drive then fetches the data from memory like for a
write, but does not change anything on the flash. I can also try reads at
a low queue depth after a burst, or any other read-only test you suggest.

For now I stay on 7.3.11, which has shown no faults.

As before, I used an AI assistant (Claude) to build the test and write
this mail.

Thanks,
Matthias

On Sun, 27 Dec 2026 at 22:00, Laurence Oberman <loberman@redhat.com> wrote:
>
> On Sun, 2026-12-27 at 14:53 +0100, Peter Jung wrote:
> > Hi Matthias,
> >
> > We're seeing quite a few reports of this on CachyOS since 7.4.0 as
> > well.
> >
> > So far, we've received reports for the following drives:
> > - Kingston NV2 (2646:5017) [1]
> > - Kingston NV3 (2646:5028) [2]
> > - UMIS RPJYJ1T24MML1AWY (1cc4:6c14) [3]
> > - Intel 670p (8086:f1aa) [4]
> > I'm also seeing this on my WD_BLACK SN8100 2TB (15b7:5050, firmware
> > 830ZRR0A), with 66 IO_PAGE_FAULT events in about 23 hours of uptime.
> > All
> > fault addresses are page-aligned.
> >
> > We've already added the alignment quirk downstream for these four
> > drives, with positive feedback from affected users.
> >
> > There's also an interesting investigation from an Omarchy user [5],
> > who
> > traced all 60 faults on their Intel 670p to PRP lists at offset
> > 0xf00.
> > With the alignment quirk enabled, they observed zero faults across
> > roughly 243,000 reads.
> >
> > Given the growing number of affected controllers across different
> > vendors, I'm wondering whether it would make sense to default to
> > 512-byte alignment for the small DMA pool instead of continuing to
> > add
> > individual PCI IDs.
> >
> > Are there any performance concerns with doing so, apart from the
> > increased memory usage?
> >
> > [1]
> > https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8059598070
> > [2]
> > https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8049493302
> > [3]
> > https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8078315322
> > [4]
> > https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114913
> > [5]
> > https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910
> >
> > Regards,
> > Peter
> >
> > On 27.12.26 11:31, M. G. wrote:
> > > Hi,
> > >
> > > since Linux 7.4.0 my Kingston FURY Renegade G5 logs AMD-Vi
> > > IO_PAGE_FAULT
> > > events. 7.3.9 and 7.3.11 on the same machine do not. It looks like
> > > the
> > > problem that NVME_QUIRK_DMAPOOL_ALIGN_512 already handles for other
> > > drives (e.g. Micron 2200, UMIS AM6B0). 2646:502a has no such entry
> > > in
> > > nvme_id_table, neither in 7.4 nor in current mainline.
> > >
> > > Drives (two, same PCI ID and firmware):
> > >
> > >    04:00.0 Non-Volatile memory controller [0108]: Kingston
> > > Technology
> > >      Company, Inc. FURY Renegade G5 NVMe SSD [SM2508] [2646:502a]
> > > (rev 03)
> > >      KINGSTON SFYR2S1T0, 1 TB, firmware SGW00110, root filesystem
> > > (ext4)
> > >    0c:00.0 same controller, [2646:502a] (rev 03)
> > >      KINGSTON SFYR2S2T0, 2 TB, firmware SGW00110, data drive (ext4)
> > >
> > > Results:
> > >
> > >    7.4.0    9 faults in one boot of 3 hours, all on 04:00.0, normal
> > >             desktop use, no stress test
> > >    7.3.9    0 faults on 8 boots (Dec 21 to Dec 26)
> > >    7.3.11   0 faults, but less than an hour of uptime so far
> > >
> > > All faults of the 7.4.0 boot:
> > >
> > > [   83.621013] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xffc0c000 flags=0x0000]
> > > [   85.598025] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xffc0c000 flags=0x0000]
> > > [  991.113034] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xff99d000 flags=0x0000]
> > > [ 1746.010067] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xf74c0000 flags=0x0000]
> > > [ 2723.930043] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xff99d000 flags=0x0000]
> > > [ 2985.051043] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xff99d000 flags=0x0000]
> > > [ 3280.084013] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xff99d000 flags=0x0000]
> > > [ 4505.691010] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xff99d000 flags=0x0000]
> > > [ 5678.170042] nvme 0000:04:00.0: AMD-Vi: Event logged
> > > [IO_PAGE_FAULT
> > > domain=0x0014 address=0xf74c0000 flags=0x0000]
> > >
> > > Every address is the start of a page, which would fit a read past
> > > the end
> > > of a PRP list in the last block of a dmapool page. max_sectors_kb
> > > is 256
> > > on 7.4.0 and 128 on 7.3.11, so 7.4 allows the larger requests
> > > described in
> > > the UMIS AM6B0 commit (2e8e30b3cf9f, the revert of the
> > > max_hw_sectors
> > > clamp).
> > >
> > > I could not reproduce the faults with a synthetic read test. I
> > > booted
> > > 7.4.0 from a USB stick, once without and once with
> > > nvme.quirks=2646:502a:dmapool_align_512, both drives unmounted and
> > > set
> > > read-only, max_sectors_kb 256, sysctl.vm.mem_profiling=0 on both
> > > boots.
> > > Results per boot, both drives added up:
> > >
> > >                                        without quirk    with quirk
> > >    fio randread 128k, 3 runs/drive     0 faults         0 faults
> > >    fio randread 132k, 3 runs/drive     0 faults         0 faults
> > >    O_DIRECT reads of 32 pages          582646, 0 wrong  581431, 0
> > > wrong
> > >    O_DIRECT reads of 33 pages          584199, 0 wrong  582676, 0
> > > wrong
> > >    O_DIRECT reads of 34 pages          582669, 0 wrong  583038, 0
> > > wrong
> > >    faults during the O_DIRECT reads    0                0
> > >
> > > fio was --rw=randread --direct=1 --ioengine=io_uring --iodepth=16
> > > --number_ios=1500 --iomem_align=4k --blockalign=4k. The O_DIRECT
> > > test
> > > runs 8 readers for 30 s per drive, fills the buffer with 0xAA and
> > > compares each read with the same range read in 8 page pieces.
> > >
> > > So this drive does not seem to have the 33 page read corruption of
> > > the
> > > Micron 2200. An access past the end of the PRP list, as on the UMIS
> > > AM6B0, would still fit: it only faults if the block is the last one
> > > in
> > > its dmapool page and the next page is not mapped, and my short test
> > > may
> > > not have hit that case.
> > >
> > > What I do not know:
> > >
> > >    - Whether the quirk fixes it. The test shows no difference,
> > > because
> > >      there were no faults without the quirk either.
> > >    - What triggers the faults. The test only did reads, each run
> > > was about
> > >      3 minutes, and the faults in normal use were minutes apart.
> > >    - I have not bisected.
> > >
> > > I saw no I/O errors, controller resets or ext4 errors in the log.
> > >
> > > I went back to 7.3 because this is my system drive.
> > >
> > > System: MSI MAG X870 TOMAHAWK WIFI (MS-7E51), BIOS 1.A82, AMD Ryzen
> > > 9
> > > 9950X, NixOS unstable with its 7.4.0 kernel, IOMMU at its default
> > > (translated, lazy).
> > >
> > > Similar reports for other Kingston drives (2646:5028 and
> > > 2646:5017):
> > >    https://github.com/CachyOS/linux-cachyos/issues/1263
> > >    https://github.com/CachyOS/linux-cachyos/issues/1257
> > >
> > > Does this look like the same problem, and should 2646:502a get the
> > > quirk
> > > as well? If there is a better way to trigger it, I can run another
> > > read-only test from the USB stick.
> > >
> > > I used an AI assistant (Claude) to collect the data and write this
> > > mail.
> > > The log lines and numbers are from my machine.
> > >
> > > #regzbot introduced: v7.3..v7.4
> > >
> > > Thanks,
> > > Matthias
> > >
> >
> >
>
> Hi Matthias, Peter, Trying to help and I also took this to an LLM for a
> review.
>
> This looks like the same problem to me, and I agree with Peter that we
> should consider 512 byte alignment for everyone.
>
> On why 7.4 shows it: 7.3 limited max_hw_sectors with
> dma_opt_mapping_size(), 7.4 does not (2e8e30b3cf9f). A page aligned
> 128k request needs 31 entries in the PRP list, 132k needs 32, and that
> exactly fills the 256 byte small pool block. 7.3 could already hand out
> the block at offset 0xf00, so a drive that always fetches 512 bytes
> should have faulted there as well. With 0 faults on 7.3, I think the
> trigger is a completely full list at the end of the page.
>
> Matthias, I don't think your read test rules this out. The dmapool free
> list is LIFO, and a new pool page is handed out from offset 0 upwards.
> With 8 synchronous readers there are only about 8 lists outstanding, so
> the block at 0xf00 is probably never used. fio with iodepth=16 only
> gets there when all 16 are in flight. The Micron 2200 test had a mixed
> size background load on top of its 8 readers, and it saw 5.65% bad
> reads, close to the 1 in 16 blocks that end at a page boundary.
>
> Could you try this from the USB stick, with and without the quirk? It
> only reads:
>
>   fio --name=prp33 --filename=/dev/nvmeXn1 --readonly --rw=randread \
>       --bs=132k --blockalign=4k --direct=1 --ioengine=io_uring \
>       --iodepth=256 --numjobs=4 --iomem_align=4k \
>       --time_based --runtime=600 --group_reporting
>
> Please boot with nvme.sgl_threshold=0 for both runs. If the drive
> supports SGLs, large contiguous buffers may not use PRP lists at all.
>
> It would also help to repeat your 0xAA compare test at 33 pages with
> that fio job running on the same drive. The Micron 2200 returned bad
> data with a good status, so no faults does not prove the data is good.
>
> Peter, on the cost: it is 8 blocks per 4k page instead of 16, so at
> most 256 bytes more for each outstanding small descriptor. The pool
> selection does not change and there is no extra work per I/O. I would
> not expect a measurable difference, but I have not benchmarked it.
>
> Using '<' instead of '<=' in the small pool check would also avoid full
> PRP lists in the small pool. It would not help drives that always fetch
> 512 bytes, which is how the Micron 4100AT was described.
>
> One case neither change covers is a 513 page transfer, where 512
> entries exactly fill a 4k list. That needs an MDTS above 2M, so not
> Matthias's drive, but it may matter if some of these controllers treat
> the last entry in a page as a chain pointer.
>
> Would a patch that makes 512 the default be acceptable, or
> do you prefer to keep adding IDs?
>
> I have an RFC patch
>
> Regards,
> Laurence
