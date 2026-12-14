Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275094;
	b=McOjkP1oY0twyqzYzTq786SyWI2qjZefzHIsc2XOFC2DFId2I5+F0aWBz6m2jHAwcmCG
	 R41YqQEpTh7IGgBK+ZmP44KbhMdx9F1lCVnXWCSFijAlHyalkLCToWPkO3QQDWlkPhj/t
	 7ucbXWnaE/7cmqdupYzrWRqMJitb6JjAV8RU02XBDyR83ld1zS7kVIUErQhX1DT4UGAf4
	 5xAZwxPnjuK0GZkCBCo+wuLp9mjthxZr02jA8C31iRm16ktlM5FY7Z+q6R3dOnM7RVwDe
	 dH8sXO76qdTrsAa/+wSCF8K0WJ2gBT4VkplAZlewrd/QuZbk5bAAdLMoR3gu4wcVRqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275094;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
	b=L8P6rYA0oIVcF5DOCyJbMZVKmUSEDwu2Hozv9NY/axa6EA/g3gTz4bC2/c0QykHIPCAd
	 rq1KlEpJODd7nztAVGh1d6gYRx6XRoXyrbVHsk1uNYDee1L4MKRcHiN4L5LcdqSLkny8Z
	 1cXym48Eqoytly/s2zhxHNyQoSyaJ8hKKf7m92tjxCIj7S7R/UB1enRtHDHQdFNeZTaXT
	 HikcJ1AWLkapXsNyx/tDOzYQDdfNEdgJnhKsTANC0EL4RbqMco8+TDvqRTf/9y84Lnkpa
	 5r1dFS7vP0hGN7jE0Q4K87fq43xFhyNkulBslaUvT3Kt4uTSdhtuMij+fSMRubqGfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FgUjWkqH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7514C606A331
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 19:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7514C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FgUjWkqH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275092;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
	b=FgUjWkqHEiFfrLJOJhFV0vlWJFjCDQ7rkjIWMF7qL1QuES4FVKJqdbvPiAuBo/k8z6LoUL
	boP4MWhpLjrkf7vZyAJoyqZMPZwY88MEhl8DgXLAJOOTfZ9hSY09ymoahTa7SXP2+MHuUH
	kVOMlSaQFU8cAiS7INiMWUvHni3BFH0=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-356-46ev6LiUMquZJBYndHbBYA-1; Mon, 14 Dec 2026 19:04:48 +0000
X-MC-Unique: 46ev6LiUMquZJBYndHbBYA-1
X-Mimecast-MFC-AGG-ID: 46ev6LiUMquZJBYndHbBYA_1797275087
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so231689eec.1
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 11:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275087; x=1797879887;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
        b=rXI5P6xeMNH19KH4hLUB02yXK/v1xOFKIjhBvNo53WibkQGd6umQZKXm6Sv5Y+iPs4
         SW5K/WEnMKv8QMIWckoTYjNNUmMw6GMKVU6uMD/b8Z3DYY7OUZXrBonier7Bq77dVbRJ
         X8ahj7cvvKnZmkPDD4ZfVjxM52rGNea16Nvc7iqsm7pCpxwTq+DkJt26cw0ECX6z5HIQ
         H+9Rt9v2q3ME8jKKc6Z08nzvqngKZjI1Cop7zUrrT+yUyc2/lLldMj3VIkRcyXS6OWzg
         CbHACJkydANMysv6hnfZN5Cwr7yWhM6JcNqBow5DJzqbXidA1NzWA6Xod6u7dVbWynAE
         E5hw==
X-Forwarded-Encrypted: i=1; AL+hErEQZJPEEt4GWkCRr6t2gfmFrjp77oNNWXWahN3GQ/tCFQ36rpCoOyqtqzLieEL3QssipAxnOi8mjRjhOw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Lae2kE64DikTJugIwuzxpw+0+K+LOO8haQElwrq4QirDbggR0
	YpKRiJn0AvdNAuU7TaikTqocgkGuanF3UCAbqRu2wmSh3e16SYvG0hvVY6U0fBkGeYrJXL9rmE1
	veDHLmF9X+WsjAc0iYMXidu6oUC37SIOirEx22I+lgnRHLTPk+fM9CsUbw/Ox68c9
X-Gm-Gg: AZFdTZc838GFbyCQ1fWpLOCiDlF1YL8oEtbjhWTXuWVMkEWcoSDILNxJKmJfFs4/6Uj
	FC8uQRJRN0IjuAM3DVT36Hwoqfkt9bNDREIhv/XX8SGI6GHZoDO5q3Y0gAWBAfcgWH02kxmK4fO
	9WgLxDd+lcSyv8ExPN9sN++1Jp+x8NoTLHU9PCTm+uKrWbzN4dfs8P8yHtfGZtSOhX4CgdDI+SX
	LdeDWjvtVs12DjMezuBGFPe6XmAT0tbMNRfz1+rJ3A2Fn97oGeYsdzOG+V2wzDefNDcQBb3GITu
	SDlujfr49/daaJMtsoR7qc7IFUvTIYF8qYPn7OphBEErile+ipzjE4XlPwrZNyhmIzjJIheuz0R
	9CFjnBdqygQhDxtpaJBgHkgqhL7T76afobE5fyyshVUlS1BgDFuFvODhIcfTBddWq2kTonwdtbL
	ZdT6vGRcmhcfQKIlol5iFJZYMO5CPNAyyva5b22C3DqxBLrpcPVSqUubqn9hu2zw/59vcEwls1I
	kp3CvrZxA==
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr7520035eec.12.1797275086481;
        Mon, 14 Dec 2026 11:04:46 -0800 (PST)
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr7520008eec.12.1797275085742;
        Mon, 14 Dec 2026 11:04:45 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm30280495eec.17.2026.12.14.11.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:04:45 -0800 (PST)
Message-ID: <691caaea93878178f90805465a34c10e5f0d9538.camel@redhat.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: =?UTF-8?Q?=C5=81ukasz?= Sobala <lsobala1@gmail.com>, Tobias Laas
	 <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Bart
 Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason
 Gunthorpe <jgg@ziepe.ca>,  Joerg Roedel <joro@8bytes.org>, Damien Le Moal
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, David Woodhouse
 <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel
 <cassel@kernel.org>,  Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Date: Mon, 14 Dec 2026 14:04:41 -0500
In-Reply-To: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	 <20261211230317.809355-1-lsobala1@gmail.com>
	 <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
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
X-Mimecast-MFC-PROC-ID: 36MNIlQteKfsgPe7K5_DbGr6E5RbXNdJwu77Wa8DdiE_1797275087
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-14 at 19:20 +0100, =C5=81ukasz Sobala wrote:
> Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell
> when
> integrated graphics is enabled
>=20
> Hi Tobias, Baolu,
>=20
> (This refers to Baolu's suggestion:
> https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.in=
tel.com/
> )
>=20
> Since the early return is being reworked for v5, one more case could
> go into it. Some Haswell CPUs have integrated graphics but VT-d fused
> off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I
> can
> tell it would still log "Disabling IOMMU superpages". The same goes
> for intel_iommu=3Doff.
>=20
> iommu_detected is set before PCI enumeration, and only if there is a
> DMAR table and remapping is enabled, so this might do:
>=20
> if (!iommu_detected || !intel_iommu_superpage)
> return;
>=20
> This is from reading the code (with help from an AI assistant,
> Claude); I haven't tested it on such a machine yet (but I can).
> It is only cosmetic, so feel free to skip it.
>=20
> Best,
> =C5=81ukasz
>=20
> On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com>
> wrote:
> >=20
> > On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > > Since booting with intel_iommu=3Don,sp_off avoids the problem,
> > > disable
> > > superpages early during boot with a PCI class fixup when a
> > > Haswell
> > > integrated graphics device is present
> >=20
> > Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2
> > 8086:0a16,
> > Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6
> > plus
> > this patch, booted without sp_off. This is the AHCI case I reported
> > in
> > https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ih=
buFLbxAJBQ@mail.gmail.com/
> >=20
> > The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> > superpages"). There were no DMAR faults or ATA errors using the fio
> > reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> > write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes
> > on
> > this machine caused fault reason 0x0c on 00:1f.2, ATA link resets
> > and
> > ext4 corruption.
> >=20
> > Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
> >=20
> > Best,
> > =C5=81ukasz

Hi =C5=81ukasz, Tobias,

+1 to the iommu_detected check. On distributions that ship with VT-d
off by default (CONFIG_INTEL_IOMMU_DEFAULT_ON=3Dn, e.g. RHEL), the
message would otherwise be logged on every Haswell system with the
iGPU enabled even though the IOMMU is not in use, which could be
misleading when triaging unrelated issues. From detect_intel_iommu(),
iommu_detected is only set when dmar_required() is true, so the check
covers the default-off, intel_iommu=3Doff and fused-off cases.

Regards,
Laurence

