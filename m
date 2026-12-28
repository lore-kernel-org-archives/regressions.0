Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479595;
	b=XGy4ZztJe/xgSXbW/r6n04bhhkcZstSdrMCgHLsrfeQ/E0nB28N6C9m574OcfdUsoV3Q
	 fYsFS9edFjaXcp8/vhyzbzgWQ2ZRxOEgHP95iF6JApfoiARZUjQr5QdnZI/ObtT3POtg3
	 /ef6iM97/DGldbVXMX4Q7fg4kFH5NImdbhxWIdlU5m0mg50MAUefbjLoW4vuQjJGrXFWm
	 iZR/0E+lUaEeKnKHa3ETJ+rQ+6/Ks/hYB/0jvKXDlb1f8WAaejJRo9ctSqZHhrQ2Hlh4W
	 2JDePq5lqA3HY2Jy26qL77L8Ab6p1zOyZVuiFtJlx0fLB3y13xBjblNIXlsuX4ZOpZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479595;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=GXqzmKi9Bvvpv831DNnbcwNfvlGUTGiy7D7o7kk/y7c=;
	b=r3KXy9zqjrTGmyXCsLUhC5m/4NeTL1jrcrn4YIlQjhc3jKzNHPORSUejEPkWuBaWtvKG
	 iCdET7rHo8xI8gI7wy9lCaxPnPRJbiEhhKFOc0OEHT65BuQsRXLYfy8TJ6wzSoM5Ldysd
	 TOE9cCYOpjcdSc/03565HM2ChmoFL02VUQ1EPg4MGCIBelk6v2KzbD0KHBdSrt9s97PvT
	 JXMqF5uypS57CgYii5btVJ2jNucHMAGPFEYhM1gnFTjsv6FjVgDi3f3+vsDgG219Kyz9F
	 JWm7OpIXvlhL6kQD7FGR7D5FX/U0iZnvKGI9HCn3Sqgm3d7FYyctLI0krnul7Re400g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dbDk3Mur;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF48606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 17:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dbDk3Mur
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798479594;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GXqzmKi9Bvvpv831DNnbcwNfvlGUTGiy7D7o7kk/y7c=;
	b=dbDk3MurY5yax0fP99kd0zbaS4j7eQtQT1Q5z+t0Iom07N9xVKJo2hgpdS6TthLhYByJND
	Pnu2KvtkBKXvKd0bpA9so5YwvYSEBquntpenwnKldvixkQZP235Na+MEk9gHS7Bnm/13Tx
	b+4yOw/uGKCwVxq0PNSqrFsxFxxGM/k=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-226-jWGT5tI2OXG7S_F1a2UVfw-1; Mon, 28 Dec 2026 17:39:52 +0000
X-MC-Unique: jWGT5tI2OXG7S_F1a2UVfw-1
X-Mimecast-MFC-AGG-ID: jWGT5tI2OXG7S_F1a2UVfw_1798479592
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55effa881b1so58287711cf.0
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 09:39:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479591; x=1799084391;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXqzmKi9Bvvpv831DNnbcwNfvlGUTGiy7D7o7kk/y7c=;
        b=U+6l2oZNAGkrL3GUYpGbl7lsMLb5V5Wma766Ewd5jtJLuWoTlZS6WTbn2Tg3zM6zPy
         IzeYivnMN4BtgigjIPW8lLR/ea+g/aKZ2kKZZpGIg8v+NcA9aguWhxIasp5WWmZw+/2G
         vIRyfGAdd0zJ9C3X1u1W4UtlczEC3w9RQoavOJg+h36xaCOsrl9xWYISpARAEmUU3U0g
         0/w7j6l3YghXUNswjghVp9dpSHbzJjMC8Opo83D33d4sOr0hYsc1TGOQqxsCRPeoGsz1
         6NcEee+kRcMx1mWEzDgjy6Ux9OGx+tRU3O38RYQgbEmrLU2wAFBlFuWjiYuRtPHjKzoz
         NRzw==
X-Forwarded-Encrypted: i=1; AL+hErH+YQVNC/qW3g5sXQNvrBiBD9OfpVqm81//zvH+wBr0Lcc5u6DPmQ5bjPgr829Va3sp+VGkG7q5y/3bQQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFjao+1oWDiH0e1QQKqwnnbEEgLmIvn0pLHbKWLyU/tE4Z7KMN2
	TmrYuR/dV9oaCXhrnvTOi47By6ThvfWr8IC+S2yQb1c47aPFO8PlMzzznCeUo1A3mfWr0q4kAYp
	Gh4715rUVsvVYhvmPeGmU3xJ5YIhmXJXmo4W0zFl0Je5E0GkjthklVVqu7Rw4dNWd3Uq5gKO5
X-Gm-Gg: AZFdTZfxGMuh/PsAkPvRZzWgFw7IA3t52qWMiaWBUNf5LL7e2ZNFe5UGf6Uog4qafCw
	o3aIvdvL7KBWc8Jt+slGagob+N102EK3FBX2JZsz9Vbrr57xKT2WaOuUTXrcOUyqPMwhHoy+vOR
	YOdpT33Oi6KqEs8OxvDkkjLX0Go/MfbnKAuinqpXUTZysqsb3RIlUVp3BOnceY3KZ2GB5lJDb54
	PJSo3rWQ7mXHndxJu73eyiTKU1i1H2qNN/GGHejHcC0hYiFeDz/KwfcncAg+Zmv8nXLRp2VAExK
	ZCGqbXxVWWoQ977FgbHJunmxdx1aoqnhPcgUq2SS8U5ldzGOncd+fNE4lMvRgoZ92sVHkshMMY7
	HjpeU4Yt8wgRewHxOrftn01nJzj6vVKdMh8d+YcolBhdzHAFYAtpXqD5hZLGZKkKVhcB92jV0cI
	AzWxwQggFy3lggssdPGo3E/7TMHmKNgYlbQPdGv0Y2u3JCbwFc0sulFcJAMubHdad25NkL5XpLi
	V8fLcbs/Yg8Lb2BHM0MnnqF5Hexzg3Z
X-Received: by 2002:a05:622a:a98d:10b0:560:1f7b:71cd with SMTP id d75a77b69052e-5608f49ad05mr264826771cf.72.1798479591582;
        Mon, 28 Dec 2026 09:39:51 -0800 (PST)
X-Received: by 2002:a05:622a:a98d:10b0:560:1f7b:71cd with SMTP id d75a77b69052e-5608f49ad05mr264826521cf.72.1798479591218;
        Mon, 28 Dec 2026 09:39:51 -0800 (PST)
Received: from [192.168.1.108] ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm233618281cf.2.2026.12.28.09.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:39:50 -0800 (PST)
Message-ID: <d4432d58aef8a33119c31417dd07427b52bc8224.camel@redhat.com>
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade
 G5 (2646:502a) since 7.4
From: Laurence Oberman <loberman@redhat.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Peter Jung <ptr1337@cachyos.org>, "M. G."
 <matthias.g104@googlemail.com>, 	linux-nvme@lists.infradead.org, Christoph
 Hellwig <hch@lst.de>, 	regressions@lists.linux.dev
Date: Mon, 28 Dec 2026 12:39:49 -0500
In-Reply-To: <azKHUPuxkPwG0A8J@kbusch-mbp>
References: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
	 <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
	 <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>
	 <azKHUPuxkPwG0A8J@kbusch-mbp>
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
X-Mimecast-MFC-PROC-ID: 6RvixqO4LLgGQijbiYlDkWQe8kkreDwvpqPxhh1jc8Q_1798479592
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-28 at 08:59 -0700, Keith Busch wrote:
> On Sun, Dec 27, 2026 at 04:00:50PM -0500, Laurence Oberman wrote:
> > This looks like the same problem to me, and I agree with Peter that
> > we
> > should consider 512 byte alignment for everyone.
>=20
> I think the vendor should fix their protocol non-compliance issues
> instead. It's just not right for makers to keep getting this wrong,
> and
> the 2M limit will just hit the same problem with the larger pool as
> you
> pointed out.
>=20
> In the meantime, we can add quirk entries as needed. I don't think we
> should penalize devices that did this correctly by doubling the
> memory
> pool allocations.

Hi Keith,

On Mon, Dec 28, 2026, Keith Busch wrote:
> In the meantime, we can add quirk entries as needed. I don't think we
> should penalize devices that did this correctly by doubling the
memory
> pool allocations.

That makes sense, I agree. Quirk entries it is, and the vendors should
fix their firmware.

One data point: I tested four Intel 660p (8086:f1a8, firmware 004C) on
7.4.0-rc1 with a read-only compare test, using 128k reads at a 512 byte
buffer offset so that the PRP list is full. About 2.4 million reads per
drive, no bad data and no faults logged, so I see no reason to add an
entry for those.

I will look at Peter's series.

Regards,
Laurence
