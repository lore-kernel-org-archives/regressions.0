Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798734341;
	b=ye+k5jgP0+YeV+FLblYtcPoP/JZ9CMFPCOlSn6eaqE82ZYfepe/AENVgg3JbRbxtrIYq
	 VQddkE2/uWjRW4QtgIIKWVTbsJRiK2zckIoDOp6eDU6YLD5Pukg2KgGnpZSbPGA9dqstY
	 7hI+dBCKpRoD91juxytQ1YkhKHkymW+PPKxb80zN4EF5qH0tllopOdMjV2WMwRO6T74Ew
	 Lq30bhljmlzjXcytmmdQhaCPzQmoBoX7cOJ5L5vpb2xnhjbGqkXLaz/SXU30pNjJXWsCQ
	 a/gNipCH55WpGNpwiMtqlixxRiXr0CsMYy96w6M5y0rywsg2jNbkebWJfC0nx0JPvog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
	b=M8ahpXjp1dHZihyjBBqw6WnvABufIrQyf24jRq1NT9WKM+7KfIgrp74T6GakG7vX9Sw6
	 Ho2jizJqoXJXyzUiIzHRbgElO+a4hZpS/tmlISvp74H2+6bOqkLHUmCpxQNWs32Prf5SI
	 BxzIDC5i8hspoX8BAjqPyZoBBv6pebOMmT2pvctSxfYrvGXnW1i0pkqfXyMgFSt2YqQGX
	 x9X+h34wuF0xxcQDab/P6OfCaOQubG/RmSz/E+qQUr7YlQt6t8TeZ07aELn2hEerpigBO
	 +L+mtnuVv0rOX3CRiV9bY676CIXRSEuFE1J4Ztu9rot/ttRvVk6IfXKQJMsT6GIENlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIjEQ77+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F38606A695
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 16:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F38606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIjEQ77+
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-5848dfa446cso4621390b6e.0
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 08:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798734340; cv=none;
        d=google.com; s=arc-20260327;
        b=IBAuJqUTdFjAWOIjjQngO/XY09PHhe7/Ga/F8P3mRzn26dIVp1U+bN01wPCenwKYdr
         xDP+cvf1OCtCEO3T89plypBRM/Vip9IzwI2w0KHvexeqJdv2cUe/HQ6MC66vEyTqHtY2
         a9ybX8JOYkVb6uM4E5+hD0hwKQe+26qjbwMrpxnsbYBYLaY+Vw1QYJLrIzdXx6+dBoCc
         7lybyHRRd34oiwFfkNPz41cM550KLD0FAu+IBt2Bh1hc5Ablfu7DDltgrqtXoTHqD91F
         pH2qOO1PLYVtzONCAa/bNbtHwTyTFFuf0Qcf9c0a33Vunnui2QGXCz5/EmQuOnsEkt27
         Xw6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        fh=DDXB46MLNAcZ/UD4skfO2yhUPp0ZEVaerPnU9kWbuzg=;
        b=bM7B++ZY7+OraE/2w0SFZpxaJOZ4fltInWl3EJJ2nQJYAcR3fRNG7XeIABc8Cnwsdx
         N1rHhs9Wcf5H4vOEiR9Cl7AVv1vZ72VLTFVswkBn8A02BL8Z/Q+jZLGliLLCNFJrpRP1
         EbV55s4Ygvqc/vFbJdx8kQCI1sZYS1zRGvdc0dsAMiizEoWpajrMQLo37TlFJ+sm1o1v
         FYFSHIApGaoqq4Wg09g9ck2EeOH55E7HSepHjNk10qINAamAqa4t+xHWHejn91DhVtkJ
         R8ZEHgeYRRRmmF/+j8acnbuSQfUxVhdDHc2W+bqoptXH6raTIxTLz2kywZr13Nv1N1BC
         ygPw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734340; x=1799339140; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        b=lIjEQ77+3QiOVLDVnWdf4yXSHFZYpsRcCyIKc62HAzRnLGcZ00EgU5IcY8q3Vv/pCt
         hYRZ/MtKfqD8JWFIsNMJO7SfrYfX2uQEPytKauzrmWoh9VUpBQZMwc6nhhYV8hyp8zmI
         PWLxwDF/+X1x20Nv5DdbgUxABQVsZ8jGYJGBUrk1+iIXSOhDfdXU/gNnEy+KUd15uNbd
         u9wbiEBIsfXHIC1MYuzfErO7prhuMKjQX+lw2USnfOzo3HDcrsx0wiemtYkiy42XNo1f
         XYmlAZG7QwbMhqXjDCHnOO5sQynT+vnEw8pKkE1ugrc+OPc6wq9JSaxLaLHC5pCwFBxj
         YHag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734340; x=1799339140;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gQY2iyMn9dqNxIw/1UJ6DyoqLJck5QDEzavKfsaCBdE=;
        b=v/N4cumQWVcVAGhvMSE+m6ILhhhqcAW0THx6SVaFJ7LDjSHF4PnR/yUx9fBxaOLr0m
         fgcwu8vUwZrex/J8eaa7L4XDnG0+ybwJsZoMF1uebjbD8mstdx8+0a8U8UIPbBvIz3Ap
         LiMTyVPNeBOF3knq355qi03IB9tgDR1/w+J8fwztTmM2ab2LJ46O0pwH4F8qsh0wf8Ck
         htFXW/3Uc9NqUzQxO4z2VJYJwYvDVLNIg/lC4dUBMjMo2xaszLZkTEJBPiWU6ndN0+tB
         DNlYvifwsdfwhSWViRpELE//rZbXukrVQp0DcPY6tQKdRl6iovTEXBNR+xMUNEFxJ2vx
         Pmew==
X-Forwarded-Encrypted: i=1; AL+hErH5YLeN/GFstOF+IvGfghm0ygrJ9bDZP5pASIpC3879PJSzQW5PnYB0F4WrxPzyLr/FveF7gRLOsQyesg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEl8U704zIz+QmM6gXl01/T1vDd5KH/rI7m3biN/aWGcpd68LRd
	Cyel6TK/OAmaQgT6ofak7JMGp5lmgJqob30FBCZFS0qVW8ar94Qm5ewz/MXrmg9vMIFD03+bDg0
	H19AMSEyGRlwyfwi+qdmie/U4Fth8ITw=
X-Gm-Gg: AZFdTZfLE8Psc4CMc7NWzII2X3aFQcH5OVUmMu/JEmofRM0gktPfH18yH0TjA1X7Z+R
	6l2hwLEEsfBc+l1Na0aHLICTIwTGWVA7MvrY4glNIZ2xZRdwcjVys3qd7azF+IB276Q7LQ1cnmt
	xFDrz5g00nMw4SA/UNFp7gxJ5jWg3FFyinl6H+I/XYohJ8jDOmRUkG0jt2qSPC214UcmMulqZWI
	1+OYrcFzHG1Zv/z+UduLMMnt8cx7QkdsiYLmYN5EGXX0tptXkBf+6fWEdJdglRt7PMZUviUaai1
	ud0OBFE8NET2u0av3aiB3qf3FbuP8eCNTiGNHSH5yKfSWOPbGFKfHtyzuSnBOOqihtb+JKGz5A0
	lP467fiRLZMXugnQsHFUkFLXh1jcMtnJGnkG+sqDRVT06JV3rYX5Jeun5Jf74rFGWP9d1pDqnS5
	5cPKmx2yMqCks=
X-Received: by 2002:a05:6808:5088:b0:580:42d4:cd12 with SMTP id
 5614622812f47-5899c7baec9mr27604953b6e.15.1798734339889; Thu, 31 Dec 2026
 08:25:39 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
 <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
 <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
 <CAJ9Dr-ROp9Dpy44==wvMUgaAOkBRSthNWpr7Q8UuHCNpFAP-Ow@mail.gmail.com> <d765801d-6872-4f86-bfc4-cedab297164f@linux.intel.com>
In-Reply-To: <d765801d-6872-4f86-bfc4-cedab297164f@linux.intel.com>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Thu, 31 Dec 2026 17:25:28 +0100
X-Gm-Features: Aa3M54pcLg7xNfvpkiQv-Rb8EKxo8MdD14YKN26fpOez_9Lqb9fc-gJlgeNjYOM
Message-ID: <CAJ9Dr-SEvjwG_Jym4b_5_G5hd8AQBdie9tiW2hBmiXtdarDR8w@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: mathias.nyman@linux.intel.com
Cc: gregkh@linuxfoundation.org, ben@decadent.org.uk, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mathias,

thanks, your questions led to a much clearer picture. In short: the
hang follows the internal Intel hub (8087:07e6) on the EHCI
controller. When that hub is enumerated the machine hangs on reboot,
when it is not enumerated it reboots fine. The quirk does not help.
Not registering the ehci-pci driver does.

Bus numbers change between boots here, so below I use the PCI
addresses: xHCI is 00:14.0, EHCI is 00:1d.0.

1) lsusb -t in the two cases

Ubuntu 6.8.0-147, CONFIG_USB_XHCI_PCI=m (reboots fine):

/: Bus 001.Port 001: Dev 001, Class=root_hub, Driver=ehci-pci/8p, 480M
/: Bus 002.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/6p, 480M
|__ Port 002: Dev 002, If 0, Class=Vendor Specific Class, Driver=rt2800usb, 480M
|__ Port 004: Dev 003, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 003.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/1p, 5000M

Ubuntu 7.0.0-48, CONFIG_USB_XHCI_PCI=y (hangs):

/: Bus 001.Port 001: Dev 001, Class=root_hub, Driver=ehci-pci/8p, 480M
|__ Port 001: Dev 002, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 002.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/6p, 480M
|__ Port 002: Dev 002, If 0, Class=Vendor Specific Class, Driver=rt2800usb, 480M
|__ Port 004: Dev 003, If 0, Class=Hub, Driver=hub/4p, 480M
/: Bus 003.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/1p, 5000M

The Wi-Fi card and the Genesys hub are on xHCI in both cases. The
difference is the hub on EHCI port 1, which is 8087:07e6. On 6.8 it is
missing, and the log shows this instead:

ehci-pci 0000:00:1d.0: port 1 reset error -110

EHCI is always bus 1 on 6.8. On 7.0.0-48 it varies: I have seen it as
bus 1, 2 and 3 with the same kernel. I have seen hangs with all three
(with bus 2 on this kernel, only one of the runtime hangs described in
point 4), so the bus order alone does not explain it.

2) xhci_hcd.quirks=0x2000

It does not help: 2 reboots out of 2 from 7.0.0-48 hung. The parameter
was active, the quirks value in the log changed from 0x9810 to 0xb810.

3) initcall_debug

I booted 7.0.0-48 with initcall_debug and ignore_loglevel and the
reboot hung as usual, but I have no serial console on this machine at
the moment, so I could not capture the last messages. For that reboot
I had also loaded a crash kernel and set hardlockup_panic and
softlockup_panic, but I saw no sign that it started.

4) The hub

I went through all the boots since Dec 17 that still have kernel logs
(64, several kernels, including the ones from the bisection), and
checked whether 8087:07e6 was enumerated:

not enumerated: 45 boots, 45 rebooted fine
enumerated: 19 boots, 19 ended in a hang (16 on reboot, 3 at runtime)

The 45 include the 3 boots without the EHCI driver from point 5.

The three hangs at runtime were all on 7.0.0-48, and each one froze
the machine immediately:
- unbinding ehci-pci from 00:1d.0 (the test of Dec 20)
- writing 1 to the "disable" attribute of the EHCI root hub port 1
- writing 1 to the "remove" attribute of the 8087:07e6 device

So a reboot is not needed to trigger it. Before the "remove" test both
the hub and the EHCI root hub were runtime suspended, so I cannot tell
whether it is the resume, the disconnect or the port disable that
hangs.

This also explains the hang of Dec 27 on 6.8, and I have to correct
what I wrote about the uptime. On Dec 20 I had unbound and rebound
ehci-pci on that boot as a test. After the rebind the hub was
enumerated, and it stayed there until the reboot that hung. Today the
same kernel rebooted fine after 105 hours, without the hub. It also
explains why the unbind itself worked on 6.8: the hub was not
enumerated at that point.

5) Without the EHCI driver

With initcall_blacklist=ehci_pci_init on the same 7.0.0-48 kernel, 3
reboots out of 3 worked, each in less than a minute. The Wi-Fi card
and the Genesys hub are still enumerated, as they are on xHCI.

One more detail from the logs: on 6.8 the failed resets of EHCI port 1
come before the xHCI controller is registered, while in the 7.0.0-48
boots I checked the hub is enumerated after that. So my guess is that
the port 1 reset fails when it runs before xhci-pci has started the
xHCI controller, and succeeds afterwards. I have not verified this.

Is there a debug patch you would like me to try, for example around
the port handling in ehci-hcd? I can test it on this machine.

Thanks,
Giovanni
