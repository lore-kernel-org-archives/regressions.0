Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385154;
	b=FqVle8VZd7JvTYAuvtALSz3r8BCtkQV5h7l8Jl27JIKEfWh4YQvfDgDxl6Z4sLpLQdMa
	 J/w6OkWvQcq1JZO5+LQlAY+PSdb8w+UFQtoDBZUtWIzK2SQi2ee4KkXr52BtitIx04eut
	 WveZ+Ad1hKTfzlaw0QOY6zGmGMWTm2TXoa70ws3k/1q5xviOd573ObSNRMPTZ2Y3/EEsm
	 s5do9WC6dy1DkOGK9OFbfCAof8JirIADBTqImYs0CqyIp7KQs0FrihOfU88ARDlCxR6W2
	 DO0WUgoe1vJKYq+K7S3079s8RHG6NiOCmVB+qiQEF5YkbhnR3Pv+3i9CT2vbEMrLF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XT+S9RZu3tdlrGSYCWEmwzH7qOK6+jhCR5llBoTjsTg=;
	b=N6grw8YCuSLiM7KuUCCjErMVRzG94p6D1oV8gETJG3kqofgOSukkY0PTtT+Jg2shzc2x
	 63F5BipmJpS7+j6MazDoUEythmUjnkoZ+Kcrr8S9SmxmQcdJy0IfSsLGKi+dMzC4iU4AX
	 iCLVzCaUzJURAI0+wZFJKAt3X34UsDxMhzssLxxGqNDwb2EWTAZAs3J1eh9d8J5pGDKur
	 9deJOoqa6D90k2yct2ZZPAorujbCkcm4h7rySTKfkbhQFTOW4KFB/whz6tR+ExG4NffiX
	 LHZ3PNTEdxzFhj680i8wPyG32Dn3+GlSxW+gfrFnsaBBwHqFu801lFoyyxr0SN0VSTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axduIasn;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C69D606A335
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 11:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C69D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axduIasn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so508622f8f.2
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 03:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385153; x=1796989953; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XT+S9RZu3tdlrGSYCWEmwzH7qOK6+jhCR5llBoTjsTg=;
        b=axduIasnPb40ICsqT2Tj0aas4OiHwjh+pTIs9Geh92S71bknZkdXm/T5bPK1GF/IoQ
         +ZFE1tN8/h68lZ7gCxv1pBo9mmOXC4sPikd8Jdoo8F/oedMLEhnrQmws3YURvDN0oSTP
         ycOyyLwWbLyZeV3DLIyH+227c40BnvDTXeb4EhsW0RaOG4aYMsrT8b+Y4dijxrig7VAk
         UU/TPEfW/qSGHcetDPHznc9aI1yfRdKEeTXVJCTQti7hgYiP35ObqDqGZdFhg24v4xIu
         Ez+XbaIoLZEt17QzjLtUmByat002v0i5AW452RxhmqfNQRNCkoD3910yWxf6P9NE7+pd
         paow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385153; x=1796989953;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XT+S9RZu3tdlrGSYCWEmwzH7qOK6+jhCR5llBoTjsTg=;
        b=WD8htvshc0gDAQCClQFKGAatZ4+SwYPicEM4cq+b1atcfE9lioQ/gexOn9Jm77hakR
         4fHBqxiuDqYgmFaoJOweiqMiSz3T68MHoOpc3U2c849ln3Eup/uroCbJWIdgtFW1F4+q
         koVMo5kJbHSwh8QLPJUaJxVClbhoXp7adKBUHxISpBPX6CqtNCPoOeIVf+oh/2+dYZaG
         twqjJUvBpWPGDQ9/u/WtaHjvcHNis/j8yb+tc4CB9MqJwRO6yUg/8HKo/Q9t0+09oIg0
         +xJjBa9M6rKT0Bi07VjOZz34E2F6hl2c50PEFueYVTbKNcSxcxLU2bOqQMV9hYgJ+TYo
         TvDw==
X-Forwarded-Encrypted: i=1; AL+hErGKJaHE044TasRtHcfLlBJ6hJ2hdkMrFl3yC+b/h+BSDSj0N3bJUbt/Lta55zplOvPMJWaI8iqkidjKnw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+vYD90osTTSXtnx8v9S6Jd5FJuUq5juUiDwwXS1HHYoJDKZZrj
	eqUZjlW/3qvg4WKtf5jt8CAit11yqgTb7FstZqKTL3eAZdmdBdyfajzU
X-Gm-Gg: AZFdTZdMoi4bKs2aXFJppLfPsco4lu67LAYePNRtSC8hipD9LgwlltgkumYfp2pnTtW
	xL0bHhMewGdSn8S3hlr2sNKmOssAMKTiITa7OXYIrOnmGUHA1lihl10Xp6a2lsN3KcKagaG7LdP
	8zDt/ifmjRurAACN6jGV50jIk5iLoWm0vd+IwwCR/69ATo15rIO3q7+OpD2XVC2vtVcU4bQqnSs
	6RNx2la3PsE5FcNmL7SoBTdFHTtGm1w7G7OVdcC5IDnDzPLw0iSpuVmdqIOETCpNXnIrBLuCgTb
	YKZMDY2kkriasixytJd0nD8fGnb9MzRU2EHqbHGSaNRdCb0w4TSHcDeoBcoHVLTqbPPUS9zGCwT
	lFykZ9bu138+GyGSBjS8bR/AK9vLlLrFZ31+04RVKeLF43xetpyxmrk+lNsZGxYWAGzM7WK0hLa
	IGvSx1AA259uRx8Gn/440CY0M36xFDhawoI58DtHsRa3Xa2kd+PAOt4zr/fhwGrFPMvA6YZhvX3
	ONSsR4ykt5PMweoSGgqvBB2gGynWn2uLiwtNjT/XCo+noN9meQ/qZrEWP+xe7zQ24Gu9W9q7Uon
	2YBFpT7/LOoi5F/x9Zu5qtvSZPj2nog=
X-Received: by 2002:a5d:5d07:0:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4d1e8611e0emr3657558f8f.14.1796385152807;
        Fri, 04 Dec 2026 03:52:32 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm5017737f8f.24.2026.12.04.03.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:52:32 -0800 (PST)
Date: Fri, 4 Dec 2026 13:57:38 +0200
From: Catalin Iacob <iacobcatalin@gmail.com>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, 
	"Berg, Benjamin" <benjamin.berg@intel.com>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <axKoZWGo4WU7Nfw2@toolbx>
Mail-Followup-To: Lachlan Hodges <lachlan.hodges@morsemicro.com>, 
	Ping-Ke Shih <pkshih@realtek.com>, "Berg, Benjamin" <benjamin.berg@intel.com>, 
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
 <axHSkgKqLqbhSANJ@toolbx>
 <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
 <cthpnf7eytq6mqn74cp3mbokjh3a2mekkgjit6dpxijjx2ffsh@uj575wpaiwns>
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
In-Reply-To: <cthpnf7eytq6mqn74cp3mbokjh3a2mekkgjit6dpxijjx2ffsh@uj575wpaiwns>

On Fri, Dec 04, 2026 at 03:08:31PM +1100, Lachlan Hodges wrote:
> FWIW if you are going to make this change, please use the KHz helpers
> to ensure freq_offset is accounted for (ieee80211_channel_to_khz
> and ieee80211_rx_status_to_khz) such as in [1] (that patch is only
> in -next so it will probably conflict)
> 
> lachlan
> 
> [1] https://lore.kernel.org/linux-wireless/20261028044118.1422069-2-lachlan.hodges@morsemicro.com/

I see thanks. I have a new version locally incorporating those helpers,
just tested it and it still works. I'm not posting it yet to not spam
with patches while there's an ongoing discussion of whether to change
the driver or relax the check.

A question Lachlan: your patch in wireless-next does not change
ieee80211_link_from_freq() which still has:
if (freq == conf->def.chan->center_freq)
without the helpers. Is that intentional or an oversight?
