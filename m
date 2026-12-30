Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664350;
	b=b+fS52rOxqQ4JFceUjgMlNAp6Vb99I8zu3UfTStbjLV5o0CWPSsBkztIIZU8c+ndC9/J
	 oYg5wRZ/HKM28jfSULWdyPUTqOAzDBWQaGG0x1Vz9DS9BP/bLtp40iosqmGLv4/GOs8od
	 r4uw2+U285tyS+qNPM9MyKbw6DckhiMVFXt98s/t0cnaFWpYPtHljsAh3OVdq6WU1PEX+
	 XKW+BTSFDKlxOzId9pVEHf1M+TZTzCDUHSbydMlr7u76ezPaLJb48xWnPjYcdTelq+URT
	 ANFugplgdJWK53NSwUrAQqDQ+ypBJFNjfASZig/Rjm5UTRT5w/yrwYlxvaDKqNkh4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664350;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=QQZ9210cWRqigxg18r5HMa16Auq30zvhME73G1Oj5R4=;
	b=EtVJ22zNalVJ7WU1tIq+y2GDVR+/qyadQyxE77Pz+//ZxCvjUkIvSIjELscJ+dYUGmJT
	 m2SWptcxB9FcitaIq3Re6aNb9jIMvjDTDY3gUOqPu6RJA1dp0SATOpbhbp2gzeItB1V7Z
	 Miau2Gnma6lfrjabjfNprIbLcIStb9hPkN2Im2KVCAjpE4LQOLTu2rmaaLqkMqWX2JG42
	 9635s74uX+YbGnI9PDhHVJc45svvNkAqOGnku1IGCs4zcYkch24YoaRMvWkloy/7PVAvt
	 EQ3WtSmkzudiCBG9Dcp7Bbvr3FNnVU9XlZ9M8sSokg3DMEjCHl2YVdcjf7B8B+7ExYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q72SsfhO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BABA606A31F
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 20:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BABA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q72SsfhO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798664348;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QQZ9210cWRqigxg18r5HMa16Auq30zvhME73G1Oj5R4=;
	b=Q72SsfhO8aiDFSX5BgnJdGFW6SFE8jaStXKEQ8ZVlA2l60moIAgIizKXwg9MMCqCtE59sC
	IbQi18KyOtV6dFnaO1xZSATjjwpGbx0IyRy+2vZOIevdQOIwR+RqluQ0twRM7gUzaYyfKc
	mFADhWSynUecZvpdg9tKgV4Jli/x5fA=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-553-FoNjJLzqMlaDDNcRwREzlw-1; Wed, 30 Dec 2026 20:59:06 +0000
X-MC-Unique: FoNjJLzqMlaDDNcRwREzlw-1
X-Mimecast-MFC-AGG-ID: FoNjJLzqMlaDDNcRwREzlw_1798664346
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56080ba06fbso64495801cf.3
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 12:59:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664346; x=1799269146;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQZ9210cWRqigxg18r5HMa16Auq30zvhME73G1Oj5R4=;
        b=jLY1Djc5gvnnpMetJY/y2INbHpYT2E4nxxt9MJyrcxcxc+eOYqaUzwsjI1KlKZ/2wk
         cq5rdxknf7XSun/Wlv5qpy5QgnkcZLUGrvf6CJ57FSCz3keiJiYvNGspHoufvM4RBGe6
         xKrWRVbD+ZRX4W6Y8LMF9I6PM3/F0LyEJhg/N6vUfig3BAcfUa1MzhCazWWd2FKXM8j8
         l0KgiJEyaui0JrQYwa53rzTR+CcILnamrEafNrANY7nXOwCnMYYAaz+6cMfnNa2tIXMA
         qyNvnQ1wgkMiJ8Ul144jyDMZiwkxFhKrqLP5D2SHV5e1JTLzHwsRR3uv5MDv+j3ESWpD
         UzZg==
X-Forwarded-Encrypted: i=1; AL+hErH6eWlQ9UOc7gGBidLDzZYuT42bbpRZfNluftZBi+4JlWXrnbpkjSPm9TSNfK72jQAAisnA/mQVO7YbEg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF7dY4Xxd7mbd32kT6WxCrCVOO5AuSXvgY99ZmUqvcY8S0dXNap
	aFepYJmO1p3osO3ykK5TkDUdy2OISmRMqk8F7rLho4HuVX+PZg3dX/OsZfxYof6ivEEVat/QwyX
	uV+CqjNqxpMtdZLEqD20HFhF3pr17+ZSXRs0phQ89SrJys8uG3mvVTHeYvN1ao5UWMJpjERwg
X-Gm-Gg: AZFdTZfBCk8aF5UbKpOMPgbZdNW/NyjK7NDMw97qHUWPTIKEiMXMUAwt6Hg9jg7xOAy
	vzXk/ox9l8mWLrgWyAAt201+OVbGo+Ng8NNh0nesNnYyQgIFDu4bYxx3UiKITKCuGzeUtl9iJJc
	L0vCgjGTuaC8kNrwbwMy33Bj+oneK6PW1AQrz8t9zVVsuwZC1tNLlJZtvu19obfHUeJW+Hwvdvl
	VH3Kaq2K0BMZRj2pmEu/+Uv0cYjcrzwzJsO6Opfj8Avpdobt4m4wmrTQSMDPR5mdmLQkSLfvSra
	65RWDhumJEWzbmD0vjFdbdr5/n2InpuRC4EnsX5/T9zGpvB0jz0sap1nKU3jOhulaJ80K3Vhrdg
	zY2TJDMmfWDU7+naPTeRNfMpnVxXXhNqgC0M/O/8clhVvoZnsURwVeGcPOv3D7i/jZhC/NMXwH2
	Ms7QpvjB79YVBIYMF617YoBxFXyk9tCQWigQofTJ59U9XRAn/hQWo+3UY3piSQY/P4mr0m8Z1l3
	2ZOmv3kG1j/nqsRpiwFzximfY0ZiUuUJrd/sLqnJzHTxhcaRTv0+tIVvGI=
X-Received: by 2002:a05:622a:60f:b0:560:83fa:fbb4 with SMTP id d75a77b69052e-5608f491640mr482306541cf.58.1798664346235;
        Wed, 30 Dec 2026 12:59:06 -0800 (PST)
X-Received: by 2002:a05:622a:60f:b0:560:83fa:fbb4 with SMTP id d75a77b69052e-5608f491640mr482306231cf.58.1798664345784;
        Wed, 30 Dec 2026 12:59:05 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm291736966d6.25.2026.12.30.12.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:59:05 -0800 (PST)
Message-ID: <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
From: Laurence Oberman <loberman@redhat.com>
To: Keith Busch <kbusch@kernel.org>, Peter Jung <ptr1337@cachyos.org>
Cc: linux-nvme@lists.infradead.org, Jens Axboe <axboe@kernel.dk>, Christoph
 Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 regressions@lists.linux.dev
Date: Wed, 30 Dec 2026 15:59:04 -0500
In-Reply-To: <azU994KxLUY8pdgr@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
	 <azU994KxLUY8pdgr@kbusch-mbp>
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
X-Mimecast-MFC-PROC-ID: w3_QW0pPYAFFrzDKizFhcdE7LNjI2nR_tysI5PEcGMs_1798664346
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-30 at 10:23 -0700, Keith Busch wrote:
> On Tue, Dec 29, 2026 at 10:29:11AM +0100, Peter Jung wrote:
> > Hi Keith,
> >=20
> > Thanks for picking up the first series. I now have results for the
> > SN8100 I mentioned in that thread. With the alignment quirk enabled
> > on the same kernel, my drive went from 13 IOMMU faults in five
> > hours
> > to none in 16.5 hours. The request limit stayed at 1024 KiB.
> >=20
> > Two other reports describe the same symptom on the ADATA LEGEND 960
> > and YMTC PC41Q. Both drives ran without further faults after
> > enabling
> > the quirk. The LEGEND 960 evidence is weaker since the reporter saw
> > only one fault before testing the quirk.
> >=20
> > Each patch adds one PCI ID. The series is based on nvme-7.5. The
> > PCI driver object was built for x86-64 with W=3D1 after each patch
> > and the compiled PCI ID table was checked against the original.
>=20
> I did a little more digging into dmapool, and there historically was
> an
> off-by-one error there that prevented vending out the last block in
> each
> pool page when blocks are smaller than a page. That's fixed now, so
> the
> driver can get the last block.
>=20
> Considering the wide spread breakage here (shame on those
> vendors...),
> perhaps we should reintroduce that accidental behavior. This would
> waste
> 1 out of 16 elements for everyone (as before) rather than 1 out of 2
> for
> the broken devices using the current quirk.
>=20
> Before I propose a driver change, could you check whether this
> reproduces on your drive? It needs a kernel without the
> dmapool_align_512 quirk for your device; remove any nvme.quirks=3D
> override too.
>=20
> This is read-only and safe on a system disk. It needs an IOMMU to
> show
> anything, which you all have:
>=20
> =C2=A0 echo 0 > /sys/module/nvme/parameters/sgl_threshold
> =C2=A0 fio --name=3Dprp --filename=3D/dev/nvmeXn1 --readonly --rw=3Drandr=
ead --
> direct=3D1 \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 --ioengine=3Dlibaio --bs=3D128k --iomem_al=
ign=3D512 --iodepth=3D64 --
> numjobs=3D8 \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 --norandommap --time_based --runtime=3D60
> =C2=A0 dmesg | grep -E 'IO_PAGE_FAULT|DMAR'
>=20
> I still don't like the idea of a driver change to work around this
> because we still have the same problem with 2M transfers on the large
> pool that doesn't have a work-around option that allows going larger,
> but maybe large transfers are already not supported by these broken
> devices anyway.


Hi Keith,

Not using the last block sounds like a good approach to me, and better
than adding an ID for each drive.

On the 2M question: the request limits reported in these threads are
256k
for the Intel 670p, Kingston NV2, ADATA LEGEND 960, YMTC PC41Q and FURY
Renegade G5, and 1024k for the SN8100. So at least those should not get
to a full list in the large pool.

I'm happy to test a patch here for regressions.

Regards,
Laurence
