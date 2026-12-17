Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533027;
	b=pK2CiW4f+p2pNHHueQh4xLQDsuPkQESPGPQ3a5xJWLNIiE4fQom7tSa8DfLzK+j3K+dC
	 xJqCS7mGxENkL8p68V8SNrqWWe0J6yi2GhtQcVW05X2u8a5V70fEFECFfwMmODILaVve7
	 AyLwxePttD93f+Rn9pDtpAFua0hhBewKGXaj6mHuIMSvXPtcxRLuAvgLUVYCEzbca11UL
	 pUe5CR/+Xz4uXD/rW5fbj9O3HzSVSbnaWD+/ZFlotXgZqXtNpjLuFXuYpa9g80IniPU3V
	 mX/LCWHqRsQSrxbGP9sA0XeJcR/3iMRY6agjJsXQjyQUEJ+Ftyr56zB+87ktfpbKxxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
	b=m1HPjB71WCko8bCriYdEpgO0WOFTplHyncxm03O2OzwJLQqvVgBI6q9cTfeTO10Y+35X
	 Gv8vkzdKPr8bso3PLslAvF5Dg4SXCoewnp7S/tBOhXWuMGpnmvT5i5/kTxjnE5pa8CutB
	 H1+KHNWroSQtx3OsdeiKXc2f8c7guM0kLHlf65jQuHiv9XvnQODe3E7dj39JuoJcQWP8P
	 xczfq6ovKVzTQgqXhO7oSWHi/8ejrMq2HOVbSAsZEL1NskZJIDIVvKI4TF+iIWPi6E32V
	 eu9ubL11zTKw3cuPk6tMF+FVyPDiIqtrPSZUf1OYvKHB6fBcimz9zhNa/yvAIF8gxKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn2Poy6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6D2606A6B5
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6D2606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn2Poy6k
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7ec222ea4so6308087b3.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 10:43:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797533026; cv=none;
        d=google.com; s=arc-20260327;
        b=MS8+zh5bAxpLqUT97KjMA15zr12uh5K0MPlGryTnUphNj45alHHjTcGJ8+k6P/ukUy
         oEO8FYi3X7yyQiRe6uMr7NZfJ94Noo7jfXjmDg20hj4KveAcVihbHoyapZGoin7dHz+y
         ZFHmW83P7peUPfcnubblBMqGIc84rp5BZGidhIwjstZZz96x4CVaFkv8mjocsOcuuSyn
         V2XuOqwaPmsIOchf3EHHIzG0c/ZOVnV2yEjAuNkPvGiE0s3idznXCn+zQ97HBY6L6l5/
         298l9BDSwXqbiI5DcXGIH72QgW0qvGWiaz4cDjfixJw7y5SudIZsbfSsXq1QpZdJZz60
         5Feg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        fh=+Tf9B6WAnn67Sjh1WQsDgaNUtObwhvRujTXjaTmEwvw=;
        b=tBQrrmSc8fvKVn6M+hlgJrQtnEseQI4JQZ7bHL62atrOkhERsVYdORQlziUTTNwOjU
         SCdhK4opP0TnQ1sAwwls6Db1L1b0pb5B+4goLrpd8XBn5QfAUjBRDinbBhOoPmkJTdlV
         nGGU7N0Y0VBvjsrx39lIt8h02bZG62QXAkIeYPIO3GEZhCaV/0RBMYfKjqf1bIbRLRcA
         SG48JGFFz6xz58bkYXSfTINqK1LOkk2X9B9lb2KtLlM+DC1qGNUliiTGd8NEqP2k+CTd
         FL85IkGmUMFqShwldjYicFkFrG15OApkyMK0n6/RMEAHSrOEqYL1vsaW9mXEeICqLv22
         2bxA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533026; x=1798137826; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        b=Dn2Poy6kKvArUrqqzOsRkgXKyjoaela2u1zafU5q9oqXe5/pVqLOST+sf/xUlmRuOp
         XWzxGG1CNVFfEfK7ui/FD/HAt1pkzV5JospEgRs4JaI2FL+BVnv53UHHhnClp2Ph/RNn
         sAx95oSekDkwNr3JKKjyMDJYZCNaYEVJ09AGSa9XDnvYBrNoL87uFWp2xG1geBcuqKXC
         BsBXfyFXlyvGtkuN2HuenW616b+2XTFWNr30lXUMh+Am7I6Hen+7bWzBQGqE2gePWtS/
         2kpqzi1EBcQc7M4SZpNqWG9sfqIR/qZmVuIy+JdwJ61OvZToPIz/SZfWqdZ6yLkHSNJo
         tzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533026; x=1798137826;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        b=tc1ZDITN+hEbM9g13gwoECrCwfsCVRb+ILFJo/4TmpRSigrUFc48czB/ggT2bOLcXh
         B3utu0t+DcXIjsXZBDjvCmE+xVHFmMmGZYl9JT8eIlinkrSYLM8ekfYGOBmG08AtZkOC
         7W4EY9YYUlJ2J5fjCb9boKGfD6XQKtTW4VcIs54GI+t572oa5CkNuWqBk+eCV+TuEOls
         YL6PtunCNqF8nA3DfksY66anWYwJ7VA3Z4jqqgmJzQXAAPK64QYYDtMGM8JLYTFI1xdu
         nhjNiEchvN3LUKvukQlDyKhimBq+423dyC0x/UbFd357wkqqBKWH5J8Spv30/Hwdjczd
         JWFg==
X-Forwarded-Encrypted: i=1; AL+hErEcBpsmVGURvR1o6TAhGqOPuoGgh/p+bFKHAdn9uGOHTO/noIR09/3fMOnqI8JfkuIR++Ztor24lYPqZw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH3Ek8EL9Vi0nkWLOsDq1sRYXw3S8WjGfBlXS5HmcTN1OixgUoj
	uviQvL6Flhcc24O6RUIIHlqvxB1ilfPydgDjpMTIg8pd4m2V6HBYLdYFJunKX+qdrV0Z3zJ4u/i
	fQ0x9lLfFl792Zom+UzksqgEeMf7NFDA=
X-Gm-Gg: AZFdTZdJ/fF/4E+QppYYbFsqSa3zCpdC6pqSHLLpZKCJmVYjiLyjtg8ATteRMPblMOj
	DibxO4T/+NiJR/ChrDqJxS9+PSwcK6U8PbQTcjob+jk4biPl3VLPIgNrpzlShe9urB+23VGhhaM
	UtbA0A3LZLraZ10HaKLepExwA0XPhKvGr6JT5Y9ZorhaVUjVzNivr3o+HsODl4GMEja1FhVHasu
	Nkr6wypPKEhB0ZKSrRC793ewnpmdOsiBaydezRVucYkpcaBtHdQcyzJkzuuX/YS0KsNitf9teEu
	esIktz+iMDR/wJEEEIG2BvGd5eNM5UhgREZYv7MUCPgdkzIZV74liRx9CKDTkxstWWVbgONR+Oh
	QVcixu7Mi04491qN51VC6dAJlgqTzSYv5lw6tMuWTNwKYaHoFHeU8ScUb9deBQk5Qa1VS6U/BmT
	Bh4gq2Q6Lt/RjRqbd697MrvfTMwGyQeMgHQibexqD3S/K78hoNZmMK3LFNLYltSwbdS3RAK4pQ6
	4/k/n9wsw==
X-Received: by 2002:a05:690e:803:20b0:67d:b66f:dc96 with SMTP id
 956f58d0204a3-680bd5f89efmr695889d50.118.1797533026007; Thu, 17 Dec 2026
 10:43:46 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com> <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
In-Reply-To: <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 13:43:33 -0500
X-Gm-Features: Aa3M54r39GFhLg_xAP4ARZBml6A64Mv2EdcJ3o21o7S5Lguc8NK_ULaoQ9zi8zc
Message-ID: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 1:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> Hi Luiz,
>
> On 12/16/26 03:31, Zijun Hu wrote:
> > Broken HFP over HCI data path is also reported for the Intel btusb
> > controller 8087:0a2a
> >
> > Core spec requires [Input|Output]_Transport_Unit_Size of
> > HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> > but this controller rejects 0 with "Invalid HCI Command Parameters".
> >
> > Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> > controller.
> >
> > Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_=
Size for HCI data path")
> > Cc: stable@vger.kernel.org
> > Cc: regressions@lists.linux.dev
> > Cc: Kiran K <kiran.k@intel.com>
> > Reported-by: Adam Reeve <adreeve@gmail.com>
> > Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gma=
il.com/
> > Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596766
> > Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> This fixes one of the few known 7.4 regressions. Since we are closing the=
 net-rc8 PR
> right now, do you have any objections if we pick the fix directly in the =
net tree,
> with your ack?

Ack, please go ahead and pick this one. I assume the one from the
Fixes tag has also been merged for 7.4, right?

> Thanks,
>
> Paolo



--=20
Luiz Augusto von Dentz
