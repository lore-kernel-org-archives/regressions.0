Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756054;
	b=AOXUd3ja0PTAX8TH0uaQN90ZQoMZeNh3Gznaznf2KMlXoqWfARtloWE/p8k58u62suyD
	 XKMquMTnYuwtkvMJFgh++jSxHV4e+RO7eihEuQomqjunMVuNE7v2vtxsRKpDMg+xiGun4
	 wufIsRmNhSi5Bt/PYrNmwXltNXdbV+sLgAlOzt7pZ4mLaC/ZohIZf5t/j+SuByKZ7mKzY
	 9sZOnFv34PQ6InxzdSDiDTivNDBfOM7tjWboYPXEJbyWwL4RzKjSji/RGQCO/tNe755ff
	 295Y54sU2qSgVLIKZP2Ks7K6F3+XU3aIcyOPQJgIa82UPxeRHXXbyl9/LAmd3zDrzTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756054;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:Subject:In-Reply-To:References;
	bh=BGIUxDgN+5TWxiAPQZDz5T+v+NbSv7izD7GHsbS4owk=;
	b=2aB/OVqZA3gsZXSlTocB11n/27KdWSweGB8T2Jwh4B+RTNFN/6rH5iZZv/Cj3c7pQWTb
	 6RGt4jAfeiNxq02sj9lvZ+rOI5cv9S6Z2KmN5y7Sbl1vldKk4cGkj7X6KhVeVuDWV7cYo
	 GAtfogYByO8XNFHvSbkL0Q0P/vLn2YbIuQNjBn0/4EZQjrH6Aw9DTfZ+VHBkUmke58g0W
	 K91IPZbfcuXSTHyEycf98HlwUGgjLM0nzbuikPJEJZN1mgCM18e2mGWRkisHDJxYVulPT
	 cpHFsOWp8Fdurgn0yCJGxzmH44gcGNVjBxYpoIYwvSVbhVHnaCKpL/6UaYHB7GvBDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=martontoth.dev;
	spf=pass smtp.mailfrom=martontoth.dev;
	dkim=pass header.d=martontoth.dev header.i=@martontoth.dev header.a=rsa-sha256 header.s=fm3 header.b=bvIfePTQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p1H+68sf;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B944606A330
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 18:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B944606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=martontoth.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=martontoth.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=martontoth.dev header.i=@martontoth.dev header.a=rsa-sha256 header.s=fm3 header.b=bvIfePTQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p1H+68sf
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A43F27A02B6
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 13:54:13 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 13:54:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=martontoth.dev;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1796756052; x=1796842452; bh=BGIUxDgN+5TWxiAPQZDz5T+v+NbSv7iz
	D7GHsbS4owk=; b=bvIfePTQePvG8ILojTRdT8waxkmj5gw7X4CFk17NWo/kGSjU
	VZpGoQ11VRSuMj6oTDGpCsmmYjG5VDsR3CUVfdefJQtWDHiMtOch3CjelfvbOSGF
	LGl7nKV+X7FfTfH5SuEiF6R+9jVYj34Bcdpemn1l5VWJ9rYJ0KcaZNi4WKTjJrr/
	4Om5Sd7pEAOwbIi/6t18B8mZ3u++6hzCfrDqMKu8boUHFY5MijlHnHsWslrzB3Hd
	daXQJxr/kXhW9xcyZpwb8wCshZ2wNXJHhk16inHLNmcJd4M7IhYyy2xLTvl2SEFb
	yFwgQx0EiyiaxIGXFQErlifFYErjCdQ4GeoHaQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796756052; x=
	1796842452; bh=BGIUxDgN+5TWxiAPQZDz5T+v+NbSv7izD7GHsbS4owk=; b=p
	1H+68sf3LaXQitUx3RBKH1AEkx60wBWygORmXvfhzCvBb5Zo0bLAUafEkxNMtYvl
	Is9toRKOCJuGMga5gCvDNHSeemCkKug71YvffTqTQj9Ib+iB9r1CKT7ARj34pVHE
	abycRbIEWolXzdL0ckmMw9LVb76SwzAWFOYlD884cEe4jOvcHpj4f5SpKhGttB0B
	vqy9iwDBIZu1DvrNlNhKRhPHBECoyEwEoLZeX/O9gFwwUOHK7Ht7jGJZDFrJIc1U
	Yxr0r9Jft3T1aUK0s4UK1uQsediwLhX4MBnCRVuyd8Pzlz3ajGbXd5h7B+wsDx4U
	cE0YHYmBsw97Wtl9wf2eA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=martontoth.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796756052; d=martontoth.dev;
	mf=PG1hcnRvbkBtYXJ0b250b3RoLmRldj4=;
	rt=PHJlZ3Jlc3Npb25zQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:KEQcywv4y54DkhBPORl3cBVw0UHwv+NIwI4fixrA8ZLmODL
	XSH0fSYvkbrW4GRjaAdYLQ4RFwC5vBsP8Zqjj6QyshFsjmn2v8A5e2NdUrxWCz0w
	utMeoSIEDhph/BG+GjAOrEO+y65O5ytsuSkc2KAkGwVCaErAooHHRE7nMYZo+g9T
	c4aUPjXO/3zjOY0opA4F+m1r01dOLqZC6iXz726Pltu5Iw9UpT1VUnicQst7xVjL
	OgX6LgYEewvQAopwakHZ8bH+M8Rvc7zWlei/30jCOJ6N6npsfc8rjQTeEkg/S30o
	bveQMk+2DlV91c36qsoKGy27NkiSkh1+JG3L6cg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BDuwTw/1pGgrrn8B/rHjQdLhTO5Q0kJQu62BkTcF8z4=:jf7ruOVj34MbMPXXC2KEVmLdFIGxymRJsd9Cgl4Ensg=;
X-ME-Sender: <xms:U1IYa5G5xg9ogegOIWT2GjTm0GSri-wfQK5J4dgNXbroh6p9_gFjgA>
    <xme:U1IYaxZKdkLWYwUvJ5AEPKf_B7VWLfz8F3erKg5LsnayGU63ailjvo-pVY9QVcUe7
    234z5L-ZlXAQaCM0T9UuFmA4rpJkxE8dQZlwq41od1zMCYM64wbNrA>
X-ME-Received: <xmr:U1IYa1wnU0-OGumB2juqni52ery7XEvcyHlTiu1ySLiPRu4FkJVMz2ZSMrzPjfl7PZjr-fsSRoqzCGGYEhUpWQRTAjBbLZaKFg>
X-ME-Proxy-Cause: dmFkZTG1wT+hVJrIB8xAsCIZZwRzkcXnPmpAmB45PeE3+Iq/ty3Pl0/PQPf3Ln+RWdkBKM
    crByOBuPYdC91OmAKTv7FYYVWpnrX2ZneIIZTVjalBunpPY+aSQrTbtGG8hzZJBjFmrJAX
    iFYujVZUFbYGBG3gY0Kfiwfqn0d97Kag8YZZRynsyyPOb3SNbpY2n/1arscXC8EEmmXCmq
    z9zkLUnFoJNhqWpuTJwWbERqDiGKznfBLfG8Ygbe1Pjh+iWkHllGr1yBOdDqGTvyuv97dR
    7Cl7zgrE8ZBJn70bnUwIClYCqH496pNf8O/aXbWygPAA0npHsOaO0RdgQEuLHkwHdAOaYu
    JPm7y3Rtjs5WerWBh02WT5KKRJRPx1GOXehLxWQTQj/GBdrWIWalcRcYuljFbujQHeMcH8
    iRJDK2IqZlFYzR8wfI6R3R7gka1WWre18Xpr/BrxlZIFqMAe2vmo+1yAE+k0yyB4YVBWbg
    0wWTNkEuE24236RFuTTdgx+cgvPVRIvlG+5oLyD/tvSJ9+89SDsSlcaaSYTq58Fg/I0Pgz
    nWWbWhCbc9kLekVculUNsCW2tkOla0W/oITZDiTw4qbKsDmLqIuKyzCh8vR88b5BiDklEZ
    bkAyBPQFLAe29+jx/BDfvl5VRjiAbgjOkKYJNwM05S3e1aCUKhm8D1ii3VEg
X-ME-Proxy: <xmx:U1IYa7ThlmXfSt2d9nR31zHWF1JX7djP6DBQqIG4O8MchT1XP5Al8A>
    <xmx:U1IYa6I6to2EuGe46tcEQeDbtoYkOKubvrvN7Glm7KMWYzj9YcD3Ng>
    <xmx:U1IYa6WTDlvBLV7vAzF4smJG5L00yzlHM2rDP5qAuhhgbu-Xw9C_sQ>
    <xmx:U1IYa2TdcZlenAJptncfL3hoj15OzWVVyzX4WpBuH_J5BVWhwgyWvw>
    <xmx:VFIYazAn9kU7qCEQZCedPQTYgI-WZ0LLgxtXzZeOTPjXVlhEYoihj4M2>
Feedback-ID: i07814980:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 13:54:10 -0500 (EST)
From: Marton Toth <marton@martontoth.dev>
Date: Tue, 08 Dec 2026 19:52:45 +0100
Message-ID: <1796755965.e9e408db17dc@martontoth.dev>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
    Greg KH <gregkh@linuxfoundation.org>,
    luiz.von.dentz@intel.com, sashal@kernel.org,
    stable@vger.kernel.org, patches@lists.linux.dev,
    linux-bluetooth@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path
In-Reply-To: <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
References: <20261125143828.554045091@linuxfoundation.org> <axFfOf7RbS51mN8S@x1.ze-it.at> <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>

On 12/5/2026, Zijun Hu wrote:
> This change sets [Input|Output]_Transport_Unit_Size to 0, as required
> by BT Core Spec since at least v4.1.
> Only BT firmware uses these values, but we don't know how.
>
> 1. Does the headset software include this change?
> 2. Do other headsets have the same issue?
> 3. Are there any additional logs, such as kernel/btmon/journal logs?

Hi,

I see the same regression on a second Intel controller, and have a
btmon trace that shows where it fails.

Controller: Intel Wireless-AC 3168 Bluetooth (USB 8087:0aa7)
  hci0: Legacy ROM 2.x revision 5.0 build 25 week 20 2015
  hci0: Intel Bluetooth firmware file: intel/ibt-hw-37.8.10-fw-22.50.19.14.f.bseq
  hci0: Intel BT fw patch 0x43 completed & activated
Headset:  Sony WH-1000XM5
Software: Arch Linux, bluez 5.88, pipewire 1.6.12, wireplumber 0.5.19

Kernel 7.3.6: HFP works (mSBC calls lasting hours).
Kernel 7.3.7: HFP fails with both mSBC and CVSD; A2DP is fine. PipeWire
logs "Failure in Bluetooth audio transport", same as Thomas reported.

To your questions 1 and 2: the headset is not involved. The local
controller rejects HCI_Enhanced_Setup_Synchronous_Connection in its
Command Status, before anything is sent over the air:

< HCI Command: Enhanced Setup Syn.. (0x01|0x003d) plen 59  #382 [hci0] 1.728987
        Handle: 256
        Transmit bandwidth: 8000
        Receive bandwidth: 8000
        Transmit Coding Format:
          Codec: Transparent (0x03)
        Receive Coding Format:
          Codec: Transparent (0x03)
        Transmit Codec Frame Size: 60
        Receive Codec Frame Size: 60
        Input Coding Format:
          Codec: Transparent (0x03)
        Output Coding Format:
          Codec: Transparent (0x03)
        Input Coded Data Size: 16
        Output Coded Data Size: 16
        Input PCM Data Format: 2's complement
        Output PCM Data Format: 2's complement
        Input PCM Sample Payload MSB Position: 0
        Output PCM Sample Payload MSB Position: 0
        Input Data Path: HCI
        Output Data Path: HCI
        Input Transport Unit Size: 0
        Output Transport Unit Size: 0
        Max latency: 13
        Packet type: 0x0380
          3-EV3 may not be used
          2-EV5 may not be used
          3-EV5 may not be used
        Retransmission effort: Optimize for link quality (0x02)
> HCI Event: Command Status (0x0f) plen 4                  #383 [hci0] 1.729700
      Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1 #382 (0.713 msec)
        Status: Invalid HCI Command Parameters (0x12)

The retry (#386) is rejected the same way. Transport_Unit_Size is the
only field 3efdadae3a25 changes, so this older Intel firmware refuses 0
there regardless of what the spec says. A spec-compliant default still
needs a fallback for these controllers, e.g. a quirk or retrying with
the previous values on 0x12. Otherwise this should be reverted, since
it breaks HFP on existing hardware in stable and LTS kernels.

I can send the full btmon capture and test patches on this hardware.

#regzbot introduced: 3efdadae3a252b14ca1f62b16e31a9aa7c5d30cf

Thanks,
Marton Toth

