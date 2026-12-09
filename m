Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796821227;
	b=YmOa6GIQ1EXXTLRWDLFSjsWGX3AK8uI9KYry+NhwVwzUMwNhTpCHlql4R+PCyv3zrxnn
	 BUwtA6ORM84Zlw1sp6QzmEVqZosKMY3yzgrExL4y37ST4ptxkqbbpx8FvctYK7cIxyHoz
	 x3F9N4NtMZqKlJiri9u40SuDWtUIHdmml/4VvYjUJcZTNTMFQX9pd0cJdWJkOQ4d9NFO4
	 RQuQKNk8NVx3KdPd3Mml4VhCsF5ln8LLNXalL74gCOfspLLuPdA/F+18QLZ+qe7diGxz+
	 OtAOxw6ANQhRErib9rTVZ43WyGwLEIlAYsq02zysIkkEnzXkrrJxFyoqpuVJyJ4fEEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
	b=Sf9rj2dIVKZM8q2sLd0dMZP+uNBSqWlty8obvPTC/gKxj8rBfyuv6DIEoqKzzToI+qq3
	 7qM1E5hhM4OYCaY6Ln8bYUccG1CPfM3+kWU98ZGpbZFxr6m9Zq2yN4RBJWo4Bxw43pnc1
	 i18h1LmxeAdhX8mqR8RBYD1qCKRxPtmajFeQPHnR8JJwE10ZmwALYIGpIlC60A5lFxkUS
	 on+CCZsij2mM+LaBRUB4/ltPzscETD4RKAiHrm3XS8wASt1b0ZlF73nhBI3OxyhKP+fn2
	 VKENReLqqjN4lidsO0miCW5QYalboYK0yGIWx8AaEa/5cMjZxgFi+4PGlxdiXIGXgsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=ZLOa6y4h;
	arc=fail smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4012606A338
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 13:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4012606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=ZLOa6y4h
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d846e884eso5408821cf.2
        for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 05:00:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821225; cv=none;
        d=google.com; s=arc-20260327;
        b=S5f+Cmkjgbsmodw+WSj4dzEVW+d7JHFO+Lx3HHws3mAyfl6wmUXrAf+wCQ1EYkwfYH
         t/wPWxkdKECHAx/xIDT16psqHBytoqBrwIbQldfxlXVLpEujoKF0wtcOrJ2XbUJwI4vl
         tKb54oz7QAumLvsAurZAAWS9yX/s0HUmOaacY5cbBQdgIrRmH0rFUvEAgjNNEz7nkn+2
         WOiX3Y9vN9i+40oNwOiWpos6P0lzqzZQan+2k/N0Xa/8ZlxYJtGwXnW2pAiFH5WeQd0H
         G7iQqhSLJZZzwDAiZQh/aRNYJCIpuJMJDW66gmhCvtRIy+SAywNpaD65SsDPn3htzhuN
         Rvow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        fh=Io5Gm1lPPlQjxoN1G5H8oLYTFvE6tSA/FPzNNMIZv/k=;
        b=n7PHRnlUR7aO2PXrIyxhUWBQcZJfCea3HhPaJ2USHV9Xnl2S2h5bLQ57HJ1nEhvYIE
         ujoLq/NlMz6fMmXj+iHXOo/KYtW7K/pF6XUQdb/W1sEIuZNsd5thUDVZLCc0RDb9nhpI
         u7L/7dTHK56Pt3JJ+9jWNAG6P0NfOTDLmgPhxS3EfLUTltDE9jxRKo3RMR6+fjRuPA1G
         3lAqVuQFkzB0Ka998qD7D+uOQg4/Zspo+rgI3/4VLQ7dp/2QUGrfSDQZHz3Tar33VZ7r
         8ipoXsnYZAWakMnFTUr1EFB2/yYt4HJOAmT08Oiv+yw9sUMO3oMBQt2+vN3tBqaYJhQC
         YPvQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796821225; x=1797426025; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=ZLOa6y4hIxi8uZr6OOUr8tQOcV0okIQJxnJHR+Qb6w1UJ5hklX5B4Iy3cETRmN1VV0
         vpHgPJ2PMOxdYeRSaSwWZdaZZHIfd2b28+ZAPK7H/CsiSQlDJRv7Ympzcp0sEi7SnvK2
         neHBmrH5NzEKS8k1z8dM7W1tbDFir4Bu1Q2ao=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821225; x=1797426025;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYAt3A1asx/0aRAVEaOwsF2+sP6G3jrtER2s2SIUKaE=;
        b=T95TfiKKYs3SdAu92W01qlsfg58v4b7LXziMKowUgIahbeGnezbgMiNksLaimHbI4p
         1quQ5Z2gm5Cddcuu+9ChjcVRzM/A9LMPjWv8b30zaJNd7/9cDtRux/ll5o/0jLj0J7H0
         t51jYzxSilzbQZSwlKwafBfHalDFBciCPn+jYZux5wiLGK1ywvkybaDdfxgKVZVZoxCL
         Xud8/iI4vOZb2A7fzsaZVu4ln/NlGa/7ZURMIpORze8jCXVjgP7yQlO/OfxDeT0dCCKP
         zowPYJfMLxpoZOW20yU0sVN1F/T7+yetwaAsjlIo38cvwf6DySYMdj++7Gt403l+lhKg
         wsGQ==
X-Forwarded-Encrypted: i=1; AL+hErEOqLoPhdWHLBEDv+xXut2py19mHh4fNR6uyn7WTylksTRzpHuSwllA1NLtmTNWzlW29bjZ/FcrlKvBaA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/wcYiGNz3aN7WBGOUkU++HbRtsIW//vkVphRzzdYz9fZR3j3UW
	yUIJoIxhP/rsxYcaRBFe6GNRQiHMXDlCJVeHZsk4rh6HKo0U+9J/rTcR/J0921xddJH+kkw+/JY
	x1XAKYUz5pZ9ECJXt4EQSC9P1MNRGVdF+TXS3xgnnlQ==
X-Gm-Gg: AZFdTZfRLOmUILNWyZqHy2h8RZ6aeaiLEFJ+j0IEO//ufFXxCpecmPn+N6fghq1xifS
	cp1KljzXgcHmBprhlbtbx4zYSiN+w2tmKjTDzy2LxO8DGXBJhDaPWRuE15eXBZg3RNnQuj9QJvJ
	OscRixfsHqN9Yr0vOctRdehHGOeKKmmlGv4rtc0naW+YA4SJzohoi2gPHiVSJBQRuOA5uD/rKlz
	h6kYhSU2ENRxX/Ri4DrKBq1Guk/tJTK2jiyecTKIBk737kcmJ8JU4aNrus9IruZ//11ln3Zh4sY
	F9io+JVhxltZ6BWte1tLR1jwyA14iyj2GfDCidGGAbNnlUyT317yLVqzH2JxNn88pd6m0gRAFo3
	q6j9pDMglcKNPosvT+eWZHL6a8WKxaVGGJ5YtTTWXzB0BBFI1GpsiVleXi58iFTXilR1Q9iQLdA
	tj5ortrPMnXTkl/Gp7
X-Received: by 2002:a05:622a:1cc8:b0:55d:3648:a107 with SMTP id
 d75a77b69052e-55e7da59fffmr31507781cf.38.1796821225442; Wed, 09 Dec 2026
 05:00:25 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
In-Reply-To: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 14:00:13 +0100
X-Gm-Features: Aa3M54rI0Z05spZtEyShBU6fxTZeH3d3-wD_e3z_ooyJJGZ0ucTO0V7Rw6XHcRA
Message-ID: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a
 write-through extending write
To: david@exe.dev
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Joanne Koong <joannelkoong@gmail.com>, Shuah Khan <shuah@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 27 Nov 2026 at 05:09, David Crawshaw via B4 Relay
<devnull+david.exe.dev@kernel.org> wrote:
>
> Since v6.17 commit ef7e7cbb323f "fuse: use iomap for writeback",
> a write-through pwrite() that extends a file inside the folio
> holding EOF can return success and lose its data. This happens
> when that folio is dirty and writeback of it starts while the
> FUSE_WRITE is in flight.
>
> The mechanism is that fuse_perform_write() unlocks the folio before
> sending the request and only updates i_size after the reply, and
> iomap_writeback_handle_eof() zeroes the folio beyond the old i_size.
>
> Patch 1 keeps a folio that straddles i_size locked over the request
> when the write extends the file within it, and updates i_size before
> the folios are unlocked, like iomap_write_iter() does.

Please see possible deadlock scenario spotted by sashiko:

https://sashiko.dev/#/patchset/20261127-b4-fuse-wt-eof-v1-0-e055e2af652d%40exe.dev

Thanks,
Miklos
