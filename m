Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764357;
	b=xejMl1QVjcNoL4JsHmEtYXMzfnVw5BmCqprN8YtU+vE3+ejgi6cIDUtJda74g2bwF3tG
	 6+k/Mej5W+zTn2x3rdHu0Uej30zvrEq4QUREcWK71wToxSl7VU3PxeVd+etQSwK7yW8sZ
	 P0tuSnSRm+bGZOA0fIo8CPqHgwnrgMwfbEXZot8mcQItabOaQi2ta7H/su559Ynn+Y9ns
	 voOTRjk+dHjmRJWzLxMZEtN21ydiWUthHsPFV/InW8kNEBZeuCYBhHvz/SNDj4O38ax+e
	 TSoO5Ji4iF8C6Oi0zOVEOKJuqLnlGhm46aYujHeAjQ3hj0Us2VeeV3X8GkE+SJXRd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764357;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=3JOdHfp5t1DPUG7+wXKWkF3Pt6OJlpfth+yK2B33kBE=;
	b=KEtVRtor6awf7aPE+gggB5uJr7aNneZFLGssGfrfyqCcCuIJ81NkIaUTVfX8AIDAvZ3S
	 Bd0KuwmpJXBdO/ilMvAGy1Vluf/OcHIiYTB+F4AdT21mrOOG9N/CIy6sAPHBKmqJzXebJ
	 H6D5nBiX49EpvGCqY6A0C0XnyzSG3brY59cH5eiC86+EfROO11Tqs3VxxQgiOzKsFBPvt
	 zXSuH0gdgAf2KEA+gXzMo10Ers3fQu3WSCkgO9qN5vMOSOV1cA9YHO0J2+VFPlIlVYRr0
	 bnzrq5UI/BWkwJYBo+geYee6Lv1ubxLEcOyv0DZJvWkggD21U7qE45lgx04C02q1jQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=gAUd+d+5;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A93606A31A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 10:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=gAUd+d+5
Received: from [192.168.2.219] (p57bd99da.dip0.t-ipconnect.de [87.189.153.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id ED47E4C2F4010F;
	Sun, 20 Dec 2026 11:58:44 +0100 (CET)
Message-ID: <51f27001-b8a3-44cf-a79f-0cf768b2ab52@molgen.mpg.de>
Date: Sun, 20 Dec 2026 11:58:44 +0100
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
Subject: Re: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0
 override bit on SKL/derivatives
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, stable@vger.kernel.org,
 =?UTF-8?Q?Mateusz_Jo=C5=84czyk?= <mat.jonczyk@o2.pl>,
 "Barry K. Nathan" <barryn@pobox.com>, Holger Raschke <hraschke@freenet.de>,
 regressions@lists.linux.dev
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
 <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261207192937.23703-1-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797764325; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=3JOdHfp5t1DPUG7+wXKWkF3Pt6OJlpfth+yK2B33kBE=; 
	b=gAUd+d+5JxKDQPGLNaiPnEUl6o5+KenYQo7W0XKKdF6K5qumliBDyby/6a9ol8yTTCOy5XzqEtbb
	b26PL9Sq5K3U+DY//bdhAubYHddPOnU6dD/NZa46bx9kYUnv9ZW7KN4JfsKnjkb1N7TahvpJdM/NJb
	NmVy9gAeT5ZV/x6x8nXxVOMU343hDBRUwGgDkUsSN6Rj4fglJO+G3d4GGuArv/rZ+2xpjTcu3OmX2Q
	EruCP0sBlzIQcWnpTdb70sR3fq5D74nysUlCPWCtI+PIWYPFKTbZQuCj8mwzxcFBZnXHbesOsR1QF4
	eWUAfTMpFpYqa1vZcwZTaZ3yK9JzN+Pw==

[Cc: +regressions@]

Dear Ville,


Thank you for the patch.

Am 07.12.26 um 20:29 schrieb Ville Syrjala:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Apparently most (all?) SKL/derivative systems come back from
> S3 with DPLL0 enabled and locked but without the override bit
> being set.

Also on the Dell XPS 13 9360 (Kaby Lake, 8086:5916) with system firmware 
2.21.0. With Debian’s 7.4~rc6-1~exp1 the WARN at intel_cdclk.c:1022 
fires on every S3 resume, 23 of 23 in one boot. 
  

  
  

With v7.4-rc6 plus this commit (cherry-picked from drm-intel-next, 
7e04057507ed) there was no WARN in 35 S3 resumes over two boots, one of 
them with `intel_iommu=on,igfx_off`, and the kernel stays untainted. 
  

  
  

Tested-by: Paul Menzel <pmenzel@molgen.mpg.de> # Dell XPS 13 9360

[…]

> Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization")
  
  

As a6e9767ca2e3 reached v7.4-rc4 as 9e7a9295c90e (tagged for stable), 
the WARN is a regression in 7.4. Could this go through drm-intel-fixes 
so that 7.4 does not ship with it?


Kind regards,

Paul
