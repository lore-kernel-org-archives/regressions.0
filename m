Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515995;
	b=rX5hKKs8efaJcTiAFCZqTckXbPhRFJfNEQBtBpXKnnghdDesJKwWGcu2tHv0GX8rPW5+
	 T9FD+2EiHeklbIPSwAQel6olkDupOnhFIE5QYLdnYdNEFR7krL1mAXkGtScYp4ywUwpXg
	 pnKR0FNBHoM9NqIApBTIp2h/v0NWR3gijg31Dsvo/4MKmIP1Ep9vA8YQ7HaMLQ9ZmgDcd
	 mJbmNVELJUdp1EF5tnUhSUM5NMu8lxwmjOXgl+DwbRhq7CIqH7Bxu3ew9RQfvbrDL5K6x
	 GPIdaY40q2DnZcmAbyE2lmV2Q3T8uW+gbGPjrQvD33atIVD3rXTWz2VSmo+Ha7hcKVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
	b=q7w2uIcBVbSIo/f/pgG//vq1okM9nP4VNLXo5B11KaqXg37QK5bcAbojjuMWjjzoagGR
	 RveB/Ihqvgyf7jZJ13GA3OZXEh1fAizrHA4emi6yutJj++Gx12AIBtpvrOhhIazCtKgf8
	 4MK0usl0VtYa4PoejbKEbg/t7o1tY5rYBtKYYS9OvRdT4R1yonFO+c1erKCAQUeVFGIHT
	 unLpMMFt8lNmzozlKszLa0iDlBMqBYX7peIuMt1y0Uy4YcmywmQVsqwfPvRTgVQsYrraf
	 7qFXd+bSNpzCtg0EqtODzZkcQd56IEFfA8yO4hluP+ReZHKHSLWziailr8ht4O5LZdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ra+opi8t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5F3606A323
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 13:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5F3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ra+opi8t
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e785b41fso121836566b.2
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 05:59:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515993; cv=none;
        d=google.com; s=arc-20260327;
        b=iSyx7bQsuzs5QP6WWkI94ZcT6Of04fZigs6wg8JEZfXF0GV6fKIuJAXvBcWsE+vtir
         KZ6dnCTapDnW/qLGj/JI76TmJDhYp5eN6L4tT3EXiVQxtKQfn1VnL73p3f1qmObZZ46i
         uL0nGwmTlc+zYqLr4oJx5FGT+LB+X00RG22Im0hcx+/LkHNPka+Qq5aW4TSeBMaW5POb
         cuqc/sz7L5BDJlRngaf7svDNrv7xxfBpKje20HDyVPnneDpHNEW82L0+r6SeDxRg1qSl
         N54/7WTzafJZqKSUNFxq9zjlyDaqD3iSmgqcStqsWcgc4mwqVvks35/dHOqvPVme14ew
         zB/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        fh=5RQrsa1yNTUdybXIaysMQ+V+fJaHNc5V4TMxFRSb/jo=;
        b=QBTMkl3HKWFrP5yM7BxI9qDEjg9HoY8PZkugxMtinT4+xGG/nHUt+MfXJ4GBjEy049
         Hx4IXds21+X0Thk4xupBjmwGITkIoGR94fRUHzhRBuzeY4PcaUl+twMvOiDmda+q5c3j
         EUKIGDrxwklVUgZ0AUknIb9KCcvVSWkjskQFT7M5QUl/ktKUirobBx1CeCoKdLjqvPc/
         FC78YoclkRMXfD8j9Gn07+KNC3g+/J0SSCVn8IYs0LkGrezT8r2yCgC4ln+2wB4KZ2+C
         RXcWK5tCw4MskJqYesnUm2CB33vmlXmJA3gTHTCG+HYA+Y810nDN23OGwAgJ9aH0JbQB
         Ql0w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515993; x=1798120793; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        b=Ra+opi8tumGqLVjAcboibTc1+NsWsATEMYIl1ac+K2CyRNUiYnQ6g6HVHSyrJj8+sy
         ZnGRWEniH5PO7+c5twG6Wm+kSADeanpKFic+wkj1t+Tgy/83RMNB45+NTSfqELKK0M9S
         nwp0NRSbS7nmdKPXjMP3pqo6cvMTtIHBwKGfBrsBSr8olfWhxqsz2Gk3EWrm1RrrNc4H
         OxUQicvwbblZqKL3ZO14+mUOLmkjWQIYemI+Oy07dv6T96gQYaoQp9xYBgSGkKZ4kMCl
         FaJLsryGvUtdAEobPj4rJYXGgz3gNjG+KCxS6icqu7SIIwcSxd2b2gubI0vnkKgut9H7
         mT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515993; x=1798120793;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        b=JHHuaQmD64KHxiTE0m8n3xiR9IoeMR8+zzzJGWcRKaDA6KPsyePicSi9swgxqOeENF
         ZwqYRQzsmsMV5wbCjNZiZffKtlK6Zrm9uu/ZKYHpnJ97fghNrvUmyLe/E6Q9CT/miq9S
         7Wz7lpajiJoJReONMzk3uKK/EuLoN7uqNNbavk9ponsFCCtGQ4rLf1oUkGleHGgleNGB
         Wg/mwvExXQYWoOzuHh5xNuILykILO/JjDglpYMa2fLce1jCGWdDZQ80Jw31FwLBxvVcK
         fsOdGIugVH0p1mYEr77lPJ0TywB//efm0yQXHTtks/aiwjqARcxqOESEfIOeSr97Y+Nb
         HhLQ==
X-Forwarded-Encrypted: i=1; AL+hErHjrWN5LtNSwg0WXpfltZLkrc9h8Uh9lJeClW2qvGp1AlGe39l+SHDuG4WE2FKd0uRBJpb8GVdNoosNwA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1zEJqNHDKNKBIZU6HYsfKbbtM+dUR6s+XK9dYKxm2mVWITS1X
	ICzIaXG4F1L3Hn2qYtnsSjkUvfimj0de0MsbNcY2XCXp6WMsvp44DSJ3n6NOnRxyDRFVXhaJVEY
	iRZu8jkKdNot5Klld7RqtT28HF8RjWhE=
X-Gm-Gg: AZFdTZejIyR/N9jHRE0Bo9Up0wjp2ACcikSf+GkgPCN1us4H0SL9qQa8G+yFB5j1jZH
	Y/KNmmrrTiVcQJZO3LD0eHr37yrhA4gGD8m81tDfBLVEFFNNrBOrz4eRlB5ewqfC+y7pUuKKSmY
	Ly5b5d/qB7jlHe7r8fbcWBQ05VYTK4SeH29l07S4AEbTMBslJX8N6W43Dd0Jw/Fbjn6+7b4c9jJ
	RKgulAO0xzLRwcUEOMbGgtw0JFRIzYvG0FqyIcoO8ZcngXOhexiyFxk7C/CnN8uNoNtXWpGQh3j
	5+in4tfgnLbUEhJbgpYl7He6dcueWTMkp7w9Pb+1rFymouaNYdmKap0I8N43Bf74UDjOBDMzoUw
	FLcJCpCpUjwofJLjkOWdk7UVoPurxR8hKIsIDBCJU8GwB1B6/3XsHQIOaWXTjN09MDR5Sb2xeMF
	E2npE=
X-Received: by 2002:a17:906:c14a:b0:c55:6b54:5ed8 with SMTP id
 a640c23a62f3a-c56a35a28aemr144243466b.12.1797515993343; Thu, 17 Dec 2026
 05:59:53 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:59:52 -0600
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
 <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org> <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>
 <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:59:52 -0600
X-Gm-Features: Aa3M54rOz1TXaIrAap3vHF28f98h_KHzRTJyBVKdWdurVp1cVyTvEk2d_xBNSds
Message-ID: <CAMkDn1k+QuJqfoym+ySSrx3NzbVSOE_1WZh2RGQEv6XAFrqBYQ@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> I've attached a patch that should resolve this issue, can you please test it?
> If all goes well I'll send it to the sound subsystem.

Installed on master, it fixed the issue. Thanks.
