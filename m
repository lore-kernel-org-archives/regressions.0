Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494885;
	b=UN8eXOvYEJBXPKKzV9e2CR9C58i5DmKe+OYFlISDf9E+UcWnQtSktpS8VTvhJ1+ssdfR
	 J2+NpT9KZoMyAApVMQI1ExuMsqpMJOk6uGQVbNRBcO8idx9I7CYtB6kyuSESLYlAmKDkk
	 VRU9dZFtBSSUxI/vK8IimvCs8l9VirjZlmuAvJTYQBSkL8NgJKPSl9VRUmu7Ascix/y8/
	 zW6Ak67iF2Z/8MmKZS150vKrSDZtk4l+gXdwU0XnYa2gjioIUWum6QvhqaUpbKo9zHy0z
	 NTJ88wEL+Ord7CVPbMOdi5cO8kNgQANrhDNCYbkKqXy5tt6WSUb70L5kYibyfWHPH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494885;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=jbDMv5q51skAITLA/svoNHkC0vFIK7FbevWAC388pKk=;
	b=49DEY0GeN4vXg+/quDjddrsfIMQ/0cCeaUZylWTffbxAZbPVJIJrki0Uov9gy97Bwfx9
	 xaAGinYN1BhXYjKcRQ1S4dAzxRP2wTlcCk7PyTnmc7NgfE91meGDXGKaNDrcsJc5TxN1t
	 pFn3J6cJjYrNy/jVS1+l3ScTZomawtiIUR/3qiNAyNiyqGfCZhk4f/UCQDc/XKbS7zKvi
	 OjqxDwdcjF6ho0DDz+qwxVR7iMiSLhn6MSZ0ENu+yMeyJzJX2wzePk289vuAza9ELN+kf
	 8MwfB3bApd94xP9DOzonlox7m5oUgYk4wMSkvh3ZJf903cLGo3IV3lHZ413XN6MSrUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q5NFrrVH;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EA4606A329
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 08:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EA4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q5NFrrVH
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 8D2591300175;
	Thu, 17 Dec 2026 03:07:57 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 03:07:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797494876; x=
	1797498476; bh=jbDMv5q51skAITLA/svoNHkC0vFIK7FbevWAC388pKk=; b=Q
	5NFrrVHDJk3Bp7UexMOCqICrGkVD9jEKihDMTXxL7si6V87t2dPBNUzTptR7RWbx
	1HJ1S6pArJHLhgWMMCAXz586r/rh98GhmTfbTHtAK8uH4WkoDb1yo+W+BZNpXdfB
	FOxtGRmqaTiCPLjiWu3d2MrcXkZwC29cFBdpvR1Usi0om5duS1wEhEZ6dZlMBdPP
	YyXlzyW+7EQUrGcNnsTE7lIBPXjdNfEtcxap3FdcILxghcTwxzwtsq14q9W5EghB
	oODIzBYgViwfFprWmb/i74y6KrTPVrgvJRIHMmCcokZQGkDhAw9nmAwxhkt4YB3l
	sg8akjjYCAnyXCYoEzOGw==
X-ME-Sender: <xms:WJgja8Rium6a242ZfqOdKN8ItzOWL_PQovMJAwUQQC0W5Terp4lLHQ>
    <xme:WJgja0n5VnpWhVrs_6q0Uq58C8dH4ivRsXvsIAO8d_a_VeApRFnm_KAHNeMF350eP
    GOY-XrHibLdfpuOwhjdZbigcPgcE4rgPsIVyqnp6GbgzELq2g5BTuX6-Q>
X-ME-Proxy-Cause: dmFkZTEtHoN89rC4Qx1iwy5B6CxawYPmzhBP7iQJaylyk5y6q8t2sK4DifJg0im3fni17P
    1UZms8cUrgM3HevaYYaCKbJiF0OESjaLuLUlHL+nF/7u0dvgNOMeKKnE6DCtx/JAzdIxrt
    ArNYlmniFzgZwLV1o8ceLuHENftm8rEuGwQdWEz7+AIFxWutiNbmt2Da7leM1kB7EBglx7
    HGioqQM3VK2Ab5c0ArPJ6TYA0/72In4/gG8Ce1EG5Bw5FrdvHiNSpCSpRwlaP45Abd8CTh
    Hg2q4nqHXSRdJHmeyNM6bAZXj8VJrf8OyBqbMKYZtn94O1DSCSoi1Q09fNyp+RdqPtfhM9
    Zl0qCu19jBsys/BPGi9rU6URlxgsrQyLViAX9XGjDWxWj46Jh3XDA6DOwT0m3RO9jkpxmW
    09BcWCjGr79MgmYjipu2NHDArjRMDvcNBRFt7gtk6KauoK2NH5veiXhgFcJL0UjFcN6jaj
    6yAyZtjuAWLxQPwRNMmAm7fDeF6THloHSG9+daraSWYB9eaQ2tVi5Xx6yWP+4vVOFAlV9O
    Oi+NWhie/vMD6iWSTdFT15LptTlQqsOQq+neiuX/d45api1J4aGxZj+lfC7srA2FRm650b
    KaMVPC8HabS9MVsy6wJUmcF3QNM+L5gPF7EMzAy1tlHyP5x4Vo3J/vjYsHXA
X-ME-Proxy: <xmx:Wpgja_BaDFZdSms0xaajtvAe8aZpiYraPQAXt_6T9D1IZXdmdU0MfQ>
    <xmx:Wpgja4E46uQyBPPAj48OP9VZA8_Lq6Frd1FhOSeAVXD6KoS1YRnvwA>
    <xmx:Wpgja-PJh2Kcp8B9EnmmoAMFL1Hlc54k2X6RR3CEQnwkQ-Pxi1dHsQ>
    <xmx:Wpgjax6dA_iDggObmUwm1kzYOfqOIFozZ-gFr0WU1bV16QW_E8j6Hg>
    <xmx:XJgja_DQ48Bo7tIlUHyI4Y-LwR11LSNaIMqwKFlgKZtre-8sGnv3RGH5>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3C1D7F8009C; Thu, 17 Dec 2026 03:07:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQsw_FCSXJDV
Date: Thu, 17 Dec 2026 09:07:31 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: "Linux Next Mailing List" <linux-next@vger.kernel.org>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 regressions@lists.linux.dev, "Arnd Bergmann" <arnd@arndb.de>,
 "Thomas Huth" <thuth@redhat.com>, "Daniel Palmer" <daniel@0x0f.com>,
 "Mark Brown" <broonie@kernel.org>
Message-Id: <0209c9a1-30f9-4aa9-8527-748b5dfab110@app.fastmail.com>
In-Reply-To: <0449b3f3-0195-4189-9a2e-06edd5c3457a@app.fastmail.com>
References: <ayK0NugVhE9_u9Vt@sirena.org.uk> <ayLK_VgvwdSZITco@monoceros>
 <0449b3f3-0195-4189-9a2e-06edd5c3457a@app.fastmail.com>
Subject: Re: [REGRESSION] Re: linux-next: Tree for Dec 16
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Uwe,

On Wed, Dec 16, 2026, at 20:26, Geert Uytterhoeven wrote:
> On Wed, Dec 16, 2026, at 18:44, Uwe Kleine-K=C3=B6nig wrote:
>> next-20261216 fails to build ARCH=3Dm68k allmodconfig. The culprit is
   ^^^^^^^^^^^^^
>>
>> fafe6f4bfbb5 ("m68k: Add helpers to read and write the 68060's PCR")
>>
>> (from
>> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/geert/linux-m6=
8k.git=20
>> for-next
>> )
>>
>> conflicting with
>>
>> 625b37748a14 ("treewide: Stop defining __ASSEMBLY__ for assembler fil=
es")
>>
>> (from
>> https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic mast=
er
>> ). The first introduces a new section protected by `__ASSEMBLY__` and=
 the
>> second (together with it's parent) is changing `__ASSEMBLY__` to
>> `__ASSEMBLER__`.
>
> Thanks for your report!
>
>> This can be fixed by using `__ASSEMBLER__` in the m68k tree without
>> further coordination (as this is provided by the toolchain and doesn't
>> rely on changes from Arnd's tree).
>
> I believe I have already fixed that yesterday?

I double checked: commit fafe6f4bfbb5 is not present in next-20261216,
but in earlier releases (up to next-20261215)>
In next-20261216, it was replaced by commit 7a858fda92cad89a, which
does use __ASSEMBLER__.
M68k/allmodconfig builds fine for me in next-20261216.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m=
68k.org

In personal conversations with technical people, I call myself a hacker.=
 But
when I'm talking to journalists I just say "programmer" or something lik=
e that.
                                                            -- Linus Tor=
valds
