Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331422;
	b=0nZkzB27/KxTd/ebQSdXOBsVYe4cGIe2Nrh/x/qxPcHpzhMbwNXIAKLyC1SNRwWn2WAf
	 tR2iG1q9cq5b/ZJ15LZ0bhS63nqxlhTikTEod6avqsxb4XrNRUDSnwxZk+Gajt5SDefzz
	 Uc5T8lXKwI1YBYNF9cND0NWHYqlbS0wIp8QPHX+geJ0mZ1ULQK/cLxlmYppZjJmIe9A5f
	 QZ8p7a6AXXUJVAXG1Dxw0aSquQFAOi3ic6g6Jl4dJBLzqv5gUWc0AYQMc+yyg647R42fV
	 75v+4UN5wP/xms3MZCq3o5m5bTf4lYXBJyFiSaD6ltjEjY9bRRkq8Pakh7OYNt+3LNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6HA72sDYdQ3MPIJcestVzm09aozjYx1mHwhp/3CIn1M=;
	b=O1RLPRgEpzNOYtARHbyncQS8O0QxIvHLVtMnpYZciZ9MByDbUkOVpNFZCQeH0pVrwWQT
	 P6PU8goQT2b2giXA3VBem8PhaVzwMpogcFFPJs34VJ8PuTfV3X+JhQtyUJ1ZG2q5SsOZ4
	 SuimOlaUS7EqmFUDQIOaJ7bXVsQ7SP9T/A4M1Lo+zHfilLpTqkNhwiHPJZX1MJI2JMEly
	 0/PXwgJpIoVuh+eBCfFdclHVp/nwVAih35wu5i2Y+VGGhnN4uuM5hJWmZBvTxQBdpffZ1
	 YkWgk+3yeJfIlBBwFqM7A+SRQR2pKngi3NHhITUvPa83x462y16yMPj0CPZ4ysB9x8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iVWWxBp/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3802C606A334
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3802C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVWWxBp/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso1259085e9.0
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 12:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796331420; x=1796936220; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6HA72sDYdQ3MPIJcestVzm09aozjYx1mHwhp/3CIn1M=;
        b=iVWWxBp/GbQb2/gwLbDYoUkJs6c9l5SEh4LM7U5HT8inPx2H4++fEle3/HhYUjc9aZ
         ZR4aXFh5edOzyajQkLLzyluiMrlCHaF9mMYOJ2JEncuN7pDKbSgYjsNaE7B0nfI0Lcup
         mX9jgt1a833xV6U/d6BvArv1Bfhjjdx66nPmszvaphn4rGdpVzjRlB8jhrpkyF59MuZg
         yNyr3cwoTi8Bc73OYaPU1nCPg/FnWCF+3aCQV9nPyFNcf8u6ur+BybMl5rhQVOef1q++
         fI1KweTffomGMAKsFvjo7uilgLZoifgSkp8MExHyxPgmYyy1L+8YQXBBgPNROCU19Pk1
         wgRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331420; x=1796936220;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6HA72sDYdQ3MPIJcestVzm09aozjYx1mHwhp/3CIn1M=;
        b=cp43f+dYVtsCtroe5GbvgQycNK+4UiisNzzB9as/ZSFM507JbO3lA/dN/05JikQ7cR
         RLdLA3HDL9RUrvIF4DjdJlyGPybv4Dn7bypZ2ZhBf6zaEdC1n3EMMylN4D8e7h3Ge74h
         CjOVpEVAGR8mHnwv9Lk9UbviI3ugmfCoit6WscUvBkzKsiTsGeImYI6XT4VR5WeLfAiY
         ovTDwL9dK8Bh/fEmabCb5rmMry5O7AU/6l6kNLeC52lJ+Nv7fYKtNZ3j+2jgUY7fbH+x
         AgxJmv7vmUkCVzK2mm8uer29u8iUfvAASeNcGv0joudMBUTwFDbkRqWwpuugiMgbrEuS
         OIuw==
X-Forwarded-Encrypted: i=1; AL+hErE9KV77fiDfTdPtXHL25JMSLRKaFG+IiKqAlqYFqGkfl7fjckx/lsqsnGLVXEk7+jDB2qJ1pRGXzhbR4Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/3RLST/H1tDPdFusoUKyIqjR4RKhKOPcDo9OG/f+0KHomZGs71
	XJFWBRIw0OUI/TlCwjswSWlBgv6r457jnAuON8P6+IXOs/SrYV04Gh/B
X-Gm-Gg: AZFdTZdQkCqhGC6gGBXLlyYOGk1AfjY2m+ssa1Q/tbZjKbiM9RvYF1OEShjMJtcV2SR
	dkL4VkvzAvZn5ww2cUF+vFJpbt6HZkY0K/CYapYg8zRe8Dej31VkQ+kEnTGzlMZy9rxTTdK7uNk
	A9IO3NLXFkIXlvCPXP9xDFxgT32h4LcvBZUSpz2DDCncLUoTZFDm8qTLJDmoHcquIcfxTOCwW+M
	zHOESXOJLW2ugrbOcq0URaPXlJiXpYZm1Yli4yBu2Vy7dE5Yi+X6NDlBTwuhSZ2RHD0XvBqIIHd
	hlqNfcDkdGyOIEwCrEd4nscMwQp7S4I47vguTw2+1YLwpOWl9Q3uIQTDYcWtZFBmDnbmhvPDEeN
	aL4lBJhTw98nCcTkU0HAyOJVUD8o0AQuFv30sedY5a5IB1UeztBRAAC5gxbhuGv8ZzynBYLzQm3
	V65KzuVnsvjd7EeGCeOGg0baA93s9zPHyRJjuNDiZkXJBHYF8IZghht+i85labsQQoO+nHenBbr
	BPN8d8mgEn+mFtRfyqFGfozsic71lUatkEPaA76WbX3+QxcNJuxwLU9dscTFB9XIJTadJAV2+EC
	QAJdx/q2mRZvw5coSndtpCzUVrwS2A==
X-Received: by 2002:a05:600c:a087:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bb887fe7bdmr900211585e9.6.1796331420461;
        Thu, 03 Dec 2026 12:57:00 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm2948445e9.15.2026.12.03.12.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:56:59 -0800 (PST)
Date: Thu, 3 Dec 2026 23:02:05 +0200
From: Catalin Iacob <iacobcatalin@gmail.com>
To: "Berg, Benjamin" <benjamin.berg@intel.com>
Cc: "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "pkshih@realtek.com" <pkshih@realtek.com>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <axHSkgKqLqbhSANJ@toolbx>
Mail-Followup-To: "Berg, Benjamin" <benjamin.berg@intel.com>, 
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "pkshih@realtek.com" <pkshih@realtek.com>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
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
In-Reply-To: <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>

On Thu, Dec 03, 2026 at 05:04:58PM +0000, Berg, Benjamin wrote:
> So, the field is documented as
> 
>  * @freq: frequency the radio was tuned to when receiving this frame, in MHz
>  *	This field must be set for management frames, but isn't strictly needed
>  *	for data (other) frames - for those it only affects radiotap reporting.
> 
> and I always thought that this was supposed to be the control frequency
> rather than the channel center frequency.
> 
> Would it be possible to change the reporting on the driver side to so
> that everyone agrees on the same definition?

I looked through the rtw code, it doesn't seem trivial to me because
part of it comes from hardware, e.g. phy_ppdu->chan_index in
rtw8922a_fill_freq_with_ppdu and similar code for other Realtek models
and I don't know how "normalized" what the hardware reports is. I expect
Ping-Ke Shih will answer around feasibility of doing this for Realtek.

I did not check other drivers, there could be more having similar
issues.

These reasons are why I judged my patch to be better than auditing and
changing the drivers but given my lack of expertise it's more a guess
than something I stand by. Happy with any solution you pick, just please
fix this before 7.4 final, it's a big regression for the drivers
affected.
