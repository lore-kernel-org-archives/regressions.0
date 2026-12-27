Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798367497;
	b=pTtJjQ7MzqKeC6TJ3L+frz7EPxXdNgjwqn5rkS/Q3ZOsMeni2sCT8TTpLkj4QTlXWG3p
	 u6aq5VItGwEBtJIwg9Q9xzpjwIqCYqr+l8/yA6FtKgF6uaZGlOKfOk8SwbyO01vErNnyA
	 41EyQzlk9gZamBeCn9R/oCA8yc7W1yh7pbREUJQcVAp0tgstcsznnQC4PkAg/zlRh8jtJ
	 i3MT7D6xHvlJFOGbPRzxXnhZj4zyeTJRQrlMhFs0qFD1z91Q6Fg1gTncnjkR2twOXW/ao
	 5wtZTmwhOURmSgKoL6V8pmwT7pW0KQhC9YHixO2l0nMPvmX1yN8mXjzmBupbmiglDaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TACaWXa7RVr/nSQT0n9vZD8+Qbt+gLbtV2NabeHNEtQ=;
	b=nlkxrByV99Mv+x87nUODH4FuxiaFGhVZ/CeBOPqODVmTAzrXYkt3mFdyS7+hdSOvxJxq
	 38OVEE+1rcC1zN8CRRsUIqmUHD9tu6E/utjjSYe30QPFuQ0jtxpU6t3f0VJLLgP99YZvx
	 d1inGSaBic+A80JohYbH4FOZ9VLb1muG9gH8piEQqQ1uC97tA/P4ypUQzRGie0Ycx7Y1B
	 1G05DCY6u9Zm6vx6IGI7Ch4whjbdW6fGdSdWnKZ8scGYu0ooieP1SMI2fhqB8A6njycNy
	 cwoohBqX+i+LkpUtH47KjaKAJM5XAsiLMNehxpPqWy3hG/RkConrLnKhClU+wKuttUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjk2MtSo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A312606A31A
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 10:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A312606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjk2MtSo
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-953020da262so695983085a.2
        for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 02:31:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798367496; cv=none;
        d=google.com; s=arc-20260327;
        b=J+pM0jUuPgwKBmmTE3kVKJ5IgNAqyUysjaVl09EPljLfZrR69fUt+2GyuShKX/QEtT
         dXT7oN98hn/lHjJ72TGixlFzCL12fSsldJNrzG6y528ut9lp+iQ01cxRa6SuXJxAp2fV
         HIMhD8mriO1vhWumX9OVqKf+V+9+VbXnS99B+sZ/RezEQQn9gzDs0KVUwTK1RBmyNybI
         SgE8ri6dt2FXmzqN+98Ulw2SmGi+M2H5w+r8ZEgJR/2IHcgvW8vIp+yrtPpfUr13G0SZ
         QM6RnMjB1OA8CHHua6RwbZHs07Smg082Ia1rfYkPb3jDxAWso/t5kxKvS41QS0yYnxAJ
         RKBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TACaWXa7RVr/nSQT0n9vZD8+Qbt+gLbtV2NabeHNEtQ=;
        fh=dVonKNw3KsRxvlMIYawIkGnL60UK5Bmqym1gNt5gQQU=;
        b=db6nBpfVoRzjCJ///HGrQAit9QhshMgQ5I9uMDXm56uhwcYQZIz476q9Llny7+GW1P
         L2fDLj5/PaGl/1K+f7bgAH8bmXh1A3z9Nr0xLXGfAa4p9ty/+EMtF30RNFSIrkGBDoc7
         PqHhq4kqLu+z2Xtxvj79DQTA23jvaGzkpPKR2VoIdLCxp0y/54hbe9q8dUMNk3BZUXAj
         3voic54XtcWWbidaGFg0zi6Yv8cUGb0Xg8lffb1GcxC4jKcGyr7quWZg5+l13wQ+Huk7
         4cIzFeDmqmH++TV3iNWWDz59O9z79DtFs7vDUwnfBJedC13tALYzmoOV08mHU0NHcCLT
         XTnQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798367496; x=1798972296; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TACaWXa7RVr/nSQT0n9vZD8+Qbt+gLbtV2NabeHNEtQ=;
        b=Zjk2MtSoi2ENBltclLv0nkIeBRkHnfS2Yw/Laz1l1Q8nnlIwjg6nd9nmOq7uEhN2RL
         iMSaadhsNeYF4xs46bqujoXVQrAnnCYAycoh09zBWcEnlieP5dYxXwZpQG3W27fFJ22o
         JQhVz2zlTYXVBImr9kdgYQHaTqftY5tS0xVXY41tuo+v04AgdsQhev/C4JI0/+01WdXY
         ChC8+rutOq6t1JwR4bI8KhfAvcSuoetp5KTyG/LWYXtDwFbVBuNxVI8IFAcBP+uKxfvL
         rJh8fFLnOvtj3MV5oWX2OZDBdLVa/WB8vdYpTPvctmDEBEvYwJX87nE53OT+QUlzpoeE
         rxzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367496; x=1798972296;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TACaWXa7RVr/nSQT0n9vZD8+Qbt+gLbtV2NabeHNEtQ=;
        b=MQC3L17MKk0tqL8+ixHCpaMPHTfywow819BV7MXYXPj64y3767vtX9FadUh2ilR13p
         Um7zo4wp/Z6PVffhb8m5QQ8HeY74Vtx33fTEVacgqmdOC4MX98H7cS5YP//ZEsxhpDsF
         bM+Xbi5R9TqPRc2oAkWldkxqEXMan2Qg3zhxYoQBysLm+EUYb52xlofhR+OFabTF9R8w
         2Ltu4qwLmpDObblEPrkGce1UiBFHhADPdtDPYXKYmZVIAB9ixAfo2Cqa5gelnskh70M+
         pvrKkxkdSrX1RyVKUEllHkhx7UsPGJwuFNjeY62ODEDzkwjbFDXBHt3eZNJq7HQ6GivM
         o0EQ==
X-Forwarded-Encrypted: i=1; AL+hErF6Xyen0Fx+iUCCnT1r2pKzkqDUgy4ZLoPRyeRGPc7eeZ6ILRkuWEkMBTB0xj+Ry2tnAtZMlvWzknQuwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHHT9y6wg231Fy7p0OSShd0H21nT2jaYvOdxI5Qr/qnuZRbgumk
	UrrzKbLChlvmY9znaBBs8qkX2Xrv18dVNUHVdXOnJ4jtqBbVBSnCUogQWGgEL4ekF0KqUBOAZH6
	EnjBI0uJzdk8qcIduvF6Xnh4GCarwUKg=
X-Gm-Gg: AZFdTZcLf/ciy7PcBZ2aBbHKuIXpgVnvuUdbImWBbg+gd8NC2lLeYhOQm5h+pqD2WzA
	RdpVVTxdjYpDN2XSbh9zRht1UzfJJWSD2bfeG+AymFbeOOzRMg0zPxkgVlAZ6I8uy8ia3AF9I9S
	iv5Wkgkt1zZsoXP40PMpp/jrNnhqs4ohKyttmADI9RI8DKfaBVo+lv/Z0WvnfdLvuuDnXwM3TDK
	1CVd6ozTLPRLmpoatE3x1cwT9WhJb1quMgEjD/cK9MjLVuzm7H860h4Sk3nvSeOtmhDI5U8/9c5
	wO+YxTE5cr4iGUnrVmSVxAFBQ0wdrCWMp0EDT6he2Tl0Xg3vSaq1PSPJHw11Igqi3aulu3RAQ6o
	oMVF4BuRiSO3rBWhQOviE4Fmw7J9xvJ2Znj/jg6Y0cb6U0mgLcdvHEVjlux7Ewupx2Cj6744qnO
	hooe7sLWkI2uiTTw==
X-Received: by 2002:a05:620a:454f:b0:953:e4a9:e36f with SMTP id
 af79cd13be357-9562a7bdde5mr3111719385a.22.1798367496000; Sun, 27 Dec 2026
 02:31:36 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: "M. G." <matthias.g104@googlemail.com>
Date: Sun, 27 Dec 2026 11:31:23 +0100
X-Gm-Features: Aa3M54r7vIkXmloKzEEuukDL7PO4qf5JbdE98ouIE7Zj8rc6AHodhTqKHSTjqb8
Message-ID: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
Subject: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade G5
 (2646:502a) since 7.4
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

since Linux 7.4.0 my Kingston FURY Renegade G5 logs AMD-Vi IO_PAGE_FAULT
events. 7.3.9 and 7.3.11 on the same machine do not. It looks like the
problem that NVME_QUIRK_DMAPOOL_ALIGN_512 already handles for other
drives (e.g. Micron 2200, UMIS AM6B0). 2646:502a has no such entry in
nvme_id_table, neither in 7.4 nor in current mainline.

Drives (two, same PCI ID and firmware):

  04:00.0 Non-Volatile memory controller [0108]: Kingston Technology
    Company, Inc. FURY Renegade G5 NVMe SSD [SM2508] [2646:502a] (rev 03)
    KINGSTON SFYR2S1T0, 1 TB, firmware SGW00110, root filesystem (ext4)
  0c:00.0 same controller, [2646:502a] (rev 03)
    KINGSTON SFYR2S2T0, 2 TB, firmware SGW00110, data drive (ext4)

Results:

  7.4.0    9 faults in one boot of 3 hours, all on 04:00.0, normal
           desktop use, no stress test
  7.3.9    0 faults on 8 boots (Dec 21 to Dec 26)
  7.3.11   0 faults, but less than an hour of uptime so far

All faults of the 7.4.0 boot:

[   83.621013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xffc0c000 flags=0x0000]
[   85.598025] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xffc0c000 flags=0x0000]
[  991.113034] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 1746.010067] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xf74c0000 flags=0x0000]
[ 2723.930043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 2985.051043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 3280.084013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 4505.691010] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 5678.170042] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xf74c0000 flags=0x0000]

Every address is the start of a page, which would fit a read past the end
of a PRP list in the last block of a dmapool page. max_sectors_kb is 256
on 7.4.0 and 128 on 7.3.11, so 7.4 allows the larger requests described in
the UMIS AM6B0 commit (2e8e30b3cf9f, the revert of the max_hw_sectors
clamp).

I could not reproduce the faults with a synthetic read test. I booted
7.4.0 from a USB stick, once without and once with
nvme.quirks=2646:502a:dmapool_align_512, both drives unmounted and set
read-only, max_sectors_kb 256, sysctl.vm.mem_profiling=0 on both boots.
Results per boot, both drives added up:

                                      without quirk    with quirk
  fio randread 128k, 3 runs/drive     0 faults         0 faults
  fio randread 132k, 3 runs/drive     0 faults         0 faults
  O_DIRECT reads of 32 pages          582646, 0 wrong  581431, 0 wrong
  O_DIRECT reads of 33 pages          584199, 0 wrong  582676, 0 wrong
  O_DIRECT reads of 34 pages          582669, 0 wrong  583038, 0 wrong
  faults during the O_DIRECT reads    0                0

fio was --rw=randread --direct=1 --ioengine=io_uring --iodepth=16
--number_ios=1500 --iomem_align=4k --blockalign=4k. The O_DIRECT test
runs 8 readers for 30 s per drive, fills the buffer with 0xAA and
compares each read with the same range read in 8 page pieces.

So this drive does not seem to have the 33 page read corruption of the
Micron 2200. An access past the end of the PRP list, as on the UMIS
AM6B0, would still fit: it only faults if the block is the last one in
its dmapool page and the next page is not mapped, and my short test may
not have hit that case.

What I do not know:

  - Whether the quirk fixes it. The test shows no difference, because
    there were no faults without the quirk either.
  - What triggers the faults. The test only did reads, each run was about
    3 minutes, and the faults in normal use were minutes apart.
  - I have not bisected.

I saw no I/O errors, controller resets or ext4 errors in the log.

I went back to 7.3 because this is my system drive.

System: MSI MAG X870 TOMAHAWK WIFI (MS-7E51), BIOS 1.A82, AMD Ryzen 9
9950X, NixOS unstable with its 7.4.0 kernel, IOMMU at its default
(translated, lazy).

Similar reports for other Kingston drives (2646:5028 and 2646:5017):
  https://github.com/CachyOS/linux-cachyos/issues/1263
  https://github.com/CachyOS/linux-cachyos/issues/1257

Does this look like the same problem, and should 2646:502a get the quirk
as well? If there is a better way to trigger it, I can run another
read-only test from the USB stick.

I used an AI assistant (Claude) to collect the data and write this mail.
The log lines and numbers are from my machine.

#regzbot introduced: v7.3..v7.4

Thanks,
Matthias
