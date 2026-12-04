Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393142;
	b=wI9n33P1LYbFuHgSs/3Fxn7iZRKs9kI9oSnFUJxubYM9q9B2QQtyLYUZd9f9bvTUbV3y
	 a7mS9+L0D4zGhZiscQvx7xmaqf1RQqApfwira1BMUP4vsuYIh33pgWzR3yqtu/CpzBSpZ
	 GIEcv4QqxYS4qI8p8RDGKHHRcc2ruXwaTUNK2FrqUV9MUJwYp9Y101TPsLjeFeDA/AoCz
	 uapC23vucCWX3AKBeuAspn3J9H2NwQnSP5j7lYPi2T6o5Ri0RKNBZBMQgdA+Jzr6E2HbE
	 v1z3QTOzuWGgnzAgrJ+Xz/jVzy48vObymT4TXYCfUHr3DLMftWbBzc06ZoSxq6dXgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393142;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=4H1qlpVUnaqOKhF4b9i4pugD6KxJVaAJtZPF0/t3QIw=;
	b=LNvPyvpV51y7E7zD7LaBx1lseFtV3QyTrNa0TYHbEVdaX2619WXLxoJAaSVLQBqlhkIw
	 E0757NW5Fb35JsJD1ysRl9mLRSGbG4e767yYGRJwSfPJO7FbBxUpwvV/GxVf6LmDXTM21
	 KVjE3LvcFll4dnbVqQC68+whHvQOHy28h9GzClC49smIUM6xafxHlJTSh6wXb4m9wa1hj
	 NqA8hItaljUK1MbbmIml8a6/dKjx7DQLDdr4l1zewbjBJTqHHxDDFoMk2fdiTci6Zwk4f
	 47ibKeNbhBp3fzWwYzlRpmkRBX7Xgmhg9sFq+hfQMM4BNlX4DHb6SZEViPIPL7DFDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZjQUKa0H;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C68606A32D
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 14:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C68606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZjQUKa0H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796393140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4H1qlpVUnaqOKhF4b9i4pugD6KxJVaAJtZPF0/t3QIw=;
	b=ZjQUKa0HSUvdB7kXGfx151oKtO9+o32zee0kbTmrwLooS0EBdk7SFF1Er2oZ/RJJHMy368
	/IwoeGih5ephtQknh3POoZ+zgfzWLMMwiLZdcuV1F1HfB+T7JyheHEAVENY3RHbWkbdaA8
	aod1UnXye/yqc+2GrvqKWy8/epbP1Aw=
X-MC-Rep: binary re single
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-344-DcvZ9PY4P8GTc8iVYIK0yw-1; Fri, 4 Dec 2026 14:05:38 +0000
X-MC-Unique: DcvZ9PY4P8GTc8iVYIK0yw-1
X-Mimecast-MFC-AGG-ID: DcvZ9PY4P8GTc8iVYIK0yw_1796393137
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so10164485ad.0
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 06:05:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393137; x=1796997937;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dZzOZZHXjgpm/NxX/vth0jWmDCwcNIlvOcen25n0h4=;
        b=cVRIuXlxIiY6DxW1WmINlIvScxlYGXDiAx9GLM3Hy+UUxhs6esaxpkJkdVQMr5kYOj
         xuvXT3J0z3P4WANIQSGGQ9elZzQWvMosLu9AXyYzObzFTVI7L1SgJZ75vGZmRKqhhYbu
         jpqrcgjbgyvqSCXnMeh01FUEX0uui9owtiADTv9v8WiAu3P2quwgxAzVVqQqlqWL7xgm
         GKrMpzu1vZMEessPc4SCXehVtEnxh0gyx+LV55BxkfklD9pA/e94Qbw6AeuEMBpXP/XR
         70Jdlb9hLmLcstfq76JZ7+fRVEFCeQEQKEQrywoVAQjzXTmLeGkpdsxkE3zyWjsDs7kd
         QYAg==
X-Forwarded-Encrypted: i=1; AL+hErFlmHd+eSZjlW6ZfLier8995RMAfuYALbr18ylYqRGPT4a9d24e78juxDn/klimQL7ITUSvBhoJWVQzmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlnHgfn7ifTP2TgHpuPtpy8S219xMeJnOBdc8RUUkBouoFsrcp
	b+WYTmU0+/6ufQDHkU0pRXSxh0xp3cstoEOHDn20Ut69ad27lVigQDQTrbto2rrRJ6kmDigB5TU
	OH3fMhJg7KerfXU4L2jrTiZXhIJqSPjoq7vyIHUY9i8dxZ7wv2YIF9Qin48W3lAtj
X-Gm-Gg: AZFdTZeiMA3yPP+eDBbVY9SK72XwmE3TWs5P2cgvJpspR3VOPYDEX0Fm1zW20Ezzon6
	9ldRSr72uBYLYJfedkirUwMMOe+/0YZAU9j+Ai5t0sJ/y5kRDTbMLmQNNqzWkhnfTKdg5XzqbQl
	QoyVnnrtkAltjcgoihw+TyYkvQIEszsKA5l5fkj4iwqMsCn2XQ3i2bf6NVf21w33oLO78NXIJnQ
	Zzt0s19Bbp8dd4yDviVP8IdY45XFv6Lx6kA9formomQtECUdFE4wwYhy4WqWg+Mt3Sb9MtGrz7P
	8HGtoiN6H85hExxjQdj0dY8arjKhhd0t9McijUrXCsHsCOkE6kSnJHVxyu2f9K3mPwVCOKU5YCk
	Ml8HsjMM8PFJyEBgRVOROjFaIVEyDgJ2+7secjxSryjMFiTXWVRzhagGo1EA5Q+gcW626HsV/0O
	FuAPsb0boruGtB34vzd/i6AXjPUbQSBx55rYkpaUnQBUDfrdENw2p3heS27OX+M3zhNxzWEkE=
X-Received: by 2002:a17:902:c409:b0:2f1:70a4:7ce with SMTP id d9443c01a7336-2f1ba1f17a9mr20134445ad.48.1796393137269;
        Fri, 04 Dec 2026 06:05:37 -0800 (PST)
X-Received: by 2002:a17:902:c409:b0:2f1:70a4:7ce with SMTP id d9443c01a7336-2f1ba1f17a9mr20133985ad.48.1796393136701;
        Fri, 04 Dec 2026 06:05:36 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d292sm12396255ad.38.2026.12.04.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:05:35 -0800 (PST)
Message-ID: <988593f8f1fd0936d145895ed06b2de34f63225c.camel@redhat.com>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since
 "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
From: Laurence Oberman <loberman@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>, 70sp <70sp@protonmail.com>
Cc: Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Joerg Roedel <joro@8bytes.org>, Thorsten Leemhuis
 <regressions@leemhuis.info>, Tobias Laas	 <tobias.laas@posteo.de>, Damien
 Le Moal <dlemoal@kernel.org>, Jens Axboe	 <axboe@kernel.dk>,
 regressions@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org,  David Woodhouse <dwmw2@infradead.org>, Will
 Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>
Date: Fri, 04 Dec 2026 09:05:28 -0500
In-Reply-To: <0318408a-20b8-4237-85b2-e522883f5436@acm.org>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de>
	 <awSs5Cw3hFkf4O4T@ryzen>
	 <ec36d13e-e4c2-4bfb-8b50-69d4a1628839@leemhuis.info>
	 <87b1bbd8-8113-4890-8623-738b19a9cc7b@leemhuis.info>
	 <a0ff3156-add0-4f7d-8373-09f95bd7036b@acm.org>
	 <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com>
	 <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com>
	 <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org>
	 <f323c3d62265dfe90fa71514028af4d35f6e2420.camel@redhat.com>
	 <e_efhbm0Vxq0FxO3-QqPkyhGrjzTvBDYmUOsGgmebVSyd0qsXXxYFXwC9sSjRAP06gcpsttHunBLtc0Mmt0cIjEI_0sDXL61lnxHhmuaxWs=@protonmail.com>
	 <l7ImnFzOgVkMzGhZoxCBcI1dAbMnO2NlsstuK-4sh3CyOpWhWAC1RqFIr4CW82iTy3FZe2r1k4EFFtecv5PClmy_mvh10vI9W_W5Z5p-jlo=@protonmail.com>
	 <0318408a-20b8-4237-85b2-e522883f5436@acm.org>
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
X-Mimecast-MFC-PROC-ID: IGwr5OWhSvAdX9XUZGBNbF34YnO2qX8aMt5XRe6MWiA_1796393137
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-11-27 at 07:56 -0800, Bart Van Assche wrote:
> On 11/27/26 5:57 AM, 70sp wrote:
> > I have taken a look at the patches and the entire problem much more
> > in depth, and there probably isn't a significantly better variant
> > to
> > do this.
> >=20
> > In the state before the regression, the kernel was assigning
> > smaller
> > page sizes for some cases, so it wasn't ideal as I thought. I also
> > haven't found a better place for the quirk to belong as there are
> > already exemptions for specific platforms in the code (I thought
> > there weren't). This one is probably fine.
> >=20
> > I am sorry to Bart and Laurence who had to handle this. I thought
> > my
> > patch was bad, so I thought the same about Barts, but it looks like
> > it's the correct way to approach it.
> >=20
> > I was told to repost my patch formally by Lu Baolu ( https://
> > lore.kernel.org/regressions/d931a389-c143-4a6a-931c-
> > bc7025bcefb9@linux.intel.com/ ), probably because it fixes at least
> > my case.
> >=20
> > I think we should wait for confirmation from Tobias and if it's
> > positive, we can send out the final patch closing both cases.
> My LLM came up with the (entirely untested) patch below after I asked
> it to generalize an earlier patch:
>=20
> Subject: [PATCH] iommu/vt-d: Disable superpages when legacy IGD
> engine=20
> lacks them
>=20
> Disable Intel VT-d superpages on bare-metal systems when the Intel
> integrated graphics device (0000:00:02.0) is behind a dedicated
> legacy
> (non-scalable-mode) VT-d engine that reports CAP.SLLPS =3D=3D 0 while an
> active remapping unit advertises superpage support.
>=20
> Per Intel Core processor datasheets (e.g. document 328897, section
> 3.1.2
> for 4th Generation Core / Haswell), the integrated graphics VT-d
> engine
> does not support super-pages and BIOS must disable super-pages in the
> default VT-d engine while integrated graphics is enabled. Several
> BIOSes
> leave CAP.SLLPS set on the default engine (dmar1). Whenever Linux
> installs
> a 2 MiB or 1 GiB leaf entry (PS=3D1) on dmar1, hardware aborts DMA with
> fault reason 0x0c ("non-zero reserved fields in PTE"), breaking VFIO
> passthrough, discrete GPUs, audio, and AHCI storage (exposed by
> default
> once BLK_DEF_MAX_SECTORS_CAP increased to 4 MiB in v6.17).
>=20
> Prior to commit c376a3456d8b ("iommu/vt-d: Remove
> domain_update_iommu_cap()"), domain_update_iommu_superpage()
> intersected
> superpage support across all active IOMMUs, so the IGD unit (SLLPS=3D0)
> masked off superpages on dmar1. After that commit, dmar1 domains
> started
> honoring dmar1's advertised CAP.SLLPS.
>=20
> Check the hardware capability directly instead of matching hardcoded
> CPU
> model IDs. During intel_iommu_init(), look up the Intel integrated
> graphics device at 0000:00:02.0, find its matched non-INCLUDE_ALL
> DRHD
> unit, and clear intel_iommu_superpage before allocating any paging
> domains if that unit is a legacy engine (ECAP.SMTS =3D=3D 0) without
> superpage support (CAP.SLLPS =3D=3D 0) while an active IOMMU advertises
> CAP.SLLPS. Skip virtualized guests, untrusted PCI devices, systems
> without integrated graphics, and newer generations whose IGD VT-d
> engine
> supports superpages or scalable mode.
>=20
> Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
> Reported-by: Tobias Laas <tobias.laas@posteo.de>
> Closes:=20
> https://lore.kernel.org/linux-block/5ad27a97aafbc08a8702d5b90d09cd59@post=
eo.de/
> Reported-by: =C5=A0imon Posp=C3=ADchal <70sp@protonmail.com>
> Closes:=20
> https://lore.kernel.org/r/HYhMd0Klo0XE_yiVY7XmsgyKKFDwKHfKRy22KrycLcYd0V_=
ykA4xdbBMJXkA07YX3os6qK-NhMIVi6ITo-CkNIIF0e-GcI0UwwZmdDhAJ0I=3D@protonmail.=
com
> Cc: stable@vger.kernel.org
> ---
> =C2=A0 drivers/iommu/intel/iommu.c | 48
> +++++++++++++++++++++++++++++++++++++
> =C2=A0 1 file changed, 48 insertions(+)
>=20
> diff --git a/drivers/iommu/intel/iommu.c
> b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..d2c03bec22e9 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -43,6 +43,7 @@
>=20
> =C2=A0 #define DEFAULT_DOMAIN_ADDRESS_WIDTH 57
>=20
> +static void __init check_igfx_superpage(void);
> =C2=A0 static void __init check_tylersburg_isoch(void);
> =C2=A0 static int intel_iommu_set_dirty_tracking(struct iommu_domain
> *domain,
> =C2=A0=C2=A0=09=09=09=09=09=C2=A0 bool enable);
> @@ -2762,6 +2763,7 @@ int __init intel_iommu_init(void)
> =C2=A0=C2=A0=09=09pr_info("No SATC found\n");
>=20
> =C2=A0=C2=A0=09init_no_remapping_devices();
> +=09check_igfx_superpage();
>=20
> =C2=A0=C2=A0=09ret =3D init_dmars();
> =C2=A0=C2=A0=09if (ret) {
> @@ -4266,6 +4268,52 @@ static void __init
> check_tylersburg_isoch(void)
> =C2=A0=C2=A0=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 vtisochctrl);
> =C2=A0 }
>=20
> +/*
> + * Per Intel Core processor datasheets (e.g. document 328897,
> section=20
> 3.1.2),
> + * when the integrated graphics VT-d engine does not support super-
> pages
> + * (CAP.SLLPS =3D=3D 0), BIOS must disable super-pages in the default
> VT-d=20
> engine
> + * while integrated graphics is enabled. Some BIOSes leave CAP.SLLPS
> set on
> + * the default engine, causing fault reason 0x0c (non-zero reserved=20
> fields in
> + * PTE) when a 2 MiB or 1 GiB superpage mapping is used.
> + */
> +static void __init check_igfx_superpage(void)
> +{
> +=09struct dmar_drhd_unit *drhd, *igfx_drhd;
> +=09struct intel_iommu *iommu;
> +=09struct pci_dev *pdev;
> +
> +=09if (!intel_iommu_superpage ||
> +=09=C2=A0=C2=A0=C2=A0 cpu_feature_enabled(X86_FEATURE_HYPERVISOR))
> +=09=09return;
> +
> +=09pdev =3D pci_get_domain_bus_and_slot(0, 0, PCI_DEVFN(2, 0));
> +=09if (!pdev)
> +=09=09return;
> +
> +=09if (pdev->vendor !=3D PCI_VENDOR_ID_INTEL ||
> !IS_GFX_DEVICE(pdev) ||
> +=09=C2=A0=C2=A0=C2=A0 risky_device(pdev)) {
> +=09=09pci_dev_put(pdev);
> +=09=09return;
> +=09}
> +
> +=09igfx_drhd =3D dmar_find_matched_drhd_unit(pdev);
> +=09pci_dev_put(pdev);
> +=09if (!igfx_drhd || !igfx_drhd->iommu || igfx_drhd-
> >include_all)
> +=09=09return;
> +
> +=09if (ecap_smts(igfx_drhd->iommu->ecap) ||
> +=09=C2=A0=C2=A0=C2=A0 cap_super_page_val(igfx_drhd->iommu->cap))
> +=09=09return;
> +
> +=09for_each_active_iommu(iommu, drhd) {
> +=09=09if (cap_super_page_val(iommu->cap)) {
> +=09=09=09intel_iommu_superpage =3D 0;
> +=09=09=09pr_info("Disabling superpages because
> integrated graphics VT-d=20
> engine lacks superpage support\n");
> +=09=09=09break;
> +=09=09}
> +=09}
> +}
> +
> =C2=A0 /*
> =C2=A0=C2=A0 * Here we deal with a device TLB defect where device may=20
> inadvertently issue ATS
> =C2=A0=C2=A0 * invalidation completion before posted writes initiated wit=
h=20
> translated address
>=20
>=20
>=20
Hi Bart,

Tested-by: Laurence Oberman <loberman@redhat.com>

Tested your generalized version (check_igfx_superpage) on v7.4-rc5 on
a non-affected platform, to check it does not misfire: Coffee Lake
i7-8700, Cannon Lake PCH AHCI, intel_iommu=3Don.

  dmar0 (igfx): cap 1c0000c40660462 ecap 19e2ff0505e  (SLLPS =3D 2M|1G)
  dmar1:        cap d2008c40660462  ecap f050da       (SLLPS =3D 2M|1G)

As expected, the quirk does not trigger (the igfx DRHD reports
superpage support, so it returns early). Superpages remain in use:
domain_translation_struct shows 2 MiB leaf PDEs (e.g.
0x0000000136a00082) during 2M O_DIRECT reads from hugepage-backed
buffers against a SATA SSD, with no DMAR or ATA errors.

I don't have affected hardware, so Tobias's results (iGPU enabled and
disabled) are what confirm the fix itself.

Regards,
Laurence
