Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449206;
	b=JFFYXwaa96VksdRE1Cx1mIojkDS0GEHP4AypoW5lUWReMIaBNDW95eiRkTme4RMED3Iu
	 suktv4tDWTIzq5hvgsozHxs3/cI20GD01QvYxKaXIDUhUMyO3cgEabTJu9xZOzuapGTqs
	 oNL3hpSLsjupUlFYCFzgGhXim440/dgAYiwyRhtWrFRWDw99bkM3bwKJ103oXVFoC3zUt
	 GKkTCUOnzlUjV9Ll8ReIQ0K+mScCGFTp3qvY68+xop+2blSUoVvVqRWA7PY56IGkjy9VE
	 MuBTWCxZk71Xt9nTnHEM4U8AMUZNzkEI+UzT35/ska638XdU13WdwqnIlw73AwQPIrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449206;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=1A0qFKUH65GvBP9xVPxNkwZ14fEFcB7a+iTkGcKk9iU=;
	b=yiHiVL/j0cCuJ1mU1GxUq6ZGt8NwWwPuRoOSji8yZMrvY940Boe4ZMUXQzKYofBATzrT
	 VCJnmgUDIKGI16t4cQZnTx++TXXdYsftpDWU/r2uYUZS7rQpQbykRLHV9YuC7IaVHN/wq
	 eRbt29iuA3XISst8ieY9hJts2NZCbpjMNOfilc2S9JyZBMGvQ5L6njqXKz6FFv4QSwOhI
	 kgI2jK4VtNXteFeHqVzwbfvOhiW6gMLE8LZAtGROXyTXYqwKjg5q/RWVoarz9iwSFXm1o
	 kBtO9cJp0Lwbte3p+befrT/KxnPVi1h06KmYyE4t0wGgZ+utgjGiIBYGYu6yy5KpXfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zs6SZuay;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95803606A31D
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 19:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95803606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zs6SZuay
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id BACB5138016A;
	Wed, 16 Dec 2026 14:26:43 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 14:26:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797449203; x=
	1797452803; bh=1A0qFKUH65GvBP9xVPxNkwZ14fEFcB7a+iTkGcKk9iU=; b=z
	s6SZuayDHBpk89KnTYZ3Ukp/qQXc6XJadJQn8Cu80jZtQKWQqRpWXPol3MLuxAUj
	l1GFP7lxWYD/CT176pYPOuPMkaLGTrIqFmrPp4hhgV53/SZH1MHefa4p4CLxZP8R
	ZdByHvIZB/MEykwnc3f4gA1qvGnIRisZpebgeEDtGhn7jeOBifd09zqSUL2qQmEc
	VXxPYmygfLmVN1PIpUAG0T/qI3XtrtVzz1DrHqImv2TXR6x6XoYlQWOC2v6cu1yH
	bOx9keF/agzSbEl2aJN0HAwEIM/7CKt1aSCCmU6Rq1UDpVyO1CpzzoTPBECgY3+J
	JubjbDwZM6PEJVcrYAeYg==
X-ME-Sender: <xms:7-Uia01IB_iUgeWHrthYUcjjQec5LLA6BdAVFh14FsiouqwFTu6Y_w>
    <xme:7-Uia57KmW4X1FmK2LboOXYQ6afqr98g-evklg9yEaIHcDiCAUfd8bqLy747E4x9S
    aWsJ03QnmBjdzFhI9jK-KYSWbqVA6xQloODvBlcwFvew_SO25nxmPzD>
X-ME-Proxy-Cause: dmFkZTE6+IqSeg37YPIVD3x10izR7A8xz3ihFVw6zKnywZIfcN5aNIWU5hTSKpMs7LIozB
    1TVomk/aFNDN8pHnCTAQMSzTsyaKn1zhc+sFxj+TMbrk0yecWryXZtBM0S2WeBGcsVYkmG
    X8RVVDGr5mted1biP0we9xCCGLAbG6/EHRlEB6BW+k4c8QcJkSTBkN/7Ip44kAooRiZAXz
    p0GZgDhCUe3yA7jVgVT/NTfiG27XbnfFa4z3mnMVtThdOq8uA8chcVIbTn4cqu+eSy6ypM
    TzB4R6VwCC+TopOnvwcnsiDSVkEeomCJnCGbMN8T3gGfg6ql/2/1pjID65eiFR1JB5eiCD
    4sryE5iBz66Eu470u4MrPmfbtAhrpv99rLYfdfDb1C5P0ezxw63Nk8dR5niBmSpR6pL+jE
    RvbHMcmU5JrOyNnNrCD22QJ72NLHEEP/Sp6lvmVXgnvmOtSd4REmIIWaTxQmDB0K8eYjig
    4qWPbXbxDWOlqHM1C6DV/hG3WPQOSyFMk8BG0lQURrIqmjv/xGOiDaPOk2g9ClzM4/qs5U
    pulYyRt5vDxxzw/dCwbdAt/9aDijBz5/o0xDrPCXS92PoeuyGpmOjmEvjgHQFjPMrn4e19
    /83sRy/c18hny91650Ex99uF5Yr6hhI8PS2UZZzHA3kKaM/PfGrwUXbcRmPg
X-ME-Proxy: <xmx:8eUia1ntnfKmoYoYf-FiW7MdvUz4ttNYPKrBMyeyaS6Px0Zre0o63w>
    <xmx:8eUiazblO186DsPztbVUYj2C34m04YLqZT8zZvxzm9YclLWFZADXTg>
    <xmx:8eUia_TwVAWWSZo9k8M74qgH73QKIJZzEY93wp3GV6-nssEIj72d4A>
    <xmx:8eUia1uFIlzUd5pLekRoiEGXWOspc3eSK6zcasl4KCUt907Vx_jKGw>
    <xmx:8uUia_mQ_7WyilHk5zOzGzSRW_HEehYDr3QRmGM7-R0rMFYWZvA1CfQO>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 01188F8009C; Wed, 16 Dec 2026 14:26:39 -0500 (EST)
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
Date: Wed, 16 Dec 2026 20:26:20 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: "Linux Next Mailing List" <linux-next@vger.kernel.org>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 regressions@lists.linux.dev, "Arnd Bergmann" <arnd@arndb.de>,
 "Thomas Huth" <thuth@redhat.com>, "Daniel Palmer" <daniel@0x0f.com>,
 "Mark Brown" <broonie@kernel.org>
Message-Id: <0449b3f3-0195-4189-9a2e-06edd5c3457a@app.fastmail.com>
In-Reply-To: <ayLK_VgvwdSZITco@monoceros>
References: <ayK0NugVhE9_u9Vt@sirena.org.uk> <ayLK_VgvwdSZITco@monoceros>
Subject: Re: [REGRESSION] Re: linux-next: Tree for Dec 16
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Uwe,

On Wed, Dec 16, 2026, at 18:44, Uwe Kleine-K=C3=B6nig wrote:
> next-20261216 fails to build ARCH=3Dm68k allmodconfig. The culprit is
>
> fafe6f4bfbb5 ("m68k: Add helpers to read and write the 68060's PCR")
>
> (from
> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/geert/linux-m68=
k.git=20
> for-next
> )
>
> conflicting with
>
> 625b37748a14 ("treewide: Stop defining __ASSEMBLY__ for assembler file=
s")
>
> (from
> https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic master
> ). The first introduces a new section protected by `__ASSEMBLY__` and =
the
> second (together with it's parent) is changing `__ASSEMBLY__` to
> `__ASSEMBLER__`.

Thanks for your report!

> This can be fixed by using `__ASSEMBLER__` in the m68k tree without
> further coordination (as this is provided by the toolchain and doesn't
> rely on changes from Arnd's tree).

I believe I have already fixed that yesterday?
=20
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
