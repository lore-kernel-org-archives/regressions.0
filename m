Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610807;
	b=10ijAkCTHys5i6tkcYtb5XWHcm8hqaNA+ZU0eA623oppylgCc3zTFZNM3sOug53TL7a0
	 IDu9FJ66xcpZqd9Rrj1VJ43o1g39OwEtyh+uVoLyiCymQ4MTW/JQNAqweNZfkHwbri6S+
	 J9+7IP9N4OHutBLVlTHFBUfWdeXA1iUnTp4fvJrlK6Gmozq2uDz+HM0frZ5flb61a1FCk
	 lLcL4Xw3Ro6qRYtWpZqUR06TIRN56jmxPdcuZzkO/oprBX0s8WLhtdqxpV/xLAlWWmEu/
	 nQBCsh8OBOiW81tU3EGKtvv4tPvgLIeADWxC/sVkyN18VQgH0mESFY3ahDVnFjyfSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610807;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1ZzEYczs5bqgjQyVo69aBM9zVjDFerqSyX62RXmIu/Q=;
	b=mpyxBArLWkf3W0o/oThD6X4m/NBNCdr5sjR/Viz+9uen5sMiA37to9PGo2DDkRxVF4VG
	 2fozsEw3iBShBNHChhgT++GzXkol8PV5CsNov34lmziC6qGbrGEa35Tz4ixs63BaqcoxE
	 Kg+nrLRKXjdv5VMHb7wZkb12nL4yWmmLIu3ttTk0b2I2PlpoxJ0TptTcjJ30UOSZNiEw0
	 2seonMK6znFxDIDT0UtaeYuIZUaEtZYnw921Y9B+znoLRT4+uV3C/ZgfPYBW7PY+LItPb
	 gHgjtPPhSRX604kty0EWkiFq4MPjdHD9+ECMtu8DOjGkv5oW88TihqCdCc7pljH5vUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aXf3WuF1;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3095606A32E;
	Fri, 18 Dec 2026 16:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3095606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aXf3WuF1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=1ZzEYczs5bqgjQyVo69aBM9zVjDFerqSyX62RXmIu/Q=; b=aXf3WuF1rINSup4Z82fPNk4u+i
	OqwarSOQUOW2aSxZsUu7Qr84riApbBR/HINUeI0EKZfl+aAx2SMD7KfoeOH9NhlIcxRzChecjix19
	1tvD3lSBLJV/okJEVtLhXJ6t/XfZl5XOrp5Le369UZ2KMRe87y1z6nvmdhc0weZSEvfU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeagU-005vaz-V7; Fri, 18 Dec 2026 17:19:54 +0100
Date: Fri, 18 Dec 2026 17:19:54 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Ian Fyffe <kernel@fyffe.ca>
Cc: netdev@vger.kernel.org, regressions@lists.linux.dev,
	Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Javen Xu <javen_xu@realsil.com.cn>,
	Brian Norris <briannorris@chromium.org>,
	Thorsten Leemhuis <linux@leemhuis.info>
Subject: Re: [PATCH net] r8169: suspend and resume phylink during system sleep
Message-ID: <369eebcb-ec1c-40df-9be7-d9dcde7b941c@lunn.ch>
References: <20261218010636.260827-1-kernel@fyffe.ca>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218010636.260827-1-kernel@fyffe.ca>

> Since r8169 sets mac_managed_pm, phylib does not stop the PHY on its
> own. On resume rtl8169_init_phy() resets the PHY while phylink still
> has its pre-suspend link state. Why the link ends up at 100Mbps in
> particular is unclear.

If WoL is enabled phylink/phylib will try to reduce the link speed to
the lowest common speed of the two devices. Normally that would be
10Mbps, but it could be one of your systems does not support that, so
it ends up at 100Mbps.

10Mbps vs 1G can save around 1 watt, which is why we do this.

On resume, phylib/phylink it should restore the link to its fastest
speed. If this is what is going on, something is broken somewhere.

phy_speed_down() and phy_speed_up() are what you should be looking at.

	Andrew
