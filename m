Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455245;
	b=VN/dY11SXgYbT3C4r29KuvEeOwx/n8fSS+V4u7Q8cSP9Qn3QsiPYe3sdZ+N02BLDbHzI
	 +fNUxZKnoT+Fo1QyDDDacVBQ2YvesvGJzB3/j/uRKHIh8v9dM4LMFwaQn4SVekc4NIpJh
	 UJWv0gbarQ/TENG5Bo1yp1E7rMevVutQ6C1HOTP5jL+MoUnAyu0I/O5UUEWflSTFO3Zag
	 bfZUXO50u278Twa2uBDAvRx40PChRf9AbpOkorD2DVSfmAmoypQH5rwJ+YqcVAJMn3SmP
	 +YDOLXVTrp8raxnOiDwuqOehQT1IbY6Wt01nenEsaRLoe8x72yudtK9fAfoBTO/4myw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455245;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:To:
	 Subject:Cc:From:X-Mailer:References:In-Reply-To;
	bh=gjTSoVH5nbwPrt1XLBUiYjxz4zvaO13nuTtHQRFhucI=;
	b=thRgLP3d3wZIlLDs75NikaJxFdRRDYCTpBbyW1DoHUsI4FhUBTye3HS3dMLbyiK8iRWn
	 xxlcQLmw7f2g9RDQ3kc97yCzx5Y2z4XOXa+zrezWi/YTPV9P7kcg9H0FuNGpzf5oNgowe
	 AmdhadWqBXNDBBpTYoz1VK0WRaySBUaXOxadW8gYspmSs5MvvSw/D5hfWFIOvJZ1aonNj
	 BIxqevPAqwR1vusEcJ331SMW8qvBfyLQrLEmNwnP2z8BbFGr+V7YwNHgdKliX7++gwgrE
	 YDRbapMZrPkiTDHnG7AVCPbJxCx4nrDHlgeVAa4mcHeks/pVIGtrJIEOv5QXSpQKHVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C25YpPBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 82CB7606A31F;
	Mon, 28 Dec 2026 10:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C25YpPBT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 96CDA1F000DA;
	Mon, 28 Dec 2026 10:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455245;
	bh=gjTSoVH5nbwPrt1XLBUiYjxz4zvaO13nuTtHQRFhucI=;
	h=Date:To:Subject:Cc:From:References:In-Reply-To;
	b=C25YpPBT7yzmwy79HFCkH34bl9grlPRoVtHoDuF1XN2JqlJ88iUscahUdIHUSO0mH
	 R1gzUF3ypeWUk82LMoMYBAnMk/bofiEqVD5NPYNYtBRmveVopE7mpXsk/bXWwlvb+m
	 3y/eLFAF7lpABNNUVRslP6rXEVlGuuanUxxleFwcciniQNeWPNUFpFTK+JklEuENav
	 /2fY0p0gdFXSB8j12wshuiGZI89fesXJufrMJcZLI4smqwn7tXn52pcgPxFuWZ5kP4
	 XjB+gaBFbyYsmeC95vximgNbY/hRSkgAgMEtbf8s2FrK65dJEFoxLpOrskIQv8ZAFr
	 lnxnZtzylMg0A==
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=76177c365e22653ea5662a48996ebe5f7421a1af098da034bf25a374f314;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 28 Dec 2026 11:54:01 +0100
Message-Id: <DNWB6BXQ818J.M1Z4U51WV9EI@kernel.org>
To: "Carlos Caiza" <ccelc7@gmail.com>, "Miquel Raynal"
 <miquel.raynal@bootlin.com>
Subject: Re: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume
 since v7.2
Cc: "Pratyush Yadav" <pratyush@kernel.org>, "Takahiro Kuwano"
 <takahiro.kuwano@infineon.com>, "Mika Westerberg" <westeri@kernel.org>,
 <linux-mtd@lists.infradead.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
X-Mailer: aerc 0.20.0
References: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
In-Reply-To: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>

--76177c365e22653ea5662a48996ebe5f7421a1af098da034bf25a374f314
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Carlos,

thanks for the report!

On Sat Dec 26, 2026 at 8:14 AM CET, Carlos Caiza wrote:
> Since v7.2, my laptop freezes for 5 seconds on every resume from s2idle.
>
> The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). It
> reads the status register in spi_nor_init(), which also runs on resume.
> By then the driver can't reach the Intel SPI controller: soon after boot,
> the firmware moves BAR 0 back to its own address (0xfe010000), while the
> driver keeps using the one the kernel assigned (0x4f800000). The driver
> reads all ones, takes that for a cycle in progress, and waits for the 5 s
> INTEL_SPI_TIMEOUT.
>
> BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
> move itself looks like a firmware bug, so that would be a separate report
> for the firmware provider. Also, I could only test this laptop, so I
> don't know how many other machines are affected.
>
> #regzbot introduced: b7b63475903c
>
> Tested on mainline kernels.
>
>     Stalls:
>       7.4
>       7.2-rc7
>       7.1 with spi-nor as of b7b63475903c
>
>     Doesn't stall:
>       7.1
>       7.1 with spi-nor as of the commit just before b7b63475903c
>       7.4 with the read moved to spi_nor_scan()
>
> A plain revert isn't possible on v7.4, because later code uses the cache.
>
> The read move could be a fix, if the cache doesn't need a refresh on
> resume.

I'm not so sure about that one, as there are also other reads on the
resume path, eg. for locking etc depending on the configuration and
flash. I don't think this should be fixed in the core.

Mika, we could do some checking in read code for all-one reads on
the accessed register (HSFSTS_CTL?) and return EIO. Though this
looks like an awful hack :( Funny enough there seems to be a macro
for that: PCI_POSSIBLE_ERROR()

The real fix should be to fix the firmware. But I doubt that will
ever be happening.

-michael

>
> Hardware: HP 250 G8 (board 881D, BIOS F.71), Core i5-1135G7, SPI
> controller 8086:a0a4, XM25QH128A flash. Running Arch Linux.
>
> As a disclaimer, claude helped with the diagnosis and report.
>
> I can send dmesg, .config, traces or the change I tested, and I'm happy
> to test patches.
>
> Best Regards,
> Carlos


--76177c365e22653ea5662a48996ebe5f7421a1af098da034bf25a374f314
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCazI/yRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iUsAF/YDkAY4sjUXL8u1+seR1JZ3abZZmiLAKI
5O04HKcRsqZ4PKc+b625wlvqaTZOJq9PAX97jANTrKpnrkTPrDRfDkh5thzGTL3v
wO3WRYqf3ispRMD4zPoKg6okVhKOHBDjtXU=
=Zm4R
-----END PGP SIGNATURE-----

--76177c365e22653ea5662a48996ebe5f7421a1af098da034bf25a374f314--
