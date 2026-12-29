Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582382;
	b=kB1QLRXyq62UyWtdzC8KMznWVh0mFAiKBZx2SMlEQKYE+kPiHOTH78v7dEBoiz7b33PU
	 ehL2tKw0MAW+TeuhM7/7RYpYjqOEasuut8ku8cCpsCIo7nIz3J+Ve6mEhV9ZjGmx7Qm5n
	 RGmAwqx3eu0nRMI1/fi8q8RNlPuUnWJyKKrWv18NBC/AyzXIVh/34GmRvwCKs2L0Nby+3
	 h8vhncqcAdfabxVlwYn0q0cgPGXoHAmeE7IAgRiMNY4/tNVVBQM6xRnnuX16m/eeZIrnu
	 xqgDBy6l4r89X3WKcQNasOMVNgFOf7r91L2B6thv78m9ihjFQuhZsS0hYbcMpL1BmTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
	b=INBFW+2cCnykKsSYmCMKrxhyDrdwbpVEPESeoSuRqn4lJS/j7TQqhAaJrP26cLpi+UYL
	 09S1n96ErshRKMMl2X3XhjALa3xCuobj1sQOeIAeaWe0x+rqDf7fhTR8D1YtmkpoR75vR
	 BcienyIkHnynCxOQmgjuBzHKgtQdXMYMWT5hnzJgbr7NMnkjMbwWzgLXQinnFGSAaUJmp
	 lAvFgBekPhXkCS27QwhO8ObJEGClv1x6hT/NUt6ko6yD0vNWLdNYDmYf3V0kwTBFzSg75
	 oiGKsStWPMN4HLKiGLPmZWiACrwGpdsJk+TtAv7mJzLANhd9pLvTFlMFELRisbk4Qkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SZ4R+DSc;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6935A606A68E
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 22:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6935A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SZ4R+DSc
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso14630226eec.1
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 14:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582381; x=1799187181; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
        b=SZ4R+DScMZsPNdWSoGqaX9n6/NyUF6kycOyLDsNfDUNkp8TfCQkcwnUTEVXArQNlyG
         L4kIcSET3gLaB9+HJEmSAb0u6Vtr7Xo5v7Tj5CKY7jHWuu+p1zMp0qiBT2UTTuNQEeBW
         3KfkN7LYsYjy5/ldTfMfrvTdFIbsxSLnPLiXWbJsK1v59Ze5lXWGI1PwzZoZfR1/4LT3
         rV9odvjnGLiKtoVER6IGvco7zZ0y/GpqCmKUzOxZ4svUG5ZQVeKoAjrvCU++SZYYVdMO
         rYvJOV85bIv2Dnswz8eDKu6QTcIth0Ln/rRlpjnq73SxCWB2YiyEKCD6Z57tLlwnqs2G
         zAyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582381; x=1799187181;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/eK5HblD1qvseLxPiyzF68ynhYVhQ2moffeQ3YMwQJY=;
        b=SoLFBGQCFuYWmGYxEGxbYjzX6L3+djr6yTiaqu7ipiaaymGLtZOzjuAG0pERT4LGTL
         aUGXOuUWkp16FCXab4zm+bfayC1divz8Pce1ZaejHWtkf+RovKkzYLtPmYBJz3ejn48y
         Ha6j/AXKkLA4JVKJrOXjjYKDPAkATxsjaBfqSi7Ot8ot6PGJe+k5fpqwN4uxwt+aRBV+
         Nf+sXEOm16mt8rU0/+cHn4NPJdXbGFTIIvRKdl6Rru09L+NNRHvDnQd8am2jbgXgxZYH
         zLdNF4kN0i9YZK3lEGaLaChAGk15jBdXqKMKVhz8OdedW+hRlr2+qJ6x5MLWNHArsrwK
         nF8Q==
X-Forwarded-Encrypted: i=1; AL+hErGbfiMUSB0Bo9sDmIGsJk3x2eNYxE6xndWohvktsiV9AqRkKbEMRZiOEqfl04pnyCIwSnrHV6z8yShGVg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEqJAVO3jl8MQZsym1lXBhCF0lFNMo0FZ7afIQ1+qFLqijgHnNm
	G/UBnoUbuYJmpFYVxrvCWCIDV/A1XzXRQIHX3PsySxH/8NeK7kQqMyqBHxN/C/vdEwdzJFxHXr5
	Vf3VYl8o=
X-Gm-Gg: AZFdTZeS0C8LxUlmN7nifw/8UB1H992rTdaX+3junQWslxTX0pzULcwIBU5yRV2gZPj
	AgI+QVkOeNfW2X8Ch8CTxu5t9sTRUHP81ImLEtrtkUltkdIEfpoZXQeQH70//IsGmhKpVM7+t9K
	w48JEZhCh3+YmFH0gWq0uhe5Uc+mgSktIrNpARVRH5xiTqlrP6C0iqSCkXLC+0lOlndt0rTF+Lv
	pTi4zDunarCJEcP2Q8F9EEbgD4mshsPE+rAFhDvDaOWBMRcHRWKzVhsJh9YQaICoCNlVO07tNKh
	3Cfq8sLHIbv6TVgNETmFifh7HlKMxGWvnMhsiv1ons7+4BilEPrwQLZVnuVLZHCJ51s79gyLNtw
	rBFPMLzBOQUnBq0aY+5e/OCQcq+w3R6DJmu8fFNT0hxT/kzZkBegMJ26yj+qAnREmZfaWv2RQAP
	pB/KrRKFGpqZqMa4QPFpfyiHkrPhfBlqJkpFkmdxDig1RbQp8ViNMI49sLevQrC8v0h/YZ13IYj
	fTUWKRyMYVRXX8Tnt6oklXXRdOQR+AhrOZSUntp5/u78KVokJP1MpADP9r9de2o9fMkLcxHVrei
	a8dU3pu7FfRTmQmX8DnvSOzGa5wF3npKgxuwb8Rhb3GRRfrRu/16LLLekFHfDe7qlnS0DTCmqg0
	+p2oujA83YXodsp7Lj6aUwVYCVY8uB75sKLruQM+D5RHybEKzZrCYnxs7GkflP7uYFCOqBGE6
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr34512205eec.6.1798582381359;
        Tue, 29 Dec 2026 14:13:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm63048518eec.25.2026.12.29.14.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:13:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ardit Dulemata <a.dulemata@endian.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com>
References: <20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com>
Subject: Re: [PATCH v2] io_uring/sqpoll: fix unused SQPOLL thread spinning
 on 32-bit
Message-Id: <179858238052.82088.15319003859215101111.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:13:00 -0700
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

On Tue, 29 Dec 2026 16:57:42 +0100, Ardit Dulemata wrote:
> io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
> past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
> an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Applied to io_uring-7.5, thanks!

[1/1] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
      commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a

Best regards,
-- 
Jens Axboe



