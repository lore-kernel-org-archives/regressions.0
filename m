Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991802;
	b=VPqGGzAhfXkGQ9sqABabokgEpyNfFoUwN9aExrn3WL+M6rh0G8fgUFuiebnlTlGnPigA
	 nAAxvkgwR+mG710GNSb6GNkpnm/BCs9Xvezn3peM+metaC644XGT2/fTcZKZcEMz1PBhl
	 2z82y4H9LGGg0FM5Zjs9pehOYAOkut5wmaYckR95giIkd2ojCtQCkCBiJkLQgnuozYJd8
	 l7H7ooPKx+I6oAuWUhbO4veNyXIjw57287PqWztHwi2N5BgolstAeb+e0USstZbx4hOgs
	 ssQ1AjFB08RxxDoU48xYNOKClW3UNQTPeMs+/vXNn7T++sE9K6aNtHnRkNodaNMK10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991802;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qj8dhSF9Qd/QoV2avVmtqyt0sk2gleWc6V91YNfSdtc=;
	b=0dEkzf9QSuk65fgDdhMluwUtcFVqUb57pYge553ZNzz+kqeUZjMNl++ygRJ98rUxru8w
	 zx3Qbzf7mNkGHG5qHvDZmSe2qwNPkpFQx2k2XmjDxtF0xTR61Vp4i0TLKtGNCVwUaOtQZ
	 On8Tzm+MWorTmXfITgjmdS/EJTpEQoOWG7xBHQlXJc3LtAs27y1vDQHsHCBPbOYvFsL8/
	 YgQyafkuES0fh88ekuMN007/gSFytBTvd3/qpvib1Z0yKmA3X5v6Up8WpmLPucBVShjSg
	 T7aAx4egUykRn04RdKc/ctPD7Ic/d5gaM2k9AxbowNg8uW9ZTLumJU0ZopJG0MLBAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cbannister.uk;
	spf=pass smtp.mailfrom=cbannister.uk;
	dkim=pass header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=GClABYiz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=eu1MQ8pl;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8336D606A327
	for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 22:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8336D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=GClABYiz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=eu1MQ8pl
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id A70D4EC09AB
	for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 17:36:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Sun, 29 Nov 2026 17:36:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cbannister.uk;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1795991800; x=1796078200; bh=qj8dhSF9Qd
	/QoV2avVmtqyt0sk2gleWc6V91YNfSdtc=; b=GClABYizgSwl4kvUbPIXcLHiHs
	VgSzhz+SKls5UTtX5cT5oKyQc3G/T3dmJx9HLPFjm2L+XBop+4lUB2xc57syTcPp
	6tFLn9Ts+Wx0irxiF+Y/0Yo9LaMI13rvlDvQo3ZM71bx81AT5qE0dZ6iuSmznnd+
	WWkHMZ+X/p8nwemKJksTAbBGThwyoyyDtH6OgJW2BVg5vMCAExh+VKLTB24Sh2PN
	AmI2yuVxrf1O14MhaNldU2zEY65iO/f6QF3y0QMQtn6Zr6SLec+GsjwY8ul30tAR
	CbBa8xu5hP+smFd1jWZ+SSC7WsLHzfGkGBEvyYuD3tg+krOjCKBQ3qFyNIhQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795991800; x=1796078200; bh=qj8dhSF9Qd/QoV2avVmtqyt0sk2gleWc6V9
	1YNfSdtc=; b=eu1MQ8plE1K901rNPsFJKrmPjpykppsniOCdKMrpT44rUBTsd8y
	mQDiad+9e9eRR3pECKSff35bnHtRiwimZaEJkRXxFFfT4tS1uoqHxtSyZAZC9k+8
	bjGXr5+sXooY/u22T1HrHlcAQsIz+ukuBEMuHJVYnXApGLl6Vh6ypMs55XzslyQP
	Jm4qxSCNB1IOjN6DnaB3TR6b9r9JlA9veVkqBVzxM98yfW5vVNJlM4tbKSKpI24K
	AwFflvCVK6OAgWqzGhqxCWiVJq7ciZsU53TVoi/vzaFWTn0naxPwu+PJW24aK3GC
	KB8rV96NtNR2WGHOATT0rCxsq/9216xFEQg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cbannister.uk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795991800; d=cbannister.uk;
	mf=PGtlcm5lbEBjYmFubmlzdGVyLnVrPg==;
	rt=PHJlZ3Jlc3Npb25zQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:BN59+YrufuXjuFLf/a8ZhuHJx3o4VeJAIXlq+6EfrtElfBk
	+S7R5VcgeteOcYAuAUOuTHQSbe69UBdoqLw6f3MXrj+9JWS+4m7QTWhx3pHNfJZ1
	Hapk7mQljsEqe4sBAYjY74UhAyIxJKxwsO/WwrIQfiJuQWDLVlEnzx2co+mZGv6T
	TjXCDl402Nc4yTXQ8OkuEnyoaj+8u6oc3eG+wGnmca3aM/q+XwL/tAfO7+EfFNg8
	YYfZJYM23IvY1XBopIyRFI4KqyIm/w3C533PkvnWJJ+b1+Zs7sygCElaRRyE1Pty
	MV6dRdIJswqb0f9nTRD8wiRLc14pmDQWsvxSbiw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:E5yoAsI8Cwd6mr7xLPh2/ozp7ibn5I9vGzs9mIJp11A=:tuXPFvgmoPMhB6Mg/1kRd9SnL8rVC1pA6RO9i8RRynI=;
X-ME-Sender: <xms:-KgMazQySAMaGGkRQq1DnvSBN32OM64zkHyvMFpgeKCNwBzxN2vjgw>
    <xme:-KgMa7KWMvVo_A_CVln4WixCitB2Z0xJZeDKy4A3W2eUDjtlXlm8R0n62SHV_YBkR
    W4L6TuN_1gWVmayg6lsF2C5F4RfWhBfiyAo5YYJAH82yOc1Yfy1Uxx6>
X-ME-Received: <xmr:-KgMa1E39p7Fv6eg4F4HYHTStykDAxgf-elTyoj-amy-8rYVYJ7cmqpIIvAtQ8l4WRT61UFliD7-0ezzf5E9Hr7QpJJ39o7WiRtC>
X-ME-Proxy-Cause: dmFkZTFp8+U4ZPNXtVo4/XFRY73kihlQyRSGo6RHccqTXw3cW8Coe2i2vOsgn4nQtZT47R
    y/RKSx2OsoPcuqTEWuyT1c0/8qv5IRz3mHMDXzPftHxE6BosenyFYF/SS/B8lmZSmVapNd
    bm7PrSk8z/oxZDqkse9iJTV9nVDQGjgcEGVTp87JsQMGtIfbl8gaYuVVAUEgFzW1dIih8d
    3f5j+KNvhV8SLDBT+O8lbCACk5pUnZLd9toXqq6t1bbzwajs9A3ikLJWmrRob897Qh/2Aj
    UNRlGtsI3/Ot0aaqYsFNXZXJz2M8h8qpBwENau/VbCyOT8NDdUIHVh7dUzeQhVItKgI1BE
    I0t5Tik7Vm5gqJOXy6yjhUhYW2r6NiRgdq8+WDkGW8k2rLNHUDb3za2FQxTWGIgS2+urWH
    07bUXfw4Edt5CNJyZQJ8vAREslmWvh8pd6fyP0ACXAd32CoIg2KN9dcYQMQeeSQ2bCOv0P
    iVbt5D9x6xVCFvaWRXL73S8wBGOo0ZbLmf2ZYPq2cF0cXoJdKLLYDPiDAEtnqgzHe3TPxz
    D5UMUEWQj0kheRPDu8K6yxMvjIrCuU5ub/vF2KaMljA8fBAy4usSXkdDpZBMkwaSDJ9dkk
    BxB9ymDUiUuvq2sPS0vhOEZZWjgwxzkwhD3yNm9nwMDHAmGMd5rQ+y82sY2A
X-ME-Proxy: <xmx:-KgMaw3zoYbnos5ViVYIURApnN3RqsXbU_EaTqzo7dSlOtGx1jhdQQ>
    <xmx:-KgMa1I1OMJDBvtgKDAs8yXK8U5l4kxsFqXPexkLcwNN8U-c0uG4EQ>
    <xmx:-KgMa92rGIMMHUVMGtP8SnBs_EVQhaTpuBsR_76PYTFiev1YAY1dSQ>
    <xmx:-KgMaxmek4vxhgganSv_lBhZf7Qlhyj2nf5n0fXAPUrzc7kd5Hvstw>
    <xmx:-KgMa7PQH1T3VdK176tkJBvGJdw7xvgsyXkXDsjW-M-hoMj92pIrNEfJ>
Feedback-ID: ic4a04a9c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 17:36:39 -0500 (EST)
From: Chris Bannister <kernel@cbannister.uk>
To: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	netdev@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/3] rtnetlink: build full rtnl_getlink() replies in one RTNL section again
Date: Sun, 29 Nov 2026 22:36:25 +0000
Message-ID: <20261129223628.2167924-1-kernel@cbannister.uk>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Since commit e896e5c0734b ("rtnetlink: do not acquire RTNL in
rtnl_getlink() with RTEXT_FILTER_NAME_ONLY"), an RTM_GETLINK request
that still needs RTNL looks the device up before taking RTNL and sends
the reply after releasing it. Both gaps are reproduced on unmodified
kernels:

- A reply can be queued after a link notification built from newer
  state on the same socket. systemd-networkd applies such a reply as
  the current state, which is consistent with the VM boots where this
  was found: they lost carrier just after gaining it and got no DHCP
  lease. Reported in
  https://lore.kernel.org/all/20261129214529.4059732-1-kernel@cbannister.uk/.

- A request by ifindex that races a move of the device to another
  netns can be answered with the device's data from its new netns.
  Reported in https://lore.kernel.org/all/20261129215752.251291-1-kernel@cbannister.uk/.

1/3 looks the device up under RTNL again for requests that need RTNL.
2/3 sends the reply before releasing RTNL. 3/3 adds a deterministic
selftest for the netns case, which fails on that commit and on
v7.4-rc4 and passes with 1/3 and 2/3.
There is no deterministic selftest for the ordering. A single-patch
version of 1/3 and 2/3 is available if preferred.

One point on 3/3 needs a maintainer's judgement. The test holds RTNL
by making the copy_to_user() in SIOCGIFCONF fault on a userfaultfd
page, so it rests on dev_ifconf() copying out under RTNL. I cannot
judge whether a test that depends on that detail is acceptable; if it
is not, 1/3 and 2/3 stand without it.

Each patch states how its bug was found and how the fix was tested.
In short, on v7.4-rc4 against v7.4-rc4 with this series, with the
same config, host and binaries: the ordering reproducer nlrace.c [1]
saw 8 to 20 inversions in each of five 60-second runs, against none;
the netns reproducer counted 47 foreign replies in 20,000 iterations,
against none; and a lockdep, PROVE_RCU and KASAN build of the series
ran the reproducers with no report. The only modified kernels cited
here were diagnostic v7.3.6 builds with an inserted delay, used to
confirm the effect on systemd-networkd boots.

AI assistance: the investigation, the reproducers, the fix, the
selftest, the commit messages and this cover letter were produced by
AI tools directed by me: Claude Opus 5.5, Claude Fable 5.2 and Claude
Sonnet 5.5 (Anthropic), and OpenAI gpt-6.2-sol and gpt-6.2-astra via
Codex. Claude Fable 5.2 designed the fix and the selftest, and
gpt-6.2-astra reviewed the fix.

I personally reproduced both regressions on a bare-metal machine,
reviewed nlrace.c and the fix patches, read the selftest without
running it, and read rtnl_getlink() and __dev_change_net_namespace().

[1] https://github.com/zariel/linux-rtnetlink-getlink-regressions/blob/main/nlrace/c/nlrace.c

Chris Bannister

Chris Bannister (3):
  rtnetlink: look the device up under RTNL in full rtnl_getlink()
    requests
  rtnetlink: queue the rtnl_getlink() reply before releasing RTNL
  selftests: net: test that RTM_GETLINK answers from the target netns

 net/core/rtnetlink.c                       |  73 +++--
 tools/testing/selftests/net/.gitignore     |   1 +
 tools/testing/selftests/net/Makefile       |   2 +
 tools/testing/selftests/net/config         |   1 +
 tools/testing/selftests/net/rtnl_getlink.c | 356 +++++++++++++++++++++
 5 files changed, 405 insertions(+), 28 deletions(-)
 create mode 100644 tools/testing/selftests/net/rtnl_getlink.c


base-commit: fad0d57b12f6979bc0127f0a4f704c6d7177ca78
-- 
2.56.0

