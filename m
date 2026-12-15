Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797372870;
	b=NeQmTzjaBc5BcZPXqKf4LxiZc4Ek9UW2H6iuzoerXi3QXZFVJrTqXubnlThOZVaI6i4m
	 5+qwIU4iG5tSph/8J8LGKqwcvyP3lxKY3lNcsz0J5EPu7cbGT4snT5U1gBCZ1pWT+N65u
	 XA0Qa3h2zrVcKwtDXcanCIPzbwf/PgkFjITvNieI8a7BqLc7ZZEvTRwMXeVMFeER24XDs
	 kydnT8go8lUjqOx+WDfhydTCgy1DuEHSoCxboSbYwJsVU8iSQrEBLR2uAE6l7wojOA/u8
	 Krss5Jd/6Uc2GqsEu0CJBBy3fBMGGbRxO0rog2x7kql4yv1QikcyduI4nVBgiAJr4ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yL7i4Xb7xTj3SuBeif5yXvx37MNKDMJtZ4Bttq/DYF8=;
	b=gXFFz71DVYl0rjVHjf41WwFPvEejbVUdn4CBrIVMgMnRwgf7xSj9lcketsS/CQHCw+5O
	 YP+jjdFpo+0WhNlByhKE/mm09t51shFKz/wCIy3WPyKvqu1XC1BqmvbXexmoUyIP1mDU2
	 kuxRDchOhFfhC1WFel4Vy6Fj85hNGgiVSpo01RoSgxfUxdyLOQcvKVHt8prZcbfOShsus
	 Q2txO6CTIe90gWbaTJHsU2NF517+nGJEZkCFpCpXOeAU7uq9WfD0vJ6muYcMmzeHvu9yc
	 K8A/YWtJ56e8eQ5hnmVp3ispBeXquDOHyNydDIwghRVJPHMsnqa2crTJGJszPYB9tjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyFi24wO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B23606A31D
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 22:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyFi24wO
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so270039241.2
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 14:14:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797372869; cv=none;
        d=google.com; s=arc-20260327;
        b=BpgVQ4HWdsf8VUvXFKYJnWHGz9rQS1ruvzQaT3wjLkM1HdGVE7gkcsRkudV9Qa9Idp
         bKNpeZ4ntzH2axQbybfyUsJUYEvqhsX1MBxui79hq4o9mHxH39JVJtY78c3Up631IOKV
         7CWTjMtP/2EtlJv39iHoWmObmsC3DmqAuquaNreX29BbFpbwK08Xi7ZG+KvtLF+Vr47l
         YFJbTc5cuobdmqRe319rv4stkIncSTOr58PsAF5y4tludaOOCMSdrbBYY1IsdjQk8sz7
         hWGMzCrSwIhIazQEVC2St9Hp07FDXpyqunCPmUY+sjLlIUs+UgM04Jxuo3S6bQqjMnCk
         XFHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=yL7i4Xb7xTj3SuBeif5yXvx37MNKDMJtZ4Bttq/DYF8=;
        fh=v1HenJOiqk4f1sBXZfMPS0DotvimVCaOPEhJBYKdL3o=;
        b=dVwgNO1pHP6LbiB2TXaNKkdpQ4/Q3GpwerhXpB04Dr3jB0QGelX4hNi0u+cGIzXbiW
         /N1ZDwCK2HAYJlEuDHXI1eDshV8Fxylcr7+3RUHgrPkye8/p9NqUkI3UvDfiRMMbPwAK
         M/3kOJtbikRJsUrgnN6EGVIRFyJ3GQ54z3pZf/cPe0GxIhNY368XssJRQkJdI6rMlYV8
         qJxAFbiBmY5McXbrae8jRiJKqagcJb4L0DJPqiphul06i8Nn7cVYQD0EMEwDmBl4VeUt
         k7dpUu+8+l1Ic/qfULvn2AbedWxU5ZKv45j7vnTA2KNbNoIrZuq0Wm0I7rZfQdekByyP
         RK3A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797372869; x=1797977669; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL7i4Xb7xTj3SuBeif5yXvx37MNKDMJtZ4Bttq/DYF8=;
        b=IyFi24wOwWHuk6QZLpmPg1mMsXu0s3iE88NkYMMjHXWEAQ0l+kS1iSrRfYhYuzufte
         FyKM+rQ/iVDv9kQT+BxphbA86II3NXg6hF+kIX9Tq/rq1P85CSyk0qA7LNt6E11WylvW
         T1U5z+jI1lvqGZcWgHcEujXP6fmJztHBLobBtjCP1GOBnfIlFAU7FdZZBqn2SS1Vcdak
         59GkRJJ9EazdX8v8dpoSpCCz71EaRB6dbjuJAtu4KYURyrwhATWnkFZTFK/7L1p4/no+
         JOWwrMEphEsi0EU6dRhKCsJeKnCx0PYFaINCGLW3i2njrsYLUdMvMgJzSDmE8iALF2EE
         nHgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372869; x=1797977669;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yL7i4Xb7xTj3SuBeif5yXvx37MNKDMJtZ4Bttq/DYF8=;
        b=MGiO8ZsglsURLgaz7LNB1rbO2eMUNFlfslZGMU7tMt0iePm6d9zeHq56T6pPOgnKJf
         3eaOXd4+ls08VzXvEvPBecSCBRb+m8rihNULxlFuu0bxtHvi8uxkiLlj0zEVtxlhlM4a
         HVjYE0N6tu8RPcVSsek97K56rJ55ZhoOzEY9MnGTsO4j2/Ty/98M6n05QB33yvdJQ3gl
         13X2YQ6DFxAAB835w3E/WvcxS3k3DLekjkQ8S2PPJW4hLzM40Fp1r3FbZi3ZTfL4SPgC
         G9bIGHUJqgKkRIueyeOMvmGIX2Io2bCDI22SqQg5Z17JN8tgqUcgpjA1T+fmAo+ANP65
         DAxQ==
X-Forwarded-Encrypted: i=1; AL+hErGKU5VwihN9Mv/iQXrJ7ZHUeDtkTfoPSxRcgNAW2X8Pvbp4lTIsTUjmuPakusH3BMY6dEsjglzT0mMh5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEE5WYFw1HDkK19Rdm5SJHSD4FEg5bm6PLu0woGHtpfzjARFWuR
	5UGH1BAPY/ECr/YV6Jeh3F/Jeqdf+c9h0D6ZjHvWKxIBNhsRv34k4q1zHLeJGkA8yKYpbvwAYWs
	mRW9BciPnUshk7peELjF+8zCW/Hx5ynI=
X-Gm-Gg: AZFdTZehx2ZGKnU0jM6o9/j2pnUsABAl9+zbqEJVg6ZccVVquiokMIOkdin4FMkZAz6
	vL/p1oi6KJYQcZu8iwr4DDCxyF0c4FKDfs+IcVvAKiUwvRridaFpTlhJoWbFo9AMO/yVAH3TzZE
	PgrBsTWeIpCC+rbCLv9mw7DuC6Q9KIqYKGf5KwKj6gNA05GCW+Jifhr3NsAXJjcVThMOtKDa9zc
	2vi5EmP9CXNAih/7b5Tv17rFaMeMv4TFkutkHQwx3nJ6PYIBL5VSusVdqiyqLIR5OBlyLSoufBz
	aCxHs2gad679p4rBf5uKiVqwdnUv+RkwJVzs2gzAO2fXMCmZonMzRzGksaVRo4AvsBp7QpSHJgt
	s1F7WIoI7hvFq+TZ+DhCwoefbStmHpYt2Rf1gjaGPkJs6p+HFhFw9Yvm3GbO8GSlD3C8n5UG0Wv
	nTQU7bNxEcgV2kgYIiLEsnsZU+clTVGk6mDdBvVvTN6Fx+lY/dqg==
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id
 ada2fe7eead31-7dbd2593a58mr137653137.20.1797372869338; Tue, 15 Dec 2026
 14:14:29 -0800 (PST)
Received: from 95886125678 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 14:14:27 -0800
Received: from 95886125678 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 14:11:04 -0800
From: Will Hampson <hampsonw@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <63c8e138-e6c7-424d-a0c0-da390586557f@leemhuis.info>
References: <CAN=pWWT-XZaXEHeFx0dRVyKx1DOq+OGiQrxCxL=LgHXoQ2MLOw@mail.gmail.com>
 <63c8e138-e6c7-424d-a0c0-da390586557f@leemhuis.info>
Date: Tue, 15 Dec 2026 14:14:27 -0800
X-Gm-Features: Aa3M54oCXpsukAapbIDuDgY_FQKipoWId16r8Rscggms3f9esww2YgLoORw4luM
Message-ID: <CAN=pWWQFSgDhVR7=vzTW+S_z3ogV5qkMg1YwTnvbkU+aX7OPOA@mail.gmail.com>
Subject: Re: [REGRESSION] wifi: mt76: mt7925: 20 MHz rate power limits set to
 0 at probe since "add regulatory wiphy self manager support"
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-wireless@vger.kernel.org, Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On 12/15/26 09:29, Thorsten Leemhuis wrote:
> Is mainline (7.4-rc7 or later atm) still affected? At this point of the
> cycle it might be even wise to check linux-next.

I reproduced the regression on linux-next (next-20261215). I haven't
tested mainline v7.4-rc7 separately.

I built the next-20261215 snapshot without patches (it runs as
7.4.0-rc7-next-20261215-wifitest; the suffix is only my local version
string) and tested it at home, on the same AP as in my report (5 GHz
channel 48, 80 MHz, signal -57 to -68 dBm). In one boot I reloaded the
stock mt7925 driver four times, alternating disable_clc=0 and
disable_clc=1. Each time I pinged the AP 300 times over Wi-Fi:

  disable_clc  20 MHz limits  ping loss  ping avg  tx failed
  0            0              97%        80 s      1987
  1            36             0%         6.8 ms    0
  0            0              3%         8.3 s     1379
  1            36             0%         9.4 ms    0

With disable_clc=0, txpower_sku matched my report exactly: 0 for all
OFDM, HT20, VHT20 and HE242 rates except the last two VHT20 entries
(38), and 28 for all VHT80 and HE996 rates. With disable_clc=1, the
20 MHz limits were 36 for OFDM, HT20 and MCS0-7 of VHT20 and HE242,
and 35 for MCS8-9 of VHT20 and HE242, as on 7.3.6.

Earlier today I also booted this kernel at my office, on a different
AP (channel 149, signal -55 dBm). The same 20 MHz limits were 0 right
after a fresh boot, but pings to 1.1.1.1 stayed at about 12 ms. So the
zeroed table appears in both places, but the slowdown does not.

Between v7.4-rc6 and v7.4-rc7 there are no changes to mt7925/regd.c,
mt7925/mcu.c, mt7925/init.c, mt76_connac_mcu.c or net/wireless/reg.c.
linux-next changes wiphy_regulatory_register() and
regulatory_set_wiphy_regd() in net/wireless/reg.c. But mt7925/regd.c
is unchanged, and mt7925_regd_update() still sends the rate power
limits before it calls regulatory_set_wiphy_regd().

I can test patches on this hardware.

Thanks,
Will Hampson
