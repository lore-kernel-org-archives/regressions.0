Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750460;
	b=3nWbhmOO+vhMS7rDkn0GAnZQTmnbHuvLq/iyj3BnQZJ0E+d+oOGOA99X/EMzklz/BnbF
	 HdGQeOtL9Hb3CB1W0v81CiezTI9StVytgrK5G5p0HjhM8wtaqu7tLBdYrWngmwZYIABfQ
	 /VQpJ8RsfI4Gk3uz7BtQAIqrnZ75rRDh8HJ/58ERydfwEDU+YJgSVYNEyfUmsRs/V6dC6
	 npfLL8dRKwHhJRp+h33UezLXdpbmLqachfjLpq7Ir04KQw+jIbTWDjf1zmIvrcRRZ4F4h
	 UZHiQPJFn5lDADEU+ggXCrphUCE9Oa1WZ336aCVXnn4Hc4otqJgTjrLXCcCOQUwGmdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QWrXuckzWC2IHcRApZYxokYzZ8PTJlaC3BeC5V6y+LA=;
	b=VBlbiLpBIntGVkcjTS32+Dkq4Etwel5NdnQA0xU3zGfHjS7VtQwhsr1Z4A4/0StqWA8r
	 MnMLxvzR/5Rz0VXB35sxzoGZgWMRDwFwS10hdUK8A7I0VdcB0ZrEIhLtHa4P6PxWnapb2
	 AC1kVmb46wQ2dKk3+x8iPxvsomvaRWT4T+le99NhyXIF/XcfCGUxe5BCM3dMX8ZZ8uFNx
	 /vv/SrWO2OgnXCu5EVCvEot1FjZpAGJ5bQb3HkvH6ug626M82+bA53yHY/CIqPSWFBEYT
	 O43iLoU9j/eYmljt2alx/SzM05YTujX4OFOJ+X3OflCaK3eSMq5L1n1tRawLkPa4prg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cNaBP/VY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3A5606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 17:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNaBP/VY
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389abda70cbso1522245eec.0
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 09:21:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796750459; cv=none;
        d=google.com; s=arc-20260327;
        b=sTbWFPZi7BUanYAWs4RnBv4PSr2sXMEa2nKsn/oua9CAJ6J66FFT9CE7lqjyqziKwI
         2pUOZJ4egN+T9FS6frN7/zvYRiTJ/csEdBkaw7pIYE9DKpz7kIO9+a+FwACJ6usbiV8x
         Iz5G+doZwt6gd7JnRG4ixKL4Ke+zGoMl05B69rWCgRFkAPraT3Z3GwhfEZDi5CYinb1H
         D0ykQEn8DuGqd4qIZxPasPyQTbdi3vH8cRCYKIiSMNic0GE2PpPr9wFNKgbBl5mZCQuB
         J5YVqEDiZ9Y8DvEVzYV1skY7zH37LnTqDN7DVEU/nGYpOiBs1d6U0ElSQdDTOHcNaDqp
         LUvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWrXuckzWC2IHcRApZYxokYzZ8PTJlaC3BeC5V6y+LA=;
        fh=CcKn8T1goUyyxkLUTIUaXrV6oC4p7pcIxbGvKMwCS6A=;
        b=p9tRZzeLL9m5UFhmm6+n+BPgZNI2JSFwEhMv/QGV89Q5UR6UZzjiu2XMYES4s6MJ0+
         VDmcXzL8KtjXmTB0RuF99UcGqcqRxoUMEM84+Gl+UTz8ceQGeZkXYCK0fDvPZsHxx357
         U9R7NBC8rz20yxSK9CVC6rvPX83v9xNBu8sbAdkt2NdBTh153tm9AwZUf7NWn5Aiv0Q3
         02sgIPFX6sYLVVYtAWhjfFmXE0OmL9LzN5e3rmrTJUZQKV2T54rR42PK4H69Vshb9nuL
         30NGFnr3qgsmp9Alz1ZnTPXe9qQptL5MSxthKQdFGXstYHgauquGe8Do3oTTrtB3hMJJ
         C0Wg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750459; x=1797355259; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWrXuckzWC2IHcRApZYxokYzZ8PTJlaC3BeC5V6y+LA=;
        b=cNaBP/VYfWduCYIh/jJaDsQ+mqM0zgqBRq9QTJjtm09qa8elSYfl3t85CNu8oLdjWk
         GrQo0+wN2fZfkF2Bo5r99SFYFXqtWai8UsnahQO6VYmHroYfT3BVchEbxuXHmX9Uregw
         JIWj/oYXaLB9jPx36jKNJ82D2VlwjoJ3vOge3MiWbyOJklTmfWiy8lu7PX3qSEzOv1kg
         8gjEo+pM0YEteehr4Bf3gRpLY32ti1hpYVHlyz1CKF++oQOjjt6n4N1ZiyXKklYgw+mS
         chKItxP5xvavWl1L/MDwP8X2XaPZ+6Mv3dw4anBIacHjM2NJ4Ons2rH5igXkcuznE6rs
         h0lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750459; x=1797355259;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWrXuckzWC2IHcRApZYxokYzZ8PTJlaC3BeC5V6y+LA=;
        b=18gCpwrz7NNICh7+c08/P0q/rGm0rVk6Dx6IXDxCds+8WWVFMXQ6yZ1EAPGnVLAD1P
         xALKzR4kV3mQ54kKFcR5wFDVxKautImQB+ctsK5b/ZsemYbd7L6GZifgdU6QzpJxs+Cr
         m0GypJGnZssunR4ekNrmRny9UeDa/1q0lZpk+sI89g/QK2ap8X/0pxEgRw3U8fLpoObl
         xTkh3bPhvm8F8hmQFY+QhCFnk3OMzsUd0zCMVxO+NqlxlA9xaZ0quDZIZB1Pod3QQUo0
         EbpvoTu7B02vagHzqFErNqin/NtSxle9j63m7L/yWyCUFWNM2zhZx8RcnBJuoH9BPyRE
         S2OA==
X-Forwarded-Encrypted: i=1; AL+hErGyN/y10s7At2RWU777GDMg4DI+W7b1+mn5Rz7ExMBO/TLMnB8InWyWyuvHn9C+d6AeXuj/i1uRwAbSxw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Nl41Yq7BcMn76X19TxZDt/9TweK9V5fODd8N3BB/FyUJDs4Jv
	b7F2YqpHqvrzuSqUbFhMTlVmqgq8JvSZMjz8F6TysaGULzRNKDl88i+sYvn89jrKWPrXAwFN8fW
	Fp+PkpOPOewjG+Eyem0iZ6BzMd51tpzg=
X-Gm-Gg: AZFdTZeIrNpApya9TVSBtsOwkpsPExrtokIX3R2EJ/uykSLYNwK0oK+2tej8rXyrXYl
	J335woSeELx33Q3VtshcTiSPUDHW1QiFbWpUmZK9GzoOZHD5N/tKvxy08oWL1uCtkwK3yPji189
	1Ry3iavdR1a/JecPyXbjVzOHrh/VMETV5oUhx2MCFeZHlm7L4ZZRwi6dFjRePSYq0XlO4g3BqQy
	rbeudnU7nEfGl173FP7/3XYpy4SjMtAhJRi8/hJbbnMLJp+KA8yrgDNFTcQriSiHDttDV93fUtf
	oBAMU5KRunYCuV+j1ZU8tT3UHmRYzZB3+Wa3A6mJ+kXxIu9AKAS/ntR15uQXyvPC/snJ7DyzZuJ
	OFgn8k5UHU68UOD5Lh6YfwvxNPV6Ab0m6T7hE
X-Received: by 2002:a05:693c:839b:20b0:387:312c:1d5f with SMTP id
 5a478bee46e88-389bc5fbfbemr126436eec.21.1796750459178; Tue, 08 Dec 2026
 09:20:59 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxiqhvKrjD2nQeg@mail.gmail.com>
 <3304e166-c2e6-4bda-bc75-46ca73f836e1@linux.intel.com> <CAGvcwsDMECLevqiy5iY2LOpPAoFknYVp+bJ+HDX8YemdzeUJCA@mail.gmail.com>
In-Reply-To: <CAGvcwsDMECLevqiy5iY2LOpPAoFknYVp+bJ+HDX8YemdzeUJCA@mail.gmail.com>
From: Pe3k <pe3cek@gmail.com>
Date: Tue, 8 Dec 2026 18:20:46 +0100
X-Gm-Features: Aa3M54ptjjUeegvpzLFgFQiIdbJZupKYCTAmKpCBCRICLb39tsAfg0kiEcBMYX4
Message-ID: <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com>
Subject: Re: iommu/vt-d: data corruption, AHCI gets IOVAs inside its RMRR (HP Gen8)
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: iommu@lists.linux.dev, David Woodhouse <dwmw2@infradead.org>, 
	Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, regressions@lists.linux.dev, 
	Jerry Snitselaar <jsnitsel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolu, Robin,

A gentle ping on this one. The one-line change in iommu_dma_init_domain()
(Jerry's 2024 patch, Cc'd now) fixed the silent data corruption on my
Gen8, as reported on 27 Nov; I have not seen a patch posted since.

Is there a direction you would accept? If Robin's late-joiner concern is
the blocker, would it be enough to reserve the regions only while the
domain has no mappings yet, and to warn (or refuse the attach) when a
device with reserved regions joins a domain that is already in use?

The spare machine is still set up, so I can test any patch within a day
or two.

Thanks,
Peter

On Fri, Nov 27, 2026 at 11:13=E2=80=AFAM Pe3k <pe3cek@gmail.com> wrote:
>
> added regressions@lists.linux.dev
> removed linux-ide@vger.kernel.org
>
> Hi Baolu,
>
> Thanks, that is the same bug, and Renato's analysis matches what I see.
> In case you missed it in the other branch of this thread: I bisected it
> to c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu
> ops"). Its parent c062db039f40 is clean, and so is 5.10. Before that
> commit, VT-d reserved the RMRRs in the IOVA space itself.
>
> I tested the one-line change on the spare Gen8: v7.4-rc4 plus
>
> - return 0;
> + return iova_reserve_iommu_regions(dev, domain);
>
> in the already-initialised branch of iommu_dma_init_domain(). Same
> setup as before: intel_iommu=3Don, translated default domain (group 10 is
> DMA-FQ with 00:1f.0 and 00:1f.2), 6 parallel copies of a 10 GiB file,
> and an iommu:map trace filtered to 0xf1f7e000-0xf1f94fff.
>
>   v7.4-rc4 + patch, two boots: clean both times. 0 of 6 copies bad,
>       no DMAR errors, no failed ATA commands, no WARN, and the trace
>       shows no mapping inside the RMRR.
>   v7.4-rc4 unpatched, same machine and load: 1 of 6 copies bad (8 MiB
>       of zeros), 64 failed commands with "Emask 0x40 (internal error)"
>       (40 READ, 24 WRITE FPDMA QUEUED), and the trace shows
>       iova=3D0xf1f7e000 size=3D0 from iommu_dma_map_sg <=3D ata_qc_issue.
>
> So the change fixes this machine. I know Robin's concern from the 2024
> thread (Jerry Snitselaar's patch, same change), that a device may join
> after the domain is already in use, when reserve_iova() is no longer
> safe. This test does not cover that case. On this machine both
> functions are added to the group in bus_iommu_probe(), before any of
> them has DMA ops or a driver.
>
> I can test further patches on this machine.
>
> Thanks,
> Peter
>
> On Fri, Nov 27, 2026 at 6:38=E2=80=AFAM Baolu Lu <baolu.lu@linux.intel.co=
m> wrote:
> >
> > On 11/25/26 02:08, Pe3k wrote:
> > > Hi,
> > >
> > > On the HP ProLiant MicroServer Gen8 (Xeon E3-1265L V2, C204, BIOS J06
> > > 04/04/2019) the AHCI controller is handed IOVAs inside an RMRR that t=
he
> > > firmware declares for it. With the default translated DMA domain this
> > > corrupts disk data on every boot under write load. iommu=3Dpt avoids =
it.
> > > Seen on two machines of this model, on 6.12.118, 7.3.4 and 7.4-rc4.
> > >
> > > Topology
> > > --------
> > > 00:1f.0 ISA bridge [8086:1c54] and 00:1f.2 AHCI [8086:1c02] share IOM=
MU
> > > group 10 (DMA-FQ), probed in that order. The group's reserved_regions
> > > include "0xf1f7e000 0xf1f94fff direct". The DMAR RMRRs covering that
> > > range list 00:1f.2 in their device scope, but not 00:1f.0.
> > >
> > > 6.12.118 (default cmdline)
> > > --------------------------
> > > Once per boot, ~20 min into sustained writes, 23 errors (21 + 2):
> > >
> > >    DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 not=
 167119001)
> > >
> > > from AHCI writeback (ata_qc_issue -> iommu_dma_map_sg). Each one is a
> > > 4 KiB page that reaches the disk with wrong content: mostly zeros, so=
me
> > > with firmware data from the RMRR. No I/O error is reported.
> > >
> > > 7.3.4 and 7.4-rc4 (default cmdline)
> > > -----------------------------------
> > > No DMAR errors. Instead 64-84 writes per boot fail before reaching th=
e
> > > device:
> > >
> > >    ata2.00: failed command: WRITE FPDMA QUEUED
> > >    ... res 40/00:00:00:00:00/00:00:00:00:00/00 Emask 0x40 (internal e=
rror)
> > >
> > > followed by I/O errors and 4-8 MiB of zeros in written files. In one
> > > 7.3.4 run the machine also took an NMI (iLO: "Unrecoverable System
> > > Error (NMI)"). An iommu:map trace filtered to the RMRR shows the caus=
e:
> > >
> > >    map: IOMMU: iova=3D0x00000000f1f7e000 - 0x00000000f1f7e000
> > > paddr=3D0x00000001c94d6000 size=3D0
> > >     =3D> iommu_map_nosync <=3D iommu_map_sg <=3D iommu_dma_map_sg
> > >     <=3D dma_map_sg_attrs <=3D ata_qc_issue
> > >
> > > With iommu=3Dpt both 6.12 and 7.3.4 run clean.
> > >
> > > Suspected cause (not verified in the source)
> > > --------------------------------------------
> > > The domain's IOVA reservations seem to come from the device that
> > > initialises it (00:1f.0, no RMRR). When 00:1f.2 joins the domain, its
> > > RMRRs are identity-mapped but never reserved in the IOVA allocator.
> > >
> > > Reproducer
> > > ----------
> > > Fresh boot, ext4 on an AHCI disk, 6 parallel cp of a 10 GiB random
> > > file, sync, drop_caches, compare hashes. Fails within ~25 minutes.
> > >
> > > I can test patches on a spare machine of this model. Full logs, the
> > > DMAR table and traces are available on request.
> > >
> > > I used Claude Code to run the tests, analyse the
> > > logs and draft this report. The results and logs are from my own
> > > machines, and I have reviewed the report.
> >
> > This seems to have been root-caused in this thread:
> >
> > https://lore.kernel.org/linux-iommu/02b201dd5ea3$02b88430$08298c90$@mac=
helett.com/
> >
> > A fix patch has also been posted:
> >
> > https://lkml.iu.edu/2411.1/00575.html
> >
> > Perhaps you could give that patch a try?
> >
> > Thanks,
> > baolu
>
>
>
> --



--
