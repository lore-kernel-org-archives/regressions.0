Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009687;
	b=b0O0wwqFQU/uyUHV/wlGyzcSxlg0l1M3aQO76/Wm2CiDUTPdo6L493Ln8fWFmuoBvVj1
	 T+FX6hnk74awSESO3hvo/eE85KGWXcVoCCK3N6pN0EGsOdydEou05KRhR4hQCnQhyoCyX
	 KHpfoLULikEvb9i7XwFIQoImdh0xcqcGxtnqNZ6WLh0S6yjnKvgo1mhkv7JiWLM+GL8lI
	 2HO1HDltaW4BlxF8JyTrI8uTmGk4aM9VzV6LjQmPiooLDE6Olc7ald6KgKcXgfjvndx8H
	 c3wIRv+g7KToY2YWGu7DMUoir0sNBdpukvQEMGGRQZuhoPeK5w/THP9gQHsCDTxk1sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eeFwA0sbqZnt6uXJ4koAUeozhubBiJCSPdJigqnzOxQ=;
	b=L7AXz2h+PSXRUYSx/W37ndTAyW6zcGNcC4bt56SO6MgRBA5noko0Jti3zshbslcGTYgt
	 R5td7B2J6I5N1s8D9ReTmcBhLZ8nYQ3iPs6Da+2I4K5wHtT+boeMXJK2bnSwLmTOw/24p
	 Yg5Gr2h53LhKBnOM4CZxE8zY1ccFjZgEY3eprdO90Gx0qdUBvlQ03g4Hg/lUb/EdmVGyL
	 yRhrgg8upIZGUfJAMSE4uadvvtaDlKoJAvoiQFuNFDvLvdD0tER8JlXoTzoEOk3x2KZXe
	 W1Pxw0FsFSkf0YAclfDxnTCYngCJ4yloNDyZxXy+CEXQPUyS3D7lTudSc+ScdGll/rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybNTk+3t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B1B606A327
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 17:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B1B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybNTk+3t
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b5e346b658so9640887b3.3
        for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 09:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009686; cv=none;
        d=google.com; s=arc-20260327;
        b=ZXuxCFkkf7nWT7mSfffIH2hsGJZGOa7L7BP+8JP+S0Hqv4f6cdT7rQPbfd9uWIE7ar
         sW06Cq2nUrboHb9aaQEMJC70l9elK19epyNMGni6yAa1XwyXU2ZKbR9kQFuKoDZS8XU2
         p+P3vE0Jm5+LW0Ayfi6Y28q+Q+GWBdxA6WmnX/l9NHtvXLaX7hWrB2NZy058wSm/o0Go
         xSjstbxK9c59HxoEQ/jAuV4lk4ltG1PzEVrnLgSM3wPqyvB0nhqVMur8V76tGkNUlfvJ
         fAFAYZugxrdUlgFmg6Xu2AAHl/4WlPoGhP5c8g2YiFQCbhC0xa/wMk5zEuRT1/EqFJuR
         8m3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eeFwA0sbqZnt6uXJ4koAUeozhubBiJCSPdJigqnzOxQ=;
        fh=hVGS7FE0IVyKfpnAFv69Ky37Vz+dUoKW4+nMX4rL/vs=;
        b=AhHMCjYg1I8NV6tFF0p8PtsRiqVYBwgXoRtfhNkn1x6rvJ05f/JPUTl4Kzqwqxi6M/
         ragN7Xho8mFzGq5C15MRN250G5BgM1ejXV+vT/KpHMl0ZTSDtKE/gNfK4L41bbf/fpY3
         XKfIzeO2Yndw5QLyeHq2cvZK29N0mtPF8hTTiAauwXpEazIGQrEw3L+NQ3CzHGP96FKZ
         SaK7PStdmkNm8jtdcvtTqdsBKI6qE71gNAr04Ood4l7J2odGbDmAkxhVrAo5mNdCMOCq
         H32s2YfTWfHB8J19Gg0VmHlTEMBxt4AsiCRaRagUKWwmwdIuZxgjXR7Djqv1hZ9BdSGn
         BT/A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009686; x=1797614486; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eeFwA0sbqZnt6uXJ4koAUeozhubBiJCSPdJigqnzOxQ=;
        b=ybNTk+3t0OmnSpoYhzSkWJbLRW/gzXTAkGPQo7hB4rtsLb2Xyxo9+WG4dVxE6FKutB
         02rAp9ZpNQu2UbtJmhHf8IxKKPkFp2/Nz8lRlQoKOWaX5WxN+II1fQ8nIh/ZxiR0uTvs
         AmGVx5pYVKGeljZcZop9XQZs/94HLzZmYTgx2I8HrThyU7uIPXfJJvEyFM9DP29PxhO6
         6O/+jkEd9LPPs/cu7DDNlkqFLTzoxiEkLEgtH/6HnIMnQwCZgOxAxlVYWOW+l5yYvk7p
         STNRkvNZImd5r/kN0VzpEd6H53KnKNrQCKof+GOg51UBXOJU4U38Jp9kHTcMfX9jXhQG
         WPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009686; x=1797614486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeFwA0sbqZnt6uXJ4koAUeozhubBiJCSPdJigqnzOxQ=;
        b=SsaFVRvjsMK5tj4YjW7xh6JjyNNFOgOP5DYsdqiBDgQ70fWN4MQEM1PAiE63CfqeDB
         iObwo0kAOQymNJCcvcvZvGWyjaWJKzFCqzCexOTw35K73aXiP7oFz5drrFOQwTPWg6zy
         yXWhdGaMI40HC887ZVJzT60bcK3qoVLNW/t38QR058Z1JX92+hvCGOGgryPNbA+DH4D6
         8lBcW7fbovPny7e2z4d6TqoTYaiMG0LZuz1gwOMhkTP5tPoZdIM/7P59iXrhNvYcxno5
         gdTjHc/u5fb1/B8/JZ1QYJwqH0cO5rMm4GhdoelExEOnKl9gp7oKV80dTfFRPOLIJTYg
         2LDg==
X-Forwarded-Encrypted: i=1; AL+hErGmYHLCH/qj7rUnneZ+f3nUHeh0jQlmCzEXx3jbCCJKeES6yzJ/eBXecOzKpac5LoRmMgzTP1ity4Plmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0mp9T+I9I4dLcbrHY9fWZUU5iDjvpNdSEF7Fvl9tV/eBcQDI4
	I5s6yAHgLJShE4N6Qhh3zpYRPdCatFhEtumEIVhh2kdF1Dhsn47RxDPRek7KCUXRZtKTvS4d6qj
	lcK4TrjmL/T2eQB9IqVq9TQA5z1DSzgifSX8/
X-Gm-Gg: AZFdTZfQ6njzD4EhSQs5q6Aj5If6EQt/7W0HuYiH2kURSL1F9lCorbF1Z9bdWr/GohD
	TCEE2ejSX8DohaGGmtA2Y8se9UeJhFZkn7svAszV+dApN4QIDTK3p+uajLAFiZ/51JJoSUsr1e8
	oU2JvnldNwej90YgMXWvH4mwWvZnh0uvPJdJQxNKTbU8a2rweqNnNxxMLVO2xKZu1do0gvkTHfx
	4M7ELESMweIh2GPBpvxnjBm2dU8fw7OBmXfa7KNshTDXEEaMGVIZcVu/5/4xlX8Lg2JBEKC/Ych
	xIhR+9DnlPWr5nCec4dysN87gqJOJJ2z33sTSiBTwCDSQ21LQlVyfJaX5It/ojm8kt93EvvswwP
	xG4eDnITkKVnwyc/TdvdeVlL8ZboEkdRrMBGg
X-Received: by 2002:a05:690c:6983:b0:8b3:40ae:9720 with SMTP id
 00721157ae682-8b75eb02db7mr23308987b3.47.1797009685542; Fri, 11 Dec 2026
 09:21:25 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAMmVqTEjaOnCvWHG2PWKeJcFa8Qn9rVhYpSUcw_kv3KmEXP+Ww@mail.gmail.com>
In-Reply-To: <CAMmVqTEjaOnCvWHG2PWKeJcFa8Qn9rVhYpSUcw_kv3KmEXP+Ww@mail.gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Fri, 11 Dec 2026 18:20:58 +0100
X-Gm-Features: Aa3M54oa2iX78XhdJhdykkNsZvrHvnE0jygolI5qkdLf8tNhz29FvL0By2r01os
Message-ID: <CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com>
Subject: [REGRESSION] iommu/vt-d: Haswell SATA DMA faults with 2MiB
 superpages, ext4 corruption
To: Lu Baolu <baolu.lu@linux.intel.com>
Cc: David Woodhouse <dwmw2@infradead.org>, iommu@lists.linux.dev, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On every kernel above 6.14 (but I tried running 7.0 most), my Lenovo
G50-80 (Core i3-4030U,
Haswell-ULT, Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) gets
disk errors during large writes. ext4 then remounts read-only or needs
fsck. Every ATA error comes with an IOMMU fault (Ubuntu 7.0.0-15):

  DMAR: [DMA Read NO_PASID] Request device [00:1f.2] fault addr
0xf7000000 [fault reason 0x0c] non-zero reserved fields in PTE
  ata1.00: irq_stat 0x28000000, host bus error, interface fatal error
  ata1.00: failed command: WRITE FPDMA QUEUED
  ata1: hard resetting link
  I/O error, dev sda, sector 32819200 op 0x1:(WRITE)
  EXT4-fs (sda2): failed to convert unwritten extents to written
extents -- potential data loss!

All fault addresses are 2MiB aligned, and every failed command is a
4MiB write. There were 5 such errors in 2 seconds, and they continued
after the link dropped to 3.0 Gbps. SMART is clean. About 60 boots of
6.14 show no errors.

Booting with intel_iommu=3Dsp_off fixes it. I tested that on Ubuntu
7.0.0-38 and on mainline 7.3-rc3. A quirk that turns off superpages
on Haswell fixes it on 7.4-rc6 without sp_off; I have a tested draft
patch if that helps.

VT-d units on this machine:

  dmar0 (graphics):        cap=3Dc0000020660462 ecap=3Df0101a  (SLLPS=3D0)
  dmar1 (SATA and others): cap=3Dd2008c20660462 ecap=3Df010da  (SLLPS=3D3)

My guess, not proven:

- Haswell VT-d reports 2MiB and 1GiB superpages but faults on them.
  The same fault reason and SLLPS value were reported on an i7-4790K
  in 2020, with no reply:
  https://www.spinics.net/lists/iommu/msg47337.html

- Up to 6.12, domain_update_iommu_superpage() used the minimum over
  all units, so the graphics unit kept everything at 4KiB. Since
  5bdd86ec5d19 ("iommu/vt-d: Remove domain_update_iommu_superpage()")
  the SATA domain may use 2MiB. Larger I/O in newer kernels (ext4
  large folios, 4MiB max I/O size) makes such mappings common.

- Two Haswell MacBooks show the same symptoms:
  https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2165433
  https://github.com/omacom/omarchy/issues/14160

Is such a quirk acceptable? I am not a kernel developer, but I
can test patches on this laptop.

I used an AI coding assistant (Claude Code, Claude Opus 5.5) to help
me interpret
the logs and the kernel source and to write the draft patch. The
guesses above come
from that analysis. The errors, the register values and the boot tests
are from my machine.

#regzbot introduced: v6.14..v7.0

Thank you,
=C5=81ukasz Sobala
