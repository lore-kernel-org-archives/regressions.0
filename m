Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992217;
	b=i0tpLBYaG/N1f7+bfQDtGN6UDHUG6PmNvYmQGIhAhPfI0uGso8hzcs+Ezq0GrVgZVTHX
	 ANKSTSPcP6j8SxLrVhuKGcG8K8J37UqkbIDHEqXJAvhpnT8sKUA9mz67LZ73Q8NavuFYc
	 wcIfWIwH4sgJs56pUuXsLArXSuHAHeqpVpfVts6lP7qrx5RqFWEmuYYHHomcFQrHIjSgI
	 vGy7EoTLiqIuEux/vpesjOekblvKXWbjV63hQdhKGt+2CpzdtMuFdZPoNRZufvnMu9ksj
	 tB2wR9JyX1X7sq8pwCYc0EVnPVqD2fbvoK/QmOzgEjTbfMP13q7yFK3sB9vgCnBeYqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992217;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=;
	b=QUvT34uQNtRVPtLJIglJZtaL86MIaCM14SB0/Lvko9K7eIOemFt9vaHfZIYV6HiPTf0O
	 S9VkaN4R6Sf0AueXxHitl/RpORWuHFsBDQ+CH/QVaB8qkqO5l4/WJlQujcpxWeva9kdqY
	 sTJM3wNL5wvpHg7oau7ocs9CtUh3VTPlQyf0iTxalLxuGy2Ul6Qozu6P9NP6FKVfkx/2Q
	 +tLBYPMPVdhcpanUq+u6/2oP2QNozUSGPAgZpuVxX2dE133Iz0oL/QTaiyP4YsG2U7e2+
	 C7O+SJX1MiECjv06vwlpNeUrQj8k7HUGw5PAnJK/Ow119DlvsNPc2/yPRWa5Al3S2GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cbannister.uk;
	spf=pass smtp.mailfrom=cbannister.uk;
	dkim=pass header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=XISPoCjJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=i1N8XCTH;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECFB606A31C
	for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 22:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECFB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=XISPoCjJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=i1N8XCTH
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 50C6814001ED
	for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 17:43:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Sun, 29 Nov 2026 17:43:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cbannister.uk;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1795992216; x=1796078616; bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z
	6nZxN/iCamY=; b=XISPoCjJzPxu8/3XYZAWWYHbxfbpeNYX4wB74TOgpTMOGDvK
	YISWR5ke9GIQUzO1WY/fRYrj5FP3K4lN9KyA8/+ZQd58j1VtTakE3N09ZyY2p9TA
	JY8YLSUV1RFT/nPLMIWuimPJ9YBdVOuxfXEAelP2RKW96UayuEMIX70lM2rkabkJ
	SfFNFdQV8vebHhzZefivIdjJqltJ/rTaiFRJ/izzqBJUmM95C1UCkQETJFyqlNSI
	Bz3zv7tk/R0KjdkewFNLl1XF1NgRBOu9pKVtz/3GYf+GX5UV8Cih5VVIa9lhmpOX
	+vn8v1L05z+hjHwjxocwxweEAHD5rN0oki6W2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795992216; x=
	1796078616; bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=; b=i
	1N8XCTH9kjt/IV3u7DZRM0Mf3E+SY2YaW0T2i+v5+NRMQ1bjZ5bHL25S0uo+ebv6
	9sQyqmybjTOynE6sooAy+V8m47u0dXI6qK+tFlHoRT3rSqZgyBiyqbu743QoVtwX
	8wqQrPTLkiJu7yzz/3HDm2oeFb6vEH3MymNXldqEdNrB45jRZsXNOGPzCyqotwYM
	h/IEMT9tGNGzsfBjc7kqcbsKiH+jQdzIWyvcFnzLuLJKAnVTD8H8KkB/Z301tNvn
	3Y+Q+KwgcCO2GfsThWxteSvPBfUsY/3t9H5FmGLEwXpkhM65fREJ/97l/7z6VmZB
	SdHk1nKn/3TsdNQjuTSlg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cbannister.uk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795992216; d=cbannister.uk;
	mf=PGtlcm5lbEBjYmFubmlzdGVyLnVrPg==;
	rt=PHJlZ3Jlc3Npb25zQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:aV4umJx0be8Ght9husy7sFUwCJawuF7JD3PHOE4a3eZrPRt
	eFlxCzHADmnrPbUaqmj0MT/H0jId0DouxK+7e8ciprypS32lWM+j2BOt7CL+hF0z
	KV9JiAEvLvGt3enj7lIdN1U2pSYWXjL2N6kRop5ppiP/2bQtQqwKlGa90pFajw1+
	9FqHbR+ngK+xv1qZ0vQthzPXlI0VDCEOOZK2YZJaFQabIrv5a5jHCrg7JkQ6kiY5
	z8key2FuBi7c7GqlLlGaP+bJW74kFEdQFuoGRRLNPpkzGh0ZWc6EDFdg2Roq46pj
	JWFcj3xm8eAsTYuIhPZzm4kgfElZBVRIPHUAg8g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iibTA74i2ZI4ePFBIyzEj3JELjGkpoVIa+KfQaGTLpA=:hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=;
X-ME-Sender: <xms:l6oMa8IytAzAP93e4Xs4opY1dMUTuqQ6fpNzR2OfmaWoP5BZxe3k2w>
    <xme:l6oMayJgLi45dEXs0_ac1lrjqhhIg5Ph-iueEiBvCBnB5EgsvsoUUiSIwoh0DKkGj
    n9NhZmM2ndXPJeW8ftC8v8E3Iaz4stvxkenMA9wIjU2Y14-XyD4m8c>
X-ME-Received: <xmr:l6oMa3jjNQMh2-DajZC_jw3DLFgveP6oCYzXR7NUw9k04ggo6S8sgH62RNvv8jKbPC3HLfz2uy166hhbgaeshY_ufOvbu_StUaTW>
X-ME-Proxy-Cause: dmFkZTGUCGWajzTo4kGbqWYEJeDx1WxlDus1eTCyF3Gy47XbFW6CX7r9YUyO6DoEk0v+fz
    Rdd/3hpM9M3lw39EJVV0Hyc6TqR+ZhANfAqtwI6s12wfnm9q+O/sSh7S4BmsWtDsI/c3ox
    OW9/lanKEN2JByk7tHQqIivScNpDbs1umfZVgMDKq6+UE1WtGx4sMojOGfYfuFdd77lamp
    eDzHwGwLIT5y5W6EQuX+3NsSVdeqOYwhzhSNW2QriUY+xk84untPMI5wKmfqVoCTf8Codv
    y4O6BS6AU+wsFNk4VJK9s8Er1R41xfndmPrCW05ogRu9cMLugU4xVnFTUczNdEE7yItBZQ
    6kcQQElZkShmcUMHMKy5XxGo+VyKpYAgRtZtXKSLKl7WhUeeUCr4DZqqk/p7LphoSVR30N
    sQUyHzTFacHhagn6i3ngK/QmuIhLT1F/EyAggfYJFtWdslC5acCOYIBUBQ8hR8gmmNwBj4
    yx+5T6qlqr9lmTLwgeMSBFZiYHzknZVFCoyb3FlMsvaHBL0k2BkhkQZz9hUjAPDqze1Pey
    Gb1jvKLecaI9PGLI6ji7FkGJRCCTdZ6vGs6Wc1lpe5TqTWfmRNQZoiBm/mcGBQY6nNQPBx
    mc0hhrkw3SNPdwrHx4hk2BQWrJDxNdkeJjomyF+ePX7o6nZhmVHLSYLiLwyQ
X-ME-Proxy: <xmx:l6oMa8O6YU1pKWwBXx4RCy4PBtijKDEIa1Io71xZkTiYE27-D7v28Q>
    <xmx:l6oMayp5po9_7cEhLb_XTOJIzmeXkVMcD5J66z6GeE7coDlgSX-whQ>
    <xmx:l6oMa-7Y7TuB6ZGMi-Qm_YHlyfzyHUgvG6Miej07bbdQMio_hsJXGA>
    <xmx:l6oMawh14YsSVZPfRsfz3YS1rfAIponopTgSp_V7YCriKw4T0LlGcw>
    <xmx:mKoMa-IpYsdCgJJCl10v3WECHyr4A2XbM3_97zoeHjJhlb2Bps5L55rK>
Feedback-ID: ic4a04a9c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 17:43:34 -0500 (EST)
From: Chris Bannister <kernel@cbannister.uk>
To: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	netdev@vger.kernel.org
Cc: regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [REGRESSION] rtnetlink: RTM_GETLINK reply can be queued after a newer RTM_NEWLINK since v7.2
Date: Sun, 29 Nov 2026 22:43:19 +0000
Message-ID: <20261129224320.2666418-1-kernel@cbannister.uk>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129214529.4059732-1-kernel@cbannister.uk>
References: <20261129214529.4059732-1-kernel@cbannister.uk>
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
Content-Transfer-Encoding: 8bit

A fix series for this has been posted:
https://lore.kernel.org/all/20261129223628.2167924-1-kernel@cbannister.uk/

#regzbot monitor: https://lore.kernel.org/all/20261129223628.2167924-1-kernel@cbannister.uk/
