Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619172;
	b=rh81mr/PylTZSWcxCLW0LRjvBiKA/F0dBEts4DxTEwjzJ1OO92GUClBRghNkygmMsFQM
	 gvt7r7KZCV4B8JMHCkqL6Opx4/7uBhUA6SLxSUJfrxGmkP6DSO6FMzrib2IRNRYP3fY7l
	 N+bsLVKYz2WbUFF1bl1AVwLWGNPEATPDBySDV+KcMr3HK9lNa1z0L3fdg7hCRF1okbfG4
	 dkAvrBn7eA+U2KSCLcevLFWxiiTjL5zd77ckS/CO9bwTAZ5Yv0Qt0Oa3Tq5k5PvKcNWEY
	 TZxc1dkUtcsEYGZPOjDkixzJDbT5TAeNirEAwtUlxNL0HN1Q4l4bkG4cG0x0oWpk/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
	b=fZv7Qg+i4nFUbGy3J1VxJQt/1KmYoRSHhodMdi42bl+TVvRRMQiJip/MRIf7uKaah3XE
	 7ZffxKlUycWe8DUv32muEVq88YGX/20+PEpjrIR2xBMDxgkBNVbB8zFVxF7PgTQMBVk3S
	 rAMb41cYigyTo3zlCchN55tgzxKwgfncn/n+v9pxyZxRp69yNq9aCbP4MN2rb1kP+4IsM
	 qWegoSML8QVh6wRf539aKo/4P3GdSzp6qRY5O94CLc9wvB7L0S6iEU9B/mg47FEXFgVR/
	 LP/5tQS207YtwjvmdqqIE67PHynlKmafPpEZIOnvfWTG5o9r5OjKes/I8uUmU/rnqTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CP/9ucCR";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9C8606A331
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 18:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9C8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CP/9ucCR
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso21544775e9.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 10:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797619170; x=1798223970; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
        b=CP/9ucCRERQ0Y8E5udzQdV7k1lJRfAcvfH/Hf0RhyWd+zozPGcYY/z70fLkRh+orHW
         TDv9Okumf5v75EdogmhsH31jMl/9Up+TxcBFMmkNON5QcFjaxNpu5uQ6CwToTDz4R4ZN
         AVBOQD7CTH4thEwWSqdJSUUkhq811nNjg5f/JSdQBBNb4EeUlWc7iA2cHW6TOHFhsKcS
         ryGfLXGffOfpN3khY44cJizgHFN/1ii3at7vBYS4mikyI9gahZu+9cTn3nsStBRVxu7C
         7kh8j3BgwbftVsOwk27fL4fzcxePmnvuBS/GbckrAWAOW82PJzdXamKKhpMZwWSeBKX0
         lkpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619170; x=1798223970;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
        b=w4GsOBNSikfzuk+IbNDAhVD68E6ii1aF0dF6FLqAbfVok0+R70kWC9FNfCa/sA4/H8
         7PS0S757seW0/+2hugFC3+nHHafczrpHoKAJKsjDZVAEFnWIcvayE8JnbPQPu36qWTGc
         qMqJiXm1jGOjWO0Q9rPsoB7nN1KgFxOZVtfJNt0R7d9urNpshxQuKixGt/FdCn7ZZpwe
         Qqeo4761s5EEgL9hWGSJ4yfoWUru/ytgrRi8ozLqUZK+2vmGixSzwQtpYEzeLjH0w7EK
         zTnc8AmVprMvsKV9M/R4a2lJSs3HVeumCOjv/0DAAdKwYhNLhMuonWai3VhLCNErwYQJ
         ng8A==
X-Forwarded-Encrypted: i=1; AL+hErFTYGMcnskJ3YCKTnr9zIEiI4iFoJRK8hcQzsRVr/1enLSK2oQxHmRBSnNlIN19ppPTiWASziVd+FVy+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEjPdmy0p8o+hje9LAQc4vAwWbIxaFM6HJdo0CBGqpf6ywEX4kw
	Eqp273+jK4osMEeSV3lvJ5Uldl4jyDNhX7+LCCjcjcVROrEbMf5RL15N
X-Gm-Gg: AZFdTZfLYzm5R721hLPFAXdHwLwvDx5/dUjEsmH4ZnuTEEIdKi3N3X7pZC7yH1cgHCX
	+tq2VlBLgR80eWSXwQd78dOYYjpMIh1WImR9RC3K5KAyA4F1kiE8SKv9CwCAuMF6bB7hu5SWWjN
	Dit/l5+M/3XznEzcp42CM2xNonC11P4rAEhTYcovjSfQ4TKfKHVOFe37C1ec3okhAGwa70TH4Ri
	b+Zh5qq96No0fM9Gmml1RBOPw1XuCbNhlKVyIANwa1yh4iOps31KZZYvmDtHJj/ySMy9juX18pZ
	EAHBZIxyoMzy2OxuCZAinE8PyVn49T4xEb94l6DnfHQ/5aKuGvDtmGZAmqw4o/gZyg3ELe7mO+Q
	17QH/0q+GlzrgJa5qXGOJ/Wv8GPUxPFcinz56mk5IGnvafLo0EJ0cXkPK7WUPT+WjO93Qia30Js
	napMdNlDyYQXG8zsY6RFjs9BpQQHxOhtOIpGfYIhFm0xS1H8cKXGwmrQbqMt3MojjYIZEuh+R9r
	S3nmupyN0lYkEDs+kr/zUO6CjDEfme3jGkm8luTR1WbOc/omgFK/udrLvu6AYDcqH4tC/u5AlcC
	jAswcXot0Kg6vE+45IEX8SFAzywHIiEJph8XtBIHY7ZkFYloDUbgxKzt59yh+Xxdpz94lLjg0GD
	g0pfz/z89
X-Received: by 2002:a05:600c:4e90:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bda5f671femr56014005e9.25.1797619169760;
        Fri, 18 Dec 2026 10:39:29 -0800 (PST)
Received: from foxbook (bfi219.neoplus.adsl.tpnet.pl. [83.28.46.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b75d5sm11124535e9.9.2026.12.18.10.39.28
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 10:39:29 -0800 (PST)
Date: Fri, 18 Dec 2026 19:39:37 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>, superm1@kernel.org,
 philipp.plocke@delta4.net
Cc: acaringi@redhat.com, bhelgaas@google.com, gregkh@linuxfoundation.org,
 linux-pci@vger.kernel.org, linux-usb@vger.kernel.org,
 mathias.nyman@linux.intel.com, niklas.neronin@linux.intel.com,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261218193937.0d289b7b.michal.pecio@gmail.com>
In-Reply-To: <20261218153922.7c9ce73c.michal.pecio@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
	<20261218153922.7c9ce73c.michal.pecio@gmail.com>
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

On Fri, 18 Dec 2026 15:39:22 +0100, Michal Pecio wrote:
> This looks like a known bug of ASMedia controllers, discussed here:
> https://lore.kernel.org/linux-usb/179751008263.7.15277554674109182992.1869300770@yasunobu.dev/T/#m46b22cd10fd593d3389cac5536aaf18e15b45a53
> 
> I'm shocked that it would have anything to do with USBLEGSUP.
> 
> A quick test shows that clearing the bit on my ASM3142 and ASM3242
> doesn't solve the problem (the bit is already set by BIOS). I will
> later retest in an old machine whose BIOS lacks xHCI support.

Done. Test patch and resulting dmesg:

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 6a40d3ab43b5..23b84176c631 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1194,6 +1194,11 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
                goto iounmap;
        }
        val = readl(base + ext_cap_offset);
+       dev_info(&pdev->dev, "USBLEGSUP %08x\n", val);
+       val = readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
+       dev_info(&pdev->dev, "USBLEGCTLSTS %08x\n", val);
+
+       goto hc_init;
 
        /* Auto handoff never worked for these devices. Force it and continue */
        if ((pdev->vendor == PCI_VENDOR_ID_TI &&

[    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
[    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000

Both ASM3142 and ASM3242 still fail, and obviously I couldn't test
the B350 chipset there, which also has this bug.

I have utterly no idea why 800 chipsets don't display this symptom,
until OS-owned is set and then they do.

Regards,
Michal
