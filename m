Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551220;
	b=YKDPd4eXtiDs9Qc3PSe4XZKsc03RFG86xZNopp6XiYlH2MrYFSX8qs0A5xTDoJsuxsuV
	 +uYx4E6YkM8VpS7hAbc+QEQxWDCFMbhe6cB9dQzkQs8JMj73xryV5UE/mS5eepK0X2ztU
	 2PbraIug2mwc+Rjcve4dTdjgsR+/sMms9Kf6cLLKRHtG1IWMMIreAt5rEltg8PY27A2Iu
	 u9KsVFo1eOJaJliHMEk2XmR0n7Qnk+rk9dJjUSMvvVNP47SDU3fb5ElTeAhi1GoiQFbrV
	 HwKHNP94fUWVTYEu3ihg1w4tuKK3rap27oPk82kKb4EHNc6xp7qT4CTi1gR5pZhEK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
	b=b5/ovCdW1Vz0tDzP5W2DCORMjXEFmKERD2Z/PJvEO2PKXzgcUgKXgA1Uu3R9sD/62GS0
	 IvPKlfkSNrR4+ndrBSw1kAL2k9IYZwgf8GAIREmBe7D5Kv9+yiauJiR3fvMN/s9/rtaGu
	 36mTkBtHPszsJ+ebbbGIzMzewxB9gMAxlJUsEpay8AuTRtz1yQSUWEpDU1SbRK9g1TxCC
	 YHGsNmz6wkmXYnkS6S8dIKEATwFLTjV0SxaK67R4iL0PYaWLnbQZLxI14mFvjTUsWCK3v
	 bwepSY+6BN+/N5FkSDbQEOoucRAtu36LV9wroglh4Yh+ZpX79Do+acNLfGIdPPnZvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="fDbl/DZj";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D007606A684
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D007606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fDbl/DZj
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so11709439eec.1
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 05:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551219; x=1799156019; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
        b=fDbl/DZjbl1TKfpIJpD1YOiKyq6g7dFyEylW6/dbCnJ1TcR72iNuwYgvEV5aLkQsrE
         rArsXVNWHxVWQ6HrIH3SLXJAC2gFbEBXQB016jppspjGEQ9b+gnjyqiiFbYSLHELTlCk
         mjCL4Hmri5SCpmW3sCDNTC8PgqmsvwF1rMwmlmG0r4zYZ8sbxzc7VWVv9CVJwCMCVf3N
         0mw6S/FIhBYOhNTBUfu0dhlD15SZ+iN91J0KLm+dnbtsrrHeOB9dMgQjAMe6X7AinMZX
         imZ2IxFTYEwSgDJRt/foBBrta5abhRq5erqRicAjCqTzsu+KyunCZ9AwX3gJ3PAqlGgK
         8iqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551219; x=1799156019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
        b=af9xEnQQdfXpGJ9iu2n8kHjVh/HN7T37T/Tq55Qa0rhgH8ZyighTfAeI7kvQmVMvGv
         U1gPYNZDIX/yqmyyHJA2kNjmbGwfG1Q8z2Y0oBZJUyp2a5JPsKk0jOYGn2QDzvIAqPNa
         1YIku5kuLjEkD7cEbGoP1ZIPrv/bn3PBlF2yOTtA9h6scd5JJ23M8FM7LYKYUhxkBIm2
         xpt1np/Z1ZQwlNp0VbiCoEJsq38Ej75TqVdNCRRfxvNqIiPoTMx/BaeoXGOaii3o6tlm
         ZdQRE8Wo9tn1LK8pklki+pLtYJJayLe8GDW50t9jS+b7+PTpOuiNQTSLKPXC3iJ1b3Fm
         eVTQ==
X-Forwarded-Encrypted: i=1; AL+hErEDC5jRCqzOPnyXPxJvze7SSjmyUAL87qMuBY9B2BbfRI2LXL8P5q5IIWjnp3zSXxrbEVDpXmCbOAhb5w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGmtc9NYTwG6gg0dJPCaPxKcaRExdMe4nWjgYG8ttdZFgJuH4SP
	ZYQGnYNBTel5GuXnOhW9OQ6PYzh7x8WbgnwvRbVEU/DiR+BsetARFe7grDkmL/5mNK0=
X-Gm-Gg: AZFdTZf1r1kbwMNa+tHTJcko6C1vPdf7KDEqhCsgUUaa4yXVXhd95Vyu8KM9wyuVYEh
	RD0+LRi/DxA+JX0mq2urQ1Cb+YFoYkuieoZGIaDclH6mRopHWuywYR2DJsJ75iAYFumgilxcmdf
	WQHrHu6q7JTgFvF34RjLBQMVm29iAU6T4lbnQCf8YMPXTJLB7qLGfLgPodBpZ5h11AEGcT/Ivja
	BQnGZxpf7WLpQpvw/8/C8MBu3VMH/M9p53M5irMMYJTtP/MKgEfoj0vr7o+ssZ2v5OhhgnMltrC
	iWun5m56NrZGTenzWnPZQaU9hp7Y2+N/xHk1FJcuPM5Gdte+fxMfy0YAJj+O7uH/v+J1bvlE5A3
	XRQNUMFhlZ4wnUyeIspRhl4AdYxygma0Phmjggr45Duous/A11Enw9tsZFumQRnD6GJPptPBoWM
	jISOOmr8TXisutF9pVHZBvKDmalNxo0DWSVk76cDKViry+XtzJh4/91E5xc7df66sgKb/qm4gbS
	V+vsjPEw39sZcTCe/c7+DS2zZtXAAHhrdLWuF9yL9A9aqlZrMH9VovVVWNxk45kCKkXHnCLbxBv
	y1JS3zBcOYKfGv9lX2L5byjMq+JF94dVOJQeb4jqDqkNPNfxbX+oIQKNo9mASqdZPZnTcBJGw7T
	QqdL56atVkXBvBFyhApxE7rzgP+xOZoLS1+kN7a7sdNPdznWYP2zJFNd2e898aH0uPK5OFs3d
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id 5a478bee46e88-38d01c2dacamr22271596eec.31.1798551219188;
        Tue, 29 Dec 2026 05:33:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm77603179eec.15.2026.12.29.05.33.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:33:38 -0800 (PST)
Message-ID: <a7783d5f-d462-429c-9ec3-98d6bd3d0548@kernel.dk>
Date: Tue, 29 Dec 2026 06:33:36 -0700
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] io_uring/sqpoll: fix unused SQPOLL thread spinning on
 32-bit
To: a.dulemata@endian.com
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261229-sqpoll-32bit-spin-v1-1-b84c0852c5f4@endian.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261229-sqpoll-32bit-spin-v1-1-b84c0852c5f4@endian.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> NOTICE : I used AI to help with the patch.

Drop this, useless in a commit message as it's obvious.

> Fixes: af5d68f8892f ("io_uring/sqpoll: manage task_work privately")

Not related

> diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
> index 4e31474121..8a3a6c5dc0 100644
> --- a/io_uring/sqpoll.c
> +++ b/io_uring/sqpoll.c
> @@ -304,7 +304,7 @@ static int io_sq_thread(void *data)
>  {
>  	struct io_sq_data *sqd = data;
>  	struct io_ring_ctx *ctx;
> -	unsigned long timeout = 0;
> +	unsigned long timeout = jiffies;

This now causes 64-bit systems to spin for a jiffy on creation, which is
arguably worse. jiffies - 1 would work.

If you resend a v2, cut that commit message down to a single concise
paragraph, something like this does NOT warrant pages of text to explain
the issue.

-- 
Jens Axboe
