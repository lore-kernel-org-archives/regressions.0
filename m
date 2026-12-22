Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932433;
	b=BaJbJO4emXDg309SxAyi+uUT7qprMXEYM71lPW5HgiIN80VMxE3QiDtb1wfkT/Pq8CpQ
	 9n0gwvmaiAisd0MNP905Fgo/TI8x603v0599KnMBu/rcEniEODJfATTtBW0XNNGqiq2yH
	 fQTmoo1ySvo2NxtdFJuSMtEFsNumRaxGc5LcCU9+uRhmw4H0s49WqAACD2/22rrf6jTxM
	 XNSAqZUpGn+9ftDMyTbQ4i3GALRmvRjH74LJMfQib0pgjeyR22ivS+8wiK84ZxXzpJWT6
	 YoQWLoXfZUgctdwyIS8NLOTGdxcM+d1QqpCOkMQkc3o1dZNq/gTqhvRzVUIt1jeYzXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Rspamd-Server:X-NC-CID;
	bh=YzUhZSCTmw+3W2W8JkZ9Vb3CKkfYjvMIWBwo3zk55gU=;
	b=YOynKUpleSpyBfuQkz96a1NdphCKKA8fNGWiLVfcSox2PeBBTRUXEMvEefVft/aodEmX
	 vkNF8v9NQMUnef2Ln63y885gXpGOsLwT2K4QQjZHP1ClutTyPEWpRBajCmWBToqN9RXop
	 YfTlx8WySRZHofRaKHqXZcO40PWSHMXmoqiHbq6BE6EojBiUxoLDc9fImgpjcwEiUjb6S
	 HQBEiVrq2YQ6Ozdimd6v3qxkKw8AGuFX8YSIyIrY1BwwDjjhIun4yRwWCBzVsdN3jiKLU
	 si9h545DXv9D0OgwIugcqkl0qlscFLShDx5hT7QLo6KvmtSFxMfQbgjAuQS4N/mBxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="i/7jB99C";
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55077606A333
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 09:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55077606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=i/7jB99C
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jtqqT6HyWz49Vj;
	Tue, 22 Dec 2026 10:40:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797932421;
	bh=wR0YU1aEBYGdZi7IMX2uAs2BQ/liT8S4tWx2GYsBmWk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=i/7jB99C/iPDtwD2gqov19KVrOTR8HXLzCEeqz6oXFBDvI9xaQ6HTEZ8WHo3CY5AB
	 Ae3vGidCo4PY74RuZXK2Uuj+YV9fbArDx6LGJipOuElCBCl9SSdN3HFAQch7V9YJhG
	 DGcAoZmhFbo6YtHJulA7Zj57aXdN9Z5/UbnoEHaXJIAtNeBv6A417yYUO7tAteKcpc
	 Xm/6yeukVASH76aaQKrVytT667BZckJRTae8cIbqZqP6k4KTdgPKpgNsWgbLPzO4Q+
	 QPkrkerJWRnK6hu2p1ZYybBCXik9bFbiBFq/FRgq6uLfn1U+bSc1RwoCuImRl26Jop
	 T8LiWrzNymrhQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jtqqT5X1rz49RL;
	Tue, 22 Dec 2026 10:40:21 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jtqqW3K6Pz8sZw;
	Tue, 22 Dec 2026 10:40:23 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 1A79F5FA4D;
	Tue, 22 Dec 2026 10:40:22 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <78d5290b-531c-4267-aa45-61590c8b3d9b@leemhuis.info>
Date: Tue, 22 Dec 2026 10:40:21 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with
 linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: "linux-mediatek@lists.infradead.org"
 <linux-mediatek@lists.infradead.org>,
 "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "nbd@nbd.name" <nbd@nbd.name>,
 Cristian Pacheco <cristianpacheco@fastmail.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Cristian <cristianpacheco@protonmail.com>,
 "lorenzo@kernel.org" <lorenzo@kernel.org>,
 "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>,
 "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>,
 "sean.wang@mediatek.com" <sean.wang@mediatek.com>
References: 
 <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
 <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
 <92810cdd-200d-4a93-874d-a3fb227617d5@app.fastmail.com>
 <2359851e-c153-4ac0-bc1c-94cddf2cb1a2@leemhuis.info>
 <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
 <3a2bf455-835d-4537-9c4c-85b628a27c6d@leemhuis.info>
 <09dcd97c-cce2-4dc9-a176-098bfebbb48a@amd.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <09dcd97c-cce2-4dc9-a176-098bfebbb48a@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179793242269.2398493.17084904525562578298@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: 1A79F5FA4D
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd-worker-8402
X-NC-CID: i7Ct66Qbbs9MTX/0ri2u1BSAva5rPQxOTkvM7CdKgHx9zHH/e04=

On 14.12.26 14:41, Mario Limonciello wrote:
> On 12/14/26 04:39, Thorsten Leemhuis wrote:
>> On 12/4/26 15:22, Mario Limonciello wrote:
>>> On 12/4/26 01:40, Thorsten Leemhuis wrote:
>>>> On 12/2/26 21:46, Cristian Pacheco wrote:
>>>>> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
>>>>> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with
>>>>> linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
>>>>> On 12/2/26 11:34, Thorsten Leemhuis wrote:
>>>>>> Thx for the report. In case there is no reply here soon, please
>>>>>> report
>>>>>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>>>> for a revert while describing the problem, as this from what I should
>>>>>> not happen, as explained in
>>>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>>> Thanks, Thorsten. Issues appear to be disabled on that project: there
>>>>> is no Issues entry, and /-/issues/new returns 404 even when logged in.
>>>> Ohh, that must have changed recently, as I think the path I outlined
>>>> worked a few months ago for two other reverts (or I'm confused).
>>>    I accepted pull requests from the robot from
>>> Mediatek requested firmware changes.
>>>
>>> If a revert is needed and Mediatek agrees; send a PR with a revert.
>>
>> Well, a week went by and Mediatek afaics didn't even react from what I
>> see in this thread and the recent comment from Cristian in the following
>> draft with a revert (or am I missing something?):
>> https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1448
>>
>> What now? Wait longer? Or revert to enforce our rules?
> 
> Has anyone figured out why 6.18.y is OK and 7.3 isn't?

Does that matter? If Linux' rules wrt to regressions apply for
Linux-firmware as well, then users should be free to update one without
changing the other without breaking anything.

At least afaics. Or am I missing something? Or do we have different rules?

> I would think there is some related driver work to understand this means.
> 
> I have no problem reverrting firmware in linux-firmware but we really
> need the vendor's permission.

If we don't have different rules, that the linux-firmware maintainers
should not have to wait for the vendors permissions. Of course it would
be nice to have that (especially as a revert always bears the risk or
introducing other regressions), but given that now another week went by
without any reaction from the vendor (or was there one I missed?) is
unfortunate.

Ciao, Thorsten

>  They might prefer to have a firmware> binary change.
> > A) An ack on a mailing list is totally fine.
> B) A message on the revert MR.
> 
> Just something we can link to.
> 
>>
>>
>>>>> Two updates:
>>>>>
>>>>> 1. Culprit commit in linux-firmware
>>>>>
>>>>>      Last good: 3c11e660d3a8 ("linux-firmware: update firmware for
>>>>> MT7925
>>>>>      WiFi device"), versions 20260813113015a / 20260813113118, in tag
>>>>>      20261019.
>>>>>
>>>>>      First bad: 5a3f625f2e9d ("linux-firmware: update firmware for
>>>>> MT7925
>>>>>      WiFi device"), versions 20261016232915a / 20261016233029, first
>>>>>      shipped in tag 20261124.
>>>>>
>>>>>      The versions match exactly what the driver logs in the good
>>>>> and bad
>>>>>      cases.
>>>>>
>>>>> 2. The newer firmware in main (15110556531b, versions
>>>>> 20261126112940a /
>>>>>      20261126113102, merged 2026-12-01, not tagged yet) is still
>>>>> broken.
>>>>>
>>>>>      Tested on 7.3.6-arch1-2 by placing both files in /lib/firmware/
>>>>> updates
>>>>>      (the driver logged Build Time 20261126112940a / 20261126113102):
>>>>>
>>>>>      6 GHz, 6375 MHz, 160 MHz, signal -34 dBm:
>>>>>        tx packets 33 / tx retries 196 / tx failed 14
>>>>>        tx bitrate alternates between 6.0 and 216.1 MBit/s (EHT-MCS 2
>>>>> NSS 1)
>>>>>        no DHCP lease
>>>>>      5 GHz, 5785 MHz, signal -31 dBm:
>>>>>        tx bitrate 103.2 MBit/s 40MHz EHT-MCS 4 EHT-NSS 1
>>>>>        tx packets 27 / tx retries 85 / tx failed 0
>>>>>
>>>>>      The 5 GHz rate is slightly better than with 5a3f625f, but 6
>>>>> GHz is
>>>>>      still unusable.
>>>>>
>>>>>      For comparison, same kernel and AP with 3c11e660:
>>>>>        6 GHz: 2882.3 MBit/s 160MHz EHT-MCS 13 NSS 2, 222 tx / 12
>>>>> retries / 0 failed
>>>>>
>>>>> JB, Sean, Ryder, Shayne: could you please revert 5a3f625f in
>>>>> linux-firmware until a firmware that works with current mainline is
>>>>> available? Alternatively, let me know if there is a driver change for
>>>>> 7.3.x that the new firmware needs. I am happy to test patches or new
>>>>> firmware builds.
>>>>>
>>>>> Thanks,
>>>>> Cristian Pacheco
>>>>>
>>>>>
>>>>> On Wed, Dec 2, 2026, at 4:34 AM, Thorsten Leemhuis wrote:
>>>>>> On 12/1/26 04:09, Cristian wrote:>
>>>>>>> After updating linux-firmware (MediaTek) from 20261019 to
>>>>>>> 20261124, my
>>>>>>> MT7925 can no longer transmit reliably: on 6 GHz it associates and
>>>>>>> completes the 4-way handshake but never gets an IP (almost every TX
>>>>>>> frame
>>>>>>> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1
>>>>>>> with
>>>>>>> heavy retries. Downgrading only the firmware fixes it on the same
>>>>>>> kernels. The same new firmware works fine with the 6.18 LTS driver.
>>>>>>
>>>>>> Thx for the report. In case there is no reply here soon, please
>>>>>> report
>>>>>> and issue in https://gitlab.com/kernel-firmware/linux-firmware and
>>>>>> ask
>>>>>> for a revert while  describing the problem, as this from what I
>>>>>> should
>>>>>> not happen, as explained in
>>>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>>>>
>>>>>> Ciao, Thorsten
>>>>>>> Hardware / software
>>>>>>> -------------------
>>>>>>>     Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W
>>>>>>> (1.15)
>>>>>>>     Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2
>>>>>>> PCIe
>>>>>>>                [Filogic 360] [14c3:7925], subsystem Lenovo
>>>>>>> [17aa:e025]
>>>>>>>     Driver:    mt7925e
>>>>>>>     Distro:    Arch Linux
>>>>>>>     Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>>>>>>>     Regdomain: MX (6 GHz LPI, 12 dBm)
>>>>>>>     AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and
>>>>>>> ch 85),
>>>>>>>                WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>>>>>>>                (WiFi 6E and WiFi 7) work fine on the same APs.
>>>>>>>
>>>>>>> Firmware versions (as reported by the driver)
>>>>>>> ---------------------------------------------
>>>>>>>     linux-firmware 20261019 (good):
>>>>>>>       HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>>>>>>>       WM Firmware Version: ____000000, Build Time: 20260813113118
>>>>>>>     linux-firmware 20261124 (bad):
>>>>>>>       HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>>>>>>>       WM Firmware Version: ____000000, Build Time: 20261016233029
>>>>>>>
>>>>>>>     Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>>>>>>>            mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
>>>>>>>
>>>>>>> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
>>>>>>> -----------------------------------------------------------
>>>>>>>     kernel           firmware   result
>>>>>>>     7.3.5-arch1-1    20261019   OK
>>>>>>>     7.3.5-arch1-1    20261124   BROKEN
>>>>>>>     7.3.6-arch1-2    20261019   OK
>>>>>>>     7.3.6-arch1-2    20261124   BROKEN
>>>>>>>     6.18.65 (LTS)    20261124   OK
>>>>>>>
>>>>>>> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>>>>>>>     signal: -44 dBm
>>>>>>>     tx packets: 21   tx retries: 210   tx failed: 15
>>>>>>>     tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>>>>>>>     NetworkManager stuck in "getting IP configuration".
>>>>>>>     Packet capture on wlan0: DHCP Discover/Request frames are sent,
>>>>>>>     zero DHCP replies and zero incoming ARP. (Same numbers on
>>>>>>> 7.3.5.)
>>>>>>>
>>>>>>> Broken case, 5 GHz (control, 5785 MHz):
>>>>>>>     Association and DHCP succeed, but TX is degraded:
>>>>>>>     7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>>>>>>>            rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>>>>>>>            tx packets 53 / tx retries 305 / tx failed 7
>>>>>>>     7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>>>>>>>            tx packets 45 / tx retries 247 / tx failed 4, RTT up
>>>>>>> to ~1 s
>>>>>>>
>>>>>>> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>>>>>>>     tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>>>>>>>     tx failed: 0, ping to gateway 0% loss, ~3 ms
>>>>>>> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>>>>>>>     tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>>>>>>>     tx packets 45 / tx retries 29 / tx failed 0
>>>>>>> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>>>>>>>     tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
>>>>>>>
>>>>>>> Since the receive side works and only TX is affected, and since the
>>>>>>> 6.18 driver copes with the new firmware while the 7.3.x driver does
>>>>>>> not,
>>>>>>> this looks like an incompatibility between the 20261124 firmware
>>>>>>> and the
>>>>>>> mt7925 driver in recent mainline (possibly TX power / rate control,
>>>>>>> given that 6 GHz LPI at 12 dBm fails completely while 5 GHz
>>>>>>> degrades).
>>>>>>>
>>>>>>> Full logs (iw link, station dump, kernel firmware lines) and the
>>>>>>> DHCP
>>>>>>> packet captures are available on request.
>>>>>>>
>>>>>>> #regzbot introduced: linux-firmware 20261019..20261124
>>>>>>>
>>>>>>> Thanks,
>>>>>>> Cristian Pacheco
>>>>
>>>
>>
> 

