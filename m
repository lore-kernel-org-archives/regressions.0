Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285484;
	b=nWbp2kbElVtFzzuOxk6zBuso8cucb2QmBkxlJy032tDdckn0Xom/PL0lOjAJfYlSwCnm
	 GLXLcmhd0/LjbbX2fETm0ttqK4lChvtSxLpx0lI53LAUQvYddF5Hff8lF5t6ji0cMwuzq
	 3B+iXjUzXy+IkjlONmDa7CkzJbJ2bY7Ps73lPTyHar7oxVyq01NbZ8xodZkYrPL7eKrIy
	 3W9N0O56Afd4toc5UpRl7n1GAqHvdwM71g/Ek/5wQ8e8xF7A+43zKOMiuHlxhU6cpmDnT
	 a7FEuQf5ZVmyb4ohLJU68E4DH5w+WU6YpF7qlwTT9VKMIxx2RA56gVM4Wb5knlK0wVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
	b=ztp7kOJsyaLIYph2bi1xrPb8VSCYcnAJ/a3oJYsJ5R31wBBA3D2JBNVtOmTopDj1rlID
	 OjVpGUm6a6CfoooUjWV09lloRxl6zSWwbM9mgpGBWVHDfBiMKCcIqt2jF8jEQrRU2wMIs
	 bkZELQu5n0O4HkM2HSWZt3plll+Kyib/Gu9llF+IdTjVJVNiy/JP8RJ7bd/L5bwa+od4Y
	 e6k0Vi8EyJtyVNtM8IV0XVZSKkbYEpwkjD4nsavYwV7/xSRFHaSYFI5zhuoUeTWM1mUau
	 K6N6olUcexOVpIZPzYa4uluJGkpMr+xqCYJ1hZEP5yH5vHVLSM4DSzdRrZQQZPn5RZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAcH2+8i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A736C606A320
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 11:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A736C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAcH2+8i
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-58041c193fcso1541418b6e.2
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 03:44:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798285482; cv=none;
        d=google.com; s=arc-20260327;
        b=JR1BZSAFFPc/szhTt8XUVv2n9MquCDY2976tFwPIVxXnaZV2VOub7poxNBbvz0zcg5
         bDleUk5v8iLlFsArGXC7VKGxsrek9ESLwSxjbE79OYCuVFI4bdSrIHcHWJVUTrFXahw+
         1NLw4IFTXjzWpyggTp4SJwbfIZOKt/i8sM0LQL4qlw8L29f1dQ04K5RiDsUuEu8B8ez7
         dGlqBcGqO2T9iPdg1NCfWUaaV9xyQ8Jxq8ONRw6uLRzatGy2thF29XSY459WMINoE2LY
         faCoaJ1wl0ufyBqVgif2nxCLWjhPfCsBHSjnPi5yuwmarSCHn3cuobVtnLQrg6hd3e6j
         ZAyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        fh=KwKdcjq9j+UYXejW6eYsDaXZoBsTzG10C7+JGsfBbzw=;
        b=RTbfBWG+O9/p/RBk8/aYgeYhHFNmclZuDkw7oG9oygbg6Hfwy+dYmr6igbJR0Rz97u
         lvIaVrq68rpx3xgw2rIJs7ZAUttMyj4pzTBvO34Novhhz7HQlyyGQK2Ihxf3ZwCaE1ac
         fo83UsNF4InAODyFzJc7CwIEVnxXCjtxJ1+KCIKrhyrA9yqqenGmFV1mKgtBkG7Ufan6
         155b+8UwD7WakfeZk3ANpuBz/qKYBzKFQfVw9ySOKqmu2BsYJ5HIpry7e/3FFIObN0G0
         C9dNCLbTa/hhLsGyBOEpqIdy8ggS2Z2Hymq5FxN7tljqSrB0P7PpBWDbCKI6jJAMaM2J
         IvJA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798285482; x=1798890282; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        b=qAcH2+8i68LQTxsvcghGT6VBr2Z0cl3qTY66Ut2CyOObVNmv9h8A1CbUeimfmoo5+y
         T/i7yGazjaVic8lf+sD7RF7Pw6dEkvQVNuLSGGmd4mSGpEglVJjCZ/3XxxgUJhjP0+Uk
         d+e1KbuyseBn43W5r8GBE2pSlse3Bw+S4njduM7eJTGTnXS70huCrQyvnl7+7qXH0UtI
         jcWfHpgJfqNIBXCO6MtJ46m0/P6OerXkgT+U72nnlAU54QVShFjzefgXs8iLesl/iFRc
         g8frtOAMvVYecIj6dZlHL+S0gR1ML5gaEqDTbDVx2F6Hoyw3LVpPtOIpcil2wP/TlqGG
         Jhpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285482; x=1798890282;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/sPXZSZ/XXJnFUJ6KPP0UXf2N6PkD7hYN+mdgeAFCRg=;
        b=GHhdn/4SpcW0eCHZZwvRKhGlA1atl3dpm7F5sCZ64m57nzemDrAWePrld3mySmOb/u
         6y92gjAj+4kpeGGM1oaMWp+7w5V4nY+pRqEg52qoimcEzNMvjRqkwo0u5f6n107Wi5RK
         ybbZ2WhIIWiWzx4//1//onfI2taRcmaFCmykAKCArTXrEqgjVU9RUeQtMUTq8hUh249n
         PyywhoZf4SeEu4IY1FSGcTTqh5o/cj95SmGDamfgYNSDbG4HjKatNF+b4rQDXmI2YFFN
         DxCogZmBWzIcWUm3CWJeLX3Deg31E7umEiu2X74asi5CdwKauAsbWq8bYbh9HS6esDy4
         PiIQ==
X-Forwarded-Encrypted: i=1; AL+hErHuY2t0N/jQI3uWFQHDijHBE3Nr0ydAOrvefuj+URPNVkiHwbFXHfeFZgtul4S8rUpfPi/r8Rx872c0wg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHDIdNDFwNIXZjYOsH9u2Y49cLc2nZz+pa8Ujld9tFJNtjm4/on
	rvP476xf2kMaXRWYMy2dZUNQWjR5uDmsSO7elNVgYC8ZFduhqqer94i3GqGC401ZWZnVnI8xqTI
	8y9Y/xBwpeqol/OqaeLrr7QOmEWjTSck=
X-Gm-Gg: AZFdTZdKxSI9DqsAc1eSHE0cUe1IvBIyb7V9uFRrszaMsdmN4UI1tbbagRvByj5ArYa
	xDjv4MQTq+bC5UTy5v0vaBJavj5dw+kkFGnFk9O2AIpyuQzCEQaFb5MjXfMxAqETg/RBkWtDrp6
	83uqwOmfXzD9hg7mYcp8LprGVin8Y494zAqQYqJUv0JCqR9xIniG1+wqKqt4k75haHCrt9CZH6t
	ZEpyoRpL/D7+bS8AcpMzHLBiHFPk04WPr9KcOxyn9TlsXEEfRdEjpf+8V0szKwvTQVyfDo1gK1d
	6igjIKPlXFisLLulMTOWqQvXGBZKHO4CEETbtRdxLCAnnQBEt4c1XIQ7YKpGMrg/vFxikLENG/Y
	KXLxD02hQdwsauUg+hXJqRXbMk+J7dlxer83GffJ2z05LBkuYSYXHR6dY
X-Received: by 2002:a05:6808:3c4d:b0:586:e203:66b8 with SMTP id
 5614622812f47-5899d9d1d90mr11674586b6e.37.1798285482531; Sat, 26 Dec 2026
 03:44:42 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?SmVzw7pzIFJvZHLDrWd1ZXogR29uesOhbGV6LUN1YWRyb3M=?= <jesus.rguezglezcuadros@gmail.com>
Date: Sat, 26 Dec 2026 12:44:31 +0100
X-Gm-Features: Aa3M54rxFCry0mi_mEUtuIMHgD7PFjEuQmOMq-Ackl0RDDaKqN5HR9LGYyaHQUo
Message-ID: <CALLhKK=PUxo4ByfM4f+C2HHdcP2qJLKZsiDPzjx0kRPSTjpGmg@mail.gmail.com>
Subject: [REGRESSION] platform/x86: lg-laptop: KEY_UNKNOWN on Caps Lock LED
 changes since native ACPI events
To: W_Armin@gmx.de, matan@svgalib.org
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Since Linux 7.3, lg-laptop reports KEY_UNKNOWN each time the Caps Lock LED
changes on LG gram laptops, which makes the LED flicker and end up off.

The firmware sends an event when the keyboard lock LEDs change. The driver
has no keymap entry for it, so userspace gets a stray KEY_UNKNOWN press
from "LG WMI hotkeys". On Hyprland this starts a loop: the compositor
switches to that "keyboard", whose Caps Lock is off, and clears the LED
again. Caps Lock stays active, but the LED says it is off. On another LG
gram the same events also break Korean input while Caps Lock is on [1].

This looks like the same root cause as the Super key problem fixed by
9e60bf3fb734 ("platform/x86: lg-laptop: Fix input of super key"). That fix
does not cover these scancodes, and mainline as of a79543c10b20 has no
entry for them.

Hardware: LG gram 14Z90P-G.AA89B (2021), BIOS T2ZF0360, x86_64
Distribution: Omarchy (Arch Linux based)
Kernel: 7.3.10-6-omarchy, gcc 16.2.1
Driver: also reproduced with lg-laptop.c from mainline a79543c10b20,
built as a module for that kernel

How to reproduce:

1. Run evtest on the "LG WMI hotkeys" device.
2. Press Caps Lock twice.

Result with the mainline driver (only the scancode and key press lines,
Num Lock was on):

Caps Lock on:
type 4 (EV_MSC), code 4 (MSC_SCAN), value d000006
type 1 (EV_KEY), code 240 (KEY_UNKNOWN), value 1

Caps Lock off:
type 4 (EV_MSC), code 4 (MSC_SCAN), value d000002
type 1 (EV_KEY), code 240 (KEY_UNKNOWN), value 1

Expected: no key event, because no hotkey was pressed.

The owner of an LG gram 14ZD90R (BIOS R0ZH0330) sees the same two
scancodes. According to the ACPI tables of that machine, the event is
0xd000000 plus a 3-bit LED state, so 0xd000000 to 0xd000007 are possible
[1]. Only 0xd000002 and 0xd000006 have been seen so far.

Why I think it is a regression: up to 7.2, wmi_notify() reported an event
only if the keymap had a KE_KEY entry for it, so unknown codes were
dropped. Since ad873d634095 ("platform/x86: lg-laptop: Add support for
native ACPI events") the driver calls sparse_keymap_report_event(), which
sends KEY_UNKNOWN for unknown codes. This comes from reading the code. I
have not bisected it or tested 7.2 on this machine.

Possible fix: ignore the eight codes in wmi_keymap, like the Super key
codes:

/* Lock LEDs changed, low 3 bits are the new LED state */
{ KE_IGNORE, 0xd000000, { KEY_UNKNOWN }},
... same for 0xd000001 to 0xd000007

I tested this on top of the same mainline driver: Caps Lock no longer
produces any event on "LG WMI hotkeys", and the touchpad toggle key still
sends KEY_F21.

Limits of this report: only the driver was from mainline. The kernel is a
distribution kernel, not a vanilla one, and it was tainted by the
VirtualBox modules.

I can test patches on this laptop and send dmesg or the kernel config if
they help.

I used an AI assistant (Claude Opus 5.6 in Claude Code) to analyse the
driver, prepare the possible fix and write this report. I recorded the
evtest output myself with real key presses.

[1] https://www.google.com/url?q=https://github.com/omacom/omarchy/issues/22824&source=gmail&ust=1798371771759000&sa=E

#regzbot introduced: ad873d634095

Thanks,
Jesus Rodriguez (GitHub: 5d0tal1gat0r)
