Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992350;
	b=xinxQHuJs66zKu+BUFWkvZ1s1Dbvnz8mz3NZyVGIwbDSMV+HJaQcYCp5KuYhwtX1Mzep
	 eLxO0MLffqIrJ8b9lJHf7vR2XnBTkk3/HhKOslabKUx7GZNF3YKa4TRQXoYfmMyoaoIjp
	 zXaEyWOeaTUnLPHvYIhsAAwu1q5H8htjQu/rzkOd8AKEs2ICDDmg3nhH+zOFKgowfs1wI
	 hXEYCa0qtBVZpOEtunr9Xk4mU1/qmkEpHaM8pOd+QkT3WKqpzZ13LaRFxV8WwC+dsYcc4
	 CCllvxIqAjXopw+XgY/EgR3ZpZQz3pfCO4fed05PEql8FxHJGQXM+RneaMxR5cSAoPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992350;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=;
	b=rKDzllxqYpjGdJ7GGHHiCpoXEPCR4n5qCilkPRAIOHAZuqcLW2u6gSV0ZpjcF5Jw6QnW
	 elgB6KRYxf7xWmc3a6AcHxHAcTIlWENnnowHWsBnSWw94ip3h9SLaO08YIFdrSo2OoZB0
	 e4EtgCoCsagfSqVmulIctfPsDHgri0N9oYHKEb2QKyRBzzcMF8ZXXKoCClPztT1iMm6bd
	 zZSltZj92WMokazZX3CWI/IuphuZ4mGr+Qq1oGYIfQTkyb8PRNK8TzyAi2oq3pW+ITEAl
	 En5LK/4oZWEHxsk7T3KQIR4ZO/uZRkS8J6u0NrOaoPovqw0snbv8rZGAQA2svLHIUIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cbannister.uk;
	spf=pass smtp.mailfrom=cbannister.uk;
	dkim=pass header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=PVxNTEGh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=vtPsnaf5;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B8B606A329
	for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 22:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B8B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=PVxNTEGh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=vtPsnaf5
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 3CC7AEC09D4
	for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 17:45:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 29 Nov 2026 17:45:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cbannister.uk;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1795992348; x=1796078748; bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z
	6nZxN/iCamY=; b=PVxNTEGhS0KP1ZxMuVV2r9ffiaH2ubZ5ArzvZ4y4asAEReRh
	tueep4+xjUzX5/sED5Vo3oIF1POohG+gaZNMu4bzdXVHoJ/xbZGwFQsxb4PRN14F
	/5wo9t3XwwloW428PCUSQRPNzk69KQlGNMFoVUxSVIrQzYSr6ivgd6eBU6+K6pyk
	WsJ8ZMVRTVDBGwe3K8eAmhmIfe+Vvk6YCbTCV84ySP9uUswj8yeEG++FNW5CAqgf
	1XB8eaGXHe20wTlktRJf9yky2IOoLyMsl/GrK9pWQ6khUjQ4pcIVMOX/bW/eRWgY
	98N9WnsAM95raSW+X8wOPi1J3dgmyxljUF9HrA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795992348; x=
	1796078748; bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=; b=v
	tPsnaf5CcRDYz87Z0qPDpP7f6gzd2V1KM+wu4SyM22uGK5h/cHS3P+PAqHHq3Fl1
	su161Z3cGdA6H2i02ogv0RfYvI9du0glR7KkGfd0viqy5AJ4WjqeKjyNOp6JQZ5g
	+sT72xW7H1DEqISKSdDCXHvYLFTg87mWrU7HNiEEgC1Cci+sn0cqp6frwQwuL7U7
	tt34hBhDkx4Eqifhfg74evB6e0dftY2Q1S5lisrQJ0OxvSVrxGWuQTTDPLCFdvjD
	RB2hEt+coXcAKFEGCViimIlPfcAExbdoZEWijuOkigZTLbLL11gHCtB1fnFCug5M
	sH25LTdMMuXuvo+U6mPfg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cbannister.uk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795992348; d=cbannister.uk;
	mf=PGtlcm5lbEBjYmFubmlzdGVyLnVrPg==;
	rt=PHJlZ3Jlc3Npb25zQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:o0nEzypOj71FCE3WMKJQyDqj/Gh7tP7cuVZGjZbjvqU0m5a
	8v0r5haw2DJu3mKHomA1PFrPxWkvwcbSR+pKGcKjmQrxlX5w71D2xj4vNB1zby7o
	cQ2OQ/WUUXjQW/yrQMZlceMszrJC2HTlQar6qiNBGgVNDEuSbWhJxunDl6+a+Lvz
	skpgSxpmc63NUSA9PLWwrPsP1ZykkjUCNkL9dcmAyYyIBpnh+yBmQV0E0Cugp9Cj
	3/7d5NAMRkMKVQ0p6lmPDYmBwdcgRTaqICyhWb2SZHZgj/RkkEesVBESLVJusky5
	uyItj33PN0bE0dQZ/juXFSb9hH/Oqp/5Wqpektw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FRE99Wo6C+UA70jHakRvlzk1DMXxGpnLmUuY0WYqg24=:hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=;
X-ME-Sender: <xms:HKsMaxcLjsgYCEAhVgQDhwL0kX-3SR6tHqowG8JhLGOflManCGw7fw>
    <xme:HKsMa1PapwYX_5jWoDoW21NA9F49l0PHsw2Hy6q8cRqYpWfcm74thDOQagmoT7Mhh
    S1__SY7TTmrcDY8KrM-RMZPqWp-6ygmVsEffPNYZ2p8tpsR-7nQ0eI>
X-ME-Received: <xmr:HKsMa1Xw4nVdwM7-MOmzq9iYWY4kewpvxK4_ow_OhXKCBRmGemNzmRAJ8gU6F-l7K63RnkgxvRJ6I625LvqJpA9zASz39v3VWf6M>
X-ME-Proxy-Cause: dmFkZTFs6OEPUt66G5W6Wrdi9x+HnKhXmNgcDQ3z/Yv9cwj4jqgILH8qygRvtK3Zqvhyz+
    L93eJt9NpellJ93jA84wCT1zrEoIAjsxe0mwMOOtnbyzEGcgMGe/eBHPL35uVSx1AyCQ8t
    FzDEe1vAi53Xr5FkbnI92z7FwmxM5Pkqa8BFXdLpi4/CHYcNEpvmYf21UdqmdjVJuxYcmw
    2tPlMynAq+S3MUBrlbnnM9hdfXQPWWUDNkHFN/zyd+44KvVgNoUFw76haIJ34ugbqfuLSi
    ayCPaDSIEHkm7+cegs+y12zpnvoz1RIlG6IgrQv3DMrD03h5uY9OPpeuTcoa5tnUy+ckIu
    46uZLb6fx8B/n/qFQqRhnQfK7+4u5uAIx0T5s4LCcZDKFdAlEdIeP8h4p4spJhgobto/z1
    rX1HU1mKOJYmq+ZvxvAKQB0iiZ5hZ5l2A5C/48AU6rhlRuoOH5VXxQj9Q8XsEhdIFuoZzO
    i3ap+cCUIH6lv/x+Me1V0/E7KzobmvUSbsGnDKgUhRpZO3i2X64hJt0vcyMKFLkAB+n3vL
    Amz1Y1Wy+OrCOLQZWBKLCyn25v3VvqfR0rbloEpu82Dq5PI8mRiCsL1o7NWFApnvaMz8c+
    kUe3YlQhHW1e+QmT7JlopKn1078vtvxeELLFUlBH4Fs1jOFW4DcLpG+qSMtA
X-ME-Proxy: <xmx:HKsMa9zCWhx5mKpArHSLYCtqDvsAv_7atqnNtH8mr-2zJPVvZvgMSA>
    <xmx:HKsMa89hAZJtTTDNcv5XSBEu9NGLZknjo5Gjyf2rhT9PivchrnxBoQ>
    <xmx:HKsMay8lw3c3a0fuheTMvIwaO2Fc0X90NnEu1GdTThD_juYbG4zCBQ>
    <xmx:HKsMa7VSIVLLgUwgzGCxHHCYUqn5esQJy-PgDCbJ4iueZFxX6XPc4A>
    <xmx:HKsMa2gfrn_4xarvP-r-sWfqEByS-9uRtlDM12oWxLCCRD5tvqcshi-C>
Feedback-ID: ic4a04a9c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 17:45:47 -0500 (EST)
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
Subject: Re: [REGRESSION] rtnetlink: a full RTM_GETLINK racing a netns move can return the device's data from its new netns since v7.2
Date: Sun, 29 Nov 2026 22:45:33 +0000
Message-ID: <20261129224534.2755122-1-kernel@cbannister.uk>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129215752.251291-1-kernel@cbannister.uk>
References: <20261129215752.251291-1-kernel@cbannister.uk>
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
