Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.25.134.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932045;
	b=A9GQDPgFoDNr6KL5w3yV/zGVx2ex1BZ4iBXS/EkpIvyEFsBU8O6n6E8i5JkAEceBxQ3x
	 us0IpRWbyMUqdgGUV3pCQsmuMVA+6z9m1W5pei6JEWR8HQsWW7HUBYP14P8kMVFwEp339
	 5vuYeihWlhQJaBFFcW8hNoeSWBqNCCjYJy8vzX99xKmoVpoe5fvgGneI945I9gnEqd/VJ
	 zGODhuf9kWiRUEPwh+vo5iM8feZITroccJ6B1su0AgzllzjA4yxC0Z9YbH7Tp1j2qu26S
	 UpSZ6LFDdKFpNuJlBLDwDW/udizTFSvs2SOMMRbozSl9zA3ah5UDHFkXeFu0UEYsYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932045;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TOI-EXPURGATEID:X-TOI-MSGID:
	 DKIM-Signature;
	bh=0cZZha5sLHZwiMD8WRx7MgC99/53sNZ4NmZ76dx5YHc=;
	b=bU5Fn8jMV5lgS59w8M+ZXiM37XyAOSmYhameb2G0y9EcpD8VHK4WOe+tCJ+/4fHlQMV8
	 smgHZX7+mpyvQBVEzMBaGcBQzo099FaokRgRNdQxecZwsz16nvuqW/9u7hSAvvyYyBTdd
	 F2U+8dTqo4vBhchVdz3Z6KKcIOdN3li0xuk3CUZzAm++jevnP4YRdkO/XGhi9ySxT5U6Q
	 +q1nrKErhG8KXK7xYWifm5jXHPQviNcpCooA2/j22t2GxKArMbMt2YD7RmsOL80SRi0Af
	 hQGF+04gn8MXIdpOwGnjiufyTVzohmros3RSogOPKzVWPjle0PgZgA6qfTmhT4nVSOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t-online.de;
	spf=pass smtp.mailfrom=t-online.de;
	dkim=pass header.d=t-online.de header.i=kessmeier@t-online.de header.a=rsa-sha256 header.s=20260216 header.b=X9Hhqskf;
	arc=none smtp.remote-ip=194.25.134.19
Received: from mailout06.t-online.de (mailout06.t-online.de [194.25.134.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B22606A31A
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 19:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=t-online.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t-online.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t-online.de header.i=kessmeier@t-online.de header.a=rsa-sha256 header.s=20260216 header.b=X9Hhqskf
Received: from fwd70.aul.t-online.de (fwd70.aul.t-online.de [10.223.144.96])
	by mailout06.t-online.de (Postfix) with SMTP id CC51B110D;
	Thu, 10 Dec 2026 20:47:14 +0100 (CET)
Received: from [127.0.0.1] ([78.54.96.237]) by fwd70.t-online.de
	with (TLSv1.3:TLS_AES_256_GCM_SHA384 encrypted)
	esmtp id 1xbk6i-32JTYf0; Thu, 10 Dec 2026 20:47:13 +0100
From: kessmeier@t-online.de
To: Zijun Hu <zijun.hu@oss.qualcomm.com>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, regressions@lists.linux.dev, Marton Toth <marton@martontoth.dev>
Subject: Intel 8265 (8087:0a2b) also affected by 3efdadae3a25 (Transport_Unit_Size = 0)
In-Reply-To: <1796755965.e9e408db17dc@martontoth.dev>
References: <1796755965.e9e408db17dc@martontoth.dev>
Message-ID: <8ae088be-b298-4f6a-8919-ccf81ffe06aa@t-online.de>
Date: Thu, 10 Dec 2026 20:46:48 +0100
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
Content-Transfer-Encoding: 7bit
X-TOI-EXPURGATEID: 150726::1796932033-F5FF8A2A-B8A716FD/0/0 CLEAN NORMAL
X-TOI-MSGID: 006e4c41-d8b9-4ece-b043-085f26a68e30
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t-online.de;
	s=20260216; t=1796932034; i=kessmeier@t-online.de;
	bh=0cZZha5sLHZwiMD8WRx7MgC99/53sNZ4NmZ76dx5YHc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=X9HhqskfNIhvSJJIQsQx3Bc/VmVTOsJZkP1S2nAhaprXEzbYUaubQROhNzLIRIDJm
	 sc1kLLl9UAvARx2zhFHQR+bdmgNt3rY9eOBRWU6zWME2gu8zvjf7GwD/VhKz57Gc53
	 NlnOQATcX/OxyKLTN+GS53nvpxgcpsv+AIa+LyYAKV3ALVxHGwsKA5c84Z0enWnMmr
	 DaXO32iDu15lXgEc/RdmPjPvQihqOJOmubXE7zJdvJYchMqbhUv/uWVVTWhfb2Eqne
	 upbvV49FSontTH5Q6HV3gIF8Y43tqFPV/7fb8xLK8Jdm0CcATgRYzJBpZ7zFa5EMpA
	 y/+q7pweV+wug==

Hi,

one more affected controller: Intel 8265 (8087:0a2b, hw_variant 0x0c
WsP, firmware build 19 week 44 2021) in a ThinkPad T470s, kernel
7.3.8-arch1. 6.18.67 carries the same backport of 3efdadae3a25
("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data
path").

HCI_Enhanced_Setup_Synchronous_Connection with data path HCI and
Transport_Unit_Size = 0 is rejected with "Invalid HCI Command
Parameters (0x12)", for transparent/mSBC (T2) and for CVSD (S3).
HFP has no audio.

I sent the command by hand over a raw HCI socket on the same ACL link,
changing one field at a time:

- exact kernel parameters (TU size 0): 0x12, mSBC and CVSD
- same with TU size 1, 8 or 16: accepted, Synchronous Connection
  Complete success (eSCO, air mode 2 and 3)
- other packet type or coded data size, TU size still 0: 0x12
- legacy HCI_Setup_Synchronous_Connection: accepted, eSCO up

So this controller needs a non-zero Transport_Unit_Size even for the
HCI data path. A revert, or a quirk that keeps the old values for
Intel controllers, would fix it.

btmon traces available on request.

Regards,
Jens
