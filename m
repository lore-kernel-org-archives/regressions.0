Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797793027;
	b=pQjq3712ME8vVOKoDvRDtqFG+DGGKZTSOa1qN5Xjd9oZjPtWK6+RXJY9/aJGVRI7RNNK
	 B3LRK44CEJawBo22+TP2Iq8gkuiVuj0UYO2IZ3pBFxxjFyty6UQ8JfHwfjrGw0obkbdFv
	 Nx2E1eDU5KlbHdZMm2q/0Gh3kY0AJ+obZ0T7bRu5WUmIIJKxUYm+Sz/o6aC+JTUX/SSFw
	 z92ESdKcH6FcIcVKAwk2/s+DtQq1zFndfZnpauXqh4C1dOKkuoTYWAZetvNvFW54quC/x
	 qPnR/Jeu6k+MBvpY1p7CsC4PAblYMj7m+MOoUiKAnDLjpKaKx9thDJZaCZIkkkEZQJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=z98IBG5V6ibPFUjuVwdQQGiM8C71rMo3j31tX2eWYNs=;
	b=WWCK40nziM7fILKAWinXS5ZQw0Qh2UmZeLJLZxImZmWLbvkBUGqYSH1u/LW2hpKlLEA5
	 pD0fDiV4Ng/CzGbNCo0D8SXuHWqXftWER1VCh0yEocWdZ0O1PwyX0c/yvtC1sh8OY5bee
	 Pbl6v534u1L6o70vRO9MG1gx2F/hbxnjHZ8kt+EctcsL9cflHnzM6NVay83NqWlLJDDYm
	 OiGEbPlnJgkeUhzCfYtyTctaU2lcAM9ZgLHOmFH+DS+SW2AMVfvmatjdYH/OULzTlcXkP
	 i8CHo4pSCSJP5Dvlxx9G5WkVE+qQg+LjGkNDvyv7JYO0P57h5L1XcLFLV1Ub5o4v2eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+hcgFLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81796606A32F
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 18:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81796606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+hcgFLi
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4f4095a7aso33447697b3.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 10:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797793025; cv=none;
        d=google.com; s=arc-20260327;
        b=eS41lGeT7n5cKOY2Xo1BFgvsv9j6iv4YvHQID0JbACo8VHi5SFltNkGjo7fbLBUWhM
         XPtmbymFOFdui9UkbF/cPWUL3mvG8aYEJMrs/I7u79KaLZZWiQ8qC8jwAiiuWXTpebf6
         nL3CMiZ5kkV+BSr5Gg6+OJaQmlJ2PCJpmx36o+iEF/Fj5bFiUqKvoYIeHW57XoONrdPC
         qNDpdt57ABFRyuwdJwDOqtMS4CxPDhR7DWc4pTD3L40VOpJktSXy+38q0LlwEGnpDleD
         vMnrmANiGTkXptZPNmGjnyU9r8M//mQzKJ4xg92fIPFQHlfI0rM2vVf5WdZV761dAF39
         3hhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=z98IBG5V6ibPFUjuVwdQQGiM8C71rMo3j31tX2eWYNs=;
        fh=kiHUro88YtAOob67YUjcWzFijI/HNAPmDM1MYQGC83Y=;
        b=cG4vsIWThkxX4emr2V+tPbLnD5Sw1oBu8ZfAdXiAlkUYjNxHT9W5dCxYvKLduhJwWh
         wSQX09UCCbe69qLKHWuaAQlNWyr5j6YjuIrvTaL1HfXpHGTFRCyBFcs4O61mLuMT+357
         VJC7E4ZC9k5Hc6hlaUoTBhJouYye3ZoQ2VQupbif4gl5OeVfatuEhzIJSUrtTOy1KkHV
         pmvqs74k9LKwsSZXgPlV6oPaD4FBCm6zoW6kEZWwkSKq44qCCrrwE787yf3XIVbD2uDT
         MlBx8l6KGRgGSKlrrU+9A1pW5BiSrF4BfFfLSKHq4xRrXAX5XiDWHxNlbxLU3FTb+Nri
         cf3g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793025; x=1798397825; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z98IBG5V6ibPFUjuVwdQQGiM8C71rMo3j31tX2eWYNs=;
        b=Y+hcgFLibg2HfBRl+LuPOEftdmOxG6xQR1iFMRRcnEhdNSZB2wjDrc30scWaDMrLy2
         Cyjxz5F2aQmrTv5xSX7cHiw9+ZPYeqxBpfRKP89fKYf6NGSUQvuCFrW5mAU+XihiMEGG
         ZDdhfVov6Xd0f6TIWOFtc2ixGOBJW17sDF7nVBKer29WjMAcL1Sw0c7ET22FR3nmsSzl
         bQmm28AZT8quO0J0GsudFvYwiLmenQgpz+fF4RBrmmpgQM4s8auRCG1sNgZ7a0amf1FF
         xJO+AC9jtTcC/BRGrFPGoZMFt8KRQNuvJPzrhhrkB1ATXCXKvXnbp/Hu3x4lfKy2hxrB
         XXeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793025; x=1798397825;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z98IBG5V6ibPFUjuVwdQQGiM8C71rMo3j31tX2eWYNs=;
        b=kFIVXQeP9EP/cltX84JLb+OIFoBLQTve3BX3CT/fjj5g2nNmavf30bfbVzwfo3ILv2
         K5V7bKa+WjPLtmKWPGNii+BZAZ3t8eIklYFeNPobFJTQmv79VpvXbEY5fbeJIatF7CGe
         7Fny42QM3wlAwrU9m4UmLwuk07bJ+bLqyp9QtYjAG9t3oW0qu8jlf93q5Cwt1IWSqga6
         NPQIq/li3gdEyTIVkMnChETTPAESPw734ErBmpEQ7ey75SXF2o9iaiHdrQs02sIte/ZZ
         cdqwHjWMfZtNwZS6h0ZworpcuidThSOQBbhjo2lN/CV0CahCOQ+sdAExgXwIOP//ObtU
         GvAQ==
X-Forwarded-Encrypted: i=1; AL+hErHVxkRohuDl3gg0MvZcd3dIgShQTN7ug15vFrSQ1klm7fhs6XxMJNVXunqQIFuIOIrEYqd7vLgROBGt1g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHGdRgDETqWw/IRmR8yiOl9aamXtuZRkjQY0/xBzD6dUnN1B8DC
	SVj6d8QnMfWLHJ3dwHaCzH/gnHIhq5/pw39bDUUs9x9XWWFqXAdFGtyxwlCT4k/wg50Gs1r/x6k
	etRMML9HWXxCwtbCPNBco/Uo7f+bxpak=
X-Gm-Gg: AZFdTZfhnRsBBfMvbOvqAIGXaZeA/JrX1930RxIxQyr8N89ROa7ElY7+CXkMbVo0eDl
	AkNywUGe1ZvYN6HhShsa4SEQOGPVo0xpU5DXQzfFhg99IUi6owdZIqthGNcAhanIRWVDZC1uIt7
	1zeVCp5dvun2AWWjQWxjfC2eZX7Ok3WjdiXPKPKmclcwhNpfDmChgLx9eu6YubAZ8qwyoszXZk3
	ZiB1BBeisOlX3nh2325q/cr/Pc2BnVEovo2pvBeYag7RMj3rvYNzWh7CW6WQjLv1YC0UE7wcJab
	lZJ7AMeRji7RHwx99gfz79m65TBeYn3n31uABYFChew8P88zzC5cdmD4gBkuNolFOqj3g3iwVFw
	21BRWnmtv/cf/rDC+bKInITL95MDsddxrpv3sJpc2xkJ0LnKjFBdLnjR1U7cIfk9e6m6UR6/gOk
	mAziKKMO18nq8g5Zc/EJc/QMbNoHHRfrFejhCIj8EHtxk7mvyy
X-Received: by 2002:a05:690c:7107:b0:8b5:635b:4ec7 with SMTP id
 00721157ae682-8b8e33ed5abmr17999177b3.44.1797793025479; Sun, 20 Dec 2026
 10:57:05 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: naor livne <naorlivne@gmail.com>
Date: Sun, 20 Dec 2026 20:56:54 +0200
X-Gm-Features: Aa3M54pscor3r3c_w6MHgsY1kJrf0GPeRJA48DQeHvHGnntoS9cU0YJBp8I7W18
Message-ID: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
Subject: 
To: dmitry.torokhov@gmail.com, lovekeshsolanki00@gmail.com
Cc: linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

[Resending as plain text; the first copy was rejected by the list.]

Since v7.3 the touchpad on my ThinkPad T490 runs over RMI4/SMBus, and in
that mode tap-to-click misses many short taps. The T490 was switched
from PS/2 to RMI4/SMBus by:

  a961417c5ae7 ("Input: synaptics - add LEN205b entry to
  smbus_pnp_ids for ThinkPad T490")

Loading psmouse with synaptics_intertouch=0 fixes it. I have not
bisected or reverted the commit; I compared the two modes on the same
kernel (7.3.9) by reloading psmouse with that parameter.

Hardware
--------
Laptop:    ThinkPad T490, 20N20009IV (Intel), BIOS N2IET73W (1.51)
Touchpad:  Synaptics TM3471-010, PNP ID LEN205b, board id 3471,
           fw 10.32, fw id 2867793
Kernel:    7.3.9-1-MANJARO (distribution kernel)
Userspace: libinput 1.33.1, KDE Plasma 6.8.4 on Wayland

Measurements
------------
I recorded one run in each mode with "libinput record --with-libinput",
aiming for 20 light, evenly spaced taps per run:

                             RMI4/SMBus      PS/2
  short taps recorded        11              20
  contact time per tap       11-32 ms        56-103 ms
  taps seen as one frame     10 of 11        0 of 20
  libinput clicks            11              20

The table leaves out longer touches (pointer movement and one rest) and,
in the PS/2 run, one extra tap at the end, which also clicked.

In the RMI4 run the taps that did arrive were about 0.8 s apart, with
several gaps of 1.5-2.5 s where evdev reported nothing. I did not count
the taps independently, so "9 missed" is an estimate from the intended
20 and those gaps.

Every short tap that reached evdev became a click, so the loss happens
below libinput. The shorter contact times suggest the pad reports only
the end of a tap, or nothing at all.

Possible cause: doze interval
-----------------------------
Andrew Clunis describes the same symptom on a TM3471-030 (LEN2073,
ThinkPad T14 Gen 2a AMD) over RMI4/SMBus: 6 of 20 quick taps reached
the kernel, each as a single ~15 ms frame. They attribute it to the
firmware's default F01 doze settings, and report 20 of 20 taps after
setting the doze interval to 6, the value they found in Lenovo's Windows
driver for a list of pads:

  https://github.com/orospakr/thinkpad-t14-amd-touchpad
  (patches/0003-Input-synaptics-set-the-RMI4-doze-interval-...)

LEN205b is not in the list in that patch. synaptics_create_intertouch()
does not currently set power_management.doze_interval, so rmi_f01 keeps
the firmware default.

I have not tested that change on the T490, and I have not read the F01
doze registers on this pad, so this is a lead and not a confirmed cause.
Some TM3471-020 pads are reported there to work at the default settings,
so T490s with a different pad may not be affected.

Would setting doze_interval for LEN205b be acceptable? If not, could
LEN205b be dropped from smbus_pnp_ids until this is resolved?

Workaround
----------
Until this is fixed, affected T490 users can go back to the old PS/2
mode, as I have done, by creating /etc/modprobe.d/psmouse.conf with:

  options psmouse synaptics_intertouch=0

and rebooting. This works where psmouse is built as a module; if it is
built in, use psmouse.synaptics_intertouch=0 on the kernel command line.

Kernel log, RMI4/SMBus (default)
--------------------------------
psmouse serio1: synaptics: queried max coordinates: x [..5678], y [..4694]
psmouse serio1: synaptics: queried min coordinates: x [1266..], y [1162..]
psmouse serio1: synaptics: Trying to set up SMBus access
rmi4_smbus 8-002c: registering SMbus-connected sensor
rmi4_f01 rmi4-00.fn01: found RMI device, manufacturer: Synaptics,
product: TM3471-010, fw id: 2867793
rmi4_physical rmi4-00: rmi_read_register_desc: Register 10 has 0 size,
ignoring it
rmi4_physical rmi4-00: rmi_read_register_desc: Failed to parse
register 13 descriptor, ignoring it
input: Synaptics TM3471-010 as
/devices/pci0000:00/0000:00:1f.4/i2c-8/8-002c/rmi4-00/input/input15
serio: RMI4 PS/2 pass-through port at rmi4-00.fn03

Kernel log, PS/2 (psmouse.synaptics_intertouch=0)
-------------------------------------------------
psmouse serio1: synaptics: Touchpad model: 1, fw: 10.32, id: 0x1e2a1,
caps: 0xf00aa3/0x940300/0x12e800/0x500000, board id: 3471, fw id:
2867793
psmouse serio1: synaptics: serio: Synaptics pass-through port at
isa0060/serio1/input0
input: SynPS/2 Synaptics TouchPad as /devices/platform/i8042/serio1/input/input9

The measurements were analysed and this report was drafted with the
help of an AI assistant (Claude). I have manually reviewed all of the
AI's work.

#regzbot introduced: a961417c5ae7

Thanks,
Naor Livne
