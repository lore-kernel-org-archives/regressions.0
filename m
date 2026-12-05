Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433040;
	b=k7ZZzU/3HFvulgOeEHtG1VUw4SIzE9/WaJlDorKsqcPVzoUUt+VDIV7hq4SxyR2fp6aj
	 rtXpPM0surWifFIYiC/V+RnkMN2WTL+t+lEV7AUrDfgr2HX0WYAUdFSUMCfrDHycTsmNN
	 pxcGmLn4ACX18TZXEUgLK4bdSMp1lfEAUH3zC47HCWzl+lFTuAXyxRUDNZmn7EqRJ7pMP
	 XL56dkgxB7R9X8dxW09beFu4qZvF8SKh7Gk4I7VwELt4NZYTc4W/aEeZCRGkMM+bzg71T
	 wq7ByzUq5p/18p3J6LuGVXEQgllgEA7JwCw1f+eO+jarYOIMf1kznpGaBjFrgZoJOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=079t/sXHhwtf+Nbw8XU92KGDZU2j/PHhf27kONMG9Tg=;
	b=hJX/vkFOpMsac82Nx9WPMHKKWH2UDpSJ76rAxnlHuAGu5HksmQz+M1IQzhYcTKPGXrTW
	 n/rpLr9Stwup9s2FIUJrjw6vUNjheb9VghE0BpcST/bqygzBrFNWXf5TK3unprKQ9ypOz
	 za9J+DWqhuGP6v/WJhNYnIdEBU2aEDyGCDo4hWhlh8nm5up7V9nwjOOHeSWYdjz6eZriF
	 OYl0By8l2uw4p+DdWk8w7qhyslZxOWEQINySMA1cNzyq51xcD+lkGY+tDrhsECVCTns2t
	 HWHTt+58RCubLKsngUlHjAQici8p1rNUh5Wh+w4uoruJN1Ygz4fY1oVhbExiRb0t7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ms0N9RUx;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6416D606A337
	for <regressions@lists.linux.dev>; Sat,  5 Dec 2026 01:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6416D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ms0N9RUx
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03eeda984so9493685ad.2
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 17:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1796433039; x=1797037839; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=079t/sXHhwtf+Nbw8XU92KGDZU2j/PHhf27kONMG9Tg=;
        b=ms0N9RUx0zLqAV8cw2xC91eRTYPcbCRuDyP2xrhydZ1bXRXwS3CRLZLFawoRByx+/y
         85ptamkdSgiWhAJhmRjcqSah5iIvXVVTj9PVfRVKaZGElI8WVsEtv4ElR4zj+SlDQ4wd
         VVMHPFIMXNyHWRSw9rw0QXf1JIuSDIrE6Uvi5rmR8yPf5GTWB/91/5GQkGvRArXHb9qc
         r9EDgF9byVJbLoBK8lJg24Njn/hufc7qngcq0PO+4QSSsJ/OehUoOt03Z95oY9JPORL3
         fvaAr9e0gpxVDykGAvO08UePteg1r7nhlx4ikkMfcviLKfw30ZzbTYmbRrzYJ/01jh3X
         PPtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433039; x=1797037839;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=079t/sXHhwtf+Nbw8XU92KGDZU2j/PHhf27kONMG9Tg=;
        b=2O/alZosZSKIJYpYcSwPjAPvoZTUvqpEw1euEIMPfezS24BEkKMy3Lo/ihld0mWSxf
         +lVdAKFfPKaRSL5ags1O/KTxeVUjLwdeIyYFd3BqwXKBwH+KA/uaoa0Ck4KWTI/z9DmK
         yO3RuPk7oCVlXWetRK98xF5YU/fXTKCR6IeYj63mhNHTSBCBnwmC4cngOeBu6tCP/9Jp
         KCpjsr2uO+VARmbfAzd82gGxgbg120Wmcpi7LWfexWy0S1yapV0Z6bpq5Wb+ANRH0KNs
         UpXyd9AsmZXMUDa8W3D3jUURAPW/3k66Wh+RcJ/yeO8EOj3L99sZLXPyUOUco0rYTT4k
         yz8w==
X-Forwarded-Encrypted: i=1; AL+hErF1JVInaDIzDo+IwEXFEsCis5Xhf7PFKT17HW4POPnuId7EVGl9Edohex4Od1io6GMZ9niBk3pazxul8w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGOBtjCdvX/ToRBsQ3rz+34zEHOtNdMkwNBwxKf88TbN52nb0ih
	zDd5nbXVT7qoT0h0jW/0cRSNAGq21nNuKa8CaCvPx9wRcVjP4NpTvxOxyzE8w25eYc4=
X-Gm-Gg: AZFdTZeHxlH/Qiv52uK/Fxmt81D8qLB3lSoLsYj7t11zDxmEgSMEYIJ/HVt9qYHCi1O
	y2lnQG8FgwtW6iICQM8JtuQuNtNPJjwo1ppygTQr97sxuLmD2xofw4uMgeTkru1B8amoLh5Rn6k
	Negd0xJGCS1GyAv+MSFfv/Pph9gf5SX0qXt++48RMMnYK7OpdQPDLC+XJIJIYE5MdawApJeYoQU
	gSO6JZV3sxurz+7x1b2OJjV4wNWB/t898vO/1qiH6GH2fHTdg9qqqbw9mzb8OxmVQCCVlYSmswC
	qIuZyi2OMUTRfJWhj4btxrVQgGdVOnvzFYewHcQbs0JhgttOG09qC+Jn8QTl+cgpq6yck95iN7U
	QhgoHRTl7xJDXEBN9I4jZTDddQgV39PWSV2miA+ASNARuXuDLyO/GyUEsr6YUoCxyGillpDj3kG
	WOkzw7xxms9n6gKwU7PxyUdLZ7y1cQKkszB/OBu40ZUuNra/ZnCiaysKUMFvsfCNA/XscpmvFDF
	MAtxwSH6OrD25k/iDdpHG11fMP62j/JB1n2RZWCDe03/Ar0XuIG6Izp0Ib9bINI7LnVgCL/NnSE
	I0SUcopNwAoCghYFhqzC377R3lcJ+2cazofwNowgzLIFKDyc0tDX1iTncbhGtwfNWMg=
X-Received: by 2002:a17:90b:514d:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b5e0653933mr3214193a91.48.1796433039524;
        Fri, 04 Dec 2026 17:10:39 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f109dbdsm2580086b3a.8.2026.12.04.17.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:10:39 -0800 (PST)
Date: Sat, 5 Dec 2026 12:10:35 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Ping-Ke Shih <pkshih@realtek.com>, 
	"Berg, Benjamin" <benjamin.berg@intel.com>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <zsq2bsm3eh6smxuamusv6mpzairu4yyi6asmd6pa7sgc5i6mva@yeyzsziyivlq>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
 <axHSkgKqLqbhSANJ@toolbx>
 <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
 <cthpnf7eytq6mqn74cp3mbokjh3a2mekkgjit6dpxijjx2ffsh@uj575wpaiwns>
 <axKoZWGo4WU7Nfw2@toolbx>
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
In-Reply-To: <axKoZWGo4WU7Nfw2@toolbx>

On Fri, Dec 04, 2026 at 01:57:38PM +0200, Catalin Iacob wrote:
> On Fri, Dec 04, 2026 at 03:08:31PM +1100, Lachlan Hodges wrote:
> > FWIW if you are going to make this change, please use the KHz helpers
> > to ensure freq_offset is accounted for (ieee80211_channel_to_khz
> > and ieee80211_rx_status_to_khz) such as in [1] (that patch is only
> > in -next so it will probably conflict)
> > 
> > lachlan
> > 
> > [1] https://lore.kernel.org/linux-wireless/20261028044118.1422069-2-lachlan.hodges@morsemicro.com/
> 
> I see thanks. I have a new version locally incorporating those helpers,
> just tested it and it still works. I'm not posting it yet to not spam
> with patches while there's an ongoing discussion of whether to change
> the driver or relax the check.
> 
> A question Lachlan: your patch in wireless-next does not change
> ieee80211_link_from_freq() which still has:
> if (freq == conf->def.chan->center_freq)
> without the helpers. Is that intentional or an oversight?

That is intentional since fundamentally it doesnt make a difference
so it could just go via -next. Obviously for correctness sake
we still wanna use the helpers, especially in the future when we add
support for other regulatory domains, but for now it is not too
important.

lachlan
