Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126500;
	b=ls1R7L7s6t0vwmVC0ul4xAauLWAbzLcnu28I3DwYLafTgBbmDkQ7WZ47Qv6m/DYzHSMX
	 Mc9e2iW6Wj5W2+GLPons0+smQ7DSY7l5PeqcK103yjgsvRNncFvJFPxkrl8DeFzLfVYdo
	 2OhdzmuEE7EPxesZExlX6ErTp/bhzxzdbmsIy9s/DtrGtesShvSn2qmXBEf/gAG1oGYWW
	 XviBYx3ezqr9gxcxohRibWGo1xIaNwKouTB9xwYTuOijpV5tuK1LktVS3OAyXf3qyxTBN
	 6+zoH1WNQr1bO2TcLQkAFHEQglZFcXZEenLBQJc0B75deks0BbUXmj3ixPKkhpkhRsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126500;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3zlZGMBnJr41yGBwmeJxDncjD6Jevm3gkwUCEDlSqew=;
	b=1nnObwM4pPPkM91Jj5HukXACRMp2Nna0WHJ8yezCbh9NWv5YgII3UAQzQCREECE8QBVI
	 rzeR2jxCJHEO2uLT9Fl7/GIx1r0J00FIV1cVzK1uVb9Bp2SZYM9IxGc1wYAvcGsvmb4XB
	 zML8hD26PIf1RwFLJoRS6OfbwJeB7jvdLzFM0nwBp2V0qsMcCJ+iGhKdlIxdGP8W6SHNf
	 kS6cJZ609lGVsw4OE+pzJk+n37PRMUf57yUGH/i/ByURqMyS5lauDiiqHmaTBoRL/cwN5
	 dz5AMzE+8XTfYwsr2iqqYsJkzXrDBgmv8zmPGkBCr6DN67lo0q/X4O++V4VWNYihVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=fedoraproject.org;
	spf=fail smtp.mailfrom=fedoraproject.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ADcC3pIh;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D45F606A31A
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 15:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D45F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=fedoraproject.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=fedoraproject.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ADcC3pIh
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5574E7A013A;
	Thu, 24 Dec 2026 10:34:58 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 24 Dec 2026 10:34:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798126498; x=
	1798212898; bh=3zlZGMBnJr41yGBwmeJxDncjD6Jevm3gkwUCEDlSqew=; b=A
	DcC3pIhW8Bq9GLATAMNcKbLkGD80WIwqvHheVn2WMShQctL0Haq3HIQaVAece5tX
	zY1Lj1b3rMQPCKPB8Gbd0gc1lFHMc9d7HUP8mePgtdw4FkDioqQeXgX78pkB40D/
	vY1w/IXtYGGlA8LaEB3y795gBYl1cx9gBlKWS3vPb5FzMPk3+7Q7acmlQRIiPw1b
	fKl1amwT7ksAWKj+fhlbnpP8L1CpFPebdBZrHQCTzBJZ2qFXM5HZLsJ7ImNuc2Sl
	Ow9e9HcAAKtXJ9M8rnAvBZ9qvHDPgmQiUnZvOzQJXs5gNa4whvQ5BXxzAR63BLs6
	v4YRSQwJINI3XHCcOHHMQ==
X-ME-Sender: <xms:oTstawAicHEWcW84hvpiagdzwMX4asy7DlJxJU00aHBlZ22Iv0GmOA>
    <xme:oTsta0x-GGJiux-lfunrXJr8pJFVehnP0dTth1HTfd341wkSZyPKNwIZMTMMTf6gc
    k7rT0JJMnXWki3kgFvjM5BKFWkFnMldKLtVojDWJWZghMN-sc40UkQ>
X-ME-Received: <xmr:oTsta13qOQcWcQc4YTuKoS0zUNs3hnQJHIRG_a_tWDBc_VH_ZBBYhguyBsoUNZY3hzGJI7E4bCS2sTlSZXo>
X-ME-Proxy-Cause: dmFkZTGvGOntHifYeeNLe4l3dpHutCV5zAUCdx+98i32Pel9SPzlB2yZYPxouYtEyLXfdy
    rgR1KSYu7EK4z0ja3n49XMCud62MJOt7meelYpLYaX4mL2pgvlGr5iIEsPEdA+GB63Bg0m
    gXy8VGSLrz161P6eUTCiMFHQqZzatPQfLRQTaS8DDOpVPZzo9XjToI73YweQegfib4Y0z1
    bVuTzVTSw+YVQNtMnZdCK8ksR3MSQYuGbzlf5/FEA1nP74pWk0PTfCkbwudIB+iOBvy12D
    +8m8SJ10g+wP7mU9FRQoXQTTotERxB6MXtbKQs5GX7HrG6JUlCXJ5EUKBv5Ui1/lUOSgVq
    7Y2LgbZ+pC7uvkVG5o58l6ARNljA9wm2Y7wrmjqokYNrwJS/YTzlUwdv52/rA+dJs/k76v
    Vou9OU3o9tB1ldAnWzyOPi8SxrmkY8hJdfYeSpFS/LehSFOC/U7sqp+wMVJuRk/qFZ7P3i
    NBBcWZ+B/PoHPpSJgNFrdE4OvICQo1ZoZTiZM0aykDISdZ7wzn0XzJlHy+VkbwXPD0xJCM
    2dKpIDouA8z3RJUawh5TOwVZe+t2cbsfVDC4kYufpiQTT0DsUGyE9JL3xeUM1j5WuzqWrB
    dnAWCMT4YCIqYX9g7S126JfUdruxGi3DvYJrHjxMfIx2s9IdNes6iD2QdGZw
X-ME-Proxy: <xmx:oTsta8zFo15ycRieis_VRk1f5vBE_eMEpDSerJEKnYF9istZnQLVeA>
    <xmx:oTsta0FUNffNJE2ibJTbb684lDHtnC8Y21Sl2K-fa5_5ZbzerrRhCg>
    <xmx:oTsta3aloIfzEB_eu-AgThHWdRuHQxA5HTeCNSr71bZBiDGK52NCkA>
    <xmx:oTsta-DSsGTplXSx_lBiUshNxhLBSLQULI7ITYkpV82PHjoio-mtug>
    <xmx:ojsta86ZLFpHT_Ztavg2FX0l4VSOKBzsHbeWhdVkoQrvhcKoVH69TzZP>
Feedback-ID: i4d664aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 10:34:56 -0500 (EST)
Message-ID: <f3aea018031d267a33ecf53d980aa0aed2808074.camel@fedoraproject.org>
Subject: Re: Regression with audio and lightdm-gtk-gre crash in head
From: Adam Williamson <adamwill@fedoraproject.org>
To: "Dr. David Alan Gilbert" <linux@treblig.org>, Bradley Morgan
	 <bradley.morgan@linux.dev>
Cc: brauner@kernel.org, regressions@lists.linux.dev,
 regressions@leemhuis.info, 	harry.wentland@amd.com, serge@hallyn.com
Date: Thu, 24 Dec 2026 08:34:55 -0700
In-Reply-To: <ay0up2C_-fErCFXs@gallifrey>
References: <ayr3aPtaYJyujvp4@gallifrey> <aywN3ttpmRyzMPrU@gallifrey>
	 <90987AF7-30C7-4912-826B-065843F31A07@linux.dev>
	 <ayxFJw4ZiMX8DvT-@gallifrey>
	 <2304651C-C8D3-4888-ADE3-DD3A5B9DC2A1@linux.dev>
	 <ay0up2C_-fErCFXs@gallifrey>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45app1) 
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 14:39 +0000, Dr. David Alan Gilbert wrote:
> Since Adam says it tripped in their CI, perhaps a Fedora VM could trigger=
 it for you?
> There's a https://fedoraproject.org/spins/xfce/download/=C2=A0xfce spin.

Yeah, it didn't just trip in CI, I was immediately able to reproduce
myself in a VM. I used i3 rather than Xfce because i3 is the image we
test that hit the bug (we don't test the Xfce image), but Xfce may well
trigger it too.

The reproducer is simply 'boot the live image, run through the
installer, try and boot the installed system'. Subsequently downgrading
to the previous 7.4 kernel build makes it work.

You can find our Rawhide nightlies at
https://openqa.fedoraproject.org/nightlies.html (the page David linked
doesn't easily get you to Rawhide images with 7.5 kernels). If you go
with i3, and don't already know how to drive it, here's the quick
guide. On boot of the live it'll ask you whether you want to create a
config. Say yes and it'll let you pick <alt> or <meta> as a modifier
key. Whichever you pick, press that key plus <d> to get a launcher.
Type 'liveinst' to run the installer. Once the install is done, reboot
the VM, and that should reproduce the issue.

If you leave the desktop unattended for a bit and wind up at a weird
grey screen where a green circle sometimes pops up, don't panic, this
is i3's lock screen. Just type the password and hit enter to get out.
The live user has no password, so just hitting enter should do the
trick.
--=20
Adam Williamson (he/him/his)
Fedora QA
Fedora Chat: @adamwill:fedora.im | Mastodon: @adamw@fosstodon.org
https://www.happyassassin.net



