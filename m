Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798269307;
	b=Ms8DnlOVxKmXIUi5rNHkRHC7+Oehx4SsTsBUqyiGuxi6D+MEEHcMHSek9n5k7LB9Cxci
	 /FU/11VMuIztCsOfgAR6m5RrP3EFLUpgSbVh3SxAgMyM8LInDot/Hk8EJVnQ8CsiebO/Q
	 Rn5mKykV3uZLK7DZ3y/1QQ0+7AFfj3P0WyHxFUKD/LCzCQ+n3d/3H916FOk2u/ZJzIXp7
	 JdCZ4QsGi70UgUZCJi839CrpsmIWn7jGKmkEWiCrZoEwx+8cvD5atfTWkewkv5ZUAN8XE
	 orp+TpsaHVuYRCoWSKBNe5NOU3D4wmPBwSphcy9BwC7sJeK7DayM1VYijVAPN8mlk+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
	b=wKKP2wYtdXJE1dyseQwAMUihE/jDHGuR5zm7sctwIBTmud/OCcmlDIuy9F98ssfvJ7dk
	 cYD84G2IPQAvjjyeIUTcAyEOmNrpDQgL2fr6SdMroM71yuvD9/upM+plECTMh2JH+x2yl
	 IJyGc1Nz/ojMJNQTZ2VAZS9uVilu/PjBRdYqu9fd+SI9hjlEmj+rXlGS91E0GAIJD2y3O
	 6ojDKrjowU/cZCualGLe2sfgJsqUhbizdlXGvkaQqeDO6OaFQC7JUR7OxKkWdtJ+xc8FB
	 Lj46yY+YzbArsOvsrXhRAul2bZyFPsH5qG3M4zUAcJkBPanoqHtE1HFyNCcLaey4uIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AndMd8JO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D18606A31F
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 07:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D18606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AndMd8JO
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-731aea7597eso3223586eaf.1
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 23:15:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798269306; cv=none;
        d=google.com; s=arc-20260327;
        b=IQ/1mXLBbqwwH00uqjG2jgGQXMMUi179DJ68u5jjJ04E16b1n51zqbrwgJFRRJP7W3
         JuCN9b91zdZuotfbbLW+JPz+B0svskIotFq4cLzHpnXGVbvgXlD4mb8wZECkcqGdLVyP
         6+VDsjsBJ+Ogf9WFahGGmmJgaHSnNvtabqbZAvVeSTTKQQHD6pPPeeIjaJGrP8eb5Jx8
         V0i6gDKrQzav3MaxBk/Wp+iqhgCz3UzS9cFt/qDHMavP6dGw/8X/llVWghtL3R2HzCCv
         FVq8Jk7Sc3DGupQEFm1H8mH88Y5CJSsM0ip9USpcASJtdJP1OYBowFQyl9mjLDMxawho
         Lt2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        fh=P07fDWi0Ais5GUgQ9Z3GJI/coQ1NYTXn5hYBHsMQpyY=;
        b=C93srAzAUCdqAbduOtUrS2AxCzYbVbKngQPge98Uk7x9cRcYPXoFZ5+MIFEbiZkGUo
         aCxSGXfwwYC2o1V5jCaL/0wNs2gyxQwWfaU5m4XA2+PQCwdEadU+8JWWUmOq7EijOF2c
         /K3BvFLDzIvsDgKNl/q8g0I8f85swodEjLojJ2xlM5/WPaVwiGYP6KEVvYMszqYCQijM
         XkMuoqL9LuY+4SY1wg7ciKQz3brgb1lx8KS3AzAsRIHBRFLsBFmzok5nRLrAj5MPKjvW
         eLp+ANSDfCGeHvQeHfO0Ft4PeoQwzsiV+gdDp/NX2ZNncQlYcMBG4XWOWRTr4O5hh8db
         NZ/g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269306; x=1798874106; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        b=AndMd8JOxjQZB8Di5ehmL5Ke2E8A5rIg14K4MNFQbf2EngdsA2r7CUOeX6EU8gDmRu
         pKKrcenZyuy8g1mNStxCSJ3LVb92bCW1TLvXKXm+Lc6McN2WAvjHM1x31PD7mNb7A9YV
         ECW7zfnnopo+m1crANRURqpKdCQMLF0aofHTZvBDUeT591TjL0YeJdhVVngyMwNJ0RNa
         x1gwFgaYdOvMsuIFCekMA/9yZBOmhb4suT2IEizh98FDQyafBM2usW50eMW862T2tuXq
         fJWqBj+UdPW8cr/HnfyPuHNbvMex9wwZGS/MkO+DMOXdkuLGKPIRMN/aQUwRXWOkvPhV
         +XFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269306; x=1798874106;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lZt7pueFaTExq5LajI/m90wIsrg7EbfsrnGvSB5fgew=;
        b=0Vr7vLgKoYxJDpsBoQhqJ5z5CYUIOyzvSMC3hOWZQsEbfFKkk6ijsFRNSvuVZwAtK/
         TmUQ100cwGoPXABReB1hcHqhkAugODztHUgufFZfbuX/oqLQUb4dBB+g8+xuIAtpUo5i
         rrnBDU45Pc/VAM2cud0Awh+jSS1yrGpI8YvwthrCbQZsFDAwJhpk3WZADhQiftIZWXak
         Giu2MTxPdBBvEKeV3eD8dUwtnxN7oyqXdOfiPf/ZRnxU1Cic++AYcJKRhqyibsqhPURs
         qcPblw3Z4YQbzbCXYQCTDIypE4q03xCfAVDFDoIlET1rh0YVNtgNhSjG0oot33fWfl5C
         g2Hg==
X-Forwarded-Encrypted: i=1; AL+hErEC2vmUS8v8mlwS6yBg6aUdvHx6ALqKfifDK4wapCDuSWWgFLiWf+WtEba+nW+/OZrCmvJn95Q86yp2yA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGtXI2Nb4rzMBNcteF01W/aSOqxuyo6Kr1gtPaTinvC0eQFgqQ/
	iYJEJ+4rCdCWPEhYZ+ROoaCb1dO3peYM5h92jdYDNfi1MReys4QI9RxUwMB1OMu7b5Q63G51ZCH
	bM6v4+mz9vEjJj1VukfZL0DEJd+vSA38=
X-Gm-Gg: AZFdTZfioG2PZl/VWmYdkxOSqeSmtq0cPZP99PweO5FgxR7iTIsnku8r+jWDR8TKMD2
	aIpbi+Bl2l2q4wHjrTXWTZtR1pF3nn12wCxbGoZQ5pu8Qj2ayboNys6gfoxXDVyV5eB2d/18SCv
	ltqjObN3/4NzKn8SDviEFt/MyRp6ZQxoTuvXMfFXS3udgNFjEbHVuR2Kw+683nsNuYxPkoswqPk
	w52MRd+lSgEGiZ7R0iqqQ6lX81qvJ0YHKflu7msfCPP8xBgXuxVVYkJsf7OvyIKWXw5pJL54Ov9
	KobygWD3BxorebWSp4IEpOUCi/X6hZ0w/S4OZfB3nA3CD+mnz8BXNf/2H7kMR/6AaYKPMIC+Wms
	TKfrC0lTW4SykE5BaGbuKRVCv9D/8tdwvjNPHlj6eXoa7piyObHDYMWDH+JA=
X-Received: by 2002:a05:6820:6ae5:b0:71a:d8d7:91aa with SMTP id
 006d021491bc7-73ac40fa2b6mr7784926eaf.17.1798269306475; Fri, 25 Dec 2026
 23:15:06 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Carlos Caiza <ccelc7@gmail.com>
Date: Sat, 26 Dec 2026 02:14:55 -0500
X-Gm-Features: Aa3M54pcCDB6EaJq3t-maCXFg128x8vm9ApLYXi9cBkiBShcMPHZSPOBYoiO9Pw
Message-ID: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
Subject: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume since v7.2
To: Miquel Raynal <miquel.raynal@bootlin.com>, Michael Walle <mwalle@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
	Mika Westerberg <westeri@kernel.org>, linux-mtd@lists.infradead.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Since v7.2, my laptop freezes for 5 seconds on every resume from s2idle.

The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). It
reads the status register in spi_nor_init(), which also runs on resume.
By then the driver can't reach the Intel SPI controller: soon after boot,
the firmware moves BAR 0 back to its own address (0xfe010000), while the
driver keeps using the one the kernel assigned (0x4f800000). The driver
reads all ones, takes that for a cycle in progress, and waits for the 5 s
INTEL_SPI_TIMEOUT.

BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
move itself looks like a firmware bug, so that would be a separate report
for the firmware provider. Also, I could only test this laptop, so I
don't know how many other machines are affected.

#regzbot introduced: b7b63475903c

Tested on mainline kernels.

    Stalls:
      7.4
      7.2-rc7
      7.1 with spi-nor as of b7b63475903c

    Doesn't stall:
      7.1
      7.1 with spi-nor as of the commit just before b7b63475903c
      7.4 with the read moved to spi_nor_scan()

A plain revert isn't possible on v7.4, because later code uses the cache.

The read move could be a fix, if the cache doesn't need a refresh on
resume.

Hardware: HP 250 G8 (board 881D, BIOS F.71), Core i5-1135G7, SPI
controller 8086:a0a4, XM25QH128A flash. Running Arch Linux.

As a disclaimer, claude helped with the diagnosis and report.

I can send dmesg, .config, traces or the change I tested, and I'm happy
to test patches.

Best Regards,
Carlos
