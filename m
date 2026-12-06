Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.148.134.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560836;
	b=PzKlzgum6eW7xjEMsSCb+K9bfQSlxWjiMVxUdNvVadCMr2xmmc6nueyihajs0oc1KjRb
	 C/HI8AumCER1GJj8IDon5rO2myOBJw4RvbgQqALdk/CNk1EroByUaa2/hFr5ZmK9Wtrve
	 abndFhzC2VBUuJjraPVst/xjNZBrOXRhf7RtiYAaPfHMJTQQ+po3J9m2NyHLzTvjjDFy+
	 HOcFkGVy8OvzPLneh8+d2p7maXOvJSjv1UD5T9sjDLgFk0arr55h2AiJx5MUurzg4hJfi
	 baxO3PlHKGZ+4wWkBsVq++CluNGvfMuv5hzbtm7upQ/EOEsrg9J41GjMnnejMoh5rew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560836;
	h=DMARC-Filter:Content-Type:DKIM-Signature:MIME-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:X-MS-Reactions:
	 Message-Id:References:To;
	bh=j3ywDeW1MOkIsbzFY4z6qHzL0P1Cg5GJ8CdsOdk6RlA=;
	b=iRdAxcWPdgMviBGPQyei7YZoWAFas4ZpfFDrFYRJSOuw6Eiq1UuJNPc8n94tApE20Ny/
	 Y3cCXnWRZcKXtp6xtMu2TXgsdyNBf/jAlZzoLsrKm7u2GliDdlO0CIAIkpKflxPWanBGZ
	 OpcEPOgZjOtWadOJxacgWhCHz7hU2VO0VRgHFX76Ai1frrhQvuQGPqpmtpeXCGqnOgckN
	 BAim+eBNhmiJP5BYe+7Xn+9T0uXtnVPqq0sJYbfl+l4kvW37vhjdi+0Jt/ku2HQH4hzqD
	 0wumfDKljiPULOb8c1LWZhQ7LTpqoyBSHE7L/vrq6WIC7o+XLaPeYO8biNd5RZZDcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beerstra.org;
	spf=fail smtp.mailfrom=beerstra.org;
	dkim=pass header.d=beerstra.org header.i=@beerstra.org header.a=rsa-sha256 header.s=mail header.b=vzxwf89E;
	arc=none smtp.remote-ip=217.148.134.188
Received: from mail.beerstra.org (mail.beerstra.org [217.148.134.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A8D606A321
	for <regressions@lists.linux.dev>; Sun,  6 Dec 2026 12:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A8D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=beerstra.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beerstra.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beerstra.org header.i=@beerstra.org header.a=rsa-sha256 header.s=mail header.b=vzxwf89E
Content-Type: text/plain;
	charset=utf-8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=beerstra.org;
	s=mail; t=1796560832;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j3ywDeW1MOkIsbzFY4z6qHzL0P1Cg5GJ8CdsOdk6RlA=;
	b=vzxwf89E63e+3Y5+H6VlmPF+Ix5M+1SBwrUQj9zpQZVaAuPddZhOdiJl9F8B9ivbWQn3C7
	K/RNGN//cL9qwK7JPXAPW806xgf/FGpBMQok0PEGnRG0Lcl6Y4rFzR6a0JWu4NjowLRfIh
	wzQpcblMqPFcbEffTRncbdXd3pQ7mcVPvrZ5iIcBU7zY5HkQbPgOX2NDkG5BeayZKVHDiW
	gllVBLibyetGQJFxZ43hLILX6zYKCpOILyoUCWGBhEs0GSX+dalwkZgpBW/QDg4k88128e
	ayJR+lLfe4MkU59Uwd2RIe0phMwogWXn6R/WRHK8kr825JC3aDm9twaavD8zdg==
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
From: Jeroen Beerstra <jeroen@beerstra.org>
In-Reply-To: <589ace3e-5c10-400c-8273-159bf92d8b56@leemhuis.info>
Date: Sun, 6 Dec 2026 13:40:21 +0100
Cc: amd-gfx@lists.freedesktop.org,
 stable@vger.kernel.org,
 regressions@lists.linux.dev
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
Message-Id: <47B92250-6DD8-43ED-9822-DC5F514189A7@beerstra.org>
References: <729A37E1-250D-469B-B89D-E24DFA4CABE6@beerstra.org>
 <33652FC5-C83F-44F1-9339-E8DFCC417953@beerstra.org>
 <589ace3e-5c10-400c-8273-159bf92d8b56@leemhuis.info>
To: Thorsten Leemhuis <regressions@leemhuis.info>



> Op 6 dec 2026, om 11:55 heeft Thorsten Leemhuis =
<regressions@leemhuis.info> het volgende geschreven:
>=20
> hmmm, a xfs commits is a bit odd, but definitely possible. Just to be
> sure: could you first verify if latest 6.18.y is still affected and if
> reverting that commits there fixes the problem (you might need to =
revert
> later xfs changes that touch the area to do that, if there are any).
>=20
> Ciao, Thorsten

Was surprised about that one too. Will do and at the same try if I can =
find a way to provide some more info about the problem, I understand =
=E2=80=98hard lockup=E2=80=99 is not much to start with. The fact that =
there is no logging and the systeem needs a cold boot afterwards, =
pressing the reset button is not sufficient to return to a working =
state, must tell something though.

Regards,

Jeroen Beerstra

