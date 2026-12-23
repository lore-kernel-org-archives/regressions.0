Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997190;
	b=xKtHShAvThUJYqXvJ3XoJpYOe9SWL0n5CKQAzcpusTojewqRjFN4qUf/KvYVuT7eygeR
	 cSmhkpIBcgckTH0h3yJLeVpfd1g63eCHwS1Sjba5Y2ZyIY8F+wiQNGgo72Zmpc5ftRiC/
	 gNT9J9DLrN+i7NpBaqu5vJSl5XFVEh3+EqS8OVZdDpZbIX+DBb9sIWIRiLNUh0cJFn5qg
	 DcuxJDu+xF1JmgOsR7v7pBSdSVv9iVHWvN8FWtOHviiHWcFCDqh8pnu9cH2fyximB/fC0
	 +RkhDmMLtLXghyKBqyhUlnkSMEuEN1uU34CPofejOOkVIwjznNqIaYXGZoBmW6BBcSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=WuzKuYFKqADiViNs1ovth4UTAzUhKyCvt9a+je0IPUE=;
	b=zbN0lHsf4jTUsmJmGUlXWt5xjTtqd1UBz3uJxf02em/bKNLXBIvIpJotils2BMnKPVJR
	 l7uInuEb8HjviFaBCWj0EGLi4Lvtc5dyBrSNFYKy7LWzI9IsXlYBn7BuVXwO+RKorrVHX
	 4g+PPZM9nsWVI6Bf5VAqxxgfKKxk+5Zl62NSXwcJP8+hTyZT4X5yKH56nQpVr6itL5xNT
	 0Pux3a7XMoqk9g0+iyMfzcYr15SNXLiozvB9nqg1kYj1GzGZ6KK+QaVNGYheck2UVgT6u
	 MT6PmVrWex2E99LcUtBPR6mE5tJfbMC4DUtYJplV/im7rAM2BA07pT2waMrPKX7CO9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qThm2zf9;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C1D606A680
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 03:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C1D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qThm2zf9
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so416187eec.0
        for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 19:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997189; x=1798601989; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WuzKuYFKqADiViNs1ovth4UTAzUhKyCvt9a+je0IPUE=;
        b=qThm2zf9aSKISN4rQ00xS2FBzpGQdWEWDr2CHnc+9WM/MwSOoewQz96fKjbEnN9X/9
         XL7Qal+OptK0dwMqjKwCXpTqOchNfOvnfiRKPGvBtRenT3bNG+mhJBb00x5RFG5FgJIb
         acO0Uw7bCCI+YnENulLMZRf9hKMUo3Ji7+ozIGB3VrXoWp825Yabu12WoiZ2SjzRHGep
         hym7+QXasGPVnEUO51c9Y/AdToK2c0WyuhC86xiBkgeSzN9izhAOzVjlU/UvgjE0S83D
         mqKgRY5MJ+UHb7f/OvSgNVoNZS16L2Z3pkH4OII3cj0fwLIncE3QiNkq3rkhwPVzmht0
         ODDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997189; x=1798601989;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WuzKuYFKqADiViNs1ovth4UTAzUhKyCvt9a+je0IPUE=;
        b=M9B3iXfV4sIT0smipPik6XXRV/4oOCMHO7ucbnfdQAWTe/sa8X2fsxGZ7VFNl2+hPz
         Fzpn1IZwoUf3lOIpaZPdw1st+VPrsdV+g4mb/zPvTz+3iR4gsF9r02Ttwd0TkCoyIW60
         ugNFk1oNb4iaM4Byn9GheOS0gVA48LOTEcIkUxZ0MMKg74GHY0GPtZf8c3/NNeHTkW7u
         RXxHuOgT2JIBpjqDpEiaqCoC54Geh/y4ROqeSiS52s73MiFw11Qim8ItLDC9vRHCzE4a
         bOoWhHa3bY0VIC+uvCIsfV0l5GWhE4gxSDaLkO8otooNAVrWdNpgPrNZBpHhuj7gJivA
         wo/A==
X-Forwarded-Encrypted: i=1; AL+hErH/SCytv9v/+VQGZJ6gYFKhLnfsWuVSLU3hAegw/5c4vSphiNCgJZIxxxOtFA2YebzM5o3gEc0t0C7iww==@lists.linux.dev
X-Gm-Message-State: AB4q+uGchGGhoum0p+Nf6HQq4r2EJevNzeRmu7yGD043/9HQ9oWJKavi
	4gi497y0Nvj0bK1kmndcw9bo3NYhdKoQfJspx0V4BwuY5Cnw9LZU8glC7ia+B0Abk/A=
X-Gm-Gg: AZFdTZeRkJIrSmKph2i4OE4wsCxmGHMXhQ/KLLrkHJQ7/0NxyQkC+HyV46/f0ie9yy8
	RI/xO8+cH5G/5mM3vhbj4iWcWcDetrTSn5tKMyYBqCMBKo2FSWmf2r2bcCyohKbOFKaHjr3yBXJ
	zW/I+EBJI0mq4Dfm+S0e6Jb1BjioH3/7ik/OWhhM5pQM7x2oKcz1IA9tUbwiu4Isc+q6oYz9g0a
	CQgZa1t8DGTI+auazBn/V27S1fHoHwzSQQmyyNjucHSXgMgoKLllyME/4O/SvGa6Md4a8c0l9gp
	wsl6W3yGNiPxRgP+yUR0eXGMWjRz8onqWHKpA9FCr2RT3dx7OtmzVQaumHCP4AfAgwUhYY2CMuA
	isXa6cKFxEXBb+MMa9Y0uzzjqZUw0G5RmYjY5CPfSbeIA/E6DZECq+vgzJZwTlZsg+pRVqJKEGb
	6rljJoVu6K38TGkm+CL9Y4k+lAnrCGVzon+E+qeruCg5PPg03meBdiIfjv6nNBVdypbkZDSs9Ow
	0D+fIV/OHfNECQ5sv03aOV+HT8JZNVefHhqGw0dyerQGN2Hf1fHIUYoNLVgpx49fVr5rOgZOWwh
	bXM2LX2U8eKEVFBYj5PhoVvR5oeH5gmi3AbhcH+/lRcB1haSvCHDB2yhCAyjfn2gK9tz9i5x201
	x458jmOlgN1JV+suzoJldql0ntREWMojtyGkXjuFFw64TdrGpc6j93+y4uhSFohre474WvOYYGZ
	0Fwq6KP37Fd+uJw3kBlQ==
X-Received: by 2002:a05:693c:41cc:10b0:38a:aff9:7220 with SMTP id 5a478bee46e88-38b2796e5b9mr3885955eec.21.1797997189013;
        Tue, 22 Dec 2026 19:39:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm38139555eec.14.2026.12.22.19.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Matyas Hurtik <matyas.hurtik@cdn77.com>
Cc: io-uring@vger.kernel.org, regressions@lists.linux.dev
In-Reply-To: <31003f9b0389f1a59a6de0985d66f1925e448879.1797991871.git.matyas.hurtik@cdn77.com>
References: <31003f9b0389f1a59a6de0985d66f1925e448879.1797991871.git.matyas.hurtik@cdn77.com>
Subject: Re: [PATCH 1/2] io_uring: retry running local task_work when a
 push gets in the way
Message-Id: <179799718845.12964.2026577012291676248.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:48 -0700
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 23 Dec 2026 03:14:33 +0100, Matyas Hurtik wrote:
> mpscq_pop() returns NULL on an empty queue, and also when a push takes
> the tail while the last node is being detached. A run of local task_work
> stops popping on that NULL. If it has already run as many entries as it
> was asked to wait for, which may be none, it returns with the rest queued:
> 
>   submitter                           producer
>   // work list: A; eventfd read
>   io_uring_enter()  // GETEVENTS, min_complete 0
>     mpscq_pop()  // head == A
>       READ_ONCE(head->next)  // NULL
>                                       io_req_local_work_add(B)
>                                         xchg(&q->tail, B)  // A
>                                         WRITE_ONCE(A->next, B)
>                                         // list not empty: no signal
>       try_cmpxchg(&q->tail, &head, &q->stub)  // fails; pop returns NULL
>     // nothing ran: no CQE, no eventfd signal
>   epoll_wait()  // on the eventfd
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/2] io_uring: retry running local task_work when a push gets in the way
      commit: 71f49a5d95abc275d5e88a1b4c475d39e5ddd4d2
[2/2] io_uring: announce the local task_work that a run leaves behind
      commit: 9a7d6da4783b4c4c66aba968ba07dd1e9c851c3b

Best regards,
-- 
Jens Axboe



