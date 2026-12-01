Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151101;
	b=y7ubYgCWVg3c+HWnKuIQhi/w9feZHq7x02FhXHdhPG+jSTidQDJkDb6n8wgVKx+2FpbJ
	 YDW/l771XzqNQd5xPyTf122yCtg/zk/Dyz+ZELgFtQfLoaBdwXyLOD7MgKHYEHqR5Mt5Z
	 fF8d7VrVXyf5Znab12UEJi+TRFvC9KFCbCStI6xtv8hbyZHPiDtl8K+5j6ULwvskg6h6/
	 2K11VJq+7qo4ylbUPnKnUDlmvk7CmX+Xn5f6sFZKqDjV/bvg8JKVl1NBHAiyoTYdVgs6D
	 06zB4WN0tC3Sy+T0IEuQN6hAXMoYmTFb54O4hBwsy5c5uzgSs3hR3vTOjDSNRHDpMbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
	b=pUySLCTPkOBLW+N8SXCC0HdNhoW+0eLuRTAC5UP7lMlTu18vfLvsBg7hxaoFWVjubWDq
	 Ehw5S7RUm3ee0Q94zWSMpukxcjEelGUbpiBgCFJALExKCT9sUiydsgvnjsKbF2l/oHy23
	 7dnNn3Gsuef866vKMDucidfBykrFf84xndmD0YjzfKwMHSO104TbQEu5vyyj3PUSEnM9q
	 st9Q5ySZBMJhH2YgJ8609294lkgGGjWiCxUdMvCx9smswNZ8YkuBS6/CFGs5QD009pEMb
	 5Z/5amofGzNi9k/qnDOs2GRWldMaxSNq0/C/Wu3IunvfTFIk0Et6/dU13ypZ/eBj/ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liGHXLgU;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F13E606A332
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 18:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F13E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liGHXLgU
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03f3631b2so60379115ad.2
        for <regressions@lists.linux.dev>; Tue, 01 Dec 2026 10:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151100; x=1796755900; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
        b=liGHXLgU5oacz1k3UASdZxD8KrScD0LRlnTQfcBkTt1P5GCACbBHQ3QIK5MVKYs6dF
         +M07SbY+4smDyQuDUKievF7OYiH4cN9PF34h2SODVu/O/DQb9ZYA9UKV+MTQoXgybGIw
         87damqRpOOaet9ytAsvYoWQP0WiCBax11iaU6ANJ4S13BKW3TPHpeCeP6Y+k4t08+GRJ
         mQ+/gL86njLr8L1Yq18zrnShVNRFmpCHhEhrFMS/PLKNjeOOqB/4RiG8FFhaCcaJVLZV
         5LLfeIRpfh+YX9YAwhwqMP6Dq0/KtIeB4/1Hjxc66Clc9tVVAkNuIp6C9H4Pbc3SaS/6
         +Pxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151100; x=1796755900;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A0uvOd9HOMz8jd0Yd46AL0QwegyCg5h+j/fs7hNHxt4=;
        b=FyCPrX6XeBFW1eF/XrMUMTpfxP5NnCTwR7peW3f/NBm1zt6Ny48NFZAW+9sDeAvAxg
         Dwps72dUmhvdGUTDK2WgUlb0c/XvUZvTtOqUBsOnrFAnJ2Oi4cyd2IQcrCrevYy8T+si
         9fXHY11jsxrsTjqQplUoZNRZcxd/Ic/JeHiJl/f7wSilnCbKxiaWOVreUe7rJs88y5On
         991SuTXGhI1XQgPR/UVKawBMiSNSFm3C3oX/v1KMlUxgVQtLrjULzODLDxXZ0Ew3ovO6
         57tm/KJyQ6UHv9mJqv9tUv7fBjROCv30gaIJ431Mf89YzcQhIrLR0xuRoxxufm0vaZM7
         6Oxg==
X-Forwarded-Encrypted: i=1; AL+hErEcDAggwdtrp+zr0iu9usINylBmWhjUK/SCmQoL0ddOsN3GHGWYMO/98RJWLQ7jX2JycTcZy96xr4+H9Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/6u5NYkZNkd4Gxkb7YxR1oVQV8iDtU5KFNVr6ybqVNcJDvjR8o
	E2Wq6K8P2iELg6ByOzLLBr3r3AhoVr1DjFK+XQd51+yc3nc4NQg8XFtc
X-Gm-Gg: AZFdTZdznvYlQOhNyAIoZdYUOmUCpT+nCQH6Tx+HbMc70siYnADMn4zFRWdquuAZZgT
	04eVSOtK0IEs944R4Ur24DhhTQt7kpRlIVXTQlx/hmABwweebSjg4gfJGySyWWKtQmMRP42Iian
	5HSfJG/juzp42XFU3gQEZ+NVt/J+CVpg++LPJD6ydf9xICL9Mz1+aJKn+iG9e/ACJGfR322JvxF
	9ufsZTzeZYsVf48yHyPNhxoExlSnT/T2BbbPxEVCvw72QDQ70qzEh/PANOvnDT7OT8O1eucllq0
	r5VxDjLWicr7H579V1sDuY4WOnpmKrsEyPbJeKTfYgTGvqdUvwCjmQvjS+UIDlLsDa0kKQofsDI
	Tzeh7MD9DzDHvBXTSZeyF41zjvyFuxOHMlTepy+MNPqTCgU/9JM8/nUWPyWMAmilED3b7I1iCOv
	iaN1ujF3qjbx+nS/oBNUZUtZjZxjkhzcqI0+2xGX6GJvP+pB8zE/Umt3LqpXmHBqxkz/hsv8RkA
	1LcrGc1Ik4JMEP9T4+c/uWh7oqXb8Qi525dueR460+MRLJ/dKLdw/7uLAuSmJW+ZBDFn1S+j+Qk
	wZiJMe1v40ju5JZVhsg+5sDUenf8YgAK/tshrA==
X-Received: by 2002:a17:903:1c9:b0:2e2:e0f8:e57c with SMTP id d9443c01a7336-2f114345b77mr150313525ad.70.1796151099646;
        Tue, 01 Dec 2026 10:51:39 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm185558515ad.59.2026.12.01.10.51.37
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 10:51:39 -0800 (PST)
Date: Tue, 1 Dec 2026 19:51:39 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Flavio Giacchetti <flv.giacchetti@gmail.com>
Cc: tiwai@suse.de, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org,
 regressions@lists.linux.dev, regressions@leemhuis.info, oneukum@suse.com,
 perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
Message-ID: <20261201195139.2f68b98f.michal.pecio@gmail.com>
In-Reply-To: <CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
	<87mrqpz4bu.wl-tiwai@suse.de>
	<20261201133002.3ca8e13a.michal.pecio@gmail.com>
	<87fqwhyx2x.wl-tiwai@suse.de>
	<CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 1 Dec 2026 18:13:50 +0100, Flavio Giacchetti wrote:
> Hi Takashi, Michal, Thorsten,
> 
> I ran the upstream tests I promised, using the physical X3 in QEMU USB
> passthrough on the same Intel xHCI host. I tested 7.3.3, 7.3.4 and
> 7.4-rc5 in the guest. The host was still running Fedora 7.3.6.
> 
> The X3 kept the same USB ID (041e:3264) and enumerated at 480 Mb/s,
> but presented configuration descriptors with two different total
> lengths. With the 1245-byte descriptor, all three guest kernels
> registered the card without quirks. With the 893-byte descriptor,
> enumeration alone succeeded, but stock 7.3.3 and 7.4-rc5 both failed
> during the ALSA probe. I did not capture a descriptor-matched 893-byte
> run on 7.3.4 in this tracing series.

Could you post 'lsusb -v' for each configuration descriptor?
Do you see these different descriptors on the host?

Would you still see different descriptors on he host or guest, if the
host is running a known good kernel like Fedora 7.3.3?

What happens if you run the good kernel in the VM with the whole xHCI
controller passed through, not one device?

This could possibly be a bug in the host's USB stack, though I have no
idea how any USB commit from v7.3.3..v7.3.4 could cause it.

> The host's "Event dma ... not part of TD" warning appeared later,
> when the device disconnected again under a new USB address.

That *is* a bug in the host's USB stack, but it shouldn't be a v7.3.4
regression - more likely it's related to known v7.3 problems. Though
please post whatever logs you have showing this.

Regards,
Michal
