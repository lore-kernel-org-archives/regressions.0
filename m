Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221457;
	b=mY0/n85rahMq5t4R2YaQ+MYRMBzkF86vXgbA8ExNyNXNYwU0sWgpNNlPVAKHpjztBSvk
	 pocMnlSurGoXuXyxB/qHwt5ABYbQNigv8tV8TyjxIOil5QVFCg13yaxE5LhANhN0aPgDI
	 cjfDJ5cxSVto6uzRXKKiF6YJGXVRofSD1D2r8rlZzg1/itpLfb2QrlN5gJ9bux5AhhoWX
	 Z5A15comfRA71ZEUpb2nG/oDZZKAtUmowkl+gcXkBh8EYVcG5PxaWd5sXWe7GKi9Ulz8v
	 v3olmEHJhcmPrD5QROM6oLHZmsnX6DS7dGA9SFE5HKmfSNYG9kz5t+2G2N0GGCKJn+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221457;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=ZsdXHtTkvi2PiWcbYSu/uE5qycOL5sMUPBJQb59rWdg=;
	b=ydyS+zP+l934DIhhhMPxnjlqKXhsZPGfapTsENk4H8jP4Y1ZD8MCPI4m+nw5LjBjILKd
	 0S6B9COF/Ixs/VvdigWxX1nTUKBaGJCUCy68pSEtt7VR8ugtsNXZXXg8HYWJBfnXWUO1u
	 gARiZrHcbpYq6NRwEcUeUsRGOv5Gkd8aCN3nTT+ENYFnXS0KJn5p4noWcL2tgx1zpqLQa
	 sefME3qKNtscAJlIbwpjidvxaMgr44aeEsdThL0ETyv8zQ8ZgqJXxJ9kJrqN5QM0E8ZlP
	 LYdsuwh83ko6+cUSC2NvmQm12BqrX2MCpCGqkQOnkSwgqN5/EjuXnU3lhQz9hcO58AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TR4mXl1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C914606A31A;
	Wed,  2 Dec 2026 14:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TR4mXl1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22401F00896;
	Wed,  2 Dec 2026 14:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221457;
	bh=ZsdXHtTkvi2PiWcbYSu/uE5qycOL5sMUPBJQb59rWdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TR4mXl1+nEH1lReAaDPqpAeV5nKA88ZbpI2fyE1KCM5++gwiW7uAWSZhqOrKYzXTe
	 66AkAD2V4U7CVyuazbUBEre3Yg9CkmPuFP8DE8wQdE84MqXoMRQ/ka4zsNPagODdJ1
	 zcvCSNpkNroRNgOE2Gy68SUbsIgGkqxW7i09QaWqJ+ctaB9CtC4XJlXfvSrtT1VjlJ
	 pTeEmtNoF5l4ljCkatVFBRrFVT9xwK2YMwV6gPxB+Eoxq9tvUqLQ7BUoCbqK0Ejg1K
	 +cbOqZhpthWzQ+4tKu9suIOHUbZu9kdZgQGaCh5zF/LwTpFPS7gL7BnkV6u0TTfXHK
	 oVlF5uoqI5jwQ==
Date: Wed, 2 Dec 2026 14:24:12 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Mann <leepaulmann@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org,
	Baojun Xu <baojun.xu@ti.com>, Shenghao Ding <shenghao-ding@ti.com>,
	Niranjan H Y <niranjan.hy@ti.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	regressions@lists.linux.dev, Antoine Monnet <antoine@montane.tech>,
	Andrey Golovko <andrey.golovko@gmail.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: tas2783-sdw: restore the stereo split when no SDCA
 function data
Message-ID: <5df883f0-591e-4605-af12-3afc9a91719d@sirena.org.uk>
References: <3a7685b52ad14928828ff36f717b9440@ti.com>
 <20261201182712.11948-1-leepaulmann@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="M939RoWdWIP6KM5p"
Content-Disposition: inline
In-Reply-To: <20261201182712.11948-1-leepaulmann@gmail.com>
X-Cookie: Everything you know is wrong!


--M939RoWdWIP6KM5p
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 01, 2026 at 06:27:12PM +0000, Lee Mann wrote:
> Commit f42fbd560cd8 ("ASoC: tas2783-sdw: add firmware download status
> check") removed the per-amp channel mask from tas_sdw_hw_params(), on
> the basis that the channel is selected by the SDCA init table from
> ACPI DisCo.

Please don't send new patches in reply to old patches or serieses, this
makes it harder for both people and tools to understand what is going
on - it can bury things in mailboxes and make it difficult to keep track
of what current patches are, both for the new patches and the old ones.

--M939RoWdWIP6KM5p
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQKgsACgkQJNaLcl1U
h9CXfwf+P7E6wWoQH9ffQZ6kRjCdaZx2Um6LJVKhbPwqwaI7mX0cbw0Yqk0bfA0X
lGWRld++bik6rWxd3kDNExRoGWjlXTX7Tiu6omENdYCwz/Crj+3m3Wgn14O5ybfA
wUc2A/rZgScazv7UZRxcqwIVBN4yHVvjNlTfqq0rsIumrMz41+rfvVjW5rO8/+tK
FcrxJuKV2gMvsi3dTt9Azp/FrwelQGDHZWTWctIxnhfgmKp42Aojdf8UAIpD+Wp7
EloO6f2Z5s42HoQKrtvCKLFas5x81fIBAynWbM9MGV6WEsNbB5blgdFUyvyBQ3PH
HO/GeEJ5wXBliNwKjneSWv6B/YZYcA==
=GlJd
-----END PGP SIGNATURE-----

--M939RoWdWIP6KM5p--
