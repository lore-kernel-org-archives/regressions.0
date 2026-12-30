Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666182;
	b=uYlTXL1XDhXJZmm3kYhxrkopGhwgUnBG6Wb26XUlTxGeXMXP6sVsPdXu2GQhPV0+/HwP
	 2zEIJyZLn82yxliuBKbDtzDiQIqeATqh2a2tuyAVJSPvi1IiSj1zShqBW36DpN9+950AR
	 pTZmKn9Mpd4matwS/45vvpL5K7oxZWkyWZ8beBFt3RnGq2kVd/XrdvmtexEopheYCJk1h
	 nvUCZsqYCznj57EUe8T0aSXrtUeXZCfmxJRubJ1Ur758dLRN8BPpySLG+6zbMVp/GlbV9
	 hU1EiRTOZalFORGus1cl3pkDYHN9Lwobrn5/BMTv/49Vs/pSlvJwfP2IK4z+jfPjSKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KaCXc3FCjGjj7RecwNdKlL8XSBjEp9+lsglI/ptFLeg=;
	b=vY7NNSmekf3gIgMwwokS5hurs/hIPkSw3NO4H8EAVEKw/7VklBVZCru2yxv+vc07d09x
	 WWozcbxSb2NURGOXsOpyKuurXq+Ca1GK9gT7dzmEb0GGu6MWI5TvUBuU2CCjuCVQTXdQV
	 FXWCQIIs/PyapR3HYzioi/nI9l6A9dhctabGWGA11+eoWeZURZNXTfA7fTJ5llneQzQES
	 ub8Oy2rQcjN0asnMvxuijRpswxbYnMwm93SxuhI8NMcojDQdHTNvzcdg2cFh75WXS/omy
	 dtPcIOfaKmqdSa/OYpPG56hPs8TsSKA1jyp6KTZ9jkQ7MP2JapJEaPlKp4cWV7WygIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQhjOGDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957EB606A31F
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 21:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQhjOGDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E611F000DA;
	Wed, 30 Dec 2026 21:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666182;
	bh=KaCXc3FCjGjj7RecwNdKlL8XSBjEp9+lsglI/ptFLeg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gQhjOGDahCIftpk5V+IuZAnY9FaftnvKFuO57wSW26kFoq7VG49G063szyWcWQkY+
	 unHqyDiP6USzRyCmec2V4O3LLOnL8FOyzV2ePSZe73LDnjyIYeSMXtqP0vt24lBlU5
	 7YtzOR3/qIRMlNfe6jfhRjR4NxOsICcNYTDv9vuRMlLZ+BffycsOU7BwgGbTL7kS7Q
	 lAasCp5T1v1TLMg05epQ2vu+V+H85bSicCpRkQokkf+4c5Pi4LBtZWnlltqxaRR6fI
	 IlMwJ9BazVlLq8TPJ2Lza64q0gRwxl1EADOYJk5J3G1cb8JhCTCJOBBM78WtGP1hX3
	 7hqHqJOxhlOQw==
Date: Wed, 30 Dec 2026 14:29:40 -0700
From: Keith Busch <kbusch@kernel.org>
To: Laurence Oberman <loberman@redhat.com>
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, regressions@lists.linux.dev
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
Message-ID: <azV3xCW3bXCo47jd@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
 <azU994KxLUY8pdgr@kbusch-mbp>
 <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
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
In-Reply-To: <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>

On Wed, Dec 30, 2026 at 03:59:04PM -0500, Laurence Oberman wrote:
> On Wed, 2026-12-30 at 10:23 -0700, Keith Busch wrote:
> Not using the last block sounds like a good approach to me, and better
> than adding an ID for each drive.

Yeah, I underestimated the affected devices, so your previous suggestion
really was the better option. I've got a couple of idea testing right
now, I'll post something soon.
