Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727941;
	b=qWZ4T9L0UgMURP4vjGYSW4JsBgHNA+Clx6FhBA2jGOCzKtS9NoZno3eM3akgMzijqQaN
	 Vt+nXC3Ee3g+GdxOAPP93E5gRCxwX3hI58jU+ilJkG1AV5/ctJZtApSzUg1OPM3yCo1yJ
	 Wp7IZjwhvyP3FlS9W2XvX9FlSkBQ3CVnO2K58Fk9WG2N1C8NNgn8vAfmYbyyVcX279363
	 bwlUp2AHy86kDEvcUhNAVe4PF/iHYFQXNcYaEG38AX9V/8/ogLC2NwFYlwfkX4+5/yIfJ
	 FD4LLHXMcJNtNAVYrvdMj0fHFMhccQXynCbm0+r1dm2prYE8znRL/tBaiRwbg1i2VsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727941;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=CgIe6J0Nb07FnecXx7W8z+wwkd9mmIU3Alw3gHM3Svs=;
	b=AykMAQcY0tzW7F8j7QgICEkLukDYsHweAUDFPYHfK7IY1lDu0N61DxG1UGshAEXQ8URC
	 XquLvk2GrkhlnQVg4+iJdyRUUOtScs+K/2BSlwS/APslzXFIqOvD/eiU3ezYo0OKuN2tP
	 xtomyO2gvy20dN5gOgQk3xrZ9qJHK5Kt6dLlcfMA/JcErzMrdmXqyhx7O0CLczoNJIBTu
	 YQSWoGh3yNUqoepUb8j/S1HlDALQdq5VjZw23/jsFGZhsIYJhTD4DVmhibSNgtWdbzkim
	 MFg7+q4gkXdNC/YNObI77ADXnI4YSjw4mJSe4iYrmzj7gvv1qyX8CDuwjWH80Mk7A2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jA4UKtE0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7AC606A31F
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 14:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jA4UKtE0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798727939;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CgIe6J0Nb07FnecXx7W8z+wwkd9mmIU3Alw3gHM3Svs=;
	b=jA4UKtE03I4wEwZ+WPi0mvsUvGl3wZYVzKtA3OL3UCM3wataxMZn82djB6NID/lks0+oy3
	v9SKdlWawxFvv84df38v4eMdaSsGgfSs49qr7q+WMJtaK3v9AXYYsxnNO8SMz8DI2MActt
	BmDEb47sR8hOJ05bExUDY/4yxLBgKKI=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-417-K6zqlnIlM4STGUPWXf58tA-1; Thu, 31 Dec 2026 14:38:57 +0000
X-MC-Unique: K6zqlnIlM4STGUPWXf58tA-1
X-Mimecast-MFC-AGG-ID: K6zqlnIlM4STGUPWXf58tA_1798727937
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75f10so1562526685a.3
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 06:38:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727937; x=1799332737;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ByiPZHQyHKV5uLYJwyVb33xeapmN0tHqj6cEaWoprbE=;
        b=NIkWscpq1y6kvKKVSGiIdbCBf2TrbYT55ATVsFTkHufggg0PAjSb5vB+4rgqpfuWc5
         kPuhNN21eoDTXDkkrHvRdLnVBNm596Q2tzE5FSFdl9TyVNqGUkjwyCiSW3Kmke1kKuS9
         a3NsMHmWa4niXkyeT5qO64glh7GM9xJK8AutkL2Yw5JhYxchb+TGCwSXYD1OpiS/fsYs
         6wzgQmn3XrRILTOxyJtdzmMIRq26DVc5+d5ZhLJvcly/zF1+mm1kcN7EkhdrhOk01q9e
         JW4/X2LhwGz2luPf342VbVF/3UWISBP6Xb+KnDjpWC/fbnph4i2Sfzc9Ak/XQECysP4K
         NGsA==
X-Forwarded-Encrypted: i=1; AL+hErGwjT09BD5Wv5Ht+PyS1CRUyinznWxVj2N3ulWXEBojuNWSXmxw8DQknFv29tbpZur/H8/KgQ1AxpB9Ug==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlQYAxNQcTJwBTKHifAM5BVZ2TOUfXebv8gLciK7IQW4/oL/6S
	FPAz8POuJp27z+bWNE6323l89mKRQGDaM+h4ZM3zQJjG/lie4BcST7GSWMaqlSRUtzV8UNWNHXF
	ATm7YCtCeq7kvDfD5qwdNQ5hHARfRjZNJaINU6QLv3De/4QV9tL4Gaic2YYVwMevm
X-Gm-Gg: AZFdTZewMS/Eo4vrZdNexbwSh9rrYE4g7sVZ1BppsNIhcC6CeoTVR5H9GIDeynsD4Si
	r0rz2DWVjeRSA6bvnyKMBbYJahCBXLm0bAnYwljFAuprpGXnMT7dqrAqYjMW1YJvkweB5v53c+q
	Qdpet0AodbFZPCDr252yttBnQaWLeGlFQwB5Ank10iHWyHGmWPMVKTgxtFuUbuuHGKdht86X4Bn
	qdUiqj8B2eBMsiJ/Q4WZOodSDq6RkiWsuK7+cKvVeIIfErd+Q/E7dAukvtispbrxFqcsGaoar6b
	HtNd0ajaGxmtGCb99aCP8HEy7gd9qbQ40/q9egIqeauEmWMPYS5IDPFqlVYJ1eCSkWvI89wC0ie
	TRT3TXgX14BrbDxLA1z36qtzp9MWR5PhDhYijWfnIFuTTZtmt7QDVFTe80TU/h1vR9cIscR4uJK
	7ubg0mcgjDRPOqAjip90j3DrsnYa2wHt61JUfxn1zfGom3oHzcA8OXy/UBhlnz8UB6kKT/F85Hh
	zQFC6he+RpRPjMytk05lXzzuNrPcs8co8AqN4FezF9XDwPiyIyFuL0uTuM=
X-Received: by 2002:a05:620a:4514:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-9562c2ecc02mr5255828885a.26.1798727936715;
        Thu, 31 Dec 2026 06:38:56 -0800 (PST)
X-Received: by 2002:a05:620a:4514:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-9562c2ecc02mr5255823185a.26.1798727936162;
        Thu, 31 Dec 2026 06:38:56 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm2841914285a.8.2026.12.31.06.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:38:55 -0800 (PST)
Message-ID: <cdfc68f63d4aed56b1c382f1c45118c5e9c6b233.camel@redhat.com>
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
From: Laurence Oberman <loberman@redhat.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org, Jens
 Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg
 <sagi@grimberg.me>, 	regressions@lists.linux.dev
Date: Thu, 31 Dec 2026 09:38:54 -0500
In-Reply-To: <azV9TsMyzxx-WbTp@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
	 <azU994KxLUY8pdgr@kbusch-mbp>
	 <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
	 <azV3xCW3bXCo47jd@kbusch-mbp> <azV9TsMyzxx-WbTp@kbusch-mbp>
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
X-Mimecast-MFC-PROC-ID: E_sZsuKDYGmJ7zmVpPcAsGAmOIBgyDjvLmjlgQR5zBE_1798727937
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-30 at 14:53 -0700, Keith Busch wrote:
> On Wed, Dec 30, 2026 at 02:29:40PM -0700, Keith Busch wrote:
> > On Wed, Dec 30, 2026 at 03:59:04PM -0500, Laurence Oberman wrote:
> > > On Wed, 2026-12-30 at 10:23 -0700, Keith Busch wrote:
> > > Not using the last block sounds like a good approach to me, and
> > > better
> > > than adding an ID for each drive.
> >=20
> > Yeah, I underestimated the affected devices, so your previous
> > suggestion
> > really was the better option. I've got a couple of idea testing
> > right
> > now, I'll post something soon.
>=20
> This is the simplest patch that should do it. This would be followed
> up
> with removing the quirk.
>=20
> The trade off is we had the small pool optimization for 2 to 32 PRP
> entries, but this caps that optimization at 31; seeing 32 will now
> allocate from the large pool that always starts on a page boundary,
> same
> as seeing 33 entries.
>=20
> ---
> diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> index d594160b14e51..2be8288ec7a85 100644
> --- a/drivers/nvme/host/pci.c
> +++ b/drivers/nvme/host/pci.c
> @@ -894,7 +894,7 @@ static blk_status_t
> nvme_rq_setup_dmabuf_map(struct request *req,
> =C2=A0=09=09goto done;
> =C2=A0=09}
> =C2=A0
> -=09if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <=3D
> +=09if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <
> =C2=A0=09=C2=A0=C2=A0=C2=A0 NVME_SMALL_POOL_SIZE / sizeof(__le64))
> =C2=A0=09=09iod->flags |=3D IOD_SMALL_DESCRIPTOR;
> =C2=A0
> @@ -1149,7 +1149,7 @@ static blk_status_t
> nvme_pci_setup_data_prp(struct request *req,
> =C2=A0=09=09goto done;
> =C2=A0=09}
> =C2=A0
> -=09if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <=3D
> +=09if (DIV_ROUND_UP(length, NVME_CTRL_PAGE_SIZE) <
> =C2=A0=09=C2=A0=C2=A0=C2=A0 NVME_SMALL_POOL_SIZE / sizeof(__le64))
> =C2=A0=09=09iod->flags |=3D IOD_SMALL_DESCRIPTOR;
> =C2=A0
> --
Hi Keith,

I tested this on v7.4 with four Intel 660p and a Samsung 960 EVO,
intel_iommu=3Don. These drives don't show the problem, so this is a
regression test only.

- 128k reads at a 512 byte buffer offset (32 entries) now use the large
  pool, 31 entries still use the small pool.
- About 9.6 million of those reads with a data compare on the 660p, no
  bad data, no faults, and the same throughput as before.
- 4G of the same size writes with fio verify on the 960 EVO, no errors.

Tested-by: Laurence Oberman <loberman@redhat.com>

One question on removing the quirk: the Micron 4100AT commit says that
drive fetches PRP lists in 512 byte strides. Could it still read past
the page with a shorter list in the last block? If so, that entry may
need to stay.

I had AI assistance (Claude) with the testing.

Regards,
Laurence
