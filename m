Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975422;
	b=WP+Tu6hTR/bKLROXs7AdW+YYoJxj/VUUHgo6GKUWpvvnMUB3+KU7iANgoxMv22Lg6sUi
	 Co4sQJImslwYECBZpR4T0Hmz26LP/KqamgWuYJJTMgv1QH/uTmis+fEEZovjhSoYAt8up
	 Vp3+F4s/CCE7mn6PquYrOV9iCxxWWo1IQQCOoauV1EmDVepUGNKPI5MTHfO+mv582LhhP
	 B9Z/HSwsDwDjfne08R48wrSIttX9HztF4kzEwxF3uaYQbMQbBU6vIT8bukQx5rL1gFrkV
	 GkUKMBJSez90ArLce9wylyFKl/YEUJ4ovUNncmYy5bXGSsFcerJoPcBsrj79fSBXJ8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
	b=BmfW+ukJVOpTQ9TPNQFjn7J30JVSB9Qbfk64njuoru0TKrtRn0vxoqxyUNvA6fDJVS14
	 r5L3gmsxSrcluSwFOZVgL3UnaJR8e5w6sdPH99y6cloiojQJIyK9bg3QGf0AE4Izc+9LS
	 vbXBzGossbDnrGPNQlgCktKDembXZwtYQ5wdTpO/K+hXi3Nq4ADWvZb4unL8FZ9u0EMbT
	 CWMFYaoRS4XcwZzmZLK0Y9HLmyhtQ1kqYrIiTOYpITpZWc+AGYXK+QeRc4JpP9cZOwNkY
	 uASWuRfExmynom7/EpapHpTNnY4K9Vv/EgqqGkK6mNSzwLwNOGVVZByNleiPNpI5dmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSiLkIEv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D84D606A335
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 07:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D84D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSiLkIEv
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4b563403c7eso146931fac.1
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 23:50:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975421; cv=none;
        d=google.com; s=arc-20260327;
        b=SW1FvXaH1UhQgY4P4xr3aD+4jDGMvkxIFRdERBpRKYESNCwo19AZhQs7eh4yg7di+B
         wQAGj58+DOlr2HgHkK2YlGs1ycZ1iQGPEKMB5r7vpeNfoexH+KWQ4bIPaMoOx0MQtsv9
         iuDRw6yYWgSRwXj8zL6y6wqR3FUKtFsJJj0oyezJsQ8q0iM+CURjtGklQLqxjalN6RfX
         dlP3S8hZeRMMHNIF7hNDtOvFFQpVOHXUh3Oo4xu2tAfwsywGLyBV7sy0FeN76nGI2Pkq
         K7uyeannAqnXiVBm+O01HOQrDw0HIYyzIibSsl6feXKnyYYh2xZqxQ7UmgTVS+8PYg4r
         ub+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        fh=/REtyOT3sT+BWi4GswnDMmnJV8WKr6lXwZr8SWa8x9k=;
        b=axHDBalVEX0buE1ZHJcTgBM7kiP7sBmWX7YRJxtfUJYgL7VIQmpUxk23NOM8CK3jpt
         FaBUl6Q5IzvgrITbGDQQF0IDoJYWzvgrWnl2jDnhBXAoY5rDXx46bJ1fj7a7qmqMnh/5
         hPWPQUUI3KpAsYOHnD9CoSrgX1ugrd8naPdeUqGXH9PAh+I8nMVsQQPXruBNr8CaI9E1
         0MQoBx2FDC79IaBFWItc2grSGjxP0mdK4q0eSSWXX9a3Bdegrt1H3J+AAJX8j3PFIfXf
         4Bks1OqnEBxiedi1gn2HfnUdQReiMYbetHU0qJEjfxlxGggmZGaWeaCwK/WZJ3hy4Am1
         1qtw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975421; x=1797580221; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        b=QSiLkIEvPdDa61M98hwhRtJwA7vbzIdqWdvBCCdwwVS7egTkAIp36t4aMUyr9xO+PJ
         dPKHNA4pGbmeozJeB8Nwj5a6hbs5yHChLwyOOpZvCvn9qPWtXfFAabO0hlF1wBxmEeop
         W23I1m+jMd3YnsJ8AQmVDiYI/AetKXFEgE+ei1gTSMnzUNy7IXW3vvvgEWaTWDnMRRA0
         LSWvBwM61/Ib/OqCsmQ7MRw2PJStQ7TL96E7jcP3NPyN98Vx75ZSFtWlkHxIJvxEmiTG
         thToWbJAvjsbix2lWOGrpzUGjbib1LqSCBcRRBpINYBecoYt1zKojG1JUNsMgImKhb9U
         u3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975421; x=1797580221;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        b=mNAbb3n48ROS1QXT+cY/LPjg0G2b0wTzU0DoVhQ9SuaBr+rJvVAitbJnWwwjPn5VdK
         QleTqH2v2+UdHno+5XzDM9aAsgWhcpQpdkEKRYcugW6BnYcYxVVJV3nkNDLmAcOZbV1j
         EWc6/rmrcRvIraYxoKnnKEd/t4GHAnQMWr6q6R6Rnss0OFpzhwgEafBdPCij8rB+th53
         vmj/Ghg9vTrbzEwCBBQ3n5PUEth/BB47xY2Pg40lVFJgTSuqwfy2Ucnvcf0YXsRtuXHZ
         ir2zRyMO/120XliUQG/pXYJ/x+fmNqdndFigyGmu2WhdczfcrLvpCyzelXhYMpXHYEK/
         digw==
X-Forwarded-Encrypted: i=1; AL+hErFnAZvYupIv26fhsSnoZfWPwjhT+TPc+safTaYNdqoduXeUBFQezIgOnRGGuai2OqgB+/Wb5bsiUpgQvA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/zWRb6PlLqgjlcXjzzM1RoxpybeFpUq2EmOZv27LaYFJKhhXhR
	2L//7DTfRtjEaOVVrK+ID1h1mFVxnEnKYK+SI8J9al5vGp0+EGjajIoBVlF1AcBRgmposxTfF+P
	mySDQOqIkgdk81MtsRv7ouVWjJkoa/CE=
X-Gm-Gg: AZFdTZf3g05T7/eqlt30dNfhO/yH/ZNyboqrSfb+4eQM9zOxDDGs9ToHiKFoH4jpsLO
	PXEEp5wJt8QSDNHS4a84nTdLQiqdQYL/XD3UwjWkA7n+V5sCTenGx1pu9znwrUGF1D2E4bSSR1q
	vG0jV2h53LbDLEME47QrK9nUGNOsWRAU+xRzKgsYXhxLO7s68uFBedZKPWiczzmCnwVy8XRo8+W
	imG0nL8l++03Llq0cXlTwdrTSPn3tJiRM13rP/VEa0JdwA8JzCu/ktCviEOEaCL/w/8+ju0wdfB
	bEO1OXVp8lS58bu/5yYF9TGQOnWssqAI5RdQGQBdQNKK2Cbn+NaJVs8txADusfC8aH+54eNiXJp
	9x3JMRvg5+6+WJke3oQwc/FgkxsefdZqSmZ/2tFcO0mOl/uINOP8w9pvi
X-Received: by 2002:a05:6871:54b:b0:4fa:7a88:27b2 with SMTP id
 586e51a60fabf-4fac61055d0mr1596544fac.60.1796975421412; Thu, 10 Dec 2026
 23:50:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 02:50:19 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 01:49:38 -0600
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Antoine Leung <leungantoine@gmail.com>
Date: Fri, 11 Dec 2026 02:50:19 -0500
X-Gm-Features: Aa3M54r6bGqjFcBebniNUfRFxi-gfXWAPktXa3Ao6osLA0Yom8P8ebB_6-Bdssg
Message-ID: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
Subject: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on 6.18.67
To: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org
Cc: stable@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

A Sony VAIO Pro 13 (SVP13215PXB) hangs during a cold boot from its
internal SSD with Arch 6.18.67-1-lts. Arch 6.18.65-1-lts cold-boots
on the same machine.

  BIOS          AMI R1021V7 (2013-08-08), x86-64 UEFI
  USB           0000:00:14.0 Intel 8 Series xHCI [8086:9c31] rev 04
  Subsystem     Sony [104d:90b6]

Both LTS boot entries used systemd-boot, separate kernel and initramfs
images, and the same kernel arguments. Both initramfs images were built
without the mkinitcpio kms hook. The trace arguments were

  ignore_loglevel efi=debug earlycon=efifb initcall_debug keep_bootcon

On 6.18.67 the screen stopped at these lines, before mounting root.

  [23.147164] calling  pci_apply_final_quirks+0x0/0x140 @ 1
  [23.167759] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7a0 @ 1

On 6.18.65 the saved kernel log shows the same PCI fixup returning and
xHCI registering its buses. The machine then reaches login.

  [53.059351] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7f0 @ 1
  [53.060053] initcall pci_apply_final_quirks+0x0/0x140 returned 0
after 103361 usecs
  [53.072092] xhci_hcd 0000:00:14.0: new USB bus registered, assigned
bus number 2

Arch 7.3.8-arch1-1 also hangs with separate kernel and initramfs files.
Arch 7.3.6-arch1-2 boots the same SSD. The trace above is from LTS.

The suspect is upstream commit 555040535119 ("usb: pci-quirks: always
assert xHCI OS ownership"), backported to 6.18.66 as fc92d5c22a91 and
7.3.7 as 2d181665cbb9. The evidence so far is from the released Arch
kernels. A single-commit revert would help confirm the cause.

#regzbot introduced: v6.18.65..v6.18.67

Thanks,
Antoine
