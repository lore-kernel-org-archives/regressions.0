Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656932;
	b=kFZt9So4yW469NICXOBfrbWAVFex5M+YiTVZ95OrypX/CROq+WSn+BtdfjbnDtH8Psz3
	 VABkMm48X3LXflYDl/WnkkifshHZziOaRdfa1RgN+rRd/KyVOqDUdZ9eswK7BUJccx6YO
	 qk3Dk6yNLc7MH4zuTTDa20luu3O8aVLNMa8Q8SJb04OXX4LnzS+2SIOlPq5ah29QDt2i3
	 D/iTSw0bUxYHEE4hEzx/wisnhQ+d7XHNiHPIBYKj7RpFPmNeYLU+Q4JFFbBhExYW5ZXd/
	 JJR4jtlWgjTKpueQ2K19AwEapZNZtjimNwETv1blbXhyCedXgxsyraoYUNSorYT7+yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656932;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hy/Zb3lnm8VHKun5/bwtuRjeikL6tKdhlVrrRGsWSg8=;
	b=gfLcU5SesO6xUlyVXXpj3hj6fSKC4CEpVgpua411lcNOXIV+nHgLKY8AdET2qPbZjPVl
	 kDiAdlNIyfxn3z+uw6b4Dcd+Sv9X7yxBEmh1yqTGbrvquJj03G9RQt0bI9XzXIJnHYAnh
	 EiyKM6WD0vrI5VpbsaEL+xfSYQlFY2oNM4x0HX1+6JN7wAeTeQ6k4OO6hXNEnnVymPB8g
	 yIrjth0mku5K1D886+D51eN4SZKGDCY1EGnB4hPSUnjffLEn5PURYFR5KpRoL1yj2OX4N
	 XmnK5UqzOeutPGTBasst4pHSuqIRFTajXO/Cg7/4d81ZtZEqngW1csuUeneDbelWs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tt/76MCh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C067606A686;
	Mon,  7 Dec 2026 15:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tt/76MCh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE451F0093B;
	Mon,  7 Dec 2026 15:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656932;
	bh=hy/Zb3lnm8VHKun5/bwtuRjeikL6tKdhlVrrRGsWSg8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Tt/76MCh7czSV3U99uH2gBhKRyx9ftjAc03g6FYgY+tyEcYFabt8Jqe6ywb/prf96
	 xE/eoi4dNwztD8t1RlVEeca9nnFtL6J9N97atMQVPDYoF5lNA+zJcL5vz49jO1ZFWE
	 XvllL0uH54KlC04f9J1d0wQZaK32uqnE2ZzPgfKnhXLwFK6hLTI5A1Dz3kFfxS/jPC
	 gY55xWqGfc3vB1Y4Nn//GMQ1/ZwI4DHoMNWT4MbplHYdd8a6rTENTXZ4uFoWe6z2ol
	 xJPNRWNmmXPUyEcvAW2CwIy1w0Dp4J/ngk19MbhN/DlnfbDxLx5qpKbX7MxC4RYTKg
	 vQ6Pi1p+iuViQ==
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
Subject: Re: [PATCH v3] ASoC: tas2783-sdw: restore the stereo split when no
 SDCA function data
From: Mark Brown <broonie@kernel.org>
To: Lee Mann <leepaulmann@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 linux-sound@vger.kernel.org, Baojun Xu <baojun.xu@ti.com>, 
 Shenghao Ding <shenghao-ding@ti.com>, Niranjan H Y <niranjan.hy@ti.com>, 
 Waldemar Hamm <waldemarhamm@gmail.com>, 
 Thorsten Leemhuis <regressions@leemhuis.info>, regressions@lists.linux.dev, 
 Antoine Monnet <antoine@montane.tech>, 
 Andrey Golovko <andrey.golovko@gmail.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, linux-kernel@vger.kernel.org
In-Reply-To: <20261203221826.32755-1-leepaulmann@gmail.com>
References: <20261203221826.32755-1-leepaulmann@gmail.com>
Date: Mon, 07 Dec 2026 15:22:07 +0000
Message-Id: <179665692717.222727.18245024100632105389.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=552; i=broonie@kernel.org;
 h=from:subject:message-id; bh=pNyAwCAu+biySQN+5LHMyetKh5TNMfLnxN2DwPN9LdU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFziucXcv96WjVmtdTGo8k3QzxLXs6S/arct3k2YZT9
 5zyUVCo6yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEZKczMuw6ZpEW/fx3UsHM
 dU/cjNedd97/wEJpS43ELJsnllcms6xm+B+cprX6VCrPsY9PDeNWrt505OqrdbPbDHdUCJ0Kdch
 9GsABAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Commit f42fbd560cd8 ("ASoC: tas2783-sdw: add firmware download status
> check") removed the per-amp channel mask from tas_sdw_hw_params(), on
> the basis that the channel is selected by the SDCA init table from
> ACPI DisCo.

> +	    substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
> +	    params_channels(params) == 2 &&
> +	    snd_soc_substream_to_rtd(substream)->dai_link->num_codecs == 2 &&

This will go wrong if each CODEC has a dedicated SoundWire bus and is
grouped together in software.

-- 
Mark Brown <broonie@kernel.org>
