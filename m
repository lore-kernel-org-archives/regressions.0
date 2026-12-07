Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663362;
	b=XFZGwArVz57WNx4JSZxdl05RdLyvy02ZX6y8rT7hIStfttIWl6IX225fS9k7Bs8KwGcM
	 JROnPxuHo3mXX++fwL7N9gBns7mQ9HPpxss0O0yBudSZk5hh0t9c6gRLTjW3R5RahKZxQ
	 co9zCz1p8oUABab1m/oI9q8GllCsK+0P7aZJCgAcppI3ybJ1/Ww6T2zHP0PHdhELCjTFQ
	 zM4WlG8u+yFc9uJeBTbDfdM6JqzTo6HFw4xu1M4EP5tWdyFmnXqVlA7wBqH1hWUilJB9/
	 KhxQX6xR9RNDA74uZ6MNbfF9T/qeGMCx9N+obVhMnIVEGEPDKFfE7zh98cYO0Dg9jjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663362;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HLlF8r4Snasr7sUsefiRmvePDr2wTVImYfsoBZyGaq4=;
	b=BlmQwDqcb6iV4mdEU9IsezhRmM3lWjkjcv/k8rVkXGEZ0nqEGcDqEC12Obh8ccUafnI0
	 J0i/DywFHcbNQ46Zgy8zOJMvEQGGu6tR9Zy+G5ilWBnFUeTs9MaJOyFwyKd+jDg8ggL6F
	 DAFY15EwVpXI0X3j3iNcXwMRgr1q7WPvVL8P3viD82/40SBFISwGk8Q6RmpZG+e/uAhK6
	 VSYM4kalzgNQ3SqWwMx63jpw/qwl3U9lN8emBgBe5vAZvteLJGJCGwgm9fDA7fRqk7iZf
	 w6tyGz8IWOtRobjckFEjjHMBqglEoJ71Qm+J87tTE/80HGgXGYTeVuP1TnFblQW1UsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/im5HYK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92F3606A31D;
	Mon,  7 Dec 2026 17:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/im5HYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34CA21F0093B;
	Mon,  7 Dec 2026 17:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663361;
	bh=HLlF8r4Snasr7sUsefiRmvePDr2wTVImYfsoBZyGaq4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=G/im5HYKvCbH5Zr6zCAKh0upC0CmHrl/C6SSNJt9wEQ4gXpZF2iMewE2dcK/Oj9Sa
	 I+VaVt8l2ZHDhZF+NXKZanwC/bs1D9BDAF3aaTCLiy9Ebq5M2Eh376ddbOT6BEg+PA
	 vohjfBDrcO9ja1YQxc82s4fJ2nu6BIQTEcG9nHI1GQiQcv/RuiDTJiezC/IdQ/KKvI
	 Utf147ITmw1ELYpEIOANp5+7DXyvZC4qLsCryD3hU9E6MELQRvQjB3+yGOBGVXXtH+
	 iXLseNX+aQc+kIrD08zyt3Vr3ar189o6nlt66OVRRXhqGthAvI64Naj+z1jvmKa9yl
	 zqBtEYTR9xEwQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 Lee Mann <leepaulmann@gmail.com>
Cc: Baojun Xu <baojun.xu@ti.com>, Shenghao Ding <shenghao-ding@ti.com>, 
 Niranjan H Y <niranjan.hy@ti.com>, Waldemar Hamm <waldemarhamm@gmail.com>, 
 Thorsten Leemhuis <regressions@leemhuis.info>, regressions@lists.linux.dev, 
 Antoine Monnet <antoine@montane.tech>, 
 Andrey Golovko <andrey.golovko@gmail.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, linux-kernel@vger.kernel.org
In-Reply-To: <20261203221826.32755-1-leepaulmann@gmail.com>
References: <20261203221826.32755-1-leepaulmann@gmail.com>
Subject: Re: [PATCH v3] ASoC: tas2783-sdw: restore the stereo split when no
 SDCA function data
Message-Id: <179665822814.222727.7558352039745699204.b4-ty@b4>
Date: Mon, 07 Dec 2026 15:43:48 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1154; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EXwW3M3reLgJipHJiPwkXMEkjIZoqD/h2Qjzp1/XfFE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFXtiWbYjfLrotmfPlfB61zOCr209ZHooI7bG7bJtfe
 tBYecabjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExEJ4jhf9h5QQ29tMtSOhv7
 l/ZGud56fSuM78mnhVaeXW5OKzdwGTMydOjzeGi7rju1pHXmhDIfh4x5K2u7lzUt2vUl8hfvGq8
 cZgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 22:18:26 +0000, Lee Mann wrote:
> ASoC: tas2783-sdw: restore the stereo split when no SDCA function data

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: tas2783-sdw: restore the stereo split when no SDCA function data
      https://git.kernel.org/broonie/sound/c/5310547c148b

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

