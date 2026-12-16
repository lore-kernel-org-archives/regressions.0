Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446486;
	b=z+Jw+B4/yaNw67rfSfQ75chArGtpCUsWU4UJTZ7OJ+OkMQ2lZuqpL6Jr7DLUFp54ElQy
	 0dqHm8EenaPXv0f/Ee7LDaOV2xUW+W8wAT8bcxfORNeVT0F0RI+2cPi6O6u4RWkiU29zX
	 uOPweYT2FYXBiYSA+HooY6WEOp7JFkaRHSOkxno8Ie60uFyDVMIoeMo98PTwgTfD1AM6w
	 JE5xZAfEB3UzsE830iZGrMzaDZ6ie47pPyXjW3mqF6mOYofgjsQe+aElGeuPUJYAd1VZn
	 o26ZOda8L9uRLREzeVOZ5T98OHAUrwktEKBqegHXUkB4BIdRLPl1zLKoFJPxd66mAEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
	b=Tw6OMhL3IAAECZiAUZWtA41+pN7GrQH2PnfYTSChBc+8dd6QYadXjcK+l/cCowLbCj4N
	 FK9VQdA8mqRUjABHXQ4oxhGEyI+8a4NCpMQEsBlMh50mt99B0Trj3Mf9w473S0GbYrCJ/
	 evKbePD48CJBKUO3dZESFJ3+uz/b+Vz66DoKPMxUVP3ExjjizW4ObPxmVZDUOAk/Oo1JB
	 9SiNWufNuFrmMWmzWHlat6ST3DgkCOJiDUQi+UY16nh6yqDoCVOHiPI6FjYKH7ZRSeNOS
	 Rb1DZnFjR6KglJxnjjefzEH55tlv+Sc9seXHaA8K0EN2FdMaCVlwc1xwlDW9nffyNow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mcXgpMR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF26C606A322
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 18:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF26C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mcXgpMR
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b7839816d1so2937264c88.1
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 10:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797446485; cv=none;
        d=google.com; s=arc-20260327;
        b=pcfT2x/r7TlKOg4Xa3NadVckbUC4VUQ9lMdyzk5zJe1Px99AQ4JQSc4pKYWBX3Hd5P
         i0U/R9j6Pmu0y/OqCSEiO69I1nTC5k+d48s+Hl6J+37n2rFtvIgrZ0g8exK/FBw2CjJN
         9OvB5+KCL45ghNACebJqiheH65wjizHQji2QhVh36xclsdprXy7fsr/tG5E71usP8nrZ
         hLeAddkMXl2X1Y3aRaHVHRkb5hhZkM7k8nn+IgKrwLTW5sV7RnXVc5enh3iimGSQz6oL
         fEm5duZ+7araXV3Q5ZF5OYH3m7SRJ50+8sfLNRCJEvq0ydqO+yV9FrjOi/aDwJgZ6pGD
         yCog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        fh=FrTR8ikW4+bIzupF2ka6xm6v5gDK1F6aO8+xNWpDCco=;
        b=NAhEYXiFTAu+r3r0neoH0BeSvKUXPmMjnzV/F/iRS6PpkysQh0GOcY/K6bHvCMiZ4H
         DJtJO1lR5AM5CQTM387E/lOMqTzApDTQErXGo0wI1pE7855gn5yWk0GbIXTCIC9NFPrS
         9uHKGfmM55wwxTtv0GbwZcSlH8wDr+L53xqEVfYLbYb57SSejHWbeQ0c65yITjTItEDa
         3va18ExYWv1sN6FowR/ENSbJ20NK7ClpVTl1StG0Nmu1vp7jnBvDC9MmwI1bDT/H2Qqy
         zhSARoc8dBgfG3ISxlpGUi1tDPi8OBKcTajF6Uy/B+mu0PRmKsSRe/y+lryabEJZKU8A
         AETw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446485; x=1798051285; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        b=0mcXgpMRlYELrNDC39MfjKpUJgnRymavXbHVTw1tJsujj2elZ9t9jiBhTy7rOE6eQi
         XNCy0z69Y27PQabMmCA7WNpq5cGsmBey6eFAi1Y/rNwbgIrvlqPbqFkqLJ9WvzNsyTJA
         SHb8IgH6p1pikpNxKAN3aYECL2a1UiG4Y/RIJWSGONy7rvdSIYaSEPysFBMETrVMTn+l
         TMx0PGW6r/TIJyO7CTTbgUIcmc9ysHgw0rypRqlf5eLotOXF7luFJSpq26NqYz9AUeDS
         q6LfQP2gnBIt+mH4FwVzfhNAXyP0kzSrK8HvKGq6fo+GHkiBzBRpA4AVd9+HdfWUai4i
         J99g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446485; x=1798051285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        b=PMCEXHpIE5avmGJjLcDQAAAjAw+lR4SuO+3c/L4bke8kPIrDygudSs3g8ATx0DRbni
         x7taaBwsGj9d41aW2g/1QjhIj8GSfor5Rp38GGE6ZQhHIbc7y6P5QrDkSj6IN8WX8JNQ
         Aoj3/gH21r3Amr7Svu2rxYBdXQeIBAKG5993FadWiq/opLaUnKZGoqYKWuBdlVODia15
         Zdh1S3Fo9j3mpxFa3e6Zr4uddXpKm4rQp2xd1jBTBP/+qh52eHbZ0nTwl5MwksWlKYMV
         mpHlxmRCy4U8t4Fmu2SzpYBFVHtmINJwpc4hPDg7/aSXRvqASZCdNNq2kWOhccXoATcW
         utHw==
X-Forwarded-Encrypted: i=1; AL+hErELe6LcbmbMlujWX8fHDQGRZMqmfmwBHHjKbPi5BxWt2lajcjEdasy/vQKW6bfbVCHYhEfGiATHu1SPbQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHzhP0FctxFRKpaf09H8dCtvkiD+3wljhAsMj6vKfITejNgrUTd
	HkXmxpBdj8tPYvvhfJbor93NU4GDtPQO9ukwHb2uj8v8H2kvDaArM04KWgBp3T1NEdgz+mMwX5k
	+cYvF2/+a0U9QfUywDr1XRrbWhepc7P0=
X-Gm-Gg: AZFdTZdtBl6acqpBTIfUMw28hTuh0VwZUUxRXGRYsQ7J3RWul2ju/mp3xEsVomf6a0N
	SOPlNZtzKJty6mkbgryh4Os1y0KIqg0T2UfifsmHMvv8eWaEotp7fWVmLIPM/j+2TfCC8HB/fQj
	6pq1NlG6EcF6fLh9hV9/cn9/WUzeHv0P5OkHzuClXzxsFiO71HGcfK/4Rs+QSu7Mz2ukDOUlkCj
	51Kur9qmxNuH90hv4UYP56TSYeJYCquDtGYDVlHZhWgJ0bYsEmfdjvvg2wvunu+sL74BpQUnFHv
	XezfDRQaiptQCvXaSYqEsG7V4GUKyPs3uwXLdnYohaNbUjvbXj80iadmUv43w69Zm+0ARo7l9sD
	IXn5MPLY5ILwXVtPjcn7QrXt+Ty71ZtfokL+/xs+ydq0m10LDTi6oYsRR/MrAwqIWv4F+M8xDQi
	0EvQUUpQxAsxR9r6s=
X-Received: by 2002:a05:7022:282:10b0:1b6:2f95:597c with SMTP id
 a92af1059eb24-1b8ec2c5beemr3032670c88.21.1797446484597; Wed, 16 Dec 2026
 10:41:24 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
 <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
 <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com> <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
In-Reply-To: <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
From: R H <rhaag71@gmail.com>
Date: Wed, 16 Dec 2026 13:41:13 -0500
X-Gm-Features: Aa3M54pn-AGwj7oR4BaMveWSG116KGELR4I4YMMlCHNjuhbqlBSF7bn2vwaohDg
Message-ID: <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: christian.poetzsch@kernkonzept.com, linux-acpi@vger.kernel.org, 
	linux-usb@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Rafael,

I can confirm that the USB power regression is resolved on my ThinkPad
T470p with the Debian 6.12.122-1 kernel (6.12.122+deb13-amd64).

Physical acceptance testing included:

Booting on AC and battery power.
USB flash drive and external hard drive enumeration.
USB hot-plug following AC disconnection and reconnection.
Suspend and resume on both AC and battery power.
Lid-open wakeup.
Hibernation and restoration on both AC and battery power.

All passed. External USB power and enumeration are functioning normal
now, and no related kernel errors were observed.

Thanks to all of you for resolving the issue. I appreciate the time
and the hard work that goes into it.

Rob
DIM8 Labs

On Tue, Dec 8, 2026 at 2:25=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Tue, Dec 8, 2026 at 6:23=E2=80=AFPM R H <rhaag71@gmail.com> wrote:
> >
> > Hi Rafael,
> >
> > I collected the requested diagnostic log on the ThinkPad T470p running
> > 6.12.121+deb13-amd64 with the following kernel parameters:
> >
> > dyndbg=3D"file device_pm.c +p; file glue.c +p" log_buf_len=3D16M
> >
> > I verified that dynamic debugging was enabled for both source files
> > through /proc/dynamic_debug/control.
> >
> > Additional testing produced the following results:
> >
> > - Boot on AC power: external USB nonfunctional.
> > - Disconnect AC power: no change.
> > - Warm reboot on battery power: external USB nonfunctional.
> > - Connect AC adapter with USB flash drive inserted: no change.
> > - Disconnect AC adapter again: no change.
> >
> > Both USB root hubs and the internal USB devices remain visible
> > throughout testing. External devices fail to enumerate, and an
> > external LaCie drive shows no indication of receiving power.
> >
> > Unlike the reported T480 behavior, the failure is present immediately
> > following a battery-powered warm reboot on this T470p. I have not yet
> > tested a completely cold boot on battery power.
> >
> > The attached compressed dmesg log contains the complete boot log with
> > the requested debugging enabled, along with test markers identifying
> > the AC power transitions and USB tests.
> >
> > External USB functionality is restored when booting kernel 6.12.118.
> >
> > Please let me know if additional diagnostics or patch testing would be =
helpful.
>
> Thanks for the information!
>
> I think I understand the problem, please see:
>
> https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCa=
Rw7ptF=3De1zyFQ@mail.gmail.com/
>
> and my recommendation is to drop the problematic commits from 6.12.y
> because they turn out to depend on other changes not present there.
>
> Thanks!
