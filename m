Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459656;
	b=4kOFuroPFr+h9WSOUvAatGbVCJFRLYrAv31AXGV6CXZi/q0pQ0cYYbj0P0/EARKjA9AL
	 8BenO3Ty99x7UXIBPmkoZA0PbGjGvTfMH0Qua6tDRAPuupA9PsY34DbMUm15JsehY7iOk
	 Il0jwcp72vM+s+dBOXu+4A5fUgOWLSY8GtMyM1AwawMGf3gaB5IfLuaf4F8EdTTGrh52m
	 P6rlfMa3I3YyroedvoIexWJSaYOJ+rD3UM7ePh//1C2qoOJaj/HbqaZVdOa2gTGSRB5/2
	 ABAqLcK1EH2SPM57yt9vLhn4zgRQnqKnZv8VM4bg1eiV6KRf9FUjPNES4xiINfgiFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mYNMDilukyybNxUVOMXpbXw1wK/VKwToq0PBn3m8LMM=;
	b=tJWw6BqDaTGG5sTVZplEuqRz2fQpO8fWniZqR76urmoCQ3bakW8McJgKQfPtd5LMOY9z
	 JUaR0uVuqJYk6CznkSBzOZXH3VPcmMSQLCASq8K1tXMQmBkSAD+Y+y5LqkwiHJIa/STd8
	 GDp0uDkx2usXAnSAGc7Q9+XV3sw8/2YdvThek1ayWZrDAMpAefaNkVhezl3OB0zU/DEBM
	 LaD/+Zo6oV57bbkXj8fyi4rHgkGJRZHjDMWT4Lwrymzm1UKnaDXOIToeWaWFY6rQNq9We
	 lxcZZt9sOVSdUeY4jKoGJHZHy5XrM/bd5bH6YF6Y7zk41E+77uElqXJiaVkIWtQ+SMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k+/wWomd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8E5606A31F;
	Mon, 28 Dec 2026 12:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+/wWomd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77A41F000D9;
	Mon, 28 Dec 2026 12:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459656;
	bh=mYNMDilukyybNxUVOMXpbXw1wK/VKwToq0PBn3m8LMM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k+/wWomdK57VqGzG8BHB31lFgmrqZar+LKKMR1fcd8TFhQKkwQiBoL3fcClKw4C1k
	 FhFUaho8O+WW5wwYhCv0XTw++wPKjKwBQIivAHAWzxQ3Ix91f+U/4xU9k8y8q5eZPo
	 /6G8r8+2ptAm+mpvGUTI+wAw0AOerUBtO+c+a7Yzgv6YVnA8p4XPfsGZW0hTH4yPTX
	 js9P/+Nb0F5c+il04VEvSjAL/3z6i9bzchtOHx5nFp1dBFJ53TAEgpljB2EJ8ekiuz
	 j9T4thOglfxstei0ISjutCjdcUJ8fGtjbfOEW5+WpZMNCWfgyaLb8V7NTb0NEWPhAi
	 lsdf43CM6/PTg==
Date: Mon, 28 Dec 2026 14:07:32 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: Carlos Caiza <ccelc7@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	linux-mtd@lists.infradead.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume
 since v7.2
Message-ID: <20261228120732.GA6557@qnap.lan>
References: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
 <DNWB6BXQ818J.M1Z4U51WV9EI@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DNWB6BXQ818J.M1Z4U51WV9EI@kernel.org>

Hi,

On Mon, Dec 28, 2026 at 11:54:01AM +0100, Michael Walle wrote:
> Hi Carlos,
> 
> thanks for the report!
> 
> On Sat Dec 26, 2026 at 8:14 AM CET, Carlos Caiza wrote:
> > Since v7.2, my laptop freezes for 5 seconds on every resume from s2idle.
> >
> > The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). It
> > reads the status register in spi_nor_init(), which also runs on resume.

Hmm, is there any reason why it does this on resume?

> > By then the driver can't reach the Intel SPI controller: soon after boot,
> > the firmware moves BAR 0 back to its own address (0xfe010000), while the
> > driver keeps using the one the kernel assigned (0x4f800000). The driver
> > reads all ones, takes that for a cycle in progress, and waits for the 5 s
> > INTEL_SPI_TIMEOUT.
> >
> > BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
> > move itself looks like a firmware bug, so that would be a separate report
> > for the firmware provider. Also, I could only test this laptop, so I
> > don't know how many other machines are affected.
> >
> > #regzbot introduced: b7b63475903c
> >
> > Tested on mainline kernels.
> >
> >     Stalls:
> >       7.4
> >       7.2-rc7
> >       7.1 with spi-nor as of b7b63475903c
> >
> >     Doesn't stall:
> >       7.1
> >       7.1 with spi-nor as of the commit just before b7b63475903c
> >       7.4 with the read moved to spi_nor_scan()
> >
> > A plain revert isn't possible on v7.4, because later code uses the cache.
> >
> > The read move could be a fix, if the cache doesn't need a refresh on
> > resume.
> 
> I'm not so sure about that one, as there are also other reads on the
> resume path, eg. for locking etc depending on the configuration and
> flash. I don't think this should be fixed in the core.
> 
> Mika, we could do some checking in read code for all-one reads on
> the accessed register (HSFSTS_CTL?) and return EIO. Though this
> looks like an awful hack :( Funny enough there seems to be a macro
> for that: PCI_POSSIBLE_ERROR()

Typically if a device falls off the PCI bus it returns all ones but
SPI-NOR is part of the host bridge so it should not happen. For this
particular system one option is to fail the probe completely based on
the DMI strings of the machine or something like that. After single
suspend/resume cycle the controller is not usable anyway.

> The real fix should be to fix the firmware. But I doubt that will
> ever be happening.

Agree we can make it also match BIOS version via DMI strings.
