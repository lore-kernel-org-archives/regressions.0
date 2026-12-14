Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232895;
	b=gOovFPjAQcwfAAjlvp32BQNy7pOUyqWZ9krfXbSMZq8lEjVjckScEuRliY9wPYS8quLc
	 3ShjKt495W0ziNelvtS31oibd0vSkmYOS2ug8CnyTsVmgzodRiWAg60w9a6x30iY+Iv2c
	 +f2GvJ/DReiNBdv9KRKbLVVB8yiQiVfqGK2zXwqsTjmWK+6pKE88DumLaiiEyb7gBpLBH
	 ESI5uvDjln6kwOlC+MYKxHSNSmCrc2241wH+q+e74lMXy7EGtULV0/sfpEGytf8XWN1IA
	 naW14KceKhkSFxgHVlrcBSNbTyk/gpxgP4XnF5YpQhqFm99fAPnliPg8pACNdvf9Wug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=emqymTo7wPcZCV2HP6qJsAa+sObD5LIoMKVdBkthtpg=;
	b=5CsaDq6sj9/nkDBshwhWWEvSpRnatAAoWhoZBzAxa8KPcsiWm/vYCIN9hxEkJee11XEh
	 VRnB1yz2EXtPsuL8DxhewQSldLGA0VIMLQmDFI1BUUtSUPYYahTqGsDK9NAw71/iBXKY2
	 s1sZ6pZswGT/1cd1LqzeRqRnzBbLzgF5M88QNn6CbdSUDM9UOW5rw2twaSTUuizcd9ScW
	 MRsdSgc3hrppgWx6lmDsWsdcKjQcipVVxsJI/ATLSoadYIl2e28RV20WM4efevqglHH6G
	 mbbtvfZyMZoY6+0oWOT6p8vH+uDJd1337Bs6rqWdpMeKdtsWdUFaeD6tqkvozcmH5nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDVZ+WPn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26AEA606A327
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 07:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26AEA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDVZ+WPn
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so6582751eec.1
        for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 23:21:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232894; cv=none;
        d=google.com; s=arc-20260327;
        b=Bt32Hg3zIqJXmAYsv0T3BmK8JDDd8mLNwntyZbWr4TX9mEwWxy6i6MRTCT4IoLKSrT
         lX3NUyPNkOrGxyVNMjGd9QR6FPiGF5RaLllhrbzgQWd1bJ8HdfYYi+5m/sAOGx4GiXt7
         kjbJVByFjkL/dfRf4Ta+QvLwgjDVGLrIEPwRhAkytVewQww3u8am13iV8WEod5PqRnIe
         dFFxrivuXdgDcvdqQmjPKhFSisA2yyO6GtiT3DRamJQS4n5lk+b2vEWTchJxyJh6l2Eb
         WCbaQaqX8J/ya3ad8BSx9srJ6mxGi1scHut4VfxigS6LL6pkGxruPfvFYJPet8gKYl9J
         iIZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=emqymTo7wPcZCV2HP6qJsAa+sObD5LIoMKVdBkthtpg=;
        fh=46uTTEAROUGX43PjOS48x/AXuC7IuCiLUpR98OLDclM=;
        b=RDNJuVjxlTLWJPTUf1IMQVUnPsbd2k2YyH8lDcCQe2eFCOJQzydORgu+tAdsbBCIxi
         CsAR3rAUPFymOrssWP7DDlywLgX/4i0gqmPVYqUCZeM74EkRxaYeVbTCRDpyxo3UmqDS
         kLRMIGaUYZTcWcDsqo/kMcQR9z5gSDg1MQLrwDNqiuO4Sjb3WQf/Qwt6WHvC+P3cWOpK
         kC295vRSFARPEc5Sbd+0O72ajWJi6p6TRJ1cB+QYvR9MJIFjdnmnHV5CAnz3hFlzRsk0
         RMd48SLpZ5EE5yk1LkdqZkEtJpVI6QgzAsopnCZc96tSZdj9ECVkUe6R2oCd8tqCWjI0
         fCPA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232894; x=1797837694; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=emqymTo7wPcZCV2HP6qJsAa+sObD5LIoMKVdBkthtpg=;
        b=tDVZ+WPnUXHT0hxLUZBeESxjqrA8OIStfrP/ztN5AI7kupZLGxkpu4+Ezg8ASdYsGu
         TUrlDs03Y9ZOf1EqsS+5ucS9tStQ/S/vyeHtVgEj3N2QgwNnF3pD5PP788AOVmHY7u3/
         TkprL/legG6YGwANvCnZY4ojkgdYYPtu4sVG+fDINEbkEwMnpkv7OHuGFyVFoRSraONS
         Afh0+hdzpkbw/jt1VFpvLC8V+YGb2N1cEKdFfQFKP8X09ms0L3e9vEHCWiT7WTnKovUt
         amJ2cSbIxZokz6TXO7hVTJZqAeBYc9piD0Tf7xcmZOHaOBMRvp9dMfRll3MoRL1xB8O+
         +yKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232894; x=1797837694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emqymTo7wPcZCV2HP6qJsAa+sObD5LIoMKVdBkthtpg=;
        b=lR95RO5cVVDpjVc78jxpGOvyxpp+pJ0hCO6fX/jndZLgH5lPIdcfGqcTAMmdcb2a8I
         wD//DFkHlIsFU8iYNCxepS80gHDEMogDDaFFYlAnMCUwlaGwQ1WAbL2ciR8BZQNTBDXo
         09HfNk/+cwDn2NQTneHZf3bLCKKcjgbmYYDPTLm/SmHUBBBTT8NxCTRAlL056ZvYrvHd
         qVdVScXkC6XRvWtb+0H82jT301OBruVVBeGp71HSB2qCnoa4tXgy54PJYymWraEwgZeO
         2tFXpM+sX2qr+Ifxn6wzVLQIurBYbPtgVksv+k8NODJQvUH/tm5gQzqOj+4kQl9QCllb
         h1wA==
X-Forwarded-Encrypted: i=1; AL+hErEvKdguQTXx8C2YFh9Mi+Ip4H06NM1tHuXbzuM75E7q0DYGepRVAVcOnNI0NMt3eb2x2XDx9Ecnkfm0zQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFI7L/iwLFInRXlJt11HDBp1NtXqON9ceYGug1KUwFv8Wq7+CKL
	oAvrNxIhTp5V7Ol9xvYLpSK0Dv9u7qs43fEuEEtsDaBN4YZPpwOvkC/R1FrIyHjM5uSyt9W6aZa
	Az+F6WRtc0SNWZaLERCQafNnhTYCtqc4=
X-Gm-Gg: AZFdTZfhkSRSYgDEURzLvO6+iAlLPREHmPt435+ZHfwU6IIi7Bg3IE8MmYsrBKZ1bjW
	SZzkszQorsshRPW9DSR1XUgFznvk5Ipacgd4XXi9AwrfYLcqxiJWwh0+jfFpy6z5YmJeW5gywoL
	TRXGWJXGxj/j9QRgocgjPmXZ4+m/ibqiHCnxuwVMZEGC6ccRAQblgszziJ5mw2BMgQFLzklSwPA
	WmHcPL2IQsD+H2im9kH68/2C8VQvzELLIreSR/CNnKXIx2Q5lAwiFL7Y/8MlIP8XXcubn5TkSlf
	FgLBBjrPoswLKJmrF5BDWlH9KaGvbkvoYlCR01WMZpCRrdwayea9KX2HvsEmYWWYHemcmKRwVw/
	LW4OON4TZJdwEsgVGO72fEMSXk37UQKwX7Kd+
X-Received: by 2002:a05:7300:2d04:b0:386:a0c0:5e59 with SMTP id
 5a478bee46e88-389fc938f73mr7074375eec.20.1797232893990; Sun, 13 Dec 2026
 23:21:33 -0800 (PST)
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
 <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com>
 <84d6edb4-b85c-405d-b22c-693d4ea5451a@arm.com> <CAGvcwsDGF5ZO+NFigkYcMemr5OmfeSkgvFFMdnSiX_R1sb19TA@mail.gmail.com>
 <4cf3ea0f-2aea-4d55-a460-2b16d9f20464@arm.com> <4cdfd100-0c5e-41ce-ac5f-7c5407bc506a@linux.intel.com>
In-Reply-To: <4cdfd100-0c5e-41ce-ac5f-7c5407bc506a@linux.intel.com>
From: Pe3k <pe3cek@gmail.com>
Date: Mon, 14 Dec 2026 08:21:21 +0100
X-Gm-Features: Aa3M54rwHzVTylvYh4b6Xhux2j-7CB7BoTlhhfoiyP5RSu6owGcywz1EwcvFlE4
Message-ID: <CAGvcwsAJM6BzDRsekD+xyYM_cTBykNOq4r9WzGHNMkJrBbq7xg@mail.gmail.com>
Subject: Re: iommu/vt-d: data corruption, AHCI gets IOVAs inside its RMRR (HP Gen8)
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, 
	David Woodhouse <dwmw2@infradead.org>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, regressions@lists.linux.dev, 
	Jerry Snitselaar <jsnitsel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolu, Robin,

Thanks, both.

Yes, that is the case on the Gen8. Slot 00:1f has only two functions,
00:1f.0 (ISA bridge [8086:1c54]) and 00:1f.2 (AHCI [8086:1c02]). Both
are conventional PCI endpoints on bus 0 (no PCIe capability, so no ACS),
and they are the only members of IOMMU group 10:

  pci 0000:00:1f.0: [8086:1c54] type 00 class 0x060100 conventional PCI end=
point
  pci 0000:00:1f.2: [8086:1c02] type 00 class 0x010601 conventional PCI end=
point
  pci 0000:00:1f.0: Adding to iommu group 10
  pci 0000:00:1f.2: Adding to iommu group 10

The RMRRs at 0xf1f7e000-0xf1f94fff list 00:1f.2 in their device scope,
but not 00:1f.0.

Baolu, I would prefer that you post the patch, as you know the driver
and its conventions much better than I do. I will test it on the spare
Gen8 with the same setup as before (v7.4-rc4 or whatever base you
prefer, translated default domain, 6 parallel copies, iommu:map trace
on the RMRR range) and report back with a Tested-by.

Thanks,
Peter

On Mon, Dec 14, 2026 at 2:37=E2=80=AFAM Baolu Lu <baolu.lu@linux.intel.com>=
 wrote:
>
> Hi Robin and Peter,
>
> On 12/10/2026 12:19 AM, Robin Murphy wrote:
> > On 09/12/2026 6:09 am, Pe3k wrote:
> >> Hi Robin,
> >>
> >> Thanks for the explanation. Understood that the real fix is untangling
> >> iommu_dma_init_domain() into its domain and device parts and hooking i=
t
> >> into iommu_setup_default_domain(), and that this is not a quick change=
.
> >>
> >> Since the current behaviour silently corrupts disk data on these
> >> machines (since 5.11), would a minimal interim fix be acceptable for
> >> mainline and stable until then? For example the one-line change, or a
> >> variant limited to the boot-time probe path. Or is it better to wait
> >> for the rework?
> >
> > Yeah, we really should do something for stable, but having had a quick
> > play with trying to pass extra flags through the existing flow, it seem=
s
> > hard to do something sufficiently simple from the iommu-dma end that
> > isn't also horribly sketchy and liable to attract dozens more patches
> > attempting to "fix" it further...
> >
> > While it's still a pretty yucky option, given that it does seem to be
> > isolated to these particular HP systems, I wonder if a quirk in
> > intel_iommu might be the least-troublesome workaround for right now? It
> > seems that intel_iommu_get_resv_regions() already makes RMRRs common
> > among devices downstream of a conventional PCI bridge, so doing the sam=
e
> > thing for functions of a conventional PCI device on the root bus - whic=
h
> > according to the logs on the bugzilla appears to be what we have here -
> > seems like it could be simple and justifiable enough? Baolu, how much
> > would you hate that idea?
>
> I don't hate this idea at all. In fact, I agree that an intel-iommu
> specific workaround is the most practical approach right now, given that
> the Intel VT-d community discourages expanding RMRR usage (it is
> strictly treated as legacy compatibility), and the intel-iommu driver
> already shares RMRRs across devices downstream of a conventional PCI
> bridge.
>
> We can keep this workaround tightly scoped: limit it to functions of a
> multi-function device on the root bus that lack ACS isolation and
> therefore share the same iommu group. We need Peter to confirm whether
> this is indeed the case for the HP Gen8.
>
> Peter, are you willing to submit a formal patch for discussion, or would
> you like me to post one? I don't have a Gen8 machine handy, so either
> way, we will need your help to verify it.
>
> Thanks,
> baolu



--
