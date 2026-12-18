Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608155;
	b=TYVN553WT2yyWgJ0L5hzCpUfz39Tx4UR6N+xzssFg3j+4KjFyp9jXpb6af634MEBqKZ7
	 w9ycvd3MXROCWLehcP02hUwgWdOCUw8I6LBNrc5KIyk5/5Avd4bss/ewyrrNpjqHTlj7Y
	 r2JYJujXPU3DJJOcvQj7B/MZNDScmJ0gP0Hj2a2NHbdUTtKiMwgykK6hlVmghP5hb097Y
	 fqykRlBBKKFmR5+57Ji0pRrfQFEoOlTiJsroZC/IEqGZZYsXW0VPbNNHgGAYqU2gEpdns
	 LUQa0LVgcNxtr70NIEzWB/WD0ZqTX/Wt2EQ7Xgx5ZsPvHsIFGM3DjZvYHMlyhwnn5mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
	b=wLhzAtG7IUoL6pcahtgrVIfjtHt/XKET7a8MRfQW6v4TbmYQS6zgHVUbhHhN7UCed2OR
	 IP8Q4X7zdz0SORG1cOKVOI6sFScewRRFeahI/Q06XzOY1GoLJuSMgGOv8pCFpqgpR6gDB
	 Z714QQAPFGoeRIvr0oTm6bDyM+u6gz27dde8umPTklEnZdiUdf0GmL7gFNgSqzi5bU3Vf
	 xZ4riwtuTbdJxnZIwcpbdvpwY6MJPgue0/4EObN1V7XRfIOnlx80K7Mh+3+1/X7HSBN4n
	 8AbB2f7v5+t88UvW5K44/JtG9ll8lU/teminzZqIaNBYBcbjTYq6OefxhLBoKXWWnmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=K3CgWPTF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17036606A337
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 15:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17036606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=K3CgWPTF
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2816667a12.3
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 07:35:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797608153; cv=none;
        d=google.com; s=arc-20260327;
        b=GdyUG8iKM4UquGIPm/0ZXjuK7MCMyHZVOKIiDUg6Z4WqZOAoWXRZv6tvHmFRJ6vRlZ
         02t0WqTuAdr/j2KGMb70LPCO8sl8136gRmwtccPRlFC9Cwp3ow6zuuI3QHFIPf3AC0RX
         tEbJ91lyWcpFgGr9tsXHDGqhwRZ62HKSCR7zrJWsw0JP8m0W0G1wpsnYvORdqarW7AQ2
         iSrJln//muM8+FsXBz6js3U8hA9PguWS67bHl5DEftjLjGKrNBZlBlohkM7OYNtx8WXU
         WBQYbuE7DgQNtLKFrDY103P7zNEF2vwRtOQGGup6w+kDuhmqCciTI3C2Ntomp1v9Fvp7
         1Uvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        fh=cJBaXAWoKeFu3d12rk1/IkpxfPLxY7jD9/J8M6Pej/8=;
        b=PgEYBKmg4RWbUufjN1wYVi0JSH/yL0tj2Eq2SiuMIdLRXUEuGafzhTnEN69R46f0g3
         r2LGKBH74mGCS/0V7E5c+znwl4ryghqhzsZuKSiy/Xr2PApFIuydfHIDJpbInl/y3YhY
         ekFYAcDvYqbCRji13+U/qq3PDGEP2wdkpWRSKUogL94+BaC3+mu9PgBYe4njxWpnYG/L
         DJ+g05BXOGsgFyOJezywvPUYmUTwnUXVJ/5zIlpO815HlQpS+reHyqHDfC657nlda03w
         6wguyUXgDkazXT3AqKdynMZ3537Me9KTuIugq1FvX98ObW+YvmtTzJtcGmmevzvrC6fN
         kiEg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797608153; x=1798212953; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        b=K3CgWPTFqjtGUxq6r3B0uqeGwGJsHTrDYtQ6fwoZs5HraDOL6wOGS6QdKMeqmbzYll
         tPq1vnumt3OWXxDlIKwVmIBhEYqUtmAGkXUlEj6k1pG31p+QiPGlPZOaJB6idtOP6S7L
         Kq/MCBhApdbZAKF8pJcXV3OaJjSQpIKXELFOpLUKpBgNA8UG3xFZ3dN1OO0aDGx+nHkL
         RPoaE9PJhJD4uI1ZQ+D1CKis58lufeCuNHoGCv5vbAz8g8kP7agA1xMBq/Ixk+BSL4mB
         hbwE0/8cGcl66Lm0/umElsmoeOQ6QPhTr2hhR2nz8iN5K5qLPicTuKw0iph0NLCj7N1b
         Q2Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608153; x=1798212953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QsnjLhZkvOAJ9Q+dhZP0AQV2DkK6GWIYty455FnySU=;
        b=z68EsybrkfUYIcASWpL6SV8jbrNsoQxTmMHFk/422hadxabb355HCbdArUBocS/6NX
         xWWrAr5gxwrk7kdp5EGw+Wfue8Z/UMgR8fZ615SbPnd4PWn2R12Auxt1Bok7fxikNKuY
         v6yHiewnkfcIMt0CCQYaSjdbaEuyLIJK0fZ7Ad42VPT4NqFsKbNDpC9+0j0dSu4FLxWn
         1P3JXm5cgkoUu4umlJ56h0iAtAcEJ3H9TAZO3DRcZkVWum5WRIbS7OKhsZAKXtZ1AwhD
         bbUq4rzAHw2VRuHgmvaGz9h7Xw02MrWB3meNUi5hFkRnO0TEntAlyDiGg7nACCwnTpU2
         P9Gg==
X-Forwarded-Encrypted: i=1; AL+hErG90a1Jy1e1iCT5CZYIr3Si3woOd0RHcrLGwZNRh13G5LPz/yYEvdH5RRtIF+1MRQJkDPJFZaZTRk/G9A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFByVmEcrrEJZdUJ0RDNyusFx0KYZflFMJ1GaWi9r4CT3becO0I
	Ks5sQGHrW5YqrvBj1a6hd4SxrX+RKpKyhLID+OSuYLjAWPHn6fQTzoFpYrY7yFXSxMzwnnC3/H5
	Dnm86uVaNWRtCejGOVf3T6Ho2LQCaA8AtWieya/DHTg==
X-Gm-Gg: AZFdTZc4YhGdfR/iNbNvhNeegC3zijY9JB8z82hvfveZOfLg69uEx+agM26SExDCwHi
	u3E/Jf55Zw1McgDxwHDKdunn7ylHrh4el9AxbK4/h/furWv7JlNb0stWTg4jee7r96i4jTSNonl
	8A63MBhXB8LEIk9t556oIwnIlSWIlpsRZgbzFWblYvr7lNI4s4HoZP9uAw7X1cdXy1/+ViiaQnY
	ASTo8GfZGPDfPwEzbP74VppZcXUfUBie/Pn91qLQK1C+4GB5RU1r8E6u45gaSLTNqlfT38gPkdD
	7yXuWPOGqxMY3yqdSVmlP9aKysB+9cqylVc5DppaW1nch7q7LOqkyPqfugaX7/N40ptf8YbLFmj
	KrkLDFhdRm2Nom582YKzlh0aeu5wTtmxXSu2mqOVTcKEO0t1DXGP/Dg29iQfYxjfpR80hEsbvd2
	spNm+VAq6+GnmJWVWvHLsPAyveYAh+ydAvT4H7P8lv81ioNV8Mhic3Xvf/JwzdzAE5bvEr
X-Received: by 2002:a05:6402:3991:b0:6bc:919d:107c with SMTP id
 4fb4d7f45d1cf-6cb344dc1c2mr3721239a12.14.1797608153481; Fri, 18 Dec 2026
 07:35:53 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218150519.74965-1-frederic.nass@clyso.com> <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
In-Reply-To: <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
From: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Date: Fri, 18 Dec 2026 16:35:25 +0100
X-Gm-Features: Aa3M54oTIBOTyuHvKGWZYXA1RpfhapmFatpBLDr9rBbUeBxP5TwoWIkg0m-vRtQ
Message-ID: <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Ming Lei <tom.leiming@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>, 
	Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?= <contact@tobast.fr>, 
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 07:20:58AM -0800, Bart Van Assche wrote:
> According to Documentation/process/handling-regressions.rst, Closes:
> is preferred over Link: for a regression report that the patch resolves
> completely (though regzbot currently treats both equivalently).

You are right, that one should have been a second Closes:. Thanks for
the review.

Jens, if you take this version, could you change that Link: to Closes:
when applying? Otherwise I will fix it in a v3, with Bart's tag added.

Thanks,
Fr=C3=A9d=C3=A9ric
