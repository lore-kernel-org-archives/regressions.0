Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473554;
	b=Lz0rGXPkSp+WDbAxOTv/+2dusPQyvgKsFxbt3Hx1IEbSa2AHVvHaOXDhr/xd1izm0I2u
	 HkrfCPtdqyWe7SKCMQQ7xCpLjAU/lQk1w34WbpNFA/3dI2IRk/1L/RRzbQULjIePJwCs0
	 /W7U44EXMAJl0kKFO2AFb2XTmZRfa0wujcW8/BEmosPvpQE1mrZ3KeFFaYsX4+P43oMQt
	 rvt8wNLjRXqfPFBjEDnlxk2DZdSRgRsOP6D9bTV0O0T5N8+T7BlKgBWVrAJYc9jA2YDJx
	 x/ELMtrtR+8MK2wkG/NmrUXXWrpCB8nZoOOXEVMc0UnaEz3uFmy3ODQDT5JY6zTigFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473554;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TEOa1xZb3fbwOQ+5H3t85oE3s3A+l3veuf4Kx2pnWUQ=;
	b=RrhuKipfjlhUE7ReBCgecgusaSfAH7RBxSoWtXsadS6T+vZ952VR7JbFfI4g13mVWO+4
	 DHmFHST/flX64OREK8U4gpnxyRWaQjDiRf2eYmjsD7Cw4KmZGTOZBzJNAFu2xA0+gd4k0
	 PPkLbwdxb1ehaoAjjE0nmKvnKnIre4bYvTzie9Qjgkhll+2yy/sbCVerVRoGG3Zd6HUdq
	 90Y5HiDYNbwzfkL4Z3s/734zZcj5G6LMreZZSDTOqauR93OMPWBGZE4qoSzJK8/hoZB2V
	 G3O3/1fJhoO9Akz8btuREBzCcDEgUDqyvJls8D9hZp2866cTzhdqe8iTtV0En1w4LKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhMPSjNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B761E606A31F
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 15:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhMPSjNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6CB1F000D9;
	Mon, 28 Dec 2026 15:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473554;
	bh=TEOa1xZb3fbwOQ+5H3t85oE3s3A+l3veuf4Kx2pnWUQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NhMPSjNM1R3XMpCIr7pFnLY4i2iCYlY8vDxTfOP/FQIRgGFbnZc0X0xgbR6AFKMNS
	 sBlg6843U5Qmo6inhuvqb08xXJJUCaWY/YPnVsMgd0ctRLTpl0gtDwyqi6/j28vDSp
	 vWRckH5PCnYFRxKFzTk6BsUfffkAGqzoy9+LUq9n3KMR6593acze8KQJuZY68U/2cW
	 2779rIjZTYhb2sVM2s9NMYvpYwUX7w4rAd8qjRLrwQxLuaXC5b+sWlz9LkwazrtUSV
	 lxUUbtChdlCWtOSgYzVbvzPAupuAciSbrWpJpWiqYDH8ydQTYVQSRmQFT/SV7eQugB
	 YC6jnxaKXs9hg==
Date: Mon, 28 Dec 2026 08:59:12 -0700
From: Keith Busch <kbusch@kernel.org>
To: Laurence Oberman <loberman@redhat.com>
Cc: Peter Jung <ptr1337@cachyos.org>,
	"M. G." <matthias.g104@googlemail.com>,
	linux-nvme@lists.infradead.org, Christoph Hellwig <hch@lst.de>,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade
 G5 (2646:502a) since 7.4
Message-ID: <azKHUPuxkPwG0A8J@kbusch-mbp>
References: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
 <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
 <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>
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
In-Reply-To: <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>

On Sun, Dec 27, 2026 at 04:00:50PM -0500, Laurence Oberman wrote:
> This looks like the same problem to me, and I agree with Peter that we
> should consider 512 byte alignment for everyone.

I think the vendor should fix their protocol non-compliance issues
instead. It's just not right for makers to keep getting this wrong, and
the 2M limit will just hit the same problem with the larger pool as you
pointed out.

In the meantime, we can add quirk entries as needed. I don't think we
should penalize devices that did this correctly by doubling the memory
pool allocations.
