Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357320;
	b=p3zqT/kDGuqIvYaSmLn8fHgTgDMxAWwFYEGHMngWM54BSLLfoMT806kSFcAczIhjZF+E
	 6cprD39957448Rs/+Ll7aJx/5+2sGCjpOxouTuKGleOv2/Cq4XviC5TKX6K6oVe+eRTes
	 l70Xt8UmAsxLhK6aHq22DqrjzH+l1hvBpkI7Kie5vlZzj6KnTd6m5Edvvsnfx7Pi3ZdLX
	 bCh3A96Scr2MwaWl30HxrLsnbVldsw73H7qcjLR9cq0BTWtAM2AG7seQOUz1T3PgMQchW
	 1nWER437EuSYleplvWK8nk3D/6uXOIBgXZT8MrIHoDaFy0jr30pQpp1uzv79wvb04qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yOa5EabnTaVCaVJ1SIfGzTM/ue44I3k0fZZgVKy6lYg=;
	b=uv6GPGuMivsldzScCqgSm6xXNf5WKungf+pVW/2om381wkcOhJ5lxX+CgWCIn4r25SU1
	 J3VOU1eLyjGiFdTsw+rQT4jT3R2eqfJflWIB9bl4K+rFMUB04n6nI/A46/3KyTHbTwsG7
	 6GLCO74nf0N5ZZ7QOFNyBwhq0N/6R3oExFzOOm4tqvD38uR1P+I/0ru4rzAr3APgyYzs/
	 7emw/v19nlAAMou4NpJHchvAJ1Xo0Iq5OYZSbzck8uJj0pxWb/tkbf6EhX5gJwCh8OcOC
	 Ajzx70d4prp0qro5AKaO9cWDh+049Rn5zjWzjI0OvEsHi9G9mHxqCHLMd6MnYoOsXJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fVYuzqjg;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765F5606A32D
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 04:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fVYuzqjg
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so729762eec.0
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 20:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1796357314; x=1796962114; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yOa5EabnTaVCaVJ1SIfGzTM/ue44I3k0fZZgVKy6lYg=;
        b=fVYuzqjgr9dYoRjcN//4TGRjimRWIIKLNrlt75TW9m5DffIQuBA2F8hFtnoa13w4Yj
         adrrgtc6vf4xL/gzO8HUVkOOuHNnUPNwyn2v4zLG43oZONDKYnoZ1D2ad5V1krco6Odc
         dBVzZJCEm6BLL3dSJ25ASwlRv1C/xWLNE9EcXFGifEGJZiLZn+bR4ghoVND6HZzyBDRq
         w+wqtK3zt7jIxTj6b6+HjbpHWgQej/Lpey49M2t+FRbZ8plrUyzIuHCIA/rjaGg+rqrj
         UecXaN2p3S135Ft/mObppSZkfv2QqSTyLP7CEhyd220FnF7XTodX/2joPZKbKWgL2WGK
         jfTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357314; x=1796962114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOa5EabnTaVCaVJ1SIfGzTM/ue44I3k0fZZgVKy6lYg=;
        b=W9NmVBIU/NqMglf1JDfhAbw8BX6dW8uF6AidpaB1+6etNe1oKPMXesoL8PKFrvJgxc
         D0Gev1VIHq/2HRlstEGWBEt0N1G83S62SZgQvpmCWzqyk7LwlbA5vyMZdw10kPkRPneF
         bAW7kEr0BjJmmJOQ1HFM6qsBVEY+D8C/wXz4M76pgWFYBFZjDaoDSeMYQ9RblM0wgOaY
         YO1ahfOXfL3fZeFFmTmBCgXgothSIi+Vy3uUGhP/vlF9/Bb2HGxJ8O5LpCo7/eLFirMb
         w7nHO3nyLKPRIp/ULK9YN3+EyK2Wu7jHYUb0rCZcnplSCjHe97p6fWvqPtF3lsyLR86+
         aUPg==
X-Forwarded-Encrypted: i=1; AL+hErFBtNwhacKCWrMdYMQzQc4o6EhPThPd9AE3Z9tzluWKBSHZiw1s/a3SbbdpzRTFxtFIS9riSqHynf2IXQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+q85XxHwEw4gjdRJ/GB3SnIVO24sqTDBdKJ+oBsHjXwOfhMCxM
	Ug4CGSBEoY9XqHlpXP8I01k3+2ZnM+IwfZEdltq6hVCafLx+lBuSD7KgRYOTEbFVLqY=
X-Gm-Gg: AZFdTZdMeElOrUbB6615SkV11KRnRoAgFsa8Fn1Rd0x3/4/AMES1bBe8zNN4K6Dweh3
	2MVCPatbatS3LJjGYKyQSfztpZ3AgBg0I06D3U04WSwtc4IKSiDPp7ABN4tBI/DqqyD+thL1Aah
	gpIrWaDNnTMh130lHRZWuw4ou8D8uG5tiAOq0THvB3B4ROCDuUI01IVMJzi/0xPAew9N756cx7V
	v5/rPVWqKbOxtiHLAwR9q3RhK42gbfw+Q3AM2fkQuxv1DI8o3asX5Bqewi67dikOJltaOgliVkW
	UAyFIEvvdO9aMr1YryyiOwc2nkmnA+wr53i/GFPoromeNAwVgRvyVwoHMgp42zsA3c3D2n6QIhZ
	jBOir9sJJN8FJJzj/JEH27GQkLsvK92eiG4y4gaZPv90dS+Zl9bDDG6SS3Wvo/uqDvLhaYwKBrb
	cfWWHYqzLz0QFIbuZZpU3adbIZBjsmU70CBe1W0FoSc16y/NS2SvOB5Iek4TnLZ7rcGbbbTVY3D
	R9Rqo9OIiBd/EiJU52PmjZztbsOWj77e0c5z113qY0fcl50zu/pYNHecvCuhAWn1oj+/HeW11SM
	NrkTeqe9pJ30lyQYCnxWT8itd2SU6zH380RoYlyq+CFYFLOkPtEzw+CTdILKfkN34DRBYe32XSt
	4X1VkQgBIsX4d1ZANYggqps+Q
X-Received: by 2002:a05:7300:e122:b0:387:45c1:ddf5 with SMTP id 5a478bee46e88-387520b0f23mr878637eec.10.1796357314387;
        Thu, 03 Dec 2026 20:08:34 -0800 (PST)
Received: from localhost (60-242-93-14.static.tpgi.com.au. [60.242.93.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm2935679eec.4.2026.12.03.20.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:08:34 -0800 (PST)
Date: Fri, 4 Dec 2026 15:08:31 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Catalin Iacob <iacobcatalin@gmail.com>, 
	"Berg, Benjamin" <benjamin.berg@intel.com>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <cthpnf7eytq6mqn74cp3mbokjh3a2mekkgjit6dpxijjx2ffsh@uj575wpaiwns>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
 <axHSkgKqLqbhSANJ@toolbx>
 <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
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
In-Reply-To: <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>

On Fri, Dec 04, 2026 at 02:49:21AM +0000, Ping-Ke Shih wrote:
> Catalin Iacob <iacobcatalin@gmail.com> wrote:
> > On Thu, Dec 03, 2026 at 05:04:58PM +0000, Berg, Benjamin wrote:
> > > So, the field is documented as
> > >
> > >  * @freq: frequency the radio was tuned to when receiving this frame, in MHz
> > >  *    This field must be set for management frames, but isn't strictly needed
> > >  *    for data (other) frames - for those it only affects radiotap reporting.
> > >
> > > and I always thought that this was supposed to be the control frequency
> > > rather than the channel center frequency.
> > >
> > > Would it be possible to change the reporting on the driver side to so
> > > that everyone agrees on the same definition?
> > 
> > I looked through the rtw code, it doesn't seem trivial to me because
> > part of it comes from hardware, e.g. phy_ppdu->chan_index in
> > rtw8922a_fill_freq_with_ppdu and similar code for other Realtek models
> > and I don't know how "normalized" what the hardware reports is. I expect
> > Ping-Ke Shih will answer around feasibility of doing this for Realtek.
> 
> Unfortunately the hardware report is controlled by firmware. I'd ask
> firmware to change from center channel to primary channel. However,
> it takes some time to develop and deliver to users. Can we apply
> this patch in advance?

FWIW if you are going to make this change, please use the KHz helpers
to ensure freq_offset is accounted for (ieee80211_channel_to_khz
and ieee80211_rx_status_to_khz) such as in [1] (that patch is only
in -next so it will probably conflict)

lachlan

[1] https://lore.kernel.org/linux-wireless/20261028044118.1422069-2-lachlan.hodges@morsemicro.com/
