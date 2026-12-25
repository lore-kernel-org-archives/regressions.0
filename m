Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171488;
	b=fkInMQv75YAt87HWk6448X1ifBIiqaTdaN3+rcocIGaedCVR2NYb/AsLFVyTH5wZCHoD
	 rBF9hDNAJlnCp07ATYMawTS/y6yrhCf20o75Trjqz/8b0MTyIoSIPK+sCZJXfnRdsfrXB
	 nYQq4RnBLiLK9ec8Ucp8tEJZYLboW/HouKZreql54uDdgp2eqF14oqTGCHKBGp9l2xEzd
	 rbyR7iGBmsC1vkyDO7Tnwh83CYkjPIDJGH2CMgVs4FR0j0Ure0/+qxsE6ANX1afRyAHL4
	 DjlzjWSJkzh+aB068MoTvE7AzqEnNdHyEXbm8uI6b8073nmXhzI3/EVPLiMgkH6Nfmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
	b=a3vAvwVjg0tjgPEOAlks/bS9RtbxX8P58VA6s2J05SjUd6ZRNttK8s4FQzEJRhrolB9a
	 d6LPb85xoGjT6CZnRuNj+LGs99FgXiYjZ7Vn7QdEWTQ+ZRlXEeQBSgCavjHaqpnPtbcTQ
	 KqYetVi63l36t099YP1yjAgErfOfpLRHJxKVAkzNaIPKbj61r2OGoqKjSwhW5vyKP/SIg
	 p3BK0Gc/Otw9in9s0w2/widG8eewVJuQN06FhglBJ9F5aV8FUAdzNcYMJtqbF2Ywk3cSd
	 oJMHa+KSF7I9PV8KCRyeIYFh2o/Cg6ZkEMdpJVSeDpulwkcIlIuvGU87BBlcP9FFLvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeLJncHk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED460606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 04:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED460606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeLJncHk
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8fd3018cbso29345897b3.3
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 20:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171486; cv=none;
        d=google.com; s=arc-20260327;
        b=DHtknl++dQivDI881k0p7rXo8+q59FCK/rac9qt26Lrzen2wTTpS3P5BNqxYCAd3Wp
         TmfbVrC2ElCwRgg9PC6Q3IixhxYUDkAWSDopjwYYR+Uzu1VJQWglPnPAEFHb2i229Na4
         hm6vTb42F8cn5Iv7rvWv0lguDkTm4h/9eTAhszuz6ibepIx/5CcF1Gi5z2LckzBcpALI
         It3TNZ0Cmdt3pn1h39TJl+vRAhU9b5Kzx5nbkt4G+tBRpHlek4ysTlDOST5EVhVKQ1Z3
         V3t/xkEEWlKk0kN/40FGSCNTfOoyGQD/tjY/5upLlRTqHCOq63FDFQ2uSVjGaGi9eW9A
         KSiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        fh=56jSFUaB5o1xEo2bBeVKE3dMv9UabJb02HOKYGgT0ZM=;
        b=BHjyd+49lCipw5yZyuSTpAFW+YiRPny48PkYtf+aZGhtSbjoshm5Kku5/QmKwoX5Ew
         smwFP7DvM/+zzveWw153qmiU7JkYKTzJh2k39zZsxpM0ux/DcXCodlEK8SXKA11VQ9R2
         y+3wfgz7GFOiyQN5yv4RncEL9Sd6FFFT71/P2f26nHHPm09q0pluWhzi5U+aSroP5/J4
         +S9z2LLzA6cDU0LvL4uc7m4FYYfTnDWfVe7n8kyUXA5HyzYUuqu2vq6tL/oFMYnSV7le
         Fwg+gKyb9GcJypNaFkHC/jf5ULj4bUjqbhS12IVuhBOZkmQnrYgJ6xz2x+xAqGdOL+R3
         K2Mw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171486; x=1798776286; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        b=PeLJncHkA4nmuF1xI/M4hE1aZBLQnLktpnLxta1lroqj2UhtHZhFi2y7VPn8fJPpYe
         qsMf8B/oJZlqQlxgRtlofbiB/Bna9kyXSZP6J3ffAtW67U9IXf3JCgqNxmkDDTOBnuv3
         A/Yn16AyonrM7dwATOa9XH/ykRL10pR63de81xbQ1LD8AYuDbfsavp17qV2F4FRAhluD
         YevYa+vzmdRgaQvbd6xQ797Pk0CJpn0hrt2qleoT28gFG3R1OmpZ0jQ1QGejxyTPyyuS
         YoLZMLefb+X2kpco7dStdgG2VoDbKxvmUQsVvxkeC1RnXafDwW+zZdWnHkJyTuKI01XC
         LDXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171486; x=1798776286;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0ywYpSxaqgm76GcPgO5Srt+i5brvJmUXEq2+J7K8mDo=;
        b=oXsBj39qAK9MgBJWzwQn54DvW2noqQde8jm/nXwMOFfo8KFmal5sAeSRhuuGYh3mPb
         61NWXWxYZBAF+e/nIy75LAZQDSqH5s/pykwAr/IAD4SIbutFjFSZZYpmH3HEpXXXbC65
         F8QKoEju7g6EVxu179awTwCovNobTQO2/oIrV/unXUfii9It54Bh9RqRYlI4x7uxPRHG
         KE9H6DUZJ/bD9aJizlIbxLthut7ZYY7Tl9ki21A0Y/kBrPMkiVHb3asSoBT8NLu/dpXq
         sRuNczotP9rppWngP7cDeelCQ9M0VXeVXcFmj3A5kvfZlJuN92e6/dGOnwuhg7AIhqRx
         yguQ==
X-Gm-Message-State: AB4q+uGHejG8XAfMkngdDTlROMy9pAArYPHhzxq/OlsU2k/CluHRd52m
	3d+jq2OwMRScMJBUS1bJgBCut5vCHa0pIQYXj7DZYe3WkG0WAUlXTgmV0FaPqgxJkyYK7CPMcfD
	VcBRLaKCGmoTOt8UtCoGh1doJV6ZxoH8=
X-Gm-Gg: AZFdTZfQlyNLBKM1A2+9nYYojuvpztKCmO+G37OngBfvCWHMxW7B+H4GOuAbUq/oW+z
	cvlyWJx/ka2E7vwN2g6ugBFhQsE/HVYiWMQtHpMlBYDJ6SSQxI7m1ugaVt4OiaWpHUTFv0EtZI3
	QNM+ozHOjkNl0WR8gZ3Mqz7MyOiHIDcCthymTYJ2DtIqJ5l0P5i7eehSgAlvP9NWv7Nk10iWtTR
	wuc3lJPzO7bl7iZuKbC4a7zNfyhj+GpKz2UO/nsWl2/ZpHzpmYRXJ2lpBpARoFX5ms1QZeutYtb
	A/uLSlFT0N57/gxihkK7mQdCEY5VRhexu+tB/ntzQE/69+TREibKNrTvNdh8ZxpjjD1XEjEdf1S
	htDAWRSJ8be+9X9JZZVb1JDAR/HGhhniHqVcWoqEeflMR6+sJZ+1+Xju6kIjrmViKuiHjCzv0Np
	dzD80qTaPX3jamtaYt
X-Received: by 2002:a05:690e:1209:b0:680:b486:e980 with SMTP id
 956f58d0204a3-6820eb52172mr3481280d50.74.1798171486619; Thu, 24 Dec 2026
 20:04:46 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Thu, 24 Dec 2026 23:04:36 -0500
X-Gm-Features: Aa3M54qLscPMEvpfqtpgodUK-gTz0S2psHS0XKLlhngTdQ8VMra39F_YD0Qzs0Q
Message-ID: <CADM8ODZZZErUQZ1E2f6zawOxaAr-qkEs0rpCqeqUH0Q6_ytjew@mail.gmail.com>
Subject: [REGRESSION] media: adv7180: progressive mode no longer programmed in
 6.1.y, 6.6.y and 6.12.y
To: stable@vger.kernel.org
Cc: regressions@lists.linux.dev, linux-media@vger.kernel.org, 
	sashal@kernel.org, gregkh@linuxfoundation.org, 
	niklas.soderlund+renesas@ragnatech.se, hverkuil+cisco@kernel.org, 
	laurent.pinchart+renesas@ideasonboard.com, lars@metafoo.de, 
	mchehab@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

In 6.1.y, 6.6.y and 6.12.y, setting the adv7180 subdev field to
V4L2_FIELD_NONE no longer switches an I2P-capable chip (ADV7280,
ADV7282 and their -M variants) to progressive output. The driver
reports progressive, but the chip keeps sending interlaced video until
the next suspend/resume. Mainline and 6.18.y are not affected.

Cause: the backport of 46c1e7814d1c ("media: adv7180: Do not write
format to device in set_fmt"). It removes the register write from
.set_fmt because ".s_stream callback already calls
adv7180_set_field_mode()". That is true in mainline, where
f55cd3798af8 ("media: adv7180: Power down decoder when configuring the
device") and the patches around it come first. They were not
backported, so in these branches .s_stream only sets a flag.

91c5d7c84927 ("media: adv7180: Only validate format in querystd") has
the same problem: after VIDIOC_SUBDEV_QUERYSTD the chip stays in
autodetect, because nothing programs the selected standard again at
stream start.

              set_fmt     querystd    first release
  6.1.y    b24f9769693d  a19feb139702  v6.1.159
  6.6.y    20e3fe278b2f  98dfcb4c287b  v6.6.117
  6.12.y   115a068cd28c  f6405d5ea261  v6.12.58

I do not have the hardware. I reproduced this in QEMU with the real
driver bound to i2c-stub, reading back the registers it wrote. So this
shows what the driver writes, not what a real chip outputs. ADV7282-M,
VPP registers 0x55/0x5b/0xa3 after S_FMT with field=none, then stream
on:

  v6.1.196, v6.6.166, v6.12.123        00 80 70  (interlaced)
  the same with both commits reverted  80 00 00  (progressive)
  mainline a79543c10b20                80 00 00  (progressive)

VID_SEL (0x02) after QUERYSTD, then stream on: 0x04 (autodetect) on
the three releases, 0x54 (NTSC, as selected) with the reverts and on
mainline.

Reverting both commits, querystd first, is clean on all three releases
and builds without warnings. The alternative is to backport the
patches that 46c1e7814d1c relies on, which is a larger change. I can
send the reverts or the test setup if that helps.

#regzbot introduced: 20e3fe278b2f

I found this while working on a tool that merges stable updates into
vendor kernels. Claude Opus 5.6 (an AI model) assisted with finding
and testing it.

If this leads to a fix, I would appreciate being credited in the commit:

Reported-by: Suryansh Sijwali <suryanshss1011@gmail.com>

Thanks,
Suryansh Sijwali
