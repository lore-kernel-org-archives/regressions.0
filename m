Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747398;
	b=jaCAv/j8zNr4IZsdMX+HmmV+gXwD89K8fivIvx6lPv2JYuiPk9ZpBrZlwvdOX+jbClhR
	 4O7eqKoEaN7Au11duBEXSYpxMjK6BuxjaB3XtjfqAhooMTBUFFlka9+7QEZwB0edAMmTx
	 q9MpBQUvpHmSBbk03nOrzX2btNl0juo8Gry3sYb6N9WmYRz2tFrdM/H2ZLI40jsiuGNXV
	 JMUI60IWQa/7GK1mk+0mxI9wrb3T9rKhbWzt+oDRM9fQFxl07GWGdoD4sPPZZdHs/xyVL
	 0i92FGf8orhC1j/dItgA5twl9GhEgbv6K6To0GyJ2dN2aJ14kG5gSLSLzEVx6VEhAJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
	b=JnbjElB5k9VJcuQcBfYsFwUMWmLSw8hl6y4O+HoSK68u3UaEvbUb0n7ShnX3RlaqptTu
	 +MatVSMvmy/M52mIkgKSHRT4LNFLMXn9P/5yzVCkhb9TIPw+l43X74HiQuwD8z4R3w+EH
	 v45AoqHyTRuQR6SaI95Q4v08tevIaVQx9qbev+dydcHuqQ/O9s9Tu8Q0tOVS9g9LxUf7l
	 VwWf/lh7g0/NL3gEH/qjtFbQYU7ZPmAxw19zm1kEbVl9X75LolQCQAOIDgfx4i1RrX9nF
	 OIH1UcJHp3NtjdmXn4JW2Khdck3NMgLTouiKEAI6caSB8Ir7DjUhyuYy2rJceftjTJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b51oT8uO;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8D6606A330
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 16:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D8D6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b51oT8uO
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9912c47367cso729604241.1
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 08:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747397; x=1797352197; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
        b=b51oT8uODefkW0RE5Qp1wSKBZgZrDIfSYvtu/1YUeruDREiF3VxUzqNeSRwFRGrgL5
         rTi2zHPnHfUc2BFxIoRO0mSlIzg0/bhxhT6FK6fIlTdAWe63PZqOddBFnuQpWMXj72Rv
         3alqK+OYrdSqBpZ37n4Ms/1o6NbCzoIwzmwAyrn56/feZCJsgscpH5WL9j0rnmvHbCRY
         3WwdJ1fBNLU5hFr3uyXc7fb0tRZwRYLLNzPa1Xz9PPoLkHoQgY0v++7bfF/1zziNd4Da
         ZKOoOxiTlfcOjoysiOxCUYBOxC6Gow9zIjnW9WerVUXzdUG6fMIDY17BFEqxFCRApUMa
         Cilw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747397; x=1797352197;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
        b=WxIR6s28BdShRe9Tajvcw4Kj/GsMnWyh5gmm73bBkfY6/G3UsEaH6awHTKKliS0JdU
         84+GwjE124st3q4JN7qPPJZjRqAqu4/WS9kZdPG9U/9zZZlIrFSmbQSq1zg5t4CZMFU1
         5I1su91u30YWO4E1fb5YHVvxA48nHfIoTXOmK8lsoGLaNyu7Ds+R1xfhCbQ8jjqKQzet
         c4tKKtQKq1HhrJIOCcH5lFA8rdg5s/NAIxmbKkf2TuWLaCQCsLYdonTQrPglchVvMkRU
         ewHPzcH6jGSDPTzXD2SVCyy0k28quLhR9UNli9FU4+6g+27nyfGxTz9fTKobNur2slcV
         oY2g==
X-Forwarded-Encrypted: i=1; AL+hErHgTSkGrNlvcE1xPkGGwDPe+4aYsfqT9lM8LjZRIqn8Bc1AjqIzXHe4MPEVYRVrYYoDB01Pgv4tMlWu1g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFufup+nMmbJ5M2O0EpQtIUlY99q+81q2If5pqmIuwRNfGT5V4N
	gDXS/66tcdqIb9OtrQTL3C5gyVTwzswKDVu+xTF8co26t1WvP1kMUF0v
X-Gm-Gg: AZFdTZe7oAo8w/qgqm0ifgaG8IvqvjvgFr07tPo6NJkscN2DuJGGKgh+Edj4ddrgR1p
	D09HC31dj0deg6dBq5qg5Ga6NVQQXPEgtCTFZ1fQgX4wr3hL32ci7SVarmP0bSGGV54z5OR9qPc
	Q02qb4B8mbLVj5d/krAUOzCFigCvmHHjqEjT3s5w0MobrmJfYzqGDW6sM/3uk6igtcQ6lRCJsZN
	7BtEOBP8I+Uo59w2V2yR4T7cbqgEObi/dELRIfhz+RB2JmsaX7ytO1NVy83u3fl4cPNCeWgg5UZ
	qOLQPqCZ8K+v4aX9snxKq0UyO3/DjFa7K5FAFQtLIsVFcoFgN1PlTCqoRz2XssStYtugMA9bzbC
	izoiNCgXBYli1+l0s7TG6v16EYfirceeRzKUNS3aQU7hqFYhcKeDL1UJzLSJjkN2owtZb3dtZwh
	yIxaPZcOjXSq21rK0z2xnQmsB3fwa0bea1IOa2FXD4tv8NUpVcFkFfnsZzXW0/YzegNoyAHDBZK
	PRsFMM6b5aLEQ3b2Ky5+Cg9UZ+4xME3MScVvlATJvjDAHJpnBf2coJKf7xe7VfB6A2TSh9f/mBU
	7dBZVnDooZbwDJK2aiKHrWkwJjpZrwU0Dt7gYeI/MxcqQEDy5l82Wzl9y/ipQpfZYYiaMd1bdyZ
	Sj1TdydTEFFJSKFULnPNs/9G3RnPi8UlbQC5t
X-Received: by 2002:a05:6122:6c0d:b0:5f0:2b92:8ae5 with SMTP id 71dfb90a1353d-5f047d7b59fmr2393879e0c.19.1796747397242;
        Tue, 08 Dec 2026 08:29:57 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm4495581e0c.16.2026.12.08.08.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:29:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:29:52 -0800
Message-Id: <DNFHSL8MPW7S.Z3WNT9XSEWZV@gmail.com>
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Matthias Bertschy" <matthias.bertschy@gmail.com>, "Thorsten Leemhuis"
 <regressions@leemhuis.info>
Cc: <stable@vger.kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Mykyta Yatsenko"
 <yatsenko@meta.com>, <linux-trace-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, <regressions@lists.linux.dev>
In-Reply-To: <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
References: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com> <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info> <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 02:26:12PM +0100, Matthias Bertschy wrote:
> I'll report it to the distribution instead.

Pls point them to this revert:
https://lore.kernel.org/all/20260816133101.83109-1-admin@ptr1337.dev/

Alban tested it on v7.1.13.
