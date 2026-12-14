Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254922;
	b=h/jdJypF3Y5FWaTbwtQgn2oEaosPaOqoEMfQgzfXouH2oexk43xo6+wr9nayi4LObEfK
	 JK2ZuwTo1DjtYvGCeQC6G0ZfbZxeGlH5T6VX1V0ljVvKmDhNYezhYGweZ2j0iqidRk9GG
	 NAenHdWqxTRlogQGcmAEvf1YqhVSuhTSQxXIxROT1HSr0cFuXpJs+ubYrCGIr1zji/FTe
	 gWQ5o8OJ5VCwZ/YhHJ/cOWdUjZF11fkIWoQ8MUwHbAg90oEZDE+umCcS0fBA1WSSlqud/
	 7mPGUucv0PTILk0Yz8RSD30zvSwnf8nvunmiAet8H1GdgxKyQcTqUFzfzhT51EuR5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254922;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=N2256I5Uz6Or22CL+DvD/Ndw3qjuzs3nf8EhGkZFKrc=;
	b=lhg0fM0zXOtlUAu8pefb26K+pfcJiXiHDjJjvRLflRd7JkU+Q/uy9ym4EZpIWnui/gyB
	 bYPHEPIemxJrY5ugcG2RUawUMGiCHcuCJ4oeqyVqrb/5BLNsuZEYBYtFYwaNfDQHGRq1b
	 s3m60ANueYoiXE+sTWcR5IusR5QaExKKP1r1ExBAMO2adhuGaGz9uPp6ls8a34WYqNvdq
	 +Yn/5GyHww3XZCVXZOWgczPa4cUmahbcdTavlEuDycSVFOH6pLCnbQd25anf9uxl/O9wd
	 pzgwIhEfXOOOJnDkvR8cpcuMmK5w5Tbv7erIslnIQfL49r+SqnGotnTfmeRLBCwqyQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d5kd9Y5K;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81AC606A32D
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 13:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d5kd9Y5K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797254920;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=N2256I5Uz6Or22CL+DvD/Ndw3qjuzs3nf8EhGkZFKrc=;
	b=d5kd9Y5KrRnP6X6TIG4nV946UdXrMqroF8ljEcTVq5mxQee/8zy2oXoHpVnbjQYkeBk6xE
	8tiINhXLz0rhAXvgL+pFpN4hpISuGqBKDXOGRTA7lXTR82Nb6aMaE9dfyYQJCqNpdORkJ2
	hP5U9uTov4o4hiuZyNQVk1/e94fbpVU=
X-MC-Rep: binary re single
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-68-mBPxWd7PNkC-YqITsMp5Bg-1; Mon, 14 Dec 2026 13:28:38 +0000
X-MC-Unique: mBPxWd7PNkC-YqITsMp5Bg-1
X-Mimecast-MFC-AGG-ID: mBPxWd7PNkC-YqITsMp5Bg_1797254918
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so1831290b3a.3
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 05:28:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254918; x=1797859718;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vBr4dxhUW3U07daX6JJBMYrwPB9wKs10/4I0xf2sOA=;
        b=gPi93wc4pHSUekZwmjz7V/kHLIBaMLXEodeKTH05fGigMPkNeLpLDn+bAlyePxlISw
         hJKqeT+rO2KLxkQDnwJU1xg2jWcUClFvbBAvYPz2FqbA7wYNugHsHjardN51agzPDP5t
         epl2tGwiAjcDao45x+MCs3khYmQngjq5J1+de6d0g65tlNNZS8flrZee3mD+HCb29j9b
         IFWmSO1Y72dW6iPhBUcB2b+ClzaXjn7hkN8XhfyOSjrzy6W4lOoYcOp7TkTKsFe1Qlno
         QPHpwqqyFdLbBNaNgkbhwgmOAuyb78wEKocX18h8XGFvsQk9GtGrqcI34KZtD2JVZ4G5
         BOyQ==
X-Forwarded-Encrypted: i=1; AL+hErHcXKJxeNy7YIQNGzSyFGHNwuJ/We7P6n2DfGV+uTp0Y8YTH0JgWyQzT2R+yspJn+teFuP9/JqKv2ZI8Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGFkO315aZCU49WpBb2EQgKOUdekPgi681KDaWtJcnWK15dMLN8
	jYk5npx9nmKeBBu2+vp3jYvPGpO2JxSyAo5g8sEVLSm4JImsCOfruYI5KyHd46ZQy64Y+ZLbzfV
	yd//sQ2V2994aaNQgVqf290aymefhZj4X2P+vfmxNfA5VwAf8BI4lmVwriU0uqLO/
X-Gm-Gg: AZFdTZfdBvUZWWEa3I6HRO3kw+dSgd1cgMw3FPNNZRYT4wmLvaQ5L/9lALHsnmW5i6j
	aRRbgmYLPqYyvEYjkGO1Nb8Wx9fKDy7WNOowv6S2M9q6HZcGeI2zdsQE6A2ontu/JLCiQA6a+oN
	zt6PMB8B12lWA8m9U21guI/R0qgYNwa4Dj+IOJdVW1/V6Lp+Aiz97J+vj9XzVipaJU9x2O/xJkC
	ybqM7tTD8hEy8hYGlZ1my95YRyRfWIB1OlJ6vkP2m9KL/xstCpOnpxAD+8RIIhRdS3cgMSR8hIS
	5hLat4SGfnhpLXLCsIH9OsgPNv9kx5/PdQA9+msNx0l27NyZXa4cQ0v2j0mfU6CQnEzrbvq4qeO
	Rkm1OWwH3ki0GROixRnGHdgiU6HmmVig+gC1fPVyio8HP4YvGu1laDd3ROkNjPtNeKeveUxGGiR
	Nr3I3a0bWuk1RtYyM9wC8IjA0M3hMY/BqG/wEK3Wh+rskxEWvFjuBk0RUT8YpHgULTjXKibNn87
	YwkJjuZMQ==
X-Received: by 2002:a05:6a00:1784:b0:8d6:d253:1e95 with SMTP id d2e1a72fcca58-8e9eb2a2baamr4806535b3a.58.1797254917226;
        Mon, 14 Dec 2026 05:28:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1784:b0:8d6:d253:1e95 with SMTP id d2e1a72fcca58-8e9eb2a2baamr4806494b3a.58.1797254916656;
        Mon, 14 Dec 2026 05:28:36 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448ad725sm3687456b3a.20.2026.12.14.05.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:28:35 -0800 (PST)
Message-ID: <0d199acd85da66a8f2361eeb724978fa826bc9f8.camel@redhat.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>, David Laight
	 <david.laight.linux@gmail.com>
Cc: Baolu Lu <baolu.lu@linux.intel.com>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, 	sashiko-reviews@lists.linux.dev, Johnathan
 Chan <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Jason
 Gunthorpe	 <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Damien Le Moal	
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, David Woodhouse	
 <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel	
 <cassel@kernel.org>, Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Date: Mon, 14 Dec 2026 08:28:30 -0500
In-Reply-To: <0F1E398F-1347-4554-B354-768F696F8FA3@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	 <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	 <c42933be-35b5-4621-9981-a32dcb544230@linux.intel.com>
	 <20261213103130.4117b1ae@pumpkin>
	 <0F1E398F-1347-4554-B354-768F696F8FA3@posteo.de>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7dLxtD2i4Vc8UfU21OIrnz8qCvSEyWDVJ040wDC103Q_1797254918
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2026-12-13 at 22:18 +0000, Tobias Laas wrote:
> Am 13.12.2026 11:31 schrieb David Laight:
> > On Sun, 13 Dec 2026 16:20:47 +0800
> > Baolu Lu <baolu.lu@linux.intel.com> wrote:
> >=20
> > > On 12/10/2026 4:00 PM, Tobias Laas wrote:
> > > > Intel Haswell client processors have two DMAR units, one for
> > > > the
> > > > integrated graphics (dmar0) and one for all other devices
> > > > (dmar1). While
> > > > the latter supports superpages, they must be disabled when the
> > > > integrated
> > > > graphics is enabled to avoid DMAR faults. According to section
> > > > 3.1 of
> > > > volume 1 of the Intel Haswell client datasheets (328897-010,
> > > > 328901-006
> > > > and 329001-007), the BIOS is required to disable superpages in
> > > > this case,
> > > > but unfortunately some implementations fail to do so.
> > > >=20
> > > > This can result in DMAR faults such as:
> > > > DMAR: DRHD: handling fault status reg 3
> > > > DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault
> > > > addr
> > > > 0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE
> > > >=20
> > > > Before v6.13-rc1, the superpage level used was the smallest
> > > > common
> > > > denominator across all DMAR units. Since the Haswell graphics
> > > > DMAR unit
> > > > reports SLLPS =3D 0, superpages were not used when the integrated
> > > > graphics
> > > > was enabled. In this case, the BIOS exposes two DMAR units; it
> > > > only
> > > > exposes one DMAR unit when integrated graphics is disabled.
> > > >=20
> > > > Commit c376a3456d8b ("iommu/vt-d: Remove
> > > > domain_update_iommu_cap()")
> > > > changed this by determining the supported superpage level
> > > > independently
> > > > for each DMAR unit. So the non-graphics DMAR unit can now use
> > > > superpage
> > > > mappings even though the graphics DMAR unit does not support
> > > > them,
> > > > resulting in the faults described above.
> > > >=20
> > > > Various non-graphics devices can trigger these when
> > > > intel_iommu=3Don,
> > > > including an NVIDIA GeForce GTX 970 passed through to a
> > > > QEMU/KVM guest,
> > > > an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device
> > > > 1f.2).
> > > >=20
> > > > The issue is more easily triggered with commit 9b8b84879d4a
> > > > ("block:
> > > > Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased
> > > > the default
> > > > max_sectors limit from 2560 to 8192. Since a superpage mapping
> > > > can be used
> > > > for I/O requests when max_sectors =E2=89=A5 4089, this change uncov=
ers
> > > > the problem
> > > > on my system: the kernel fails to mount the rootfs (XFS) on a
> > > > SATA SSD
> > > > connected to the Intel AHCI controller due to DMAR faults.
> > > >=20
> > > > The issue can also be reproduced with the following commands:
> > > > echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed
> > > > before
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # =
v6.17-rc1
> > > > echo 64 > /proc/sys/vm/nr_hugepages
> > > > fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly \
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 --rw=3Dread --bs=3D2M --iomem=3Dmmaphuge -=
-iodepth=3D8 --
> > > > ioengine=3Dlibaio \
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 --runtime=3D30 --time_based
> > > >=20
> > > > Since booting with intel_iommu=3Don,sp_off avoids the problem,
> > > > disable
> > > > superpages early during boot with a PCI class fixup when a
> > > > Haswell
> > > > integrated graphics device is present (using INTEL_HSW_IDS from
> > > > include/drm/intel/pciids.h ).
> > > >=20
> > > > The issue appears to be limited to Haswell client processors:
> > > > earlier
> > > > Intel Core generations do not support superpages in their
> > > > IOMMUs, while
> > > > both DMAR units support superpages starting with Broadwell.
> > > >=20
> > > > Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an
> > > > Intel Core
> > > > i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).
> > > >=20
> > > > Fixes: c376a3456d8b ("iommu/vt-d: Remove
> > > > domain_update_iommu_cap()")
> > > > Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > > > Closes:
> > > > https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilic=
on.dev
> > > > Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > > > Reported-by: Aigeus <info@aigeus.net>
> > > > Closes:
> > > > https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.=
intel.com
> > > > Reported-by: Tobias Laas <tobias.laas@posteo.de>
> > > > Closes:
> > > > https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
> > > > Suggested-by: Bart Van Assche <bvanassche@acm.org>
> > > > Suggested-by: Laurence Oberman <loberman@redhat.com>
> > > > Link: https://askubuntu.com/q/1565093
> > > > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
> > > > Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
> > > > Link: https://bugs.debian.org/1112627
> > > > Link: https://github.com/omacom/omarchy/issues/12550
> > > > Assisted-by: LLM
> > > > Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
> > > > Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > > > Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
> > > > Co-developed-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > > > Signed-off-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> > > > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> > > > Cc: stable@vger.kernel.org
> > >=20
> > > I would like to express my sincere thanks to everyone who helped
> > > report,
> > > test, root-cause, and ultimately put together this fix. Great
> > > team
> > > effort across the community!
> > >=20
> > > > ---
> > > > Changes in v4:
> > > > - Resending because my email client broke the lines incorrectly
> > > > Changes in v3:
> > > > - Minor update of the loop to only call risky_device when there
> > > > is a match
> > > > =C2=A0=C2=A0 to avoid warnings for devices where the quirk does not=
 apply
> > > > =C2=A0=C2=A0 (identified by Sashiko AI review)
> > > > Changes in v2:
> > > > - Fixed a logical error in the description identified by
> > > > Sashiko AI review
> > > > - Merged the 60 DECLARE_PCI_FIXUP_HEADER into a single
> > > > =C2=A0=C2=A0 DECLARE_PCI_FIXUP_CLASS_HEADER re-using INTEL_HSW_IDS =
from
> > > > =C2=A0=C2=A0 include/drm/intel/pciids.h as suggested by Sashiko AI =
review
> > > > ---
> > > > =C2=A0 drivers/iommu/intel/iommu.c | 29
> > > > +++++++++++++++++++++++++++++
> > > > =C2=A0 1 file changed, 29 insertions(+)
> > > >=20
> > > > diff --git a/drivers/iommu/intel/iommu.c
> > > > b/drivers/iommu/intel/iommu.c
> > > > index 5a2e705a2f2e..4121656cb269 100644
> > > > --- a/drivers/iommu/intel/iommu.c
> > > > +++ b/drivers/iommu/intel/iommu.c
> > > > @@ -23,6 +23,7 @@
> > > > =C2=A0 #include <linux/syscore_ops.h>
> > > > =C2=A0 #include <linux/tboot.h>
> > > > =C2=A0 #include <uapi/linux/iommufd.h>
> > > > +#include <drm/intel/pciids.h>
> > > >=20
> > > > =C2=A0 #include "iommu.h"
> > > > =C2=A0 #include "../dma-iommu.h"
> > > > @@ -4143,6 +4144,34 @@
> > > > DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e30,
> > > > quirk_iommu_rwbf);
> > > > =C2=A0 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40,
> > > > quirk_iommu_rwbf);
> > > > =C2=A0 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90,
> > > > quirk_iommu_rwbf);
> > > >=20
> > > > +#define INTEL_DEV_ID(_id, ...) (_id)
> > > > +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
> > > > +=09INTEL_HSW_IDS(INTEL_DEV_ID)
> > > > +};
> > > > +
> > > > +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> > > > +{
> > > > +=09int i;
> > > > +=09/*
> > > > +=09 * Haswell requires superpages to be disabled when
> > > > integrated
> > > > +=09 * graphics is enabled
> > > > +=09 */
> > > > +=09for (i =3D 0; (i <
> > > > ARRAY_SIZE(intel_haswell_igfx_dev_ids))
> > > > +=09=09=C2=A0=C2=A0=C2=A0 && (intel_iommu_superpage !=3D 0); i++) {
> > > > +=09=09if (dev->device =3D=3D
> > > > intel_haswell_igfx_dev_ids[i]) {
> > > > +=09=09=09if (risky_device(dev))
> > > > +=09=09=09=09return;
> > > > +
> > > > +=09=09=09pci_info(dev, "Disabling IOMMU
> > > > superpages\n");
> > > > +=09=09=09intel_iommu_superpage =3D 0;
> > > > +=09=09=09break;
> > > > +=09=09}
> > > > +=09}
> > >=20
> > > One minor suggestion: could we return early if
> > > "intel_iommu_superpage =3D=3D 0"? For example:
> > >=20
> > > diff --git a/drivers/iommu/intel/iommu.c
> > > b/drivers/iommu/intel/iommu.c
> > > index 4121656cb269..2b9e6351d56f 100644
> > > --- a/drivers/iommu/intel/iommu.c
> > > +++ b/drivers/iommu/intel/iommu.c
> > > @@ -4152,12 +4152,15 @@ static const unsigned short
> > > intel_haswell_igfx_dev_ids[] =3D {
> > > =C2=A0 static void quirk_iommu_no_superpage(struct pci_dev *dev)
> > > =C2=A0 {
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int i;
> > > +
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!intel_iommu_superpage)
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 return;
> > > +
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Haswell requ=
ires superpages to be disabled when
> > > integrated
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * graphics is =
enabled
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 for (i =3D 0; (i < ARRAY_SIZE(i=
ntel_haswell_igfx_dev_ids))
> > > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 && (intel_iommu_superpage !=3D 0=
); i++) {
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 for (i =3D 0; i < ARRAY_SIZE(in=
tel_haswell_igfx_dev_ids);
> > > i++) {
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (dev->device =3D=3D
> > > intel_haswell_igfx_dev_ids[i]) {
> > =09&&
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 if (risky_device(dev))
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return;
> > >=20
> > > > +}
> > > > +
> > > > +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> > > > +=09PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16,
> > > > quirk_iommu_no_superpage);
> > > > +
> > > > =C2=A0 #define GGC 0x52
> > > > =C2=A0 #define GGC_MEMORY_SIZE_MASK=09(0xf << 8)
> > > > =C2=A0 #define GGC_MEMORY_SIZE_NONE=09(0x0 << 8)
> Hi David, hi Baolu,
>=20
> of course I can move the early return for intel_iommu_superpage =3D=3D 0
> from the for-loop condition to a separate if statement before the
> loop for better readability.
>=20
> But before sending out a v5, I would like to understand David's
> comment: what is the motivation for merging both if statements? To be
> honest, I don't see how this improves the code, because I would still
> need an extra if statement to set intel_iommu_superpage =3D 0 when dev-
> >device =3D=3D intel_haswell_igfx_dev_ids[i] && !risky_device(dev) .
>=20
> For comparison, the suggested approach would look like this:
> for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (dev->device =3D=3D intel_h=
aswell_igfx_dev_ids[i] &&
> risky_device(dev))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 return;
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (dev->device =3D=3D intel_h=
aswell_igfx_dev_ids[i]) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 pci_info(dev, "Disabling IOMMU superpages\n");
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 intel_iommu_superpage =3D 0;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 break;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> }
>=20
> compared to the original approach
>=20
> for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (dev->device =3D=3D intel_h=
aswell_igfx_dev_ids[i]) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 if (risky_device(dev))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return;
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 pci_info(dev, "Disabling IOMMU superpages\n");
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 intel_iommu_superpage =3D 0;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 break;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> }
>=20
> > > If you respin this as v5, could you also address the findings
> > > from
> > > "./scripts/checkpatch.pl --strict"?
> Okay, if I understand correctly I should remove "Assisted-by: LLM".
>=20
> Regarding the checkpatch.pl warning about a too long line in the
> commit description: I believe this is a false positive. The following
> line is 74 columns long, which is within the 75 column limit
> documented at
> https://docs.kernel.org/process/submitting-patches.html=C2=A0:
> for I/O requests when max_sectors =E2=89=A5 4089, this change uncovers th=
e
> problem
> However, checkpatch.pl seems to count =E2=89=A5 as 3 columns, presumably
> because it is 3 bytes long in UTF-8 encoding.
>=20
> Best regards,
> Tobias Laas
> > >=20
> > > Thanks,
> > > baolu
> > >=20

Hi Tobias, Baolu,

The early return Baolu suggests reads better to me, and I'd keep the
nested risky_device() check inside the match as in your original
loop; folding both into one condition doesn't seem to simplify it.

On the checkpatch long-line warning, I agree it's a false positive
from the multi-byte "=E2=89=A5". Writing ">=3D" instead would sidestep it.

My Reviewed-by still stands for a v5 with these changes and this has
already been well tested by multiple folks here already.

Regards,
Laurence



