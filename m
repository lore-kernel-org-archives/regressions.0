Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458348;
	b=jyp71zhfCEi8QuYYIVUN0u2AvV4WYAfI9Pq5czfWxsU/FWyyMGkt3De4enT7xn/z3Hun
	 IvKON9m8VKcJewvcbGd2PHPLpA3e4Mvuv8hmHjDAoZhTjR8RN6T2pQE1VoOVH0C0Wz/bO
	 L4gVYMOUorUlYmNToulR+B4ORUKKTpznxRvrZnLzCEDZ8JoRM9eX+XynKiqwz+xgih7gO
	 eMrPWCEXwwlml4fdwcC5LDmVeNlMcqCjaPGo1bgBkMCxA197zCkzjUQ7E9CHU3MM9axGU
	 kVCCRcF6W6OFCYIzrZ6OHipIldRifddveaWpOtdI0TrlCo2PGLcsBDH+fnrvEbaR59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:From:Content-Type:Content-Transfer-Encoding;
	bh=22JM3e0k2qmJW1agTh2SiU/0Mo6fwW9hSuf5z2Gbmek=;
	b=nRoSTO1JvitLEO0RWpeR8qh5ccrSkz105AT0hQPW46z5IoYmX9P3/m563a2r6O0t2d35
	 x9Ju5Bg1jTLlM+QB/QnZsEb/NXio0kgV9Ne27H2FartwPMBAlw5eoawdd4SIZeFN0FfiG
	 kZprzInrvNFNJS4jSA3Afxw3wd0LcMkjyE5Va7Amxx5CfAZ9Gh39INsfjNboi3xom5Zw3
	 oz+RrqrsG7bdT84mjhMjbpYyu3JnGuNUIFOYnpAOc1i7ua8VrqMwSBMMC6G2ehjZ8Q8Sj
	 DrGh21mhNB9b4acBMduRawXZWAX39GBghJoPwPILYfxmHFexFvdHD+sg0W+THFKp3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+xHRLKR;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5AC606A685
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 11:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5AC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+xHRLKR
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso37393855e9.3
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 03:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458347; x=1799063147; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:from:cc:to:content-language
         :subject:user-agent:mime-version:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=22JM3e0k2qmJW1agTh2SiU/0Mo6fwW9hSuf5z2Gbmek=;
        b=W+xHRLKRMZMhXXWw+aB4q8mc1k413/yKgUXZ1IV7XBr/pAcV2uggBakUTVKhP/IehR
         iZ7q2qj01PCukSV0Gb3HKwqR5zBiAH0xkAbtIdY7YpWeeGXk57joTZto9oUUGml5Ptki
         3fyDFy2zZccp6Myyq+Yu9CEe8SbM5S2fKiBsGBHm0WD0zf67E0yCBC1XjoRdnOrf4NF6
         7L3glSdXmDLO0FJhRksb0epZMgqNKJgnUK1Z/qY9HfqolpIjPIyvmeR5yhC6pHGSy7vB
         ZAeYZLddKfw4jx9N+dkjOW2D/0NHcsNBq7bsVZqprlp1evPH/GpnIwQTEhvT3789Tp7d
         gUCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458347; x=1799063147;
        h=content-transfer-encoding:content-type:from:cc:to:content-language
         :subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=22JM3e0k2qmJW1agTh2SiU/0Mo6fwW9hSuf5z2Gbmek=;
        b=bXWV9GUb11rnTYv3nL9QBR/3Q0pIMcCY6dSKgyeHYKn7qOIwAyYQ29u7bXzEN5DycY
         lc4V24kX6KDIlpCqZDYkSXoyEQarcIGb05mPqjRMQN2tDaZkINRG87OpZXznk1T++jK5
         5p/7fqLMZnGOMMI7k0hm2iMhS/HZC6zYC950PuWXtuZpHx/c1j7dghAXqySTATky52UY
         4JrXuAOkb9txMt3vKOcRSnSLtJzrEDXXaVwm4n26dwzZQSM2h7G1ywGcK3NduVvhUey9
         bK7SAFZrtc4VziJFqwbdncEjI3MiXomnuDWXeSJxYeTBtNBQMNAOjaJfAeMqNkOhlKp6
         xRAw==
X-Forwarded-Encrypted: i=1; AL+hErEQjJqAqrUsr2fLLiOsG6bgAdIEnORjQppePk5daueK2tHYmnj2PW7hFDDzYSXsYazGiQv2DlcoFrtjDA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKZ/xdTKL2E9YuAS6Pxm4aWckMm0D38kuZMyIDyAUL0yGUM+KS
	/rLcjmiSS7KiSHRD767svHlFFE1V76lZhwICjP0dzkQSHd45Dhf4FUbo
X-Gm-Gg: AZFdTZfG49JwdvE5ERSAaN3IwhSXKWorNX4u6afuOT4YyDM0joaoaLu5PhtXKrzfpjo
	Oqd5pn1XuqBQnCZ/tGIjDCdk9m8Ilng2miowKeW/3uszZlEQ6rvzxO7QdIwAHqW5J0VWkj0wd2r
	BEcbGdlhMsGpMR6CLINzNtky7KbU+ayCIKdd0mlcOP1omaSTNfF4B5vDgmYavQ9FUR/m0y8WXas
	OKEBH13wt4Ke/EUsfkarQPcDpcC7wQG2GT2PKtDLy8lVCS122nwZJJGYLExBZB9o/Isj80kKtVa
	09M3Rv5NMJZvVnwaMxsEmGAJS08gbzcz695gXoELj733uPELxAjkVb6fINQhOFPRdPyW/B0+ZTg
	+gaaHOuX3/qWDAVdd3iDRVuyTNwRuvmYzNsjA+4wwtnZoHgseToDG8vSw0zq3wGjdDqShaOx6Xw
	LVriYi9//Fu64C8ovX/NgUrSdkw2Jrq1pHdjcOGAhoCOyZe0Uj055lOJ4pqVozyVqLdpB6KwgpY
	mIGJxU2AJCHM4CkNv+sqk9QwpWpLHg5DIbrnDLmF6h+xldK/FDWByQfT8x7QXm/1OcuCO8FFccj
	t6or5E0mmY7b5zwNhUmc+C4MAvyRLtA526MpZCxsospQZuVgefA=
X-Received: by 2002:a05:600d:2:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdcf8b7642mr240599705e9.5.1798458346530;
        Mon, 28 Dec 2026 03:45:46 -0800 (PST)
Received: from ?IPV6:2a07:b944::2:2? ([2a02:6ea0:dc0e:6209::11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm52639250f8f.27.2026.12.28.03.45.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:45:46 -0800 (PST)
Message-ID: <21a33116-9886-426a-b1d5-89859abf25dc@gmail.com>
Date: Mon, 28 Dec 2026 12:45:44 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Fwd: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY
 Renegade G5 (2646:502a) since 7.4
Content-Language: en-US
To: linux-nvme@lists.infradead.org, ptr1337@cachyos.org
Cc: kbusch@kernel.org, hch@lst.de, regressions@lists.linux.dev
From: Kemelvor <kemelvorkorp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

I have another affected SM2508 drive, this time an Acer Predator GM9000
2 TB. My logs are in the flags=0x0000 group, and the kernel A/B result
matches the request-size correlation described in this thread.

Drive/controller:

   0c:00.0 Non-Volatile memory controller [0108]: Biwin Storage
     Technology Co., Ltd. Device [1dee:2508] (rev 03)
   Predator SSD GM9000 2TB, firmware FWX1222A
   Silicon Motion SM2508, 2 GB LPDDR4 DRAM (i.e. not DRAM-less)
   Logical/physical sector size: 512/512
   Root filesystem: Btrfs on /dev/nvme1n1p6
   IOMMU group: 23

System:

   CachyOS rolling, x86_64
   ASUS PRIME B650-PLUS, BIOS 4016 (2026-11-22)
   AMD Ryzen 7 9800X3D, 60 GiB RAM
   KDE Plasma 6.8.4 / KWin
   Two NVIDIA GPUs, open driver 620.85.02 on both test kernels
   SCX scheduler disabled
   No NVMe quirk and no iommu=pt used

A/B results on the same machine and root filesystem:

   linux-cachyos 7.4.0-6:
     - One short boot produced 3 IO_PAGE_FAULTs in 84 seconds.
     - A later supervised light-desktop boot produced another fault after
       11 min 51 s, without a stress test and without Basalt loaded.
     - Root GM9000 queue: max_sectors_kb=512, max_hw_sectors_kb=512,
       max_segments=129.
     - Second NVMe (Crucial P3 Plus): max_sectors_kb=256,
       max_segments=65; it has not been named in these faults.

   linux-cachyos-lts 6.18.69-1:
     - 0 IO_PAGE_FAULTs during 6 h 08 min of normal use, including
       desktop, browser, Vesktop/Fluxer video and Basalt inference.
     - 0 NVMe timeout/reset/I/O-error records.
     - Root GM9000 queue: max_sectors_kb=128, max_hw_sectors_kb=128,
       max_segments=33.
     - Second NVMe: max_sectors_kb=128, max_segments=33.

The latest reproduced 7.4.0-6 fault was:

   2026-12-28T12:24:02+01:00 cachyos-x8664 kernel: nvme 0000:0c:00.0:
   AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0019
   address=0xff392000 flags=0x0000]

The three faults from the earlier short 7.4.0-6 boot were:

   2026-12-28T00:48:05+01:00 ... domain=0x0019 address=0xfd7dd000 
flags=0x0000
   2026-12-28T00:49:08+01:00 ... domain=0x0019 address=0xfbed2000 
flags=0x0000
   2026-12-28T00:49:29+01:00 ... domain=0x0019 address=0xfc6ab000 
flags=0x0000

All addresses are page-aligned. At the latest reproduction there was
about 52 GiB RAM available and only 1.36 GiB VRAM used; Basalt was not
loaded. There was no NVMe timeout/reset, NVIDIA Xid, lockup or panic.
Btrfs corruption_errs remained at its pre-existing value of 5, so this
particular fault did not increment that counter. An earlier 7.4.0-4
crash boot had 35 faults on the same controller; the counter had
previously been 2, but I cannot attribute all of the increase to one
boot because the counter is persistent.

NVMe health currently reports:

   Critical Warning: 0x00
   Available Spare: 100%
   Percentage Used: 0%
   Media and Data Integrity Errors: 0
   Error Information Log Entries: 0
   Temperature: 37 Celsius

This looks consistent with the PRP-list/dmapool alignment mechanism
being discussed here, especially the change in allowed request size,
but I have not proven the mechanism on this controller. I have not
tested dmapool_align_512, a vanilla kernel, or a bisect. The NVIDIA
module also taints these vendor kernels, so this is not a clean
vanilla-kernel report.

Given that this is another SM2508 with flags=0x0000 and a large
7.4-vs-LTS request-size difference, could 1dee:2508 be added to the
list of affected controllers? If useful, I can perform a supervised
A/B test with 512-byte small-pool alignment, or with max_sectors_kb
limited to 128, after backing up the root filesystem. I will not use
iommu=pt because that could hide rather than fix invalid DMA.

I used Mistral 5 Flash to collect and organize the measurements and 
draft this message as I am not a tech person, and I apology if it's 
unwelcomed. The log lines and numerical results above are from my machine.

#regzbot introduced: v7.3..v7.4

Thanks,
Kemelvor
