Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623795;
	b=vqXWtEusWe4ydtNtDUdiADYzJp1gY9mouHV3/AV79ZYKy58AZcreHddl+Hr0L9qkgu5t
	 m2ZOuNneVZkXOP2hLNTmLfNNBU8KfMI9OYIus7/LSwEcoZnKiKkhY53qbnPjwxPJ2FOj5
	 Qi0KJKI08E0mUQvvu9z9Y5lpVbXjNHn4rpTKgRMLqXSEJ75Yq0TEjAbSKvYyKy8V+HpQk
	 /p8Ut7nD3g7tt1LhFdWFieR0Qcp7ColdmmdwlpRna2tZ+jjGRmqrJtj2sHw+em+noKqEu
	 Pxjc5bqVM8lFjnjSOwgOaAvYSiSNlIGsZ0hSTHvwAyS4LJ9Hh0JW5qTVWc43HGAgHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
	b=rTkGQ40ppWY5Lgifp1ziMn/EoW/iPjG1NpAgj0GLABU2byTUeUt43HcfrROD70gUNFYi
	 916jxd89YHE1itJwLZkoV6859mjldoh/QjrC58rvly+GulVxEFVCatGuChTRz2TT0/TTl
	 0tKX6CHPF1RXd+WoPQ6sjZh0SXltAXq/dalDFYwihZgiqEsPAKytU6lDwRsTPFPDMl0Zx
	 ptNM+VFFuSABErQMBc2/ejDgHn3AksHSm6AGir0KhPqkupmB6RGS5FDOFCtE6Sq3B7sdd
	 B99sn4HTLKSc7oM07RIAW5MwTt3+YiB3OUyIOusOfvarBjZmEKO38TP+PDc2fHZhTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7iMMrW3;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B65606A32F
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 19:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B65606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7iMMrW3
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so2985442eec.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 11:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623794; x=1798228594; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
        b=F7iMMrW3slPSbdRavV79Xj3gDt+jVfHO76fkS48eOSE0vaHQRSXoASv0AxZy0erW27
         a2Clt1p2I5cxXM0X/Wz5vyo3/LFceMY6vebpKX8/zCgr3uc/pEDdFsFAwer3w6E9q3zz
         18VjG32Q/crS078/RgD9hWu/c0rCTY7LRbVDBFm3aspcPT61IX3LlSCp637xJ4MdLUZj
         LlggJmaEZnWLiOTl3b5NVZIONAv4SuTkdJefZLTP9L1LqSL1baGriMNun8gWlV5iQnyp
         ZMp3IOmFNBEpeXkFRuFn51De6CWkQUKBLWBTnWMvphi1k6e4jKrCzsQZNLb4Ij65bh7g
         4NPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623794; x=1798228594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
        b=al5aHoHMVAd8YQspOC5MddeFucWfCw9GawOpThKNd7XcEFQJezQg2yijmLAF4yJRzh
         FEqJ/a6p203ziffXoGoWgjDzegOrg6KD/cElgZ1hoYk6QDrxJoZzO1NBMBTHJcJ0k7hs
         gnTxEMZSbim+eAr/TvHA7S3SdfO80pJBPJc1DVOjF8VZLNM44qnHl3lN8u7jasIHvVul
         Ztgiyf0eBZGElCSQyPApflmP9a1sMWAH/fYng3HgcKNck6XtMLK6ACwlc90KmqPDt9Xn
         gAokYDghfmal/rJocZbfXb4vLu0TDstC4HQw/9Mx5YlmwF5i1Ej33z3X7yZEhNfAOhYD
         Wvcg==
X-Forwarded-Encrypted: i=1; AL+hErGymMjleE3POMn0v8aHxCabp9rtKI6LxgIyRVtM/KSXfjimaa6PKrD5/gCvwtQAVyslEe1a9iIbDcOi1Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGmXveAQOodZsFvd07mZajcdAHOTBqjH6frR9edArhcs7uwKbCP
	5ps8SHxjlmJbwqpCeqDoNoU57roUebCWw1vJ6oKE9OBpubyLgKWi8lCE
X-Gm-Gg: AZFdTZcAqNkZsYHJbMhnKfUx/4uv+vYrYzWXQncziva+6bw8lfD5SNp0iyNj59wQIVT
	en21/+SPfAozHbhaLnChHDpQJXtzpLfvJ+sCdNQiHJJfcAkNzmh2rYkNw1A8S8NxFraCyMy8tZJ
	ybLzaq0Ei6mW+q+2aQVx8hjdHCu1WF4TX7w3by8jEdMrV18RLIqxL04Zjmx3TTSi8M5qf3JO0t0
	ymYJQd8djWEEnchZ/KyDvon1Ag/bW59NqQSYQZkXlRsAsmXlY8ljABvDR5r7/wvLNihRhoDeFzJ
	VUT3PuO89RMTfI46DdM6ifgLs+D59xd3xKU/vELt9YlacbQGqxtBwudNvZZX55xBwP7SfWIURMs
	XD1tshdqtQ+oR18Tlc+/AkHogYWB/0G1fzO2JscQ/TVd4/leisR68edUXRosJclC0Q95wTLRrp5
	WzsSdu2wsSl9nTVZqpKKGr7N/v0fFn4ESteIU6+E0b0mmmqVS5wjE6Lv4C73CD8SWMCr1wozSKM
	yT74Ht9JirP7GPsZo+4xK3gVARZKUF7i3hlucZ81w1o2ZFEAY+erojYiUHLqrRnNHgytxsW8TdF
	sutCnzf5qPW5lIIQfZlzQQ2Lr1f3vewm2XVVmdxsmVg1Uz3kt3IgYKXx7VzO8IR/+oGNbxD9otM
	iM/8Rh3kQSo24afxd3wkypA==
X-Received: by 2002:a05:7301:4181:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38a7222313amr9489118eec.3.1797623794017;
        Fri, 18 Dec 2026 11:56:34 -0800 (PST)
Received: from glass.grouse-hue.ts.net (c-24-6-210-195.hsd1.ca.comcast.net. [24.6.210.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm29655788c88.11.2026.12.18.11.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:56:33 -0800 (PST)
From: Colin Miller <jearil@gmail.com>
To: michal.pecio@gmail.com
Cc: superm1@kernel.org,
	philipp.plocke@delta4.net,
	acaringi@redhat.com,
	bhelgaas@google.com,
	gregkh@linuxfoundation.org,
	linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@linux.intel.com,
	niklas.neronin@linux.intel.com,
	rishabh.jain1198@gmail.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne since "usb: pci-quirks: always assert xHCI OS ownership"
Date: Fri, 18 Dec 2026 11:56:29 -0800
Message-ID: <20261218195629.18104-1-jearil@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218193937.0d289b7b.michal.pecio@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org> <20261218014519.33726-1-jearil@gmail.com> <20261218153922.7c9ce73c.michal.pecio@gmail.com> <20261218193937.0d289b7b.michal.pecio@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 18 Dec 2026 19:39:37 +0100, Michal Pecio wrote:
> [    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
> [    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000
[...]
> I have utterly no idea why 800 chipsets don't display this symptom,
> until OS-owned is set and then they do.

My 800 chipset controllers read exactly the same values as your
ASMedia chips. I tested your set-on-suspend/clear-on-resume patch,
and it looks like the bit does not have to stay set. Having it set
across one S3 cycle is enough, and clearing it on resume does not
undo the damage. Details below.

Setup: 7.3.9 (Fedora config) + revert of 2d181665cb + your patch from
<20261217181101.62faeb4e.michal.pecio@gmail.com>, which applied with
small offsets. I also added two dev_info() lines in
quirk_usb_handoff_xhci(): one right after the first USBLEGSUP read,
and one after the SMI-disable write.

Handoff at boot, same on every boot:

  pci 0000:0e:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:0e:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:10:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:10:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:78:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:78:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:7a:00.3: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7a:00.3: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000
  pci 0000:7a:00.4: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7a:00.4: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000
  pci 0000:7b:00.0: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7b:00.0: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000

0e/10 are the 800 chipset [1022:43fd], 78 is an ASM4242, and
7a.3/7a.4/7b are the CPU's xHCIs. HC BIOS Owned and HC OS Owned are
both clear, and none of the SMI enable bits are set, so the BIOS has
not enabled any SMIs here either.

With your patch, both cameras stream normally after a fresh boot,
with no "not part of TD" errors.

S3 cycles, each from a cold power-off, with the same ffmpeg command
as before (5 s of 1080p30 MJPEG, two captures per camera after
resume). "OK" means both captures delivered frames for the full 5 s
with no xHCI errors.

                              Kiyo Pro (0e)       BRIO (10)
  your patch, run 1           OK                  0 frames, flood
  your patch, run 2           0 frames, flood     0 frames, flood
  revert only, no bit writes  OK                  OK

Before run 2 and the revert-only run, both cameras streamed normally
on the same boot. Before run 1 I didn't capture on that boot, only on
the previous boot of the same kernel. In the revert-only run, 0e:00.0
had died once (see below) and been PCI removed/rescanned, and the Kiyo
Pro replugged, before the pre-suspend captures.

"Flood" means the original symptom: "Event dma ... for ep 2 status
13 not part of TD" (299 lines on 10:00.0 in run 1; 434 on 0e:00.0 and
306 on 10:00.0 in run 2), and ffmpeg blocked until it was killed.

Your patch's prints show the bit set during suspend and clear again
after resume, so the bit was clear while the cameras were failing
(run 2):

  xhci_hcd 0000:0e:00.0: suspend USBLEGSUP 00000801
  xhci_hcd 0000:0e:00.0: suspend USBLEGSUP 01000801
  xhci_hcd 0000:10:00.0: suspend USBLEGSUP 00000801
  xhci_hcd 0000:10:00.0: suspend USBLEGSUP 01000801
  ACPI: PM: Preparing to enter system sleep state S3
  ACPI: PM: Waking up from system sleep state S3
  xhci_hcd 0000:10:00.0: resume USBLEGSUP 01000801
  xhci_hcd 0000:10:00.0: resume USBLEGSUP 00000801
  xhci_hcd 0000:0e:00.0: resume USBLEGSUP 01000801
  xhci_hcd 0000:0e:00.0: resume USBLEGSUP 00000801

So on these controllers, setting OS Owned seems to latch something
that clearing the bit does not undo. I haven't tested whether a PCI
remove/rescan of the controller clears it again. I can try that if it
would help.

A side note on the patch: xhci_suspend() also runs for runtime
suspend. The CPU xHCIs here have power/control=auto, so they set and
clear the bit every time they idle, including during boot. The
chipset controllers have power/control=on, so only system suspend
reaches them.

Your other questions:

> Are these controllers functioning normally except for USB 3.0
> cameras?

Yes. Keyboards, hubs, USB audio, storage, Bluetooth and a printer on
both controllers show no xHCI errors on the bad kernels. The flood is
only ever on the cameras' isochronous endpoint (ep 2).

> Did you see logs about quirk_usb_early_handoff taking long time?

No, not on any boot.

> ASMedia controllers are flakey like that, probably unrelated. But if
> you still have a log of that glitch, please post it.

It happened again today, on the revert-only kernel after a cold
power-off. It was the first Kiyo Pro capture after boot again, and
again about 55 s between the probe timeout and the controller dying:

  [  155.254023] uvcvideo 2-5:1.1: Failed to set UVC probe control : -110 (exp. 26).
  [  209.880709] xhci_hcd 0000:0e:00.0: Abort failed to stop command ring: -110
  [  209.881277] xhci_hcd 0000:0e:00.0: xHCI host controller not responding, assume dead
  [  209.881581] xhci_hcd 0000:0e:00.0: HC died; cleaning up
  [  209.881745] xhci_hcd 0000:0e:00.0: Timeout while waiting for setup device command

The first time (yesterday) it was 167.5 s -> 199.7 s, with the same
messages. Both times the controller came back after a PCI
remove/rescan, but the Kiyo Pro had to be replugged. It has happened
twice in two cold boots on the revert-only kernel. It did not happen
in two cold boots with your patch, where the first Kiyo capture was
either slow (9 frames in 14 s) or fine. That may just be chance. I
have full logs of both if you want them.

I used an AI assistant (Claude) to help analyse the logs and draft
this mail. I ran every test above on my own machine, and the numbers
and log lines come from those runs.

Thanks,
~Colin
