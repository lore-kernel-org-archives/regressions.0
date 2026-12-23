Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987045;
	b=xtIWjQ2alq+/VRUxPWmc7phmat2KYabMDTCQu+SCsTwjlXAM6s2VFheLP2V/dWV88c/F
	 AY6IXTb2iwKxzv/xVt8BTabtHlkjo2hOq5GzFauFlv8tA0fD0T53r6aAlxMTYEZaaVIXl
	 vZ+RB1TddTZc/yaDYLwv3XN4xa0XGNq/n/9vTNtTWbuyT7EuurDvMJDF1jRhQPRc15sHq
	 O8HiyzMCi3hhTwOlUClog+J+063sh4sbFUCdfrHS6kBOGpjakZHHVWLr1IEz0/SOBEw3F
	 1Xy8NvVs1zzariyiny5LvKSVyuNfERU83KgayMrRqEziMnaIbDdndpc85B3EFmQ2NHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
	b=aIiDYnIDOnr+O1Chtl2CWHwdLBVnJ4fSkY0NVQrjOkDCCR34KT/kE60269r/0jQWfzgu
	 QvU5VPv+TiSTf3Kmj7tGxxrws7AI/KyLKFJxpD/SeSXZYdpWr3BloJNZ6CzLDIoXLuTD0
	 Ab5c/Iem0XKpDRUDWPMWRdQB25vNqWcSfZgKT257PNzhBD1L2/8HJ/zyrK79IM1g5TbJV
	 Y/k919HDXg6y5kWBsaNMOmUqPOx9qLV8lU/JwwfP/M5CwBv52AsI6aSKPOZXarDaUboGV
	 CPzbFmJvutUiLoijltKtvmqhv1iwqEW59B9/+iqICB26GkHituG7na4t2MfBuUq5vEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdBDGh5s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73387606A333
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 00:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73387606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdBDGh5s
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c598f0c533fso202621266b.0
        for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 16:50:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797987043; cv=none;
        d=google.com; s=arc-20260327;
        b=NaTTJND/DwfsY7hcZyEX6bqaQfaeDfS6n1TSpd26SOPl9g/XF3iw2RGTckJ7M59EEe
         3n40Kws0HX3Jn2MfLqdivj7iyNNXLSUbwSB97eKd3UiO/eMillLuPm4ATG05xR/SEcYf
         7aq6VByYDmcsMV1c6nZUBUQfC8d9LW7r0Fc9IoURAxFC7KCNFph91goKLVJzpypiqLb6
         eziNCUZC+QZpu+yVYC5+KpTE01l7E2fjFOiT/bKm9GV0rqZWCV1lRzxeQHLMq1Vtvpc0
         1eHhMEiaRiQT48myBfCmEZvGb3xwXPIUrVsrmiXKuoVt0F8mHnbv1Zsi292HR9htLirz
         NPig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        fh=M7P8ekGZes3oYUMosPQiSd/iByPwuqoCnD8yVxy2bK4=;
        b=RHtfcJ9oe/Eax+rkyajsxch6vXKjnKhmGkud0Jb6DoLK3Zmk3do4y5cyf3wjxS8IVJ
         LqGqHZ1ZsyFFNZomXhKfIktQNJo2TVaqiNtim8EYfBVODd1sfKpU43Zr1m27pQzSZ2fk
         V7Wq9OItnO99nSSh4nq+NoCiHV2nJviKVuNGhLnt4A78ftt0MJjDuzaErOvmLv+IOGFt
         +lgBFts0kLceUXdrkb0i6/PxX0j97RBSTMKI12ubNI/6bMVZ/WKOGHd6rlhB+/ZXBlTM
         Opal4gK/jnYUpp7di4XbQ3JfroWbHLeQul0eQPnohLUXQoyw4HKHovmiLdjos1dMdCs2
         uVfw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987043; x=1798591843; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        b=qdBDGh5sbB0A7xP64z8MlgZY2v8ynJJauaXigy2HGCFVchGGtv7tl3lPo1dPN2xSBu
         38hqttHeAM061uc7O+Ak8BtN35iIybMDYX+O1A4M4KfwJeNyZ6Kdf0kDj++Ont2yV2ep
         jXpFrGGfI4BcQD39DPxp8+G/SZyIdgYR0pZmhwN/iNrSTMLosfj8Hwits4PzCwb/cKvj
         nCpf2CoqDxn3FrUVd4N46OLQonNaC+vDcTkNS5zSMvro74bxOG+27ELIhs80mz/CC4Ww
         /T+5+St46eK1Li2G4PWjxfKdA6tJwde9NqbNZFkSMPc0EWK1X2ud+cd1dTvrK4HSw7nJ
         c8vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987043; x=1798591843;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgYbUiCyHi6SM+pkZvlVdPiDrsvMNY4Q8qKRA49cP/U=;
        b=2NHjhLFakDlsE5v+9dhbZWrmNmsRd4WouYp+YmBHUfepMGZHCuH4/1sD2IC0pwVRlO
         euThMb3RsgfzvfSNgvcFTf7NygJvES9oVYNjPiF+hNbe2T4bVV7t7DKc1d1vVJDjT3Hh
         C8tquETCOiWYkh8jzm0mDxuPo3ulb9Q7kOrhcljBshnxy2KmWUj/K5/qc/Pt/cl1EfiJ
         YMWL6Y4HhKLVIUCfJzYGuegsXDcLwoMdTmgtdbrerTgbQthn3ix88k/syIwdIlIfiWW7
         4c0714jLpvtSA1/uz0XpDanD2hK1HlYV8AF6wEP8NUYiCtmrTJWl6tihSdJI6WS0bnCq
         2nzw==
X-Forwarded-Encrypted: i=1; AL+hErHRaQ/UMu8NYiNQp/9r9AdtZu/pu9wSzAc3EO5YGS1bsO8vCEbsPro7VVnJ2C/sWbR/cn3fkM6pU/bkzg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHY3RFHe8bh/CPutVW3SwQWm5XeA99dZmEnnNH7FhC4AKrmg505
	aTMwbdWEVQtj1g+XCbG7prWGEAtcz9z0wgSlEOBvkXYH/H20Yo+rBFzux6aFePLvhQ98b8cd8qy
	7678k62sM/kC8GwtHlmfth575CE/4c2w=
X-Gm-Gg: AZFdTZdjQpVi/yY2690WwoydVan6lHGtjw+OX1FKCcgGJcs+J3i7AYcXuc8YLRcWCJg
	ITNtswdAcNyHOe+mC+wK+2tuI+5g7f9e+nwTRlqByDEx9ymbrHilXsfWlbClHh+Pbr2iBjDe5Fy
	4ztFuK6Y1ZkkgKlLzLWwreLuawoFs8b/znOVKz3Fztnti29Tc5RiGAPhqjmz4pN2QoXtCNrY/jP
	+zAljSMp9Jlz8SzYZdakkeUXpbM20ocHH/lSTDkcqAE82N86uqPUXrJoBfrU8Fj386ltjoC/gP1
	6EyZhEjjEQzWJsMhPJKCMY6Q5I7R5OGd4p+oyOUJbyFbgRTuq+6LS4S1BNObcDSJWcz1I4yxWjl
	yzT0ne4OirtQAJJX74bVx4W8Sgo+MxPche+vDi8GkBlzsrVcexKf2uyYbrag=
X-Received: by 2002:a17:906:7305:b0:c50:6505:624 with SMTP id
 a640c23a62f3a-c59ea93c0cfmr284734566b.43.1797987042490; Tue, 22 Dec 2026
 16:50:42 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org>
In-Reply-To: <ayr0ZezQFInyqjLb@kernel.org>
From: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Date: Tue, 22 Dec 2026 21:49:36 -0300
X-Gm-Features: Aa3M54p5f0ricUJid3Ak5-rhbc5VN51Mb6waxH92J_SMUN4TyNE_y1lWAlU0gjo
Message-ID: <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org, 
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev, 
	Thorsten Leemhuis <linux@leemhuis.info>, Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry about the previous email, English is not my first language so I
used an LLM to write it. Here is a short summary translated from
Spanish:

On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
/dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing and
there is nothing from tpm_crb in dmesg, so I can't use the
linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).

My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel PTT
enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, and
points to pnp0/00:00 with no driver. Booting with pnpacpi=3Doff still
doesn't create /dev/tpm0.

Other users on Intel 100-series boards (H110/Z170) reported the same
thing in my CachyOS issue:
https://github.com/CachyOS/linux-cachyos/issues/1200

Thanks,
Brian

El mar, 22 dic 2026 a las 19:06, Jarkko Sakkinen (<jarkko@kernel.org>) escr=
ibi=C3=B3:
>
> On Sat, Dec 19, 2026 at 06:57:37PM -0300, Brian Cardozo Unrein wrote:
> > Hi,
> >
> > Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
> > caused a regression on systems whose firmware exposes Intel PTT (TPM 2.=
0
> > CRB) with both _HID=3DMSFT0101 and _CID=3DPNP0C31: /dev/tpm0, /dev/tpmr=
m0,
> > and /sys/class/tpm/tpm0 are no longer created on 7.x kernels (tested on
> > Arch Linux linux 7.3.6-arch1-2 and linux-cachyos 7.3.x; working on
> > 6.18.66-2-cachyos-lts).
> >
> > #regzbot introduced: 48fe2cddc85c
> > #regzbot title: tpm_crb: missing /dev/tpm0 when MSFT0101 also declares
> > _CID PNP0C31
> > #regzbot link: https://github.com/CachyOS/linux-cachyos/issues/1200
> >
> > Cause (still present on mainline a7074f67f842):
> >
> > 48fe2cddc85c assumed that whenever struct acpi_driver binds to an ACPI
> > device object, the ACPI core already creates a corresponding platform
> > device. That does not hold when _CID is PNP0C31:
> >
> > - drivers/acpi/acpi_pnp.c:25 lists {"PNP0C31"} in acpi_pnp_device_ids[]=
,
> >   and acpi_pnp_attach() (lines 342-346) unconditionally returns true.
> > - In drivers/acpi/scan.c:2457-2464, because acpi_scan_attach_handler()
> >   returns > 0, acpi_default_enumeration() is never called and no
> >   platform_device is created for MSFT0101:00.
> > - tpm_crb_acpi (drivers/char/tpm/tpm_crb.c:919-929) is now a
> >   platform_driver matching MSFT0101, so crb_acpi_probe() (line 786)
> >   never runs.
> > - tpm_tis (drivers/char/tpm/tpm_tis.c:138-162) rejects the device with
> >   -ENODEV in check_acpi_tpm2() because the TPM2 ACPI table uses CRB
> >   rather than ACPI_TPM2_MEMORY_MAPPED.
> > - Booting with pnpacpi=3Doff does not help: pnpacpi_disabled
> >   (drivers/pnp/pnpacpi/core.c:295-317) only skips PNPACPI registration,
> >   not acpi_pnp_init() (drivers/acpi/scan.c:2909), so acpi_pnp_handler
> >   still claims the ACPI device node and prevents platform device creati=
on.
> >
> > Observed state on my machine (Gigabyte H110M-H, BIOS F28a 07/31/2024,
> > Intel Core i5-7600, Intel PTT enabled, Device Select =3D TPM 2.0):
> >
> >   Broken (7.3.7-2-cachyos; also reproduced on Arch linux 7.3.6-arch1-2)=
:
> >     kernel: ACPI: TPM2 0x00000000AA57F978 000034 (v03 ALASKA A M I
> > 00000001 AMI  00000000)
> >     (no tpm_crb / tpm_crb_acpi messages at all)
> >
> >     /sys/bus/acpi/devices/MSFT0101:00:
> >       status: 15
> >       hid: MSFT0101
> >       cid: PNP0C31
> >       path: \_SB_.TPM_
> >       modalias: acpi:MSFT0101:PNP0C31:
> >       physical_node -> ../../../pnp0/00:00
> >
> >     /sys/bus/pnp/devices/00:00:
> >       id: PNP0c31
> >       resources: state =3D active, mem 0xfed40000-0xfed4087f
> >
> >     With pnpacpi=3Doff:
> >       /sys/bus/acpi/devices/MSFT0101:00/physical_node: No such file or =
directory
> >       /dev/tpm*: No such file or directory
> >
> >     bootctl status: TPM2 Support: firmware only, driver unavailable
> >
> >   Working (6.18.66-2-cachyos-lts):
> >     kernel: tpm_crb MSFT0101:00: [Firmware Bug]: ACPI region does not
> > cover the entire command/response buffer. [mem 0xfed40000-0xfed4087f
> > flags 0x200] vs fed40080 f80
> >     /dev/tpm0, /dev/tpmrm0 present
> >     /sys/class/tpm/tpm0/tpm_version_major: 2
> >     /sys/class/tpm/tpm0/pcr-sha256 present (PCR 0-23)
> >     bootctl status: TPM2 Support: yes
> >
> > Other affected Intel 100-series AMI/PTT systems reported with the same
> > pattern (MSFT0101 + _CID PNP0C31, TPM2 start_method 7 / CRB, control
> > area 0xFED40040, no MSFT0101 platform device):
> > - Acer Aspire GX-783 (H110, i7-7700, BIOS F22)
> > - Gigabyte Z170X-Gaming 7 (i7-7700K, BIOS F22m)
> > - Gigabyte Z170X-Gaming 3 (i7-7700K, BIOS F22j)
> > - Gigabyte GA-Z170X-Gaming 3 (i5-6600K) and G1.Sniper B7 (B150, i7-6700=
):
> >   https://github.com/ublue-os/bazzite/issues/6435
> >
> > Full CachyOS report and logs:
> >   https://github.com/CachyOS/linux-cachyos/issues/1200
> >
> > Possible fix direction:
> > Removing PNP0C31 from acpi_pnp_device_ids[] unconditionally would break
> > legacy TIS/FIFO TPM devices bound via tpm_tis's pnp_driver. A minimal
> > fix for stable/mainline could have acpi_pnp_attach() return 0 when
> > id->id is "PNP0C31", acpi_device_hid(adev) is "MSFT0101", and the ACPI
> > TPM2 table exists with start_method !=3D ACPI_TPM2_MEMORY_MAPPED, so
> > acpi_default_enumeration() creates the MSFT0101 platform device for
> > tpm_crb_acpi while leaving legacy PNP0C31 and FIFO MSFT0101 devices
> > untouched. Alternatively, reverting 48fe2cddc85c (and follow-up
> > ddd3380 "tpm_crb: Check ACPI_COMPANION() against NULL during probe")
> > would restore 6.18 behavior until a fuller conversion/fix lands.
> >
> > I have not tested a vanilla mainline build or a patch yet, and I am
> > happy to test a proposed patch on the Gigabyte H110M-H.
> >
> > Best regards,
> > Brian Cardozo Unrein
>
> Please write something understandable in your own words.
>
> I will otherwise have to rewrite that LLM dump into compreheable
> summary myself (manually otherwise there is no understanding).
> Not gonna do that.
>
> Br, Jarkko
