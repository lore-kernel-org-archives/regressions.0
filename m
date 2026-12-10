Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931985;
	b=RSBIoswAAq2v3QRX2utmJE+qmFxBL0pF+1QR9GrKF98vpnOwpvkutsio/0kbxSjTSnPY
	 SkjIy8hEyO/vdu6Cj4o0vsIhvey0ikfN/tGVAZMEnmWn2EAW83mX61sAgBbPUzuvqngra
	 aC0Ahq28FVn5HrPlfUbAXgMKLjVHDb1RYd08aVTfmmulS2SzFhum8Z5X2FEq47coWLpgp
	 RbZ5f+7y335yKRD99buLRbwBSrhZvB70roLijboVYO9iWbKOtTMvZ9+bDJW2QGP+VdtyO
	 O+gUu9w8Ayc3IFrz481v5dnCHz62hj+bWJVSNuh7W94ez8JLDewdrzq7DVLhhlOm8Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
	b=KeBy3b28hD/UhDmOyfRnP3WS/CavgIgC56Ik1BeMB5Fay/G1LI0HwRJsZlTzxc0TEZX1
	 kML5rUpFal+9dDp75sRLacgE8NqSng4iukZjuqtlQiESm0gnJn9bPOKo+aIYyiRrSxIm4
	 g1DDWO3+TtFyMjtuuqbgCECoGA8yD+bFM+OPVkjWVbAALd5IM8M6i582LEjDKvgxGAlPe
	 k6jLjeHHhLex+rb67cePJg8s4075jBhUvotLgz5xDQp7naE9QWNKS/XB+84b7E+0kN1JA
	 fGCttvBGuSlrdits1zidI5Gh39ZT66sNOzpMldWQR8JUg4/sh/kPdoyyyNJN9YrezFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI68Ecan;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B97F606A31A
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 19:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B97F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI68Ecan
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so112303f8f.1
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 11:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931984; x=1797536784; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
        b=UI68EcanFzo0t+x67NKVTmWi5rdam4goG6NYie/sUIc2/5bxEI6rp0w0DKUMq3Gy5Y
         AbgbKpBRvpP4WZ4BfLRfH3islsxQkeTS2xaTouUzUCQ3J8dcQu75chPWgKtrXK2O8DVp
         KohSzJckam5LKkOaheHF88tVSorYEK7IAdG/eTE3K5WOumd64zJduDZD4LXgiS+ueviE
         fG4eFw/tUNJ3+rdOjr3OcwhXAv7ZulegMkF0b051qDQYsTsYKT9LohcXyiR53Upy6b5k
         x/nmi8zZaVqnyyqx89CtadMPd4ljB2jvh4KAAj0VXqYmRuszKVii3o8T6QoYq+GtHZ5y
         beQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931984; x=1797536784;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BfnqKW9GsztlPbowniPuRJ+zgF3gd5VQ0J1fmiDAJu0=;
        b=K9wC6uF1Ov/CKlkf4GFEvJ5oFp7uPQkwnRpQm6PDJaCe4+DCT4lRGeyOKGLm1ooRQg
         El46rwr18PdJVOeraw5tGHyPz30YlYe0QXSIQqT0N+Gb5baakio/+d9BAvKd/ooMQlLp
         xZirf0ob8saxgBnWEQv5b23qW4kxCZnClfKY8c/r+ZQf7VeD6MZ4sq4A+tdXpIaukMeq
         P6JPpPGr91+6iAM1v86DO6tBNaUGCMglM0eblT4tkR09ELsyVDoBRbM5MWuPymOn4mA0
         knmcLR2aJYpZ9FSNg4X8bj3WNxwAf9iXImuBjBli27vxB4yD1gYXJSE2OrPcee9BvZ1v
         mi5Q==
X-Forwarded-Encrypted: i=1; AL+hErG8ZS9QDKyjPItRLFurXAVnEXPS809eLXmmWWadVKjVyjN/YCSG0c9om7yzBGcikuo7nKNrrf0sv4ZvRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGb6pxZfuPGOE1/WmTS8Z8gcDy7qVa8dqrG34ofy2vWOxAGDRfk
	7Ycxkx2VHxh2xOmLN7C6+HmWAt3gCvEDcM4bzFiw6J8dRAbGPoqteLh9
X-Gm-Gg: AZFdTZe4hAwX/U/4iN695rX1E8bxk89eXpjldf0S6kbK9B+Hu7q4J3VZ4vJaHDqiV5A
	PucCmWEx4hMjaAk1DhSgGl099s5lQttEB1JwiYAK/5xBpvXvGF4HrevfTxrVoaesGTY+XirPyLc
	tSeq8/dey6JWbVjOCXoeac/7fMPa7Wxa3BodYjoB2R5eCa3kvlrGkRr/FtStMBzkXAz2BU4wHzg
	QKuki5i0dBMFXRpE5ff0yah8Cso6FAQmpoT7C8bNewUAmL6k6+vb5D7zy71oCIS6l2VLom/wto1
	GfQMH3bgsWrBUSaVMW3cdlHcScCWHqsGSLa9az/Bng2qyuINAkjY6907mcdW2BU5xQ3F4EcqUSJ
	VOgk6B27dLizIl7sE8skalK3ulItbeMr8Sk7EK50a2qcX9Zin3/KLk40+7a15l9+Hwk3k5k0cUH
	o50m7yFFJQc51DCb2pFg2+jzfdD45TKPd5WPhAjDNC57eiQvPHsM6p2VuQBwo5UPc0yMN8uVyEs
	XmLfh0m8lmqukNXYPgYClikb7DnE67Pye21JvWvVXMkJF4kfinlHzeu/iEjvIa4LUvDGp7MK+NR
	DY3NZbnrjf4hE5Fm3xduEn6L/qSC7fxfMTBirxKASQ==
X-Received: by 2002:adf:e985:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4e33fdaff4dmr337868f8f.56.1796931983720;
        Thu, 10 Dec 2026 11:46:23 -0800 (PST)
Received: from foxbook (bfk173.neoplus.adsl.tpnet.pl. [83.28.48.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342814ff1sm374194f8f.42.2026.12.10.11.46.22
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 10 Dec 2026 11:46:23 -0800 (PST)
Date: Thu, 10 Dec 2026 20:46:23 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Philipp Plocke <philipp.plocke@delta4.net>
Cc: mathias.nyman@intel.com, gregkh@linuxfoundation.org,
 linux-usb@vger.kernel.org, rishabh.jain1198@gmail.com, superm1@kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261210204623.0092a2a2.michal.pecio@gmail.com>
In-Reply-To: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
References: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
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

Hi,

On Wed, 9 Dec 2026 21:39:43 +0100, Philipp Plocke wrote:
> Hi,
> 
> since commit 555040535119 ("usb: pci-quirks: always assert xHCI OS
> 
> ownership", v7.4-rc4, backported to the stable trees, e.g. 6.12.120
> 
> as 1ea683080998), "poweroff" on an AMD B550/Cezanne machine no longer
> 
> powers off: after the shutdown completes, the machine resets and
> 
> boots again, without any wake event.

Not sure what you mean by this, the whole thing looks like potentially
a spurious wakeup problem, doesn't it?

> Hardware:
> 
> - Board: ASUS TUF GAMING B550-PLUS Rev X.0x, no BMC
> 
> - BIOS: American Megatrends Inc. (AMI), version 3621, 01/13/2025
> 
> - CPU: AMD Ryzen 7 5700G (Cezanne, 8C/16T)
> 
> - xHCI controllers: PCI 01:00.0 [1022:43ee], 06:00.3 and 06:00.4
> 
> [1022:1639]
> 
> Results (headless KVM host, all guests stopped; self-built kernels
> 
> use the Debian 6.12.121 config with olddefconfig):
> 
> - v6.12.119: powers off cleanly, host stays off
> 
> - v6.12.120: resets instead of powering off, boots again
> 
> - v6.12.120 with 1ea683080998 reverted: clean power-off, 2/2 runs
> 
> - v7.4-rc6 (mainline, self-built): affected, resets
> 
> - unbinding all three xHCI controllers from xhci_hcd via sysfs
> 
> before "poweroff": clean power-off, host stays off

Isn't it enough to unbind only some (or one) of them?
Isn't it enough to disable wakeup on the affected controller(s)?

  echo disabled > /sys/bus/pci/devices/0000:xx:00.0/power/wakeup

Or do they actually need to be halted to trigger this bug?

Also, if reverting 555040535119 or its backports helps, I suppose we
could try clearing the OS_OWNED bit in xhci_shutdown() - see below. 

Regards,
Michal

---

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 2bc9f71effb6..19531c2c4bd6 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -749,6 +749,8 @@ EXPORT_SYMBOL_GPL(xhci_stop);
 void xhci_shutdown(struct usb_hcd *hcd)
 {
 	struct xhci_hcd *xhci = hcd_to_xhci(hcd);
+	void __iomem *base = &xhci->cap_regs->hc_capbase;
+	int ext_cap_offset;
 
 	if (xhci->quirks & XHCI_SPURIOUS_REBOOT)
 		usb_disable_xhci_ports(to_pci_dev(hcd->self.sysdev));
@@ -777,6 +779,17 @@ void xhci_shutdown(struct usb_hcd *hcd)
 
 	spin_unlock_irq(&xhci->lock);
 
+	ext_cap_offset = xhci_find_next_ext_cap(base, 0, XHCI_EXT_CAPS_LEGACY);
+	if (ext_cap_offset) {
+		int val;
+
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "USBLEGSUP %08x\n", val);
+		writel(val & ~XHCI_HC_OS_OWNED, base + ext_cap_offset);
+		val = readl(base + ext_cap_offset);
+		xhci_info(xhci, "USBLEGSUP %08x\n", val);
+	}
+
 	xhci_dbg_trace(xhci, trace_xhci_dbg_init,
 			"xhci_shutdown completed - status = %x",
 			readl(&xhci->op_regs->status));
