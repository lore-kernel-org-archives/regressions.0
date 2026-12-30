Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652392;
	b=Z5j0ixUv8NUxJrsMsTDPkHD6QZlvDvu6mbj5KfagetfpXwf4fmfVi7NZYkLmmYiSrufu
	 maL9VE/0rd7qB+UN0HuIqnSD1n+l+BibPdBkb5R7rzB1xTMMAgrlutA9eKiuJIqbbpf+6
	 q/9vAn4QMj8EuxNzihRXJ1FUh3oMoafqmO/jqVYIqSS4P0kQCnrcMFnILMePEZ0pVZa+2
	 kcqcNa9SfuNXvNhxgxkFN7TZ186fTjxCaZU1CCHjVkHdCQeaxL4JJU2cjaa9N3i070Oym
	 kSQsIZsFlCA7NwS/YPvcGCfAlRc+uPr44m35az9or6+cZveAzR+Lj9hYvntTo3PZ/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652392;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XUjyyqVMwe1PFzlE0FabLNCqipafkhgup2Yg9gUvCA0=;
	b=bMzyabGHx2qlEACa1vyRo0JN9v5t0l7VWMNQP9kfTZnf97kHjXI9l1Cf8lpSj0KJjClA
	 P/teqgZrq6LQtpjnwM55/zh78WzFmh2kDEzG4lq2rQ1dr6/2B4W4F2gmGXT9hGCscC3O8
	 C5GqdIWwJzoE/8sRCTf93SyoqKB+xZVRjw+T0uEx14v3XsV7DGcRsRQI2LKQZMuYcH93y
	 AY30RuOix4JSuoZTsx2AnyTn216c7Eac2aIklqiKGxdSWk1RC6jNHlg7PA+oBUdfKBGMm
	 XI14UjARyeFqIz+J+xFJK5+QZYbBZ/S6W74MBAJQZebc6uCpyZ6RDf5MPpi9U8Es3GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojUp+GBL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A84606A697;
	Wed, 30 Dec 2026 17:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojUp+GBL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DA911F000C2;
	Wed, 30 Dec 2026 17:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652392;
	bh=XUjyyqVMwe1PFzlE0FabLNCqipafkhgup2Yg9gUvCA0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ojUp+GBLVHXqhpELJdEJRgl9kD/MAAfCtiP2TPDzI1DRes+yTSHx6lbYpju7uH5VH
	 ryEdVV8jY9TyT6z7h5mKCkRxGlDmfHL9bpYrj8cJTUET1vqww+T0Nu0gvZ07xQqVhx
	 xb2UghVIVaZ08f0D8dMu53zPmveVAAwNcf5fXPhV7BUofGtTUaDr732rBQjNysTLb1
	 xR7pO0dPAVJEwDBRyq6TpURU9S/EGeTI9PyaI4hs1hZyfKz5gSTz/VXFVzR1Kg49YS
	 mMMfdpysYtQ7EOHN7dMIDNGTGBI4jTXduukLsRegGcq3gXguqz54zdZ9DdWc3+6gLF
	 7S9flzIyHoh9A==
Date: Wed, 30 Dec 2026 11:39:51 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: regressions@lists.linux.dev, Mike Rapoport <rppt@kernel.org>,
	linux-kernel@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Chen Pei <cp0613@linux.alibaba.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-mm@kvack.org,
	Pasha Tatashin <tatashin@kernel.org>
Subject: Re: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot
 memory range
Message-ID: <179865238866.4194206.1482172358576838861.robh@kernel.org>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
 <20261229150506.1644-3-kazuruuni@gmail.com>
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
In-Reply-To: <20261229150506.1644-3-kazuruuni@gmail.com>


On Tue, 29 Dec 2026 17:05:05 +0200, Seke Kazuru wrote:
> early_init_dt_check_kho() returns before kho_populate() when
> "linux,kho-bootmem" is missing, so the compatible string is never
> checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
> arm64, a kexec from v7.3 then boots as if from a cold boot, and the
> preserved state is lost without a message.
> 
> Print a warning when "linux,kho-fdt" is present and
> "linux,kho-bootmem" is not.
> 
> Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
> ---
>  drivers/of/fdt.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

