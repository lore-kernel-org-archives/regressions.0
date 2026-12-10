Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912665;
	b=u/ClI+Y11UVJ/l+AQGpmfEMV/tpmt4JKoMC4c1wZ55i+jaDT4mmzhHpHlHWUG3ETawM0
	 vj4TREHm4GVB8eTBSjGUtBvACDDNvKLla4emWk4Vf94R1L8tqnRRcYVSg9GyBSDTlNuTZ
	 +/CmzvtooYU1TdSk7/BZw8g2G/5Ssg+y+ruO2Lz7ZcduI+VYeDg1cR8m0fo08eX4h8owv
	 Q2bL0Wk9Z7JiPrbejxrRU9AM54GQnwXAm3ZeRL61qEmGenE6uPVcEhb7PEGjbD2BvJgRL
	 /llRIssaxYu4cKi2L4lKVBYkhd3OQ8HbfuSNCUhdj6uwtMNROhz7WE51pfNAOyc068g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912665;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=1tR0opVZnKhSFR1VgLDWJXmYS1Q4lduUWV4vTsy/55tlvGFxGzhwS+yrdX7HlRFSzNpi
	 V2U7qpiIwIN25XIpTeXI/pCIVwenpo0xWB5mrDw8u/kUy1MF8p39ecvno+69Ih7uECVVB
	 hK8sTYNSEanxoWeDoj/b4qbTuGj2G9UQRHlyaD2SU2Q5fsyuYnVBEVuykevCFPqFelpMh
	 mwXL0KNpXiLb+S3xQXlUdccA77K5R7bVsozmwOkktciswh9T+VLeuvSYfO5rZ3jnB57uK
	 wTgAWvq3ibd9HR7douCtZvORY4/LpTM85/3b1sE6gQBGWvXDMPA+GzmJHtFC5UBB11Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QWi6uYTg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0C0606A325
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 14:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QWi6uYTg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796912664;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=QWi6uYTg+wVwOYFyA4hTFgD8ZzNUySvWe5J0LTMTjJnGyWTNJ1pNq+DoiGplYCnCuc8Do8
	1rMEv0zhtxYU/u2PUI9PxdtzkJBBbGxFKMpqUPlD0lPgRUkOTo1ZPdUdjoIJOwGQ/QIvK2
	EC7xlb5DdBoUi2Dk2ZuP0xnhLcYnhpE=
X-MC-Rep: binary re single
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-qF5wEu8qNFOvJxdo4BIuwA-1; Thu, 10 Dec 2026 14:24:19 +0000
X-MC-Unique: qF5wEu8qNFOvJxdo4BIuwA-1
X-Mimecast-MFC-AGG-ID: qF5wEu8qNFOvJxdo4BIuwA_1796912659
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91b937ecbb4so40041036d6.2
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 06:24:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912659; x=1797517459;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
        b=ZJ6XabO7aJB7CFMlyngQdZcsbPcWYRcGeVP10u9VYi/iJ1ZdmuwspAoseLXwVzdd12
         TNfjTJqWDubk0QtjYakirGLMxvTzZhdQ1DlbhvJUhiBsWHbxTJ/XP/nMTDsYmluh+9R2
         v3IBfaMXrDo3SZx556ooXVhFKEEy2wvrIfa5m0ACkwzS1i2mJfUpmQZUe7Gd596WjtiI
         gyZB04njq4I6/BBgvrQAQ5vp49efNgoCf9CPzqCzkoFflNnFCpaj6sohV+WjtQxL2DqC
         0mg1aZhqe39A2fyD8p7HmHGrWoemGCJU8IIN1SJUgx4DoZguAx1Ir2YUFiNVOWmCknLO
         9e2w==
X-Forwarded-Encrypted: i=1; AL+hErGg8uOqygxzAQusG/ew/KeXh4JeB8bFwR3Uk/vCbRLByy6kPnd2ERU4IxhG/0sn/6llERAmBqSeIPZx1Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z944FxegXlGxFXIQQFiia9dBLh9rYBKLDq2ZB4N//hCg0ZZBGk5
	mCYSfScbfSeo8PnwJ22kS76ZrvZTLTj5pwZx0II3z8Dv4Lc16H2R3yhEdeFai4F3dhy5qwbsuCt
	yALOOJmthJoc16Y+hxRMo+WuLU6mMQEwHgVRwpC9RXMYfN0PHjud4AkV6quzMmShl
X-Gm-Gg: AZFdTZftkQnL6M8x5QLXUpnyWaBt3B80+gphH1X4brvt6xnV2MIkEARheQRnnKE/fnU
	lRS7r64KfB4fy7+wlxwNTSyXvo4Qz6nWltLEt2pC9ru+yE5zYK1tG4ZB05y4aV2PlqVuIf1R653
	Jg1q+MZAhl/QvqrUFt5eLWp6eM9ez7jaXZoBzEN9AZeZseuRdq2Yf8dmwwDtq+YFZgKnoc2TAvz
	VkNn0pPR2bUkLXh5ifBkZG782ZEv9b5qTk+Rdw6Eb3j5k0c249O77DubY5f9ZBPyua4o1Nj5E5J
	kvEap1PHpxtIhkVwjR3xpoeB+dDYUfpKN5N1CZTbgu6EQtP+3ThhcswlD71HHe++ITwu1jNwDpS
	rPA+tpcpZ0CtfwGJLPJs6D+5OeqyK3rXcGY4bEjKsM3IuNNBBiyMUvXhZp1ZjsebVazwzUypPYv
	8W/cSQ+Zga5PMZWYWAUYNxz9DJz69KkGsvfH+fTUZdz8jdqNJzaIk3Zmg19R5PubfiPze8ecY=
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98043831cf.28.1796912659095;
        Thu, 10 Dec 2026 06:24:19 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98042971cf.28.1796912658453;
        Thu, 10 Dec 2026 06:24:18 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4b5725sm48274421cf.27.2026.12.10.06.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:24:17 -0800 (PST)
Message-ID: <3d51f157ee18023bc3ac79a0496bae027fcac35f.camel@redhat.com>
Subject: Re: [PATCH v2] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu	
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel	
 <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe	
 <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>, Will Deacon	
 <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Aigeus
 <info@aigeus.net>, 	regressions@lists.linux.dev
Date: Thu, 10 Dec 2026 09:24:16 -0500
In-Reply-To: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	 <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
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
X-Mimecast-MFC-PROC-ID: RuEEOH5OAfviZkThMiIb4mT8wN_IMEBQO5bb3yLoBP0_1796912659
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2026-12-10 at 12:23 +0000, Tobias Laas wrote:
> Am 09.12.2026 18:25 schrieb Laurence Oberman:
> > Hi Tobias,
> >=20
> > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> >=20
> > Nice simplification using INTEL_HSW_IDS.
> Dear Laurence, dear all,
>=20
> thanks. The Sashiko AI review is really cool. It suggested me to
> double check whether this many PCI fixups were needed, because they
> were expensive. Knowing this simplification, I can see how some of
> the other quirks could have been implemented differently, although
> they may have been in place for a long time.
>=20
> In any case V4 has passed the Sahiko AI review. Do we still need
> someone else to test the patch and add their Tested-by tag?
>=20
> Best regards,=20
> Tobias Laas
> > Regards,
> > Laurence

Hi Tobias,

My Reviewed-by still stands for v4; the v3 change to only call
risky_device() on a match looks good.

An additional Tested-by is not strictly required, since your testing
on the affected Haswell system is documented in the commit message.
It would still be valuable if Johnathan, =C5=A0imon or Aigeus could confirm
v4 on their systems, particularly the GPU passthrough case, as that is
a different path from AHCI. Beyond that it is up to Lu and Joerg to
pick it up as a fix for stable.

Regards,
Laurence
