Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822561;
	b=UFWgz6jhse5jiuv+P1H0KNsPlOLIpK2jDdgJf+25DIDwmR/sVFFMKcb7Opv+/MMq6Pnh
	 buvOvfqY0sD/yPAX35hWCLnOrZom8LL+H3b4kqB9fIgX3ITMGMP1vlk49DSyKIpigf/7n
	 nidVM3Ig+ixf9+cmQc04IEm/8gJnVXn5v0juhrOy4tSKzlpKuXws4XkA8wJ69wyARPz4s
	 J52q0teM3Bqy1riuXQ5f6slbaV/3pPyMH1nFUzVzHm+FG4WarclyTWiy0CqqdAj+JPh2u
	 eEyuR2k2QXFqxcGtSezYLHPqDBRvliWdvObODv+r1iYio2J/h3bq4JUIsXfoYgR31Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
	b=hC8UjuxC0jr7iA9heFTLdh4d2s8IaJxW2hx+ykFmEp5do9WFx+slzHTQNyUC9m2yljEE
	 FTZWdClKumZ++1Ov6IEGHso2lruXH2qwLZYie4vR/v6ndv1MZD6UUw6M/tUFGVjeWTsr5
	 UmjiaVt9kh95F7M2aksokU4BEwtbtUdj9oBl/Vof92SVxHDJ8faGz7zPtoaDykipImM44
	 JFWk3Dfag1V4Tvi00J7FLfPZ6tUW5Nl48Od2M8xxcptxDCzwTlLGotK0MfJEBDJ9RL5nE
	 2DfhDwdOHsOpTATGXXEvp2/+kSX5GO5L0ImC+f+fXmUIP9pqNWXZy28LMrAXs0i5xDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h9ZmvSFd;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC34606A31D
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 13:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h9ZmvSFd
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id DE1D93FB7C
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 13:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796822557;
	bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=h9ZmvSFdsdzaJsNAgZG4eTsWANCkrIGtQTxW3I1Y5t2FZYJBqVI3lKA96UKTAqprO
	 FGiAGswFHFF2/ORbZ+1A257M9dF81f74wX9ozN6orUzNOC2iWoF2Yjod9QiUvrkva5
	 jW1zwQpTVziOAHWxtgjEv0+gmkvhM/huOBZS/lKJZE14y7fVbfkBdhpHWwz9IEzCBV
	 nCDP4Slr6qR3XHvCg+khyt/WHezfU0e52jmjrf6XigJYCNn41y0jnu8jL3HQ2Zon6f
	 Y3SaZt+bxjJdhEGEvHpbMyBU3i/Fe3sr+Dhs87PelHaEQbNNKzu19kZkBmcgTB2Mcl
	 t+ccQnz3Ibxq8ZeiNu7MzKSfnoT3V7w3sB7nheCVuld2YkUlXhMBbK4FhASo+3izYH
	 hKFNSTHPY0siIs7+2QavW+nw314LD8mvP/LhQD05DH0v8Ec7lDaB1q0CsqFLiHYy0i
	 cbglN+g6Eou9qqqX0HM7jpgv7UQ3CaAH5HrjQz1GCw9ZNnp/IPeipNZpXSz0/rNdu+
	 EOypgQRrKbi5/u+ZedY+plJ9KwztzUaVPQ01cuAzIRowlqOrtUefs+oso9poiLHWwi
	 EU4oRqGx/8De0bdltxnDGxn2cRwH2zPP3NwARSkVur0FXmMWMWD1nP3yKPGTe+MRmj
	 O1WPDV5OI7ORQdA3CFSOVi+4=
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso4246605e9.2
        for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 05:22:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822557; x=1797427357;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
        b=YdBAA92WOJ+NPtYHYvnfw9t+JyN2UQ8dMbdX07IvV+QpQ9dcmQYHJdaKRBKcY70Hl/
         W+pvYtAzqpOPEvjCXIUcUhCLvTKiLp5CsrkvJk5HXzjxr2OTKhQVMyHTaSgP0kT7vFu2
         D+3IpmCHSLbdMJ5ylb0VPV3wVmyGdIwPi+5atDpG+z1BVWmQhsYlNQOlHWgCrZD/yKTz
         6HU3JogQDkjpCjgiaaedjKt1IGgkJFwB5DRBfeBWVTT+edV0blaSRTa1sNnuwCPzYoNM
         z+EZ9ufEhfuRvdnL5X0WXNunD8dNfZcr3zL6U0/l6hSqk5BlEkxO7GzB6Qh03x5MW+RE
         nT0Q==
X-Forwarded-Encrypted: i=1; AL+hErEfL5AxUQdXgLChuRTMSQj7MNJCeG6Ox0o397PRSaP+u43SSUHYM1uw7ltqzyD1tihJPnTeBLWCnJksmw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/wRYPOSIhaF4UPZ0fOUggbx4ARinJYyMZugJ8dVwxTIokimrXp
	J+zegsC0u68CkbQLfqDTsubuMijotxMxmOD1ltUlAOXvVQt9OBTg0pyu9mGfcL14bxj2hCIwRHE
	eypvxMRgbK8+qCLxFLLSAIBJGPWgxAdNYV18uGYWJpdyx1tfaXIuhGrAN0LfTr+PXJw/Razkp98
	Zm302m
X-Gm-Gg: AZFdTZd11vcQtEae8syoiG/AtILrlZ0PFpgmBEqvCqlCzA+u2SRa6cskAZf3nJCedI7
	eQG0MLt0gX6Q8n5DF3qgILdYihdp3JRGyJV/Sia9dLnp9e3L4oaq6JxosBbnOToJ71w+EFxuCuZ
	JK4Cg00KKdgkMm0QljIXDF6ESGpAEZsx/EwMzpT2J8ApfyvrAN80LcJDXPa+UF+SOrXstiWQkeZ
	gWsaOBdW8ZIoQILElP6GtM61BJ06DMHGjIwgZrdoKohS+Dkw0RK3GqdPdFK1lE3aIzw50BNI3z2
	tvdnRGTc0uwDhozgNYHyyU9V/Lt7pPoU2NA6VxrtwzCMhdUjdwTTgEuf2PEkR6OhwYkya36MvUV
	cRuXfABi+iSiKbRZY/PxF81fkBajK3ZAAxp3Kvnm6bxHBisdz/a8c4os=
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr53461505e9.16.1796822557452;
        Wed, 09 Dec 2026 05:22:37 -0800 (PST)
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr53461185e9.16.1796822557086;
        Wed, 09 Dec 2026 05:22:37 -0800 (PST)
Received: from px13 ([2a06:5902:822:4600:2d7c:fdf2:7e43:57c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm31097725e9.13.2026.12.09.05.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:22:35 -0800 (PST)
Date: Wed, 9 Dec 2026 13:22:33 +0000
From: Chris Bainbridge <chris.bainbridge@canonical.com>
To: Efe ata =?utf-8?Q?G=C3=BCl?= <efeataguljob@gmail.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, jasonmiu@google.com, 
	pratyush@kernel.org, graf@amazon.com, ran.xiaokai@zte.com.cn, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
	linux-mm@kvack.org
Subject: Re: [BUG] KHO handover hangs when memmap reserves PMEM
Message-ID: <axlVlmQklrx8Tw2V@px13>
References: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>

On Tue, Dec 08, 2026 at 11:10:30PM +0300, Efe ata Gül wrote:
> Hi Chris,
> 
> I saw that Ubuntu 26.10 disabled KHO by default as a workaround.
> Has the upstream handover hang with memmap= been fixed, or is anyone
> working on it? I'd like to check whether it still occurs on current
> mainline.

I haven't heard anything about it since this thread back in October. If
you've read the thread then you know as much as I do. For the purposes
of Ubuntu mini ISO, the workaround was sufficient.
