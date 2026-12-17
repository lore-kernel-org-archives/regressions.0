Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533489;
	b=HfoGGEr21O06Qa8qqOZo9lpNGh4Yv6Fxt5pk0zzCGc9W14Y5s2eDvKTzjUgmgLW2DKdc
	 fem6cYS+iJcoeRlivwLACkMs3w7qUxX0hM3NrI5JQB9X2DJ6wc7S8fTZWpbAgVqTAzgWW
	 9sh8uGe5PQIsW8M7f7LDkLZpzYt6IMIY9N6uLRMU/cavlv7wN1RMD5yIsDFmH0dNo2MQM
	 FzOSGxuvj8DNfnZJ1SuwrRGj0KkSXCeWdgQRfDlj42CWf2qgx6aIMDf8v+9aFKSqdLP1N
	 zrhJcAwRDafsHmaMx+mVdrikZK71xR3bXo+eTrOl+AxieXltyr6kf1aaPsoSc0/sEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533489;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=ewTamkQOiqsacOPnL3xWavF6lsbntvqvrw/v5jeQ64A=;
	b=ZwY6Voe1Qk+P8htdNxKdt9KIhYez2MXYKul8/bnLrPTBK4NP4fhlYN+iCVvQRoGfiuUV
	 nu5vFL4K7mWTBVt8pnTpAOq4N+iAMgtgWjGkS1evJZRRvStWWu3/Qpxu4uIggk3p8z9x7
	 /fcReRl53CQfPmr7C9S5gOI5rYWIgqWdoe4BVd3aoc6l7wbIUqbn2FbKb4hIqoUwY+2RC
	 q+LHPquG1Aw7ve0SsqB0KxrHFkgXUZpANdROZn5U7hVes/10dsI1ypTmI3F2ogE4ya1vF
	 vRLMrYa8j+jijEnTQwVc85EYstaSRkmGvk63jEE/+tmiemS+L26UYrzEe0eAdKLHxZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Di+obZVt;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B826070103;
	Thu, 17 Dec 2026 18:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Di+obZVt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=ewTamkQOiqsacOPnL3xWavF6lsbntvqvrw/v5jeQ64A=;
	t=1797533488; x=1798743088; b=Di+obZVtIXoR4F+SHnQHJl6+becsuvGdFiMOd4Ik7wIJQbL
	5ktGlmdHnGNeAbRTLnp4QWM04wSsj1MM8EhX53nkXj5O7WVWr6qqC++4SWREUVhfd+Dm3raF/IiYw
	FfMIZkSecawXkr2ichHgZgkYR17ld1iQjgCzNaFnSdtkjoKOxJWcjD57j7dPUx8LQaW7RJLvM2sKc
	pr6BZayXnkBbM1mEK4mePQwjqYovqICS7jYp76uBwRuoIRdoJjO52XN4HbF4xv92+v2s+tnpAYR4c
	X6WmGb4hkIr3SGiYbfEUCm7wGDUp13PBcJ+uMxKkYylsaxhwKJ2WTAxo2LX+VS2g==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xeGZZ-00000001EJN-1vcN;
	Thu, 17 Dec 2026 19:51:25 +0100
Message-ID: <c85806ff5c6e4b57183cba6eaa5d813763b81ae6.camel@sipsolutions.net>
Subject: Re: [PATCH rtw v3] wifi: rtw89: fix firmware offload masked write
 values
From: Johannes Berg <johannes@sipsolutions.net>
To: Paolo Abeni <pabeni@redhat.com>
Cc: pkshih@realtek.com, ku920601@realtek.com, regressions@lists.linux.dev, 
 Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>,
 linux-wireless@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, Willem de
 Bruijn <willemb@google.com>
Date: Thu, 17 Dec 2026 19:51:24 +0100
In-Reply-To: <ffcf504a-7a4c-4082-9ad7-3fd56c2eb540@redhat.com>
References: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
	 <ffcf504a-7a4c-4082-9ad7-3fd56c2eb540@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Thu, 2026-12-17 at 19:32 +0100, Paolo Abeni wrote:
> On 12/14/26 02:22, Sviatoslav Savynskyi wrote:
> > During packed MAC initialization, the masked I/O wrappers position
> > data within the register mask before dispatch, but firmware offload
> > expects field-relative values.
> >=20
> > Move the shift into the raw masked write callbacks and pass the
> > unshifted value to firmware. Convert the offloaded set helpers'
> > bitmasks to field-relative values, including noncontiguous masks.
> >=20
> > Codex GPT-6.3 Astra identified the defect. ChatGPT GPT-6.2 implemented
> > the reviewer-suggested revision and ran callback and build tests.
> >=20
> > Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO =
offload")
> > Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslav=
svii@gmail.com/
> > Signed-off-by: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
> Since this is one of the few open 7.4 regressions and we are closing the
> net-rc8 PR right now, can we pick this one directly in the net tree?

As far as I'm concerned, sure. Looks like it has Ping-Ke's ack, good
enough for me :)

johannes
