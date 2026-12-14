Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287758;
	b=XgiB7z1bGo22M0LbLGZVSEJesmOTntfZ6ohJfclVoQcINOteU5QlictkHN0PaltUrmj/
	 OZrUjllwphbR28NAY13d30tlduwlBtRU8CXXfmoMeUmZOhHdS5vZ7OyQneBJxdLc4ULsR
	 pxN9wiHjlN1Fv5AZpc5Dk/XpOt+4mLe0SdihlgNpDLOxNXBsLukMTrMY1R0GlGdELWKh5
	 WOeIC9rSpJi4rwGN7pm7LRw09BGRmh63swkoXjJVNMETCw3fp3Od9+X6EEAJl/N8D6fA3
	 KiJWpaZ0dAKyMXNIrcLEHbIQA4jvy0NFyh96EEzx02zq1IhOdjMmkmQd+9x2WFv1T+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287758;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2zn25MdsPkivSee0V93m7cPuDXLTajE7kzy5KjaiRyM=;
	b=NIcTKiRx0wLd4wqJ6pVdVgbeF1+JDernSnfUyOJcPm2jho6hmNB54Nbn1ZndNeuUDuTl
	 45s4e85lTIduyYDij6ivGUbNZ/CR51a0ssJFsm8rINrErCgD/jY9/li/GQ5gGkMz88VG+
	 vfaTka//BQ8MD8Rn0dodRcrxukNQYPruFz5o08w8ATf8wbe7rPHq4HXnvlY9D9zrcq7Ut
	 D03J/YQPq9DLa5L5p1MWe/j09ceqpKNf6jYWjC528Si7cqH1d1i4e4gb8/uo33GAxKl7P
	 GkQ7jEEbV75nls/n0hsIduQt+0KnyBO6ExPT+QB+Z/uo434CDpMArdGAI7NU9MVEAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLj46659;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8B9606A31D
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 22:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLj46659
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BBD91F01567
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 22:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287758;
	bh=2zn25MdsPkivSee0V93m7cPuDXLTajE7kzy5KjaiRyM=;
	h=From:Date:Subject:To:Cc;
	b=dLj46659hL3Mu9EqkT9bdWJ5aGICkqNfwApkkpF6FOhPNLjM2kcJJqQXKqfLjz8z/
	 SR+EJJ51r5v0hahiXvTFBXCr8e7iRBTBdgpJrp/JtdU6GqELMQP5zXSGSQvIUCLPnM
	 +8zTcFFRPGCcFfyN67vgU1x58kxbEHrvQF3OJNZpAXX/d/3a0DoZT6sjLgkjPwi9Z1
	 u2GFJeQzh71PXlInJE8bU+PTgR3PUbf0+8/6c0RK+ZYqif+iF0Q58NVbpbWZulCBRC
	 YIisyWnQAtwl9NhJl2GGBSMv8WDNrD83LY6acVdr96u5fvZB7Du7hne6FwD+Gujfw1
	 SU1jLKvMuN4qw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b00573377eso1372941fa.1
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 14:35:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGM5e1tD+hn6wwJgWo7HWngWRdZ1Gy6KmT2GaFMUcHM+l9OG/BD8FwQMbrYSCJ/E/+gKYtl34mJM8PTjQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGr5OatSU77w108v47g+OPTYle4tDsLrpcRSjWIbapYY5YLAUtp
	lFSEAInyyq4zNzJ1JGne0HIDAh9sGjeOiOus+uSzr63ESSNa5CKpWPK1wmhJbu0+hA1nx8ekCNd
	raozX9hJlu3IvoYftXG/FYyvqG9SGQl4=
X-Received: by 2002:a05:651c:a348:b0:3ae:25c8:dc6e with SMTP id
 38308e7fff4ca-3b875829253mr1451951fa.10.1797287756865; Mon, 14 Dec 2026
 14:35:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 22:35:56 +0000
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: tamird@kernel.org
Date: Mon, 14 Dec 2026 22:35:56 +0000
X-Gmail-Original-Message-ID: <CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com>
X-Gm-Features: Aa3M54ocCVh9b18x4CDsnBKdsEGJFGnZjwwhLuz-2gNNrWxOmdqPc5Yvd5ZVFpU
Message-ID: <CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com>
Subject: [REGRESSION] 6.12.122: bpf_perf_event_read_value unavailable to
 tracing programs
To: stable@vger.kernel.org
Cc: bpf@vger.kernel.org, regressions@lists.linux.dev, 
	gregkh@linuxfoundation.org, sashal@kernel.org, yangfeng@kylinos.cn, 
	andrii@kernel.org
Content-Type: text/plain; charset="UTF-8"

Aya's integration tests started failing on 6.12.122 on both amd64
and arm64. They passed on 6.12.121.

Loading a uprobe program now fails with:

    7: (85) call bpf_perf_event_read_value#55
    program of this type cannot use helper bpf_perf_event_read_value#55

182d92b1cad2 ("bpf: Streamline allowed helpers between tracing and
base sets") removes BPF_FUNC_perf_event_read_value from
bpf_tracing_func_proto(). Upstream, ae0a457f5d33 ("bpf: Make
perf_event_read_output accessible in all program types.") had
already added it to bpf_base_func_proto(), but that commit is
missing from 6.12.y.

Could you please backport ae0a457f5d33 to 6.12.y?

#regzbot introduced: v6.12.121..v6.12.122
