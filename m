Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540924;
	b=CHo2kOhTQDORrsWGsMfRFaWUiT3mAUt8U1pO6lhRHCmoulqpXDsqvvEz73P53YsP2BjI
	 BAtwOPzpfFFYT4z38ChYO+0KOSqRnGUXEMkZzgQcy2YsmLa9so/W8M5ZXtMgcsRXUEYT2
	 hi6DeU/NcagWgoslyOrTwMuQWWrAcfkSfMZaEX1O4GM0lS/bqxKemEGtI489Nuqymggck
	 9jjjdC3CU79Rm7BJnS1YT79SOlAfC9DSfDJlLThhxEuCUQtv4iKG5tX6xlZ4K0q/wFy4u
	 sRHORN6FJkOcKUp5TvfZYTr+IP7CwgXHUBB2r8F2HC14pwMbsNM2od9PIyijA28Pl2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
	b=lXBuSu74Y9629sh6KGfDQmO7UeIwrqyh9el/0/GSuLCsYlxBUqFHueJv5L0sA4DmsawE
	 DW5Df4BtzXC9z9D42/qYmkGFiYVocMlM5GaliWRVr8Hr3TMV/oIimS9NCwn//ccqa3ND3
	 iUGDFOrIaHvRZnco5iTl7kR742O+3PPAtnt0gzsecxCQf412s7lC3pmk54PnUgOfoSlaL
	 t1uglRVOgbCU8NF7Kny+ipixEZdA9DILhWS4SGG9fhOuSa/7c1Sb6mO61lpShjyL9w4Kj
	 i7QFVeT5h9Bfudq9ryPeOpXV17UGL0Wk6gU0q2UdcCd4HOubwu9FN4TpTQnw7l2hvUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CE35Rl2v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2902F606A32D
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 20:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2902F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CE35Rl2v
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680b0717916so1292607d50.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 12:55:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540922; cv=none;
        d=google.com; s=arc-20260327;
        b=gmYJW/pBhd5mtHILy6Y0/vhTpeHgYhzVzoKkmIHe0hKuc3PuHOPK1bG4ss9q9FlO0j
         xSBuA2U+YxVP6xyjiaB47Cc0l4WnXgk7Mq1SVd/qkwzELTGjufqeAoOues7XrmqP8irk
         nWqYscKL28sjVg2K7C7WrfzKZU1SelZwNBf6YV+NPWpVPPhO3ThYvfgdhb+ODtPiLbxe
         9o3JMGwamub8mtGnQGIoy4YUJ1QYQx8OdXZvuh5wKzydnIz1bRCSl17slOngFEfmdwDs
         1sRX230qh7gIXN7gKMTEjKdwahrS8WaZU0VLKQ8buHYLHKfqfw5sX6KHugWB1nOGgVhf
         IGxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        fh=QqjJpWltrumFZWcxue/WmaRFk7G/VnN5wbI7MrYWxL0=;
        b=fiuA6CnZRQhd2V3baG100JqwHyK5hfgaTFIM3Wh9m8I9G6mK97GvaqFt4KrPQbi51M
         DS75tvWbdfAzcDPYlhI6d3VAV6+h+i/stjRrXfLzuOxitzI1dA50ftLJmDISHLJM7Hsj
         UL2uW8rQFB+s/NNVw08mPuOhXqOvOM4kZ06YmMH0xwDvwtrgBVSMBh9gk9oJhDjt73DC
         60CdGDYzGZaMpOMUh0urLr5fJ5n91wSbAKaRSKWcQQFpPkjgB3qisR/T8jh3apduHKVn
         rXgMNdTKZVnlzO+GPwKuS7xd1bP5ghTdNjvPrH7bO+ouZtK85/xhymAbZ5UY1CwMoXin
         w5Ew==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540922; x=1798145722; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        b=CE35Rl2vkTCyCSBxlo67ApjHVAOG6pG/Tg1c0YjECc8lH4erynCIkSY3MRbcTfsEW6
         vySRAM9UOuSJ0IbxBvXnOOAA5R3Tr6fHICHDDJIqKM4s4DSy92PuSyQwmZHSS9QnyONS
         OwmFtVf2odqs4YiPtEalNz2465S6MmCZpA5bXGZ6iNpE3DfFGHU/q/27AWxlCEqPvmTI
         5u26Zp4fbSZ0YF+0stlFkpdlF/xoFjtZpqdg+dg/ypQyTHAmKTM/0QFIv6wN/eQO0WZL
         +KnthKgN5G/qO4Bfc4QwovdvTP4zkk/hkdkvfQxcRQMvhL6LIxUmvhaYoNbOrIPiIY5z
         mp5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540922; x=1798145722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        b=CMIaT3u8V7Jnl/E3COSQBxLGdhoGuL9py6xNKn3CK5ZCMIMKa199tdTsOR09pkgLaD
         ZnmWS6fhV7aQMHo370J9IIgjlVWVRUinIcyN0q09BCKPuOWZIAlDMZb7UloPwIWLEcoP
         mVH0DGlpzhapX5acgrtqYR7CnDLB2tfKKXDghY/E+AMLlK233FTPvRE+Bw6NIYm9wU8H
         j+PrNoJC+f6aohBhYD1oai6eajQjifBPEBlqk7KPiw28bwlUQfiaqkTNISViLbqcbG0/
         wdY6TFMjh6ZLXfwqBYK/7ksB8fxxncepk9YnWVIjGDkFWxVh1YpWu7GV8Bt29FQJJxgs
         9C8w==
X-Forwarded-Encrypted: i=1; AL+hErEs56hxMAWnYoV2NGpwPlnGCxkrJU20mpEfXxAEipw85wmBoVArUyDk1rJNoLgLwmwCIH/y5IRRVNtKEQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0IYaj4Bs6x5LIR2J0JaWTbQm/kwCehHbs3nB6WClLOE7LA5uH
	qYrX5mpufzld1HrsPK1pK0Xj1qiJOpHOckg7iZBoAFXmrJo1PEGdQneJs465xdWperIAl7KntK7
	Xhz6nCr7e4DQHHIxoT2gV+lY3ksXzFDc=
X-Gm-Gg: AZFdTZctPn4jIqD97RcW/T5cOjoPJb088rSpSC9Is+hhabKOKVSbmr6sZyJZzy3mInU
	wLSMOWJPGc5C6smRRysC6WJTVp/Io32GTZi+1Vp41RDmZ4GWfBDhgBLpMLTRMDZOBwhurzXa9y8
	LwTRppSpXWs8BhkFLWyMDnGwIOJAYdcqOdfVoWw0LgXrvUJYCsf5LtcmvEHNi0MqhJqMHVjKmzX
	jbUguVv2l04a1l7MU8j8E/rnjwKwBGk52ejqVIeL8iq99GHwqLVeCOt3Sw+fzj1ZMJL2QRP3oxY
	heSNmmQDleVPCgWt7trxVfaAC/GwA0qzh7UWO+Q0+XuV1OZ2eqWF3jRysMinW2uqAfsCyH7vTnN
	Y5subd6wpgPp9yauhkhzFqGxkb1f6zMRw5ghNf9r96tPZ7iiqghcHsI0vBXkOJ9JcYw7xuSfX0V
	YnhRUckJ3WDgy3wiHO3sBDLLyjmpQKiHr0HcJZTBtqnMah5JXg96x0hrn0ijncXtmUOrDGqTNJf
	9oixt5T
X-Received: by 2002:a05:690e:4199:b0:680:c94e:c2d9 with SMTP id
 956f58d0204a3-680c94ecc09mr412450d50.26.1797540922576; Thu, 17 Dec 2026
 12:55:22 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com> <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
 <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com> <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
In-Reply-To: <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 15:55:10 -0500
X-Gm-Features: Aa3M54rJ4yaYXjSvqjYuqSp2RZt2Bk1mgfQDJGW2NhefCtvteQqFFUTs-XfTlvY
Message-ID: <CABBYNZL7cPwFFrf2EMRpswTrKOzHwL8gn9+EmUVz1TGYxGUZQQ@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, regressions@lists.linux.dev, 
	Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 17, 2026 at 2:21=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/17/26 20:01, Paolo Abeni wrote:
> > On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> >> Hi Paolo,
> >>
> >> On Thu, Dec 17, 2026 at 1:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com=
> wrote:
> >>>
> >>> Hi Luiz,
> >>>
> >>> On 12/16/26 03:31, Zijun Hu wrote:
> >>>> Broken HFP over HCI data path is also reported for the Intel btusb
> >>>> controller 8087:0a2a
> >>>>
> >>>> Core spec requires [Input|Output]_Transport_Unit_Size of
> >>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> >>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
> >>>>
> >>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> >>>> controller.
> >>>>
> >>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Un=
it_Size for HCI data path")
> >>>> Cc: stable@vger.kernel.org
> >>>> Cc: regressions@lists.linux.dev
> >>>> Cc: Kiran K <kiran.k@intel.com>
> >>>> Reported-by: Adam Reeve <adreeve@gmail.com>
> >>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@=
gmail.com/
> >>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596766
> >>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> >>> This fixes one of the few known 7.4 regressions. Since we are closing=
 the net-rc8 PR
> >>> right now, do you have any objections if we pick the fix directly in =
the net tree,
> >>> with your ack?
> >>
> >> Ack, please go ahead and pick this one. I assume the one from the
> >> Fixes tag has also been merged for 7.4, right?
> > BTW the fix does not apply cleanly to net, because we don't have:
> >
> >      { USB_DEVICE(0x8087, 0x0a2b), .driver_info =3D BTUSB_INTEL_COMBINE=
D |
> >                           BTUSB_BROKEN_HCI_TU_SIZE },
> > //                                          this ^^^^
> >      { USB_DEVICE(0x8087, 0x0aa7), .driver_info =3D BTUSB_INTEL_COMBINE=
D |
> >                               BTUSB_BROKEN_HCI_TU_SIZE |
> > //                         and this ^^^
> >
> > are that somewhat related fixes or we can ignore?
> ah it looks like it depends (builds fails otherwise) on:
>
> https://lore.kernel.org/all/20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualco=
mm.com/
>
> I guess we would need a small PR with all the tree patches, directly pick=
 them
> all, or eventually accept the regression.

Yeah, it needs 8ea8d85924c3 ("Bluetooth: btusb: Fix broken HFP over
HCI data path for Intel controllers"), it looks like that we missed it
as a Fixes tag, anyway I would carry both since there are 3 hardware
variant affected, first 2 were fixed by the commit above and then
latter another variant was found with the same problem.

--=20
Luiz Augusto von Dentz
