Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304646;
	b=kiJBMAAIZ42JeBXJzx/emZUhx89/nLkrFsGpEvfqNUWOTe99mFKxSkeVKE4RcJh2zlPu
	 Og/EXvM+YFl49omHTcVnJEoIPUtYB/zEDcCHyswtgy5HGlMVx/f3pvMzVNQtbmbrHTeQw
	 Xzjgi2b2iG/GoXrXIPUL8Nk+mPT0g651y0/WPt/U3z0WOQNEqSrnFHRbDjhkmvSKgHWqL
	 yvyWcwCJxRqs70RoFDCWTfOnerktTpdwJN8IPpGe+8G9jEPn6LhoQWAUNNie6t5ctwrv7
	 HofOXQKdi84QfgL3hvAnVLhU5PV+RxoeD/ZgYjpfVv7G6+B8obdU74PYE992POwwHKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304646;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ItPtWAMO2gArBviYFsayfdyKcmL2gtkeZE+UIqrFGF0=;
	b=PsOFG86oD3PNEFsrPqcY0wqtaUCtIFb010dVIooFMWTBOrJqXAx/dWGGkdADrxMu67Hl
	 qUJSoKbqJAyTQbhqcZHV4CdJCbNw9uoUItVvuy8GowN1qMO8dvMWhoBh3rnnHQ+OI1FGQ
	 f5dkM+oZT7BVTIWxgFDiOiQLkNoITF1BUwsYa3ewOcQB2yCxDpCDLsbagFKxM0dYiVCZb
	 ACKpYhNlG35wbJB682goLX7twDcqwtei/z18E3sg/+Lyj8LnhC8AqRvLmZcGv9/I8jjIt
	 J9Ee6qRu49EBwWqhmwziMM+R7WTzRlMn3M0n/2Kcr0BztFMcWeeUcnyXH+1YdLlubAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQ4P8Fzl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3976606A32C;
	Thu,  3 Dec 2026 13:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQ4P8Fzl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61EB1F00893;
	Thu,  3 Dec 2026 13:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304646;
	bh=ItPtWAMO2gArBviYFsayfdyKcmL2gtkeZE+UIqrFGF0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QQ4P8Fzl1S3vXrnKJUh9ejlrzoEi9Mzph/gmtosYo5S5TF1Hw/B9wnBkSoAilIy5v
	 WgIxF/u3ZA5zI2Z+9vIfK6jGbVKy7amx1U/0pS78Rp8gV9pTt85yJSONaeqKgV3nZU
	 3Z+6qPMXOc+3cnPXLKI97c3lA0CLbkjPeIle4DtnMz9tVzXCaT/tzZiUBrF7q2cuBe
	 m8TQWTTPQWKxYHjcdCEC17e5ZTTz+foBNBn1BOvuyDZzOGZ65bXtSmMsoNC+FeUBR6
	 Z+vc5X3st2PuMc2MmDOYpYhdPZFwOom2+56FToUt7p7YuArhcFyFqvnCahTbr2rPMm
	 ccJTOJBxBbCcw==
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RESEND] ASoC: tas2783-sdw: restore the stereo split
 when no SDCA function data
From: Mark Brown <broonie@kernel.org>
To: Lee Mann <leepaulmann@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 linux-sound@vger.kernel.org, Baojun Xu <baojun.xu@ti.com>, 
 Shenghao Ding <shenghao-ding@ti.com>, Niranjan H Y <niranjan.hy@ti.com>, 
 Thorsten Leemhuis <regressions@leemhuis.info>, regressions@lists.linux.dev, 
 Antoine Monnet <antoine@montane.tech>, 
 Andrey Golovko <andrey.golovko@gmail.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, linux-kernel@vger.kernel.org
In-Reply-To: <20261202145540.121442-1-leepaulmann@gmail.com>
References: <20261202145540.121442-1-leepaulmann@gmail.com>
Date: Thu, 03 Dec 2026 13:30:41 +0000
Message-Id: <179630464101.72655.15909228019943221613.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1679; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EYwsUAO9+23n3Q5ObuFXbpoPtKqx5/OHI8dt0Ck227g=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIF8xnnx3IF/qlqDOIsfb/SqmbKAZbcwM9RubxOxqqX/
 s5OZEvuKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwETq1Rn+V9VyX977w+Dzw3Vz
 dm3ZflemYM6HReWLn2m9Tb3IKLk3pY3hn/rz3FtWs9+H7IrbpuJitMT4wheuLo6E/86Zyj2fZuc
 zsgIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Commit f42fbd560cd8 ("ASoC: tas2783-sdw: add firmware download status
> check") removed the per-amp channel mask from tas_sdw_hw_params(), on
> the basis that the channel is selected by the SDCA init table from
> ACPI DisCo.

> That only holds when the SmartAmp function is parsed. On the ASUS
> ProArt PX13 (HN7306EA, two TAS2783 on SoundWire link 1) the ACPI
> declares the function type without a DisCo constant, so
> sdca_parse_function() fails, sa_func_data stays NULL and the init
> table is never written. Both amps keep ClusterIndex 0x01 from
> tas2783_init_seq and, with the full playback mask, the right speaker
> is silent.

> Restore the split for that case only: when sa_func_data is NULL, give
> each amp a single channel from its machine-assigned prefix, as before
> f42fbd560cd8. When the function data is present, keep the full mask
> and let the init table select the channel, so platforms that parse
> the table are unchanged.

> +	if (!tas_dev->sa_func_data &&
> +	    substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
> +	    params_channels(params) == 2 && component->name_prefix) {

Does this handle cases like tas2783_2_adr in amd-acp70-acpi-match.c
correctly?  That has four devices on one link.  Though if they're broken
already perhaps we should just apply this and then do any fixes they
need incrementally.

> +		const char *idx_str = strrchr(component->name_prefix, '-');
> +		unsigned long idx;
> +
> +		if (idx_str && !kstrtoul(idx_str + 1, 10, &idx) && idx)
> +			port_config.ch_mask = (idx & 1) ? BIT(0) : BIT(1);

Do we need to update stream_config.ch_count as well?

-- 
Mark Brown <broonie@kernel.org>
