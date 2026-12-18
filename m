Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609235;
	b=4T0fG39zd2QxR8K+9SUtkX68XTWOE5vXgd3kP3FPy5kufu0yvwvMhFUHVOrB+G4TRD3T
	 kLTrgEwq4X6zM25w8VCJMAqNK7QNSznvriWMx5EOwUvZZngu1C5wHtQ+PgdPUFJV3rYWh
	 Lg9OqvEgodUQ8zdNXw57I+RvqQZw82h5CVD+NNQMsPvmw49z3DAEtSDwPEXdacQwamAzl
	 fU9i2tzuPPaM0etDYv56QB7+G49XhxA8qmBKGxIeLoc5nsFXZVeVWbEC/s0zbhpkfnP0H
	 EwYPAD/7Etj9/XfXSlVxqUpyloX2kztHotv5jQXse1Y3tg5Kmw0EPfU0e3/lMf0hv/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609235;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=W/x3Y1gAIS+4heRLup+5QRFAGylF66kCVw/MJcGaCic=;
	b=2EGmD5fdfqtXfDYPQw6KGvPkJ59r5v3fMCxNvCpku6PqaCTlP2nwpOBHHl+Tu50tJfrD
	 7StC9Orkp/HMJYRM4fi4N5+wopoCPz2G+pJ5jg0EtIfFRbGMOrRDCS8F0xzhPMKn9TwaN
	 jdRHPsup6Pyvnz77bLJMWt6LUBpn0G045wp0iE6clfDtXeRjIdmk76ZFUfEc/OTFjKH5A
	 NNjGB1qBNNQhib/X87zdfSEI6ajn3caX+xLPOjVu1TLmkNBK5tCeIai7z/4Bvw3rucsrk
	 6LtipHwrpLqXMuiARrvWxwJJX/BH3kAuqrvtd9lt2ZcxR2nc88sjKds4Q8tPd1Y+jiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=ZCwOqubi;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CADD6606A32E
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 15:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADD6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=ZCwOqubi
Received: from [10.10.10.117] (bras-base-toroon0569w-grc-50-184-147-187-18.dsl.bell.ca [184.147.187.18])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 219157FF71;
	Fri, 18 Dec 2026 10:53:51 -0500 (EST)
Message-ID: <402f576b-0119-482c-ab3a-1936a5b963d7@fyffe.ca>
Date: Fri, 18 Dec 2026 10:53:29 -0500
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ian Fyffe <kernel@fyffe.ca>
Subject: Re: [PATCH net] r8169: suspend and resume phylink during system sleep
To: Thorsten Leemhuis <regressions@leemhuis.info>, netdev@vger.kernel.org,
 regressions@lists.linux.dev
Cc: Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, Javen Xu <javen_xu@realsil.com.cn>,
 Brian Norris <briannorris@chromium.org>
References: <20261218010636.260827-1-kernel@fyffe.ca>
 <678d13a2-3e70-4e50-a7c7-c0dd4dab469b@leemhuis.info>
Content-Language: en-US
In-Reply-To: <678d13a2-3e70-4e50-a7c7-c0dd4dab469b@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1797609233; bh=W/x3Y1gAIS+4heRLup+5QRFAGylF66kCVw/MJcGaCic=; h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding; b=ZCwOqubiAvcaGuhRNcTGJBFigDOxGFRBCZBA5vDR7Ztm6wBjao4uYOVBiXvWinHLijOXOdhK/kE5k2QhpXYuAQsBR+7Lcv1H31BgzziWb2f3nyHO0TrUJQv1BW7Mr9yGvMfzO4utfFEeQPAeRgJ9awHcoPXBoYEi7i4Jd4MNpPo=


On 12/18/26 1:30 AM, Thorsten Leemhuis wrote:

> A fix for that culprit that sounds related was posted by Brian and
> merged for net-next; does it solve your problem as well, or is your
> problem a completely or partially different one?
> 
> r8169: convert to runtime PM autosuspend and drop runtime_idle
> https://lore.kernel.org/all/20261201115920.net-next.2.I545ce58606cd838e64ebecc272cf6fe982729d69@changeid/

Hi Thorsten,

It's a different problem. Brian's two patches only change runtime PM.

They don't touch rtl8169_suspend() or rtl8169_resume(), and in net-next
phylink is still only stopped and started from rtl8169_close() and
rtl_open(). So phylink keeps running across system sleep, which is what
my patch fixes.

To be sure, I tested net-next (d3b2e59b3), which includes both of
Brian's patches on the affected machine. After suspend to RAM with
WoL disabled the link again came back at 100Mbps with no link change
logged.

I've also applied my patch to net-next and the link comes back cleanly
at 2.5G with no warnings.

Ian
