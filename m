Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717508;
	b=21k7t9KS7lSvMrJYLFv2Sa1qFN2PLeqVTFc9kZRPZmmN6pVTWNVxQk6PxxhOdUdG2pwI
	 h90EAGda3dinI3tFaUxlTCtnlbAgBbGOfrtOrD8C7YZG56q4y9vmbW+vKD6v+D5wnaldG
	 tdxJEtDMiVguAG2Ix2sGdwOh5JqS/m0AcTKX7EFghWvZLmSxfz2xbafdCiD4ELCtA3yYn
	 N90rXGy2pNmaG+4Nfl+Lb26jZK+e/mP/cfu7wSdH8/4vvq5HclZMjBIiaWu7iU6MKUXxh
	 FfSL39rZ0otGrbO4lEN1delvSK3f3OXmCC5OGJYGBaqaQxwhp7df+DVj8yNFO3Zsr3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
	b=NYT+H26enUsKDn4PfvlCKAc81tkNJJJ7CjuE+qzkkgSwHoFbxqMXU7dX5akUvhSRp6kO
	 lj9FjTW01elEn47I/Qq404coAxmw+4BeQGlVQwRccpiUGVxNxDC3QYG08Dn8DOhVQ1Tgp
	 Tvbvpyhx5b8veoh1B69fUpaHzEO0rNnQ6E24pdPrbnTYXGCiJLuNHroGW26f4GBR7lUTy
	 Cw1biAZBUo2Lw8zKkAyXW1jQn7siw7NXq/cZXlStWiMeHS4MHC+S3HfjHuDOkgSzg8qfs
	 7R3eVRtuM7r6PEcXInDGoGffEN5rMHf5pr7CT2jvvzwK70Kqjxw0w1jb9iq8p4pMgag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlHMdMs1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0513606A332
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 21:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0513606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlHMdMs1
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5552e47aa3so425874166b.3
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 13:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717506; cv=none;
        d=google.com; s=arc-20260327;
        b=YRAH6HUTUuH0REm88jeqqb6jenSmQBVMh35xmfRaiO1Yp5WFxTvtA4U/0giCTQFJcE
         u1wsJGdJKZEbof+gkjAqM4srJo/e/2iUgom04JOI1QP88jv8eGMmsqXOFpWciaEnIPRk
         mkOaUJ7euARF0UbdDYmw2RfPdlgxb3bGZi4OJC9/AqOsidWt827T6c5fzaZcy9LluASD
         Uigz7GO5sYmGlBi5LCmOpA0vvz7k82KUWDrgDndOjg/t/e8RA6u4p89YrvXmCHZBlQUe
         8NYlS0kIqbSNkQDQnXGkc78jpdFKgeoDKvZmUoascL344BfulGtbj6QReqhMoR7r5d75
         diAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        fh=oxVZ5ImhLbE1sk0QOWyZj2DZtRU7aOzXpVhdcaNjSU0=;
        b=mFs/PMSNP8LtLlNVzNWDVTmvZQFUNl8bozmovMs03V2dNoJZeb6Y8llAmqe7CySvq2
         ju8mqmckl5Xdom8y1ljNVMwCCtVnNM/iMCs4ZUrKZHKJdbT8AmgmGXHDB8/4BPSkCuTH
         F9wzXkLNzbUafiU+Gi1WL+FEWVGiMn3VQSdcOlmmo9zAcxTpQLrPkbgj4YfNdb9TEMOZ
         x0QEbk7EgOxN6KYZAdG1rvlkvjaPE7uulshJnUK0lHkEbjTntEVKRm7RyQUkxOuMLnYV
         f1GSC5eg/ySRXMiCH1VeaKKU4fqA2Vx3NDGJBgYpIZrwklNkFWsINK0n9gBSeFWUWk9t
         AiXg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717506; x=1798322306; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        b=XlHMdMs1Sazl+ZDugagRV8MtmpzuHbS+Gz9YxH+1oEK9ITUqf4HAxtp1Q3TYq7zSF7
         cDegWjhsN85TRbWCoLAVyggKnXPSekT+zjQv2UEaB5802yJsTxsUx5oXxYYw0hFwWBim
         BFZuRywDqhskJ8VX9GzTDL+oo6uGjt0P8zgE8pi4VIsoxvMMNeNC0lqyyBtsP8XITlcz
         slEGYmdlRrln20V3/Y9cHIFpkfmk4iP+r+wVLRRtbRoYuHnd9MgssyrVaDAK9K40fqE9
         WSJFksRA37h+1cSaDVRCNSDsJuWmYogkXSvfEDxXTwbGFgyngWacE4OOkF0Pa3Mol62J
         MX/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717506; x=1798322306;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        b=dIizQC3fo0K33Jrsi33FRDFVnNh5XWaCW7FLc0K4jGcCdFkmZ6S88WE2Q6cDAsQ/J7
         0C/JDxfwaRNaDF58sjPQVthmkyDnduz8v8/Ou9GaJ9wCvKVlnsqMvRZUF9QZ8rAFYDna
         dzqgPxKWSwuPxTXFANTSwxwjmL23ZKWMzAf1Em+1eyIixG9fv5osHje07N1yUH9lWAkE
         +aR81/KEXH2vM7qI1UrV7RzD9WArzlKUFyelRna5mX2sl8p9gXeOhhWDd0w3Sg5RJ/MP
         J5I8J/yZccsY6XzYqE+miD5Y7REFw67pM5mYnjpAJGrdHMbycvXOXinT/f/N1K/cd68S
         TgPQ==
X-Forwarded-Encrypted: i=1; AL+hErHilszdN+YrlrNpVU0QcX82mYJ/5agAJUd9UYITBsyqBrKZ7q4P0olx1JDFRPvHQyhlrsEn61xybrxsAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqHSMXrwCaVRJThxlJqrl3gMj2RwljYn5jxxaZW9yi8LtnItZ6
	H3mo4MrRFEtDNJ0BlY5YFvyFHK00Alt6RfFRn0vaOk0FTiHJAFPIPu+mfBqn/knbMCiqO9xCEBd
	d0ZWmVvrmH+bXQsjKbLIdUYkLWwd39rA=
X-Gm-Gg: AZFdTZfcGpTIi3OGk3oeF28cSyI7TFHGQmdLZj7C2s8LJFQeD2dQ1f6MBnbOF+hGmdy
	ZAurGg6ZGWLREpYCWGSHCL3t/0O8m1QwnU4zvAJMwBnloyyDLQy1jIopoquuihfj6swhF4xC3Oh
	mJG9Ux04jc1PJDxHk2s0kY+AyCxJrA6PkCKSn9H4fSTo32O27GguS00bBIFB6sihkZSmo1LALDN
	cCzwUmFcrSkGVX4RAyypwDEbAeSqmpTaJ8ASzEBDcqr5Il8jKPDu+C8dHaHc4ARuwV+aHr3l+OM
	RUkmV2zPUc7N1F+I+jMvBYOyZvbWGRW/lPaVCCjuwIypcSWKQnuPJ4xMlVesDeEDs1Xmc0FbeVO
	zDnIsQojRK05kEKKwqyHFghcfT6YKRqAcBvGNAUq3XS/m/COPx+81llNJyhg=
X-Received: by 2002:a17:907:96a0:b0:c55:822b:18ca with SMTP id
 a640c23a62f3a-c599c6e1720mr137668166b.18.1797717506010; Sat, 19 Dec 2026
 13:58:26 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Date: Sat, 19 Dec 2026 18:57:37 -0300
X-Gm-Features: Aa3M54rKsI196GcFiYLnlMPe_578Ks3fVoNwGJx126-Gxmxb-lBYNmw1WFIFbeA
Message-ID: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
Subject: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID PNP0C31
 after platform_driver conversion
To: "Rafael J. Wysocki" <rafael@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Peter Huewe <peterhuewe@gmx.de>
Cc: linux-acpi@vger.kernel.org, linux-integrity@vger.kernel.org, 
	regressions@lists.linux.dev, Thorsten Leemhuis <linux@leemhuis.info>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
caused a regression on systems whose firmware exposes Intel PTT (TPM 2.0
CRB) with both _HID=MSFT0101 and _CID=PNP0C31: /dev/tpm0, /dev/tpmrm0,
and /sys/class/tpm/tpm0 are no longer created on 7.x kernels (tested on
Arch Linux linux 7.3.6-arch1-2 and linux-cachyos 7.3.x; working on
6.18.66-2-cachyos-lts).

#regzbot introduced: 48fe2cddc85c
#regzbot title: tpm_crb: missing /dev/tpm0 when MSFT0101 also declares
_CID PNP0C31
#regzbot link: https://github.com/CachyOS/linux-cachyos/issues/1200

Cause (still present on mainline a7074f67f842):

48fe2cddc85c assumed that whenever struct acpi_driver binds to an ACPI
device object, the ACPI core already creates a corresponding platform
device. That does not hold when _CID is PNP0C31:

- drivers/acpi/acpi_pnp.c:25 lists {"PNP0C31"} in acpi_pnp_device_ids[],
  and acpi_pnp_attach() (lines 342-346) unconditionally returns true.
- In drivers/acpi/scan.c:2457-2464, because acpi_scan_attach_handler()
  returns > 0, acpi_default_enumeration() is never called and no
  platform_device is created for MSFT0101:00.
- tpm_crb_acpi (drivers/char/tpm/tpm_crb.c:919-929) is now a
  platform_driver matching MSFT0101, so crb_acpi_probe() (line 786)
  never runs.
- tpm_tis (drivers/char/tpm/tpm_tis.c:138-162) rejects the device with
  -ENODEV in check_acpi_tpm2() because the TPM2 ACPI table uses CRB
  rather than ACPI_TPM2_MEMORY_MAPPED.
- Booting with pnpacpi=off does not help: pnpacpi_disabled
  (drivers/pnp/pnpacpi/core.c:295-317) only skips PNPACPI registration,
  not acpi_pnp_init() (drivers/acpi/scan.c:2909), so acpi_pnp_handler
  still claims the ACPI device node and prevents platform device creation.

Observed state on my machine (Gigabyte H110M-H, BIOS F28a 07/31/2024,
Intel Core i5-7600, Intel PTT enabled, Device Select = TPM 2.0):

  Broken (7.3.7-2-cachyos; also reproduced on Arch linux 7.3.6-arch1-2):
    kernel: ACPI: TPM2 0x00000000AA57F978 000034 (v03 ALASKA A M I
00000001 AMI  00000000)
    (no tpm_crb / tpm_crb_acpi messages at all)

    /sys/bus/acpi/devices/MSFT0101:00:
      status: 15
      hid: MSFT0101
      cid: PNP0C31
      path: \_SB_.TPM_
      modalias: acpi:MSFT0101:PNP0C31:
      physical_node -> ../../../pnp0/00:00

    /sys/bus/pnp/devices/00:00:
      id: PNP0c31
      resources: state = active, mem 0xfed40000-0xfed4087f

    With pnpacpi=off:
      /sys/bus/acpi/devices/MSFT0101:00/physical_node: No such file or directory
      /dev/tpm*: No such file or directory

    bootctl status: TPM2 Support: firmware only, driver unavailable

  Working (6.18.66-2-cachyos-lts):
    kernel: tpm_crb MSFT0101:00: [Firmware Bug]: ACPI region does not
cover the entire command/response buffer. [mem 0xfed40000-0xfed4087f
flags 0x200] vs fed40080 f80
    /dev/tpm0, /dev/tpmrm0 present
    /sys/class/tpm/tpm0/tpm_version_major: 2
    /sys/class/tpm/tpm0/pcr-sha256 present (PCR 0-23)
    bootctl status: TPM2 Support: yes

Other affected Intel 100-series AMI/PTT systems reported with the same
pattern (MSFT0101 + _CID PNP0C31, TPM2 start_method 7 / CRB, control
area 0xFED40040, no MSFT0101 platform device):
- Acer Aspire GX-783 (H110, i7-7700, BIOS F22)
- Gigabyte Z170X-Gaming 7 (i7-7700K, BIOS F22m)
- Gigabyte Z170X-Gaming 3 (i7-7700K, BIOS F22j)
- Gigabyte GA-Z170X-Gaming 3 (i5-6600K) and G1.Sniper B7 (B150, i7-6700):
  https://github.com/ublue-os/bazzite/issues/6435

Full CachyOS report and logs:
  https://github.com/CachyOS/linux-cachyos/issues/1200

Possible fix direction:
Removing PNP0C31 from acpi_pnp_device_ids[] unconditionally would break
legacy TIS/FIFO TPM devices bound via tpm_tis's pnp_driver. A minimal
fix for stable/mainline could have acpi_pnp_attach() return 0 when
id->id is "PNP0C31", acpi_device_hid(adev) is "MSFT0101", and the ACPI
TPM2 table exists with start_method != ACPI_TPM2_MEMORY_MAPPED, so
acpi_default_enumeration() creates the MSFT0101 platform device for
tpm_crb_acpi while leaving legacy PNP0C31 and FIFO MSFT0101 devices
untouched. Alternatively, reverting 48fe2cddc85c (and follow-up
ddd3380 "tpm_crb: Check ACPI_COMPANION() against NULL during probe")
would restore 6.18 behavior until a fuller conversion/fix lands.

I have not tested a vanilla mainline build or a patch yet, and I am
happy to test a proposed patch on the Gigabyte H110M-H.

Best regards,
Brian Cardozo Unrein
