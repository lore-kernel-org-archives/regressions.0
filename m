Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697256;
	b=0fFXnLULA2F+pWoDNf2EpzIaKXFG9e5gfo+B+byOTeGuMXPjJZqGQQKkolTSbiDrYPGr
	 geCR2VxU+VxSXzwBqdawXzlXYNUB+onVUXk7lbQfTPw/QaobOLy/6rQOS2QZpoyaCbqeK
	 5+HIWFq6Z5kwWV58ewepd5oNq8cQH1VuCU6UlNYiY6q2cxhUco2A0PtwwDuMnbcm2ByLr
	 T9o6S8Qhh5tjtovAHiNZ/1ZqYqKcbU4FQaoX+X9TXXXuVJtzY3jbv8UKHh6cWX3SLxJM1
	 026zywO3sFIFshlD1wpo4emz9fdK9gWu9mE7kuLzlsmTmg0PyccshiFRakMYfbxFFpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
	b=Ll7zVs2lyAWtkviAAlyXm5CKkHwfq5ECY9PHcnHIFaWeh7xp/Rqgzo8Iejg8dJRLPkEb
	 IG+hln13gjuwEl4GCzy00mHcTuE2E3RGNtfTb7F/vKUfIRznDX9fI2oj0/URqk6H8hPJ2
	 /1p5zz0kupIS135A/lJdaaYQYpdqijrZiATlftGGQtj2F3otx+X/oLnPet9XZlIGlkvDR
	 rEBizTvRkFX8rtmfn8EBQ16LQp3EJg1MNEJZ8erYSt1c5uPuSOWv22h5ocOwTusO955le
	 W7vUxyXyQ7KzCrRc45bc0HLXSn9lXdbuEKwMiZVn5gryb8nVx5SBwmCYF4/ud6wzmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="T/Y+mj58";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E1A606A332
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 16:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E1A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=T/Y+mj58
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c598d65ffddso162726366b.2
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 08:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797697254; x=1798302054; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
        b=T/Y+mj58kzuU7C9bKmz0duNcs/JpXDlfF0VWbvh4eJ9+iLEyPvelBalutidkw1TlN2
         YGond9/RKAXpk99jCPXJwwvTQNFEl98S/rXbP7fJWpJvEl3oRaDKZ2mDz3r7MoOVl5tC
         F5qZm0JLeBRyhIOJK3V7q5kGcI3dPd/SYbF3E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697254; x=1798302054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sh7I1HzyZ/sTZopKfBMtasxkiN8IUKZK0u3pjmfONPY=;
        b=vv0t+0qjeixO0XAjCbt/umyhUPIb691dIO8s8yZupWLwJQWMwNxp15g34nqEkoaN/C
         zl+w77LkY5hJusmCZEh6XMBWEvVGMsLqHGy43VItWpfUc6JPzRCmX8gxCLDpbCkiPbOC
         smSSf4D/6/a/Y260gqKHgEK0Fov0DztSXbG2SXA87VtSHKJEzkGgxRTH6jzBOzdNKOp6
         pRFgqVEK6CdRGxw5pzsNPY1BjX5ZP8xkSuAk4o6dRucPeF67Oh98giSjgLlDIhtr3a2j
         BiIALXS8BdB62/VgBTMA9qa/h6llKNIMVNkhb9yReJYWArlYFmkvPjSPidKlgV6vOxjq
         x9Mw==
X-Gm-Message-State: AB4q+uGQQtQxwcSi5qtjqf9V5FvvCl8cP4iTVBuXy13dPVJw9uYYTnUg
	lwDQLvFBaWqBrn60sH9m1xMxHy65c2c/jclXAR8Ll7C2rqA18i5j4fN3ce1+GMbZwXmhxtMp4qd
	r5UxUuhBk7A==
X-Gm-Gg: AZFdTZfEoeuiBqc9YNcZCWkr4KsuAkIo2qSuFQHUMdPxCjuZXBDAfK8ONMbcceumbIG
	1JQGSQcSRiopkVQUtjVbwMD7JH5gl7l6cOm/cHCbhMtcr30dl+LO5d41JLjZNlbezlYsyqEVxvL
	fwsTimuNohr+F14afugGfYUQPg7wGY800ySczWz450rDN13zoQAejdZ7nzQhOm1NaU0mCQe39hX
	ZJrYnH4cUObnFxmlkNE4TVOKvJT/MnQbXw2g28fYjlHcV+omFbCcIJRaYnWfWOfxxTsykw3vNiQ
	JEDQod7/xMdTkLoCe6Vmvu3fR8tVF95wC4OqC7L+CHsFOf6yZgI7jXlrEKcRcIEvlQkgemBVEP+
	ELUsRAe1Mgr3WcJ67KncrEG/1+sIcZ7tOy6WIGtlPWHHjYuKrMQrzgUgQFwsD/Pl1UVoALQRGqQ
	5LKITeycvlGygIJgmX2YfEfmlXGFrnCuwXuLPDTz0odtL+WRN7lVIzQCAIse3RzZSpbjPkj9Vte
	wmdb9VHEr+dTDTq7zyiQd2VSOqVuKNZrWjVMKMwwJsNIkoIdrLPLrLNJyWFIOPBcg6DixUZ4/uS
	Rfiof8AXrRiwUD3S0o9anlHqeAscl3whgSf3/cXRjBUuM7aKAED8JXPHVaIrkzUzbj0b5CVEwwH
	TDipnGu4zT3euuDCLDMnjJikiJPdoaqfw4+w+491bmyW0ZQ==
X-Received: by 2002:a17:907:660a:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c599c739334mr104904966b.35.1797697253881;
        Sat, 19 Dec 2026 08:20:53 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33a0sm48513466b.39.2026.12.19.08.20.53
        for <regressions@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 08:20:53 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6cf02373c73so296587a12.1
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 08:20:53 -0800 (PST)
X-Received: by 2002:a05:6402:3647:b0:6c9:ad16:72ee with SMTP id
 4fb4d7f45d1cf-6ce6439ce73mr865532a12.35.1797697253298; Sat, 19 Dec 2026
 08:20:53 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
 <2026121910-collapse-unbeaten-104d@gregkh> <2026121915-grant-food-0328@gregkh>
In-Reply-To: <2026121915-grant-food-0328@gregkh>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 19 Dec 2026 08:20:36 -0800
X-Gmail-Original-Message-ID: <CAHk-=whvDhvJD0Okn+yrf_shZd3xJ4pwuKrXRUxN4Lj+vXXuZA@mail.gmail.com>
X-Gm-Features: Aa3M54pfbApsuM2enrWMP8avIC4BUSdpmKmGRtyMHzpHAXCGvSl64sErYQfmx5I
Message-ID: <CAHk-=whvDhvJD0Okn+yrf_shZd3xJ4pwuKrXRUxN4Lj+vXXuZA@mail.gmail.com>
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Linux kernel regressions list <regressions@lists.linux.dev>, LKML <linux-kernel@vger.kernel.org>, 
	linux-usb@vger.kernel.org, Thorsten Leemhuis <regressions@leemhuis.info>, 
	Philipp Plocke <philipp.plocke@delta4.net>, Augusto Caringi <acaringi@redhat.com>, 
	Mario Limonciello <mario.limonciello@amd.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 00:16, Greg KH <gregkh@linuxfoundation.org> wrote:
>
> Linus, can you take this directly for 7.4-final, it fixes a reported
> regression

Done. Thanks,

                 Linus
