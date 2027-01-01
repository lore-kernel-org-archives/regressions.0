Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830399;
	b=PtW0g339XcEBuucRHbivcJlqS5JebVYKwjPSRcu7YX+4mVpDPv0kAjKq0YHZ8CyFzlv6
	 Ehx9QnzXHduxeBLT5mLInI66h0DsohI5GQsr/72W1CycsSdktSmSa5s488kSigtcJnthL
	 fJ3dy9GtatDweRy3j4tpbePPIZKfx1yxTJ4NgSa5zLgm5Z7eznfmGVOcrdngKNPK/x5Z+
	 ll4ALIBHxdup4NZ4WWCi/9A9W9eIxXanVsUKRJF4VMI6h0TWAyYQNCDxaoG34C27sP/D5
	 0WEXn24gfFK9ppnaX9+AHjHazRcwfWyVqcbQ3gOe0NhG/ZNWtKuzBHDKEKGGK3vmLTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xMcAzyMoeCd2Lps1yRbOVYqoIGl2cywlXH7o23N3hVs=;
	b=I8WL431qetCXV/NXsJS8fJ2tffmWYo70NfPFkvLwUoBSOF6irk+x1a5UxKM1eONbeoAv
	 g07Aa4jQygvx+DOqQuIOtZg5AL0dw54YRKr3ina9bcsDDGt3a5kIoFP09qb+9d1SfjqvG
	 IWsyR2aueJxXkGNeAvOFtk8FxcfewKGP48Zv/K1hkpwPzwGh9OWlJWWsjpwDbRuD0V4Ef
	 2s9o2MdMTOj3iIe32PQyQDnSJ+bIPp0Z9K4QqOSvj95QcrcPwz+gnx/J40GvYy4RqdXo5
	 NjQhCm6wa7r7BFxHPIjfMez0QjKVHOyvSrDTciu5OZy0QJdjhO4DgUDetCcs5Zap9aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKy8Rdvh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD42606A31F
	for <regressions@lists.linux.dev>; Fri,  1 Jan 2027 19:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKy8Rdvh
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-864d8135184so5174630a34.2
        for <regressions@lists.linux.dev>; Fri, 01 Jan 2027 11:06:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798830398; cv=none;
        d=google.com; s=arc-20260327;
        b=UyVysXxH2XYkSWGlIYTfqt+Ormwfywc0GYEd/R9d9kS7ma7z90wWDoPi0zrVyIKwBX
         b8K9Ws0czqcDF3crrmqMBvVuxtqlmuNEcHtWZ5nUA8AQtPnodwU1U+a3KAj03PjA+HFT
         SwWCs15uQXG2szm2NrQtZiWifBRT0T98YNCyfbyHcw50EPvBTzGiIAK2uNEeQT+uuyBx
         ThRw/4A6rgCjpBlIzI0OqG2jUOqfOaDDD/r2Sx9l/c0ovDi49UkopIvZVrj/9pJb4IBG
         IePTuQLZXvtDAyaWGqlN26cEQBIE1ZrNyHXTyYSWrSI53U2OfGEA6I4+L1k+fX1Auo7F
         Tf0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xMcAzyMoeCd2Lps1yRbOVYqoIGl2cywlXH7o23N3hVs=;
        fh=lqbn4cExJxT9DUOmXrPjOV6jpwkGbJnWFmm25kjqGdM=;
        b=oJeUoWA+9Tkcxo24B9r7bAZEZqZa5hpgS7pVZJ0GwmdZe2RpC8IJ8LnMVJ4B1gRHu7
         9X3miY9+gQJzZr9cscKMPwHQlb1w1rECL6jpADp/QSCKUSmg/Od6FU1NnFEK1kqo6gld
         Yxi9EJ4q86SOdvg31OAOVr+8ZloE3cJXImkB6zPncdqetQln5D2LFJx8Zs5nT6yD8veE
         ZiOlTp3kg6DvvdrMnkqrrNgvOUIfnnRTdPF/YvCCzIrDAGUuuEbIKChcMqPlZVAEDOEX
         Sg1pJR75yVsJrrD6X02NJGTKfLb8TFrLp7skJ/p1ywICeZ3JzBs3WQ+hz33c0wTl2ZcE
         mc5A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830398; x=1799435198; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMcAzyMoeCd2Lps1yRbOVYqoIGl2cywlXH7o23N3hVs=;
        b=RKy8RdvhSWxlJIL1bvyg+eAMkWo6jFIEPei0NJcVzbjMn+jyIwzQvz4hYPcEF0fDB4
         /fFPXWjpCehJOqZApnCiuBZ90x+7gTK2e2pppAxdoENUlZ/2D98/DQB4ClfP0e5s341q
         2UMQiPKjd+GkhHaGfnBaQ+M+E0s/g0fLBStZMmt1ir2664eeaiqfG/WbmarY1c/uRI3+
         AYfBp1ob0066L+yfxvQA35x4pLIWlKTFJnfWkjoRnTXCNVurJEMQ/v5hGgPL707sYWkt
         uGCFwOaJr1kYsdZxenkm1E7IUSBuUXOxdjEzQctCwbLfO/HZMQbz2QD3p9NbdfHs7cCC
         6g4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830398; x=1799435198;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xMcAzyMoeCd2Lps1yRbOVYqoIGl2cywlXH7o23N3hVs=;
        b=tVQG+RYXQs2z0vj4KgyLzk7Sz09liGVXDDn7nbYk/+GLyfmNC70KNSBLdG06J6lAsC
         qEoGTTsNAQkkcWjfv9n5oTPqTMENmCY2mRTscSSQ7D/g5+Jsa6GpG2rp8AuUpioXv9aD
         vRGv5DLRx30lVqEjgGL3NquE0dH+b9tcM2dPDvKZhi9FHmW/StoCeybM5lzX/sZMvQea
         IBPjHegio1GVjApHKqED7Vwx0pEiaKwGteMSYny50LYVlfJuI8Yozl+VR5w8HL72EiQr
         xDmdUHodRaMGR3/21fjA5shVwpTHmm3W/KLENIWgSkWRBKwpQTNryJ90vVKlSyqPlCBM
         DHKA==
X-Forwarded-Encrypted: i=1; AL+hErHeFJGkVkVD9qRgFd00aVhDIxEXXqAAYU4SsjWLelRnKBIl3ZiWaJOGJDD38cHgYKWykE+1u6CMaLXAmQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHffSW7HDS6qcQ9nkTGP2+7err7ZB1VdKZR+tbA6Php+0MxuhNb
	mHc15N2jQv6dvk1YHX9ExVj+4oWzFvI+AKazaUoEU4kF6IqBgYUkZl/TERET2J4zrCfPaU/Xa/I
	KQFQPJK0Z3YiemZNo9CsNXcMgCkdM19aDpZrFqyM=
X-Gm-Gg: AZFdTZf4DVCcwtb2gjfQELjLXD+1XuBTpNv6/BhnmJ8NyAUpW5mTEqWrKtiA4ztvehS
	zPTbPokGzQczHueRfvxj2gxWYio6CKmjzLnq8tG9rxGJH/jvBpWPxLBNbyI5dk3NeGluGg4mJDq
	aWtSKQMUC05PYI43FpjIdZUtBDGYwkHjnsGADwUjvBt6slI6bs+ndwpd7PPZBEZ60rsj4kVLgEb
	QO9ep8tjIFgwCh4Mi7gLoVxA8MnVAE+2mO1FMj4Msay2wN4P3Xv+Jsu63W7BRX1NAlvNgCxy374
	QqL2b25Di8iwmSePCAeEVoIw04wGyhOeh1NH9iDcqJg8KH10sbRAMINH8cyXTgcEmIB0ZVA55xj
	7s7aS13ANBBXf77uRwJQX0UH9e9u7roG8bAV5VY1GdAFB3+vHmhqFhMdYDwn8UCB35UbnG8UYkI
	+ncjj2Wk2NC+8S+eHnAXMHL2PjYCE=
X-Received: by 2002:a05:6809:a07:10b0:58d:17c6:59d6 with SMTP id
 5614622812f47-58d17c65c0amr12763671b6e.28.1798830397967; Fri, 01 Jan 2027
 11:06:37 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CALzkJEKmOfH+R4GVTuO0G2p-EPc3Q1Z4N322_DD1jucemXjFDg@mail.gmail.com>
In-Reply-To: <CALzkJEKmOfH+R4GVTuO0G2p-EPc3Q1Z4N322_DD1jucemXjFDg@mail.gmail.com>
From: Vansh Kasera <kaseravanshnsut@gmail.com>
Date: Sat, 2 Jan 2027 00:36:23 +0530
X-Gm-Features: Aa3M54ocT6po1HoA7KgKDRBmFa1a7jAwd2-Gw-Fid5kZ4NW5jwax3KPKFQ3PwSU
Message-ID: <CALzkJEJ=p09wa-NOiNFNs7TnWeUtDmQ0APHes+sjbbuRs--k+w@mail.gmail.com>
Subject: Re: [BUG] media: rc: ir-xmp-decoder rejects every signal since 5.10
To: sean@mess.org
Cc: mchehab@kernel.org, linux-media@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Resending as plain text, because the lists refused my first mail.
