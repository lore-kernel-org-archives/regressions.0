Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551813;
	b=LyEh4Mp1g4+vln569GlPiJlUIoSW9dqo/PZi+mJS1MM3UvFtyZ6+whpXfqUUGxzMcAqT
	 nSvc7WKcBf/Q7zzjUU9hAFIRab6fgCXrh4Pu8CiaPGfPBYfQek3g9z14Bo2gBjjFxgey+
	 /v4xlTq6LhqHvbozETsQjFwhzWdvwXYewZ6+OcPuiJkzLWUyOTHuDP0QNMecboZ0quouu
	 0hRojYuGlHzA0NmrtekTVFyKSG67nSD7PBpYrZSdQUzxCiE7qMg9gQIg2mLW28zudUrcA
	 tyR91h5UkZjMQum4ni4rQiILk81b/08hQ8moM/brXiqeqYXz8Vbt5y3AWXO6/sHoeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551813;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=IktzIfIbfZdQJ+hpJ2J7DUrvlrzwf/oFcqbOqSve9Tg=;
	b=0Ua0uGnDfOxISfO9DgX9hXb3+XruaFa8v3Pe357/pcM16vGvQkxmxGAmH8mqDe7xJseS
	 jtJ/iRHP8ZrHKgXUT8pa+oa7hwsxw9QGFJauZXJpyD6qkHg8rQkWs+WuOj4pOiUOM/Q+F
	 +WI+vUX7wAKO6J5ZWvg6QbYBIA9IIc0a40c9wSdqVSPcc40pMPjBYOYGxwhJZ4hFHGTKZ
	 FXW+8HDwASRqLy01wM4Ul5EKuci670azqtlQ+fEGXLTJ/AXHI4Ilry5Nv2EkTzKE4QWwc
	 cD+xJKSxpS7X2ea4YoO1Hu2jg+ijs+1Vd18AY5WqflgoGwTuY1dinkomhNdLl+ND+vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WS+yxMTr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5BD606A31F
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 13:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WS+yxMTr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798551811;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IktzIfIbfZdQJ+hpJ2J7DUrvlrzwf/oFcqbOqSve9Tg=;
	b=WS+yxMTrTaIRWpvMOP86Jh60FHWvrPnyLA3aYqjgikZLJFCiz54Plc0MaeSj7juzxFj8xC
	8w3xfpjHg9y7ggr0DBURrRTVqEpPXttMyYWR7/1+XdUi/wyaeZhcDsy6sWoWT+LrZfS7q5
	3zRKtfQzI3wgCz1RfDUzQnD6zIkpmoY=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-572-bgB5-aAsMQ2Mi-r4Esmi6Q-1; Tue, 29 Dec 2026 13:43:29 +0000
X-MC-Unique: bgB5-aAsMQ2Mi-r4Esmi6Q-1
X-Mimecast-MFC-AGG-ID: bgB5-aAsMQ2Mi-r4Esmi6Q_1798551809
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9248b419c90so95338756d6.1
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 05:43:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551809; x=1799156609;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IktzIfIbfZdQJ+hpJ2J7DUrvlrzwf/oFcqbOqSve9Tg=;
        b=aUxm85BkxaCbaeIx9eFL+QmZ+8hX1fAXBxI3uzlFVdh6uUja8egq3zAe0TydsImM3d
         cRaJkCZCqJyVNV+JTCq75xQPNjTs8yGEhze3lUWlVF7I1YIkpOb3Q76AkOIRsNhfDR44
         kiIrx0dKTUVBdHR7ReEQNho7m296qgeHwGDpYh/ulRqHEfOdrT6PhSi8aa+mnsX04HEa
         npILpi/b8yK06gnegIqjg8jKPvlWnC8BWdJRDrbNSUkCNz7E81c67gAB9YswoMz9zNt2
         8faiuuIY80EtjKjnLOIywPoqCwDmGyZ04AG6pJETdnXUZ81tIVY403hcVUuo+7OZ2i9+
         PuAA==
X-Forwarded-Encrypted: i=1; AL+hErHETtz/lOSbV7heP+m2bd/n7t/xfV5dgEBDXJa6O9cxrQayJw7MsA9TzkS1NpRxnSbFj7PsyoeCjBWFqw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH/HY5ZKRigNTS1vCugm/p2lODSQ/I8jYQ2Dx8vpdaAM/xXjOoi
	dKNEIqvxmysL4o2EC67Hv1frb4Qj2CCIWmdLDpHI0oqU+ugi2Tw2XlmZILYaxa0l2K2N4v9i/4d
	A235cYb7QMNijBj8HNmXOjVe4A1fjRucDsiVfnlgoCMQbISKQ8W9kadINlAj/+Z96
X-Gm-Gg: AZFdTZdknqte11Vt66V6d5EDW50mf6CKJhk2XJdHGZwR3aOlbzeAtceVzm/OEyIciwH
	L1ccr/Fqc+C+P+k7/yu5fONFC/y02TIyoUj4ylaQ4zh9T62HNZVXvY8NpHr3bu+ICDJbNBgZ0tO
	oOR9sSTNcWSTjuodLSqbSHYJynpA9iCxXIB5/+GaEAmPWkyCkG/YnT5GyXbC4WiuJ4ea0BejlSP
	Pfa6LVplZ7p016FKihPcTlmiFm8QobzMeoMhDwYgmO4l0UtzAOVwKIexgtHaN97hQyz/opkZptM
	sdzzxoqi7U7rsc6NlxX1ivwkYIEm4jIM1yNxnEsJLdZu/WzTSNTMVOG7deIEpZd5P4FY97J86AI
	WCY1onNJm8AxqOsiZN+R6s8Bi31Mn62OsPmmA1qYAVFTc4FT/MiYSouMqLv4MOPlHDyTREMTRsr
	8F18PJGtg2V27NZ33S6oRe+O8xGHyLkesrvw7KDZB+KYpk22UR+RYyAxHJANPyp1hsz58F87E4B
	OgF3Nyck2o+QgoAMFiyEYzTlIDG5jeU
X-Received: by 2002:a05:6214:2028:b0:924:8d09:fdfb with SMTP id 6a1803df08f44-9249fd9af8fmr409866636d6.5.1798551808750;
        Tue, 29 Dec 2026 05:43:28 -0800 (PST)
X-Received: by 2002:a05:6214:2028:b0:924:8d09:fdfb with SMTP id 6a1803df08f44-9249fd9af8fmr409866256d6.5.1798551808319;
        Tue, 29 Dec 2026 05:43:28 -0800 (PST)
Received: from [192.168.1.108] ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm248341346d6.39.2026.12.29.05.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:43:27 -0800 (PST)
Message-ID: <3900ae54cba9e3637d6bbdeea2d48f253fa3d18c.camel@redhat.com>
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
From: Laurence Oberman <loberman@redhat.com>
To: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 regressions@lists.linux.dev
Date: Tue, 29 Dec 2026 08:43:26 -0500
In-Reply-To: <20261229092914.79885-1-ptr1337@cachyos.org>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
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
X-Mimecast-MFC-PROC-ID: gzOGkXMYTeaYKEl-9-VXP6t1hP_4EUPTL8TVjIDy0fw_1798551809
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2026-12-29 at 10:29 +0100, Peter Jung wrote:
> Hi Keith,
>=20
> Thanks for picking up the first series. I now have results for the
> SN8100 I mentioned in that thread. With the alignment quirk enabled
> on the same kernel, my drive went from 13 IOMMU faults in five hours
> to none in 16.5 hours. The request limit stayed at 1024 KiB.
>=20
> Two other reports describe the same symptom on the ADATA LEGEND 960
> and YMTC PC41Q. Both drives ran without further faults after enabling
> the quirk. The LEGEND 960 evidence is weaker since the reporter saw
> only one fault before testing the quirk.
>=20
> Each patch adds one PCI ID. The series is based on nvme-7.5. The
> PCI driver object was built for x86-64 with W=3D1 after each patch
> and the compiled PCI ID table was checked against the original.
>=20
> Thanks,
> Peter
>=20
> Link:
> https://lore.kernel.org/linux-nvme/20261228161632.188571-1-ptr1337@cachyo=
s.org/
>=20
> Peter Jung (3):
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for WD_BLACK SN8100
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for ADATA LEGEND 960
> =C2=A0 nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for YMTC PC41Q
>=20
> =C2=A0drivers/nvme/host/pci.c | 6 ++++++
> =C2=A01 file changed, 6 insertions(+)
>=20
> base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
Hi Peter,

These look good to me, and thanks for being clear about the limits of
the LEGEND 960 evidence.

One optional nit on patch 1: pci.ids lists 15b7:5050 as both the WD PC
SN8050S and the WD_BLACK SN8100, so you could mention both in the
comment. No need to resend for that.

For the series:

Reviewed-by: Laurence Oberman <loberman@redhat.com>


Regards,
Laurence
