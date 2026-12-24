Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110875;
	b=Oc29cLNhtTNrDbJi3RcQ0YY+aKr2BvicnjjpYKvDAUJmoOoFlFs6fKf2h44iKG3CG4MV
	 X1PI/IOz4acsamt9AHVKFqLyZ83l3p/AWEtEjQpjd7wiqEd3tZrjoYgbqWEEgXKTLg7f9
	 ojfecnFZOmzYLUfpDy4Y5DW2zOpFK9xSl/aEU4PZHS9A+9AryrWNfG61qqEQCL7OgDO6x
	 3izZO2msec0h+l1aEynkac66fJOIYJWTde4wPTx+vTS2imoWiuKdpfYNYkUEjwWJT6wAL
	 87XK8irUxx3Z1pnrqQxqx6hiLHoWM+GqSBgoqHII7gdJR9VNY6lejtTb3ZudNfx+t3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110875;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=smliVHvyVVef7dcjbqOefKul1mwlH0M3Z24L6iBKGFQ=;
	b=3gRuuwbQCUbkevB+3evZcJh12ISxm788nkSABYcGt4B/FGTfnz68Zd6Na7IT55jI/siQ
	 WBOWpUPS3312DzXenRXWDELWdh9yS40jxZb/tleBbC1YHiL+kWiU6XCKBHI4Z1ojuBXut
	 K4Q7bl4swGnJfmwcNZqIlr5tfu7dudHhJ4Cl/FVG4j4xdbHzC8apqtdYPhh+ZEqjE43Od
	 +a48SeDcHAdSZOuHOWP4fV9TGWUQGLNAuODpap6Bez4eYvZOKxZZ8MEM41smfnBkShxul
	 egWwal7cnIAMYo9yE0uTMdnIP/R3zCxlk2fjIbhvmyBSsiVL0gSX4jvB3lCayB8U3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mckelvie.org;
	spf=pass smtp.mailfrom=mckelvie.org;
	dkim=pass header.d=mckelvie.org header.i=@mckelvie.org header.a=rsa-sha256 header.s=fm3 header.b=W0WmfVPp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="ejlvN6//";
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64041606A31A
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 11:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64041606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mckelvie.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mckelvie.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mckelvie.org header.i=@mckelvie.org header.a=rsa-sha256 header.s=fm3 header.b=W0WmfVPp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ejlvN6//
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id AA1587A0134
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 06:14:34 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-01.internal (MEProxy); Thu, 24 Dec 2026 06:14:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mckelvie.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1798110874; x=1798197274; bh=sm
	liVHvyVVef7dcjbqOefKul1mwlH0M3Z24L6iBKGFQ=; b=W0WmfVPpIaQ3SYbIg9
	4XF1gWKgaIPcZ9DnnZ4bNc6Fe4F2hPfrlLfIRSLPIHHmcR283TO0XHHxxddevLAy
	2LIZgZ/0GmRfhe32zIEvai1Gf1EqnNaX+6cdbisIDmRh/uOukXsrTahHIWCVenby
	Fnero3ql4DX5QkkOxeE5xxn/2GUOTNBTErfbU9+9LAEEamRE0OLiDY8/hA9viWtg
	+Tp8CDEAxN0FvuPdy5XR7X5E5vDC9fcAAZff8DHS2lTSbMvVF7NM08KzXrfdA6aH
	bOguhNyThxuxSwxWoGFff1HjACaJJelIqXdPNg1bjtSHO7/10wWewZZzj2TYPUpQ
	pXtw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1798110874; x=1798197274; bh=smliVHvyVVef7dcjbqOefKul1mwl
	H0M3Z24L6iBKGFQ=; b=ejlvN6//5hxz2hdRnfQsRHNq7ioQJW0jddbhguyj+hY5
	kWeS/g/RtmBwHbmpAUzNRw0TlR4NBBsoQnnbrQSQU2L0hKcnOp3EUexhfzGQ7Y/E
	j8VyhujKD+eTFY0LPYOl4ywD8thoGSeSDe4Y0nsBzlhzxI3GwcM+hLe2A6yxFaNF
	nfaVyzqEz4V9TQtKE++5k11IqQU+J1qhE2TyoLEgaPKpk9dKnjqP3evD+eH9+ehO
	e3LgTB7dNV5QpYRGbztEPdONRMbY+Pf+5H6rd5RfhylrsBTo4QPv7w4oLePW1p1z
	TRK+0hFeDA8InsVDPH+9tEQUnBPAOfnlcE2GxWB45w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=mckelvie.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798110874; d=mckelvie.org;
	mf=PHdhbHRAbWNrZWx2aWUub3JnPg==;
	rt=PHJlZ3Jlc3Npb25zQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:W+wSLXGKOj/IU/eqvFuK25tnbkgelp+b+/dDoJ7MpYILyOm
	FHsmXBmDiDULDIlZpz+SnxKLIkHSmB7iVjP6xfxye1BOJZd/rGxxvD2z8YiqWSg/
	/tt3mH9W2j0bqfFfED4svU0iBmdWqzgjAlmWpQtdP1ys4B6AE3zPK2wGg1tZfke7
	OJT6YQ3r8k+2RroI1T2QMcbZK6xtcboS3EL6Zx9GucivFjh7TsaV6Htb42qzYA1L
	D7uKuMWq933qQ5fyIJB8Yxp2Ka4wt03sbka3yBsVVMQ3lPPdfBLRlr8taIFTl8H4
	kQIXxpHCQWJBu1fVwXITK4ZcVVuQQncTAB5LDLw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:eYn1/Z1Xq54YF9S+XfeXilnzA4032KFqk3/CnB1zAYw=:gc6m0uFaUoDGe2UjKvi/f7lK0GUQR+EwkRzi0BR+5vg=;
X-ME-Sender: <xms:mv4sa9_mnWMbBeiKKpvMv3ILTsTRf8hEbZe9xqmgOdQx8O9LOEONKw>
    <xme:mv4sa8h6ylosBSnDxNf4uAqOfPrkHh1qMtoHGk-ODLzknD2Xav4QOIgWrHo0kc6Vu
    sFAObZegqYWZeV1RAYiGj1pDudNXJ9FAU4Fx17M4c_-0ravWxHV-PY>
X-ME-Proxy-Cause: dmFkZTGX/48l+QjXSdDzeAUM/H97sAwzZq9LynrApIEi/+CWKIRNZbE7MMFpn6J94gSwy+
    LEfe+krSY59kurCJ3FP/qtz8YDhE1vjRcmoWQ8Pycylrzf+NRCCUzrrdO3dGw13kybdm98
    TwB1UJ5wGhEVW50vMPpFJoEK8e+FMlGu+PjYXtT3/op0KmkfL1Yy9PO0tMboYI6ZEtk8My
    tF27Jd70TMy1QSrpaSsidAixwbCjs/KNllkaBQgCBAPr4UhXmcFyyYgOn/zRM+6DZrfl04
    chK852Bu8Pm8NFJxbNmSNTmwE0N7d4VhfGTKlHh1PG73hxzoBccn+E7Ipgh1IczdFU28OU
    Ig03gEJrvxJatYqGm3+cAp/TJ7wPdPIxkP721OYEOnUO7GMDueuRKfK2YuXFFNUbibBxrn
    AFRAdiLbIwdIQY/+7w5vp2F6LlXXqfZD/ZMBEf4HTiQw04/HKpmqx8/PbUaYuQv8DchCeO
    lGUmfIBtFWQiKL6cDyf1pFkA/Fs62uQ/eWI6gmWE+FkcijLT/XfsQ3CSjScuPB3Ntt19bV
    vPc2WdwAXB6ZjuMqAkXzPHjtVZt+onCz9HcB8n0cmStMsBqz1Fop7/jZ/f2K/UJli3k2qP
    fWMD81dw3Lqf78TpxYvLODxou0a59OwTe4c0Vo0jD5rJ9H/fGjw9ZfzRJbeQ
X-ME-Proxy: <xmx:mv4sa4RijdqT30KODWnIxG_T3ht8N_X66RXfSwT-mIQrHDqaGXL7Aw>
    <xmx:mv4sa5fL1lVqwtCL5ftheDYhLQD2t8ERaqx9ggUVuz9OVhY8oCWd4A>
    <xmx:mv4sa_qzVXHGY5mMXLugvM0pPCD67NFGysMXNvLp1J0LYZGw2LyHSg>
    <xmx:mv4say-tldug25xvBAHd4-aK-a0BmruoPOdQzgzqW7n6-ZbQ8_XJzg>
    <xmx:mv4sawvD8te3KW5UBCSsdBs2BLrEfIncA4iwtN4jE9QQxuhwKlVXRbXM>
Feedback-ID: i53594642:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id EF639B6006E; Thu, 24 Dec 2026 06:14:33 -0500 (EST)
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
Date: Thu, 24 Dec 2026 03:13:47 -0800
From: "Walter McKelvie" <walt@mckelvie.org>
To: stable@vger.kernel.org
Cc: regressions@lists.linux.dev, linux-wireless@vger.kernel.org,
 "Johannes Berg" <johannes@sipsolutions.net>,
 "Sasha Levin" <sashal@kernel.org>
Message-Id: <b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com>
Subject: [REGRESSION] 6.6.y: mac80211 channel switch fails since 6.6.97
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi,

I encountered a channel switching regression on Linux 6.6.164 while
running the OWD (formerly iwd) integration tests with mac80211_hwsim.

The regression appears to have been introduced in 6.6.97 by

    32d0b58079ed ("wifi: mac80211: chan: chandef is non-NULL for reserved")

which is a backport of upstream commit 9bf7079bc227.

#regzbot introduced: 32d0b58079ed

The test connects a station to a hostapd AP on channel 1 using two
single-channel mac80211_hwsim radios, then requests a channel switch
with

    hostapd_cli -i wln0 chan_switch 50 2417

The kernel accepts the request and reports CH_SWITCH_STARTED on both
interfaces. However, when the countdown expires, both the AP and the
station hit the following warnings:

    WARNING: at net/mac80211/chan.c:92
    ieee80211_vif_use_reserved_switch+0x676/0xaa0 [mac80211]

    WARNING: at net/mac80211/chan.c:1441
    ieee80211_vif_use_reserved_switch+0x678/0xaa0 [mac80211]

The AP and station subsequently report:

    wln0: failed to finalize CSA, disconnecting
    wlan67: failed to use reserved channel context, disconnecting (err=-22)
    wlan67: failed to finalize channel switch, disconnecting

There is also a warning in ieee80211_beacon_update_cntdwn() at
net/mac80211/tx.c:5235 after the AP fails to finalize the switch.

hostapd receives NL80211_CMD_STOP_AP and restarts the AP.

The problem appears to be a missing prerequisite for the backport.
Upstream commit 9bf7079bc227 assumes that the last caller passing NULL
to ieee80211_chanctx_reserved_chandef() has already been removed by
its immediate parent,

    0a44dfc07074 ("wifi: mac80211: simplify non-chanctx drivers")

However, 6.6.y still contains ieee80211_chsw_switch_hwconf(), which
does the following:

    chandef = ieee80211_chanctx_reserved_chandef(local, new_ctx, NULL);
    if (WARN_ON(!chandef))
            return -EINVAL;

Since 32d0b58079ed, ieee80211_chanctx_reserved_chandef() itself begins
with

    if (WARN_ON(!compat))
            return NULL;

Consequently, this path unconditionally fails with -EINVAL before
reaching ieee80211_hw_config().

I confirmed the behavior in an isolated C test using the affected
functions extracted from the corresponding stable kernel sources:

    6.6.96                        success
    6.6.97                        -EINVAL
    6.6.164                       -EINVAL
    6.6.164 reverting 32d0b58079ed success

I also verified that net/mac80211/chan.c is unchanged in 6.6.166.
I have not yet tested the revert in a running kernel.

Would you consider reverting 32d0b58079ed on 6.6.y? Restoring the
previous NULL handling appears sufficient to fix this without
backporting the larger non-chanctx driver refactoring.

The original CI run is available here:

https://github.com/open-wireless-daemon/owd/actions/runs/51515912013/job/159208164048

The affected test is autotests/testChannelSwitch/connection_test.py
at OWD commit 032646e9.

Thanks,
Walt
