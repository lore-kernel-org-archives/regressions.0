Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228140;
	b=aq7ZqRUJiKScINwivDpOs7soAu3ZhDr8EHgufKj9R/HcVoaGmjNu3e9CwWV0feRmmPzu
	 Q/iGXQGaNfvn5MnvG/h0ZEPmSVUVHd1K735mV9gC8n1G+978pIrdTc8FmVEAqvzG28zsf
	 8nbVrI3nORDN7r+S+nAm7/g1nSvAWVHgw/UM3n70Vq7le0FsxBjMXtj7pMRpxbFVABQUW
	 zAutecwzE+C10UYit7sZMG+UyMErWAEsG146lnDu8UKKVSRd25dK2E1754HxcuZkHfcTD
	 yvsTRFkx7XkfV7SwCibtqpKGvQ1MIX6O5Jq2vkjgHNu3iKPY7gh5Nsij4qJ6CueRWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228140;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QDA6iHj7Nv2sW1cuqnp28jlgE9whNS6H1NxUYE0rYVw=;
	b=PptOI9pkDYFQCDXHA0A1juv/deumkyvZ/zabOHgxW2m230dQLgHMcFEdjIdcjD4kn4Ar
	 5esXFDB1L2UNQzQWW4huhA3RK75J/c+eCaSb89DaCPMgf/oNr9biMY9YsVsyB8O9+hQPy
	 Huz8+syjGP5sAEdsM5pkw7RW/ScQMsw+df9Pv3ns4WqxUGroh3QuJzZX8j+c4g+Nj5BW4
	 OmP32hh9FIYJlfwHYSMsAg2xchJ+nsUuVtH33vFI6ly3LQE7Dz2MhuDzSTckAdTFtJKqf
	 J0OkXoLjIveAuejcVQeykPbHC+Y/VbhoUjzWQgf0FblWTBQik8xqNk9o0C47Vc40GhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRhtrbju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671CB606A31A
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 19:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRhtrbju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F011F000DC
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 19:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228139;
	bh=QDA6iHj7Nv2sW1cuqnp28jlgE9whNS6H1NxUYE0rYVw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ZRhtrbju0AmCFirzdCUwDpIrorILbQfoiVDHkrocgk/yQ+1/dtcot/OpTeb0qV+vh
	 5GyR2eAyalaxpoWYJ9UHZqef28QJGvEhy/fzHGnwLXq3s+ojYuRg8RcoFli7WJuwXw
	 aB+pgFtVqX85b3LfF9R3LMLaElgMfdzlxq/VLhi6HLWAKAkCYW1Cc6p2/kgVxIrTwY
	 UDljZ9SMm+zHiDJ8/zbT6leHieoJL5O1O1pZ51a5fomSFJgVaWvQ3WoUNCIOWVZP5K
	 MeVDp+IcqUVm2shCvGdkA93otarxFVSZmiwtx7PrVrCTBNGWEfeDYIKaoB44xfJWSc
	 QoMKp3RKnT2kQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 01208F40066;
	Fri, 25 Dec 2026 14:48:58 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 25 Dec 2026 14:48:59 -0500
X-ME-Sender: <xms:qsgua2xU1LUp2HnIzp8vOvwenFl9Ghh313WMR5YrR-3ezrmvsVbj8Q>
    <xme:qsgua9HNX4ZoH-wBduoMawRx5m0boyugDKJTWhKN2fJQpeowOYmOkyaOrIyHrAT4b
    nflxwbGmzrDhLX9Wj4UFE-llmK_G346NsYi0XnGEOiAOV1Px2y2U3I>
X-ME-Proxy-Cause: dmFkZTEYsA2N1ZXRnF4IcoFpCz6gXS0COchAn8n6cHW7LGsK6RVird+zzx3GRatPRklTOH
    XFC5+CzAsZa+3PLQtdwhgePLSK+LLMH0V3+yjdN/9x+cOaCG/hweYXApNVPa0u2l1Q8YXA
    Ieclms2fPrkTRbE3JgyIWgntbT64L+D5mr8CmUb8JDnEbEf/SoWhgrSKDGyiHIW2Lb8S66
    SlFPJCZxmughBYpr489kF+Wjnv8QRG/BvtKwTb6GTUZhwyW/qcD+61WlXyptrKJZE2Elnp
    6aAX6IMXP473ozFC0JEVsvtn/sLmfnXjr8vQX9mirzl0Vpv/r6eklk8mPm83Us88Rz25AF
    GZC5nRtiwXGan/x0xC4XdKP5ByXvMwcHjmWMAvjva1yAsO1AWJZwP0+G3yzbwPk+Gh2t8y
    WB76NGzSSFnxlo0Zk8uP3CTt9/idRlTG5KnRyjEz7XIVJT2MoXkI0RF8KqInx3zCW5okvV
    pEaYqsTzv7qru5Bb67ww/SYYdTmP5W/ManJetpZLEHIJI8PQXGf5hyMQcTU5kg6ScebheG
    GcCwhlpjYKN8DvQ1+JT1q5DQbPNEdI5iFPKxwMYodwiifaLU6lEIXp7PawsGzKGXaFNkSG
    ihMqF5EVU1VQTzAYVYJkd0dk8D1QARvkTzkasLni6IoI4/dXJQsNVGBklhIw
X-ME-Proxy: <xmx:qsgua8IxliZ2F_tOV9SNXXKLU_i780XHNNeOg8jsMWCbCGjcq1_kDg>
    <xmx:qsgua7u6nReKCDxJ5pEJMJAcqEkQ-BGksDmgW_h4U3_aryUltdGPFg>
    <xmx:qsguaxAXzPQbXdj6Zya3u8uA26ElhRZ_-ZP3tZchq1Fip_3847sv9w>
    <xmx:qsgua76xPvs6E46KAXbjIlHSx4EkyW04fUcWFpM4UWAlOQD26IWOzg>
    <xmx:qsguaxDzRS-4s08sGhsKEqpOur-TMwC36k1TcDum35AlDTF_zIpVfdc0>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id CE883780712; Fri, 25 Dec 2026 14:48:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AmTNEB5sg7fV
Date: Fri, 25 Dec 2026 14:48:33 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Salvatore Bonaccorso" <carnil@debian.org>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Avi Weiss" <thnkslprpt@gmail.com>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>,
 "Benjamin Coddington" <bcodding@hammerspace.com>,
 "Steve Dickson" <steved@redhat.com>,
 "Linux kernel -stable discussions" <stable@vger.kernel.org>,
 "Linux kernel regressions" <regressions@lists.linux.dev>,
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <a4d63e3a-1e93-49e5-925f-4a3d7b2cd23c@slotpi15m67>
In-Reply-To: <ayadDbOGggKFTKqj@eldamar.lan>
References: <ayadDbOGggKFTKqj@eldamar.lan>
Subject: Re: [regression] After backport of 702d55edc017 ("SUNRPC: wake poll waiters
 when an empty pipe is unlinked") to at least 6.12.y and earlier:
 "nfsdcld[718]: cld_pipe_read_msg: pipe read failed: Broken pipe" log spam
 when nfsd shutdown
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 19, 2026 at 04:04:45PM +0100, Salvatore Bonaccorso wrote:
> This possibly could be fixed as well in nfs-utils, as per report in
> https://lore.kernel.org/linux-nfs/18b45da6abb51186d62cc0f8fb559fe8fa2bd0d2.1795106790.git.bcodding@hammerspace.com/
> but is at least percieved as regression from the above commit.
>
> Should it be fixed in nfs-utils or is reporting this a regression the
> right thing?

nfs-utils needs the fix, and reporting a kernel regression is also
right. A kernel change made an existing nfs-utils misbehave. I count
that as a kernel regression regardless of where the bug is.

The posting of 702d55edc017 does not mention any daemon that needs the
wakeup. Its only test is epoll_wait() on an empty pipe under QEMU. I
think 702d55edc017 should be reverted in mainline and in the stable
trees that picked it up.

Anna, Trond, would one of you send the revert when you are back? The
spin lasts only while nfsd is stopped, so I don't think the revert
has to happen over the holidays.


-- 
Chuck Lever
