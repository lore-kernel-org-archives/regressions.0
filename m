Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244786;
	b=k1e9u/CcEfTR8UpusDhKmy6tbPQe82tTs0YSripr8PLDjLLx5UGf/+MZb4EsyCpYNQTp
	 YOFk/7pLCDe9KunUaoxEB0rWOrCkoK75WITJMc2R526RiytHiNibkdO3GRohc3rSUoXoe
	 aJvacCIxYkBqoj5ZElpwXIzAStBXT6m33Y4EyI+OzvqZEKG27xxhUiEw5QWDrRpl0JrB9
	 rANwna/ctpTCO2cKChM8jIoQlhp1nDzJcNDCmBgdyHBItO0N89/BX9sgW0t9gGW8rCSB5
	 vtwuZhT0eOWveWeYMFVdmu4R10OLxtzjaqJkWTpIG38RUD/xUqV3U7+NUQLJ9PhLRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:
	 Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=wZS03zDfrtoB0y0GDeG2kTj+BZOvjX7vPpkXEUN/MO8=;
	b=DGpTkZv2qQRTQjZQcohmYa0/Vyim52ll9aWKWl6EhqjmQOt3E8hIOB++RXy+G7kgkXXT
	 Th+Z1NE7tbx8tSLwKWUNmzHOvGaoeurutAQfEeHsgzOadxuBgpkhCi+YUvTJKu+a1cZU6
	 uu5mUpllewn7uR14r50SY60j5fPu/9DIvSncL3rmEkAqfsRiGxgsb1kJ5is7U/fyHg9jw
	 6e5tHi+YEd+gVIEFAu2jLv93tTBNnFmMeWDyAarcqr6sU7b5er0QyCFw+gyp5Lk8RJumw
	 F1zhQNRFls9u5P9QXiIfZwJBiMeKMEBGSQDFLOqdaWfBPfbmfeOpm5m96hQuklRkwuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b="XoTXL/W/";
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C5F606A327
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 10:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C5F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=XoTXL/W/
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jnxWY3QBZz6Pn9;
	Mon, 14 Dec 2026 11:39:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797244777;
	bh=oux94pP++PsaU+xqeDo8/Y5ERNFYw9ZYiKBjVrACGP0=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:From;
	b=XoTXL/W/62Gw45XyQdSEn3CllJpwA/Pn+njYZYOhc6SNgPzr3K9+VdHLVCzjFhxAP
	 rJRMP2Y0woQETZMorLxGtxJZbdEYC0AX4/1OgMLa3ybXIdVSdD+Dffr3VM2f+xjPCI
	 GTIoHLcWzar6vP12Le0rSf7Y2O6vVFzc0Kq9nqiTif5ml5A95JL7XEHjyAa565RVJd
	 SOy2PvPaaBQL76k3SGPjrMAOL2BPBbcsfO5SQ30fRESf33g3GDT/7yxSvWXBhbbyEB
	 utvezON+6puwcVhWQqp26i8MLBUgASk1jWcUBmC7f/zdEutg+Lh/YcUIX2U2Hw0Ipw
	 okO640UbOudGQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jnxWY2fldz4xxQ;
	Mon, 14 Dec 2026 11:39:37 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jnxWW5cy8z8svW;
	Mon, 14 Dec 2026 11:39:35 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 12C855F8B0;
	Mon, 14 Dec 2026 11:39:22 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <3a2bf455-835d-4537-9c4c-85b628a27c6d@leemhuis.info>
Date: Mon, 14 Dec 2026 11:39:21 +0100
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
From: Thorsten Leemhuis <regressions@leemhuis.info>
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
Content-Language: de-DE, en-US
In-Reply-To: <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179724476257.2734061.620820434127272437@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 12C855F8B0
X-NC-CID: ZR9Uir+67Yg21c7RhkTymOhk1IEU951xyt7diybDqc+U5ZKlIRk=

On 12/4/26 15:22, Mario Limonciello wrote:
> On 12/4/26 01:40, Thorsten Leemhuis wrote:
>> On 12/2/26 21:46, Cristian Pacheco wrote:
>>> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
>>> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with
>>> linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
>>>
>>> On 12/2/26 11:34, Thorsten Leemhuis wrote:
>>>> Thx for the report. In case there is no reply here soon, please report
>>>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>> for a revert while describing the problem, as this from what I should
>>>> not happen, as explained in
>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>> Thanks, Thorsten. Issues appear to be disabled on that project: there
>>> is no Issues entry, and /-/issues/new returns 404 even when logged in.
>> Ohh, that must have changed recently, as I think the path I outlined
>> worked a few months ago for two other reverts (or I'm confused). Anyway,
>> no problem, in that case lets get Mario into the loop:
>>
>> Mario did some of the most recent commits, can tell us what the right
>> approach is, or maybe even directly take care of the revert.
> 
> I didn't do any commits.

Well, merges are listed in GitLab as commits, too.

>  I accepted pull requests from the robot from
> Mediatek requested firmware changes.
> 
> If a revert is needed and Mediatek agrees; send a PR with a revert.

Well, a week went by and Mediatek afaics didn't even react from what I
see in this thread and the recent comment from Cristian in the following
draft with a revert (or am I missing something?):
https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1448

What now? Wait longer? Or revert to enforce our rules?

Ciao, Thorsten


>>> Two updates:
>>>
>>> 1. Culprit commit in linux-firmware
>>>
>>>     Last good: 3c11e660d3a8 ("linux-firmware: update firmware for MT7925
>>>     WiFi device"), versions 20260813113015a / 20260813113118, in tag
>>>     20261019.
>>>
>>>     First bad: 5a3f625f2e9d ("linux-firmware: update firmware for MT7925
>>>     WiFi device"), versions 20261016232915a / 20261016233029, first
>>>     shipped in tag 20261124.
>>>
>>>     The versions match exactly what the driver logs in the good and bad
>>>     cases.
>>>
>>> 2. The newer firmware in main (15110556531b, versions 20261126112940a /
>>>     20261126113102, merged 2026-12-01, not tagged yet) is still broken.
>>>
>>>     Tested on 7.3.6-arch1-2 by placing both files in /lib/firmware/
>>> updates
>>>     (the driver logged Build Time 20261126112940a / 20261126113102):
>>>
>>>     6 GHz, 6375 MHz, 160 MHz, signal -34 dBm:
>>>       tx packets 33 / tx retries 196 / tx failed 14
>>>       tx bitrate alternates between 6.0 and 216.1 MBit/s (EHT-MCS 2
>>> NSS 1)
>>>       no DHCP lease
>>>     5 GHz, 5785 MHz, signal -31 dBm:
>>>       tx bitrate 103.2 MBit/s 40MHz EHT-MCS 4 EHT-NSS 1
>>>       tx packets 27 / tx retries 85 / tx failed 0
>>>
>>>     The 5 GHz rate is slightly better than with 5a3f625f, but 6 GHz is
>>>     still unusable.
>>>
>>>     For comparison, same kernel and AP with 3c11e660:
>>>       6 GHz: 2882.3 MBit/s 160MHz EHT-MCS 13 NSS 2, 222 tx / 12
>>> retries / 0 failed
>>>
>>> JB, Sean, Ryder, Shayne: could you please revert 5a3f625f in
>>> linux-firmware until a firmware that works with current mainline is
>>> available? Alternatively, let me know if there is a driver change for
>>> 7.3.x that the new firmware needs. I am happy to test patches or new
>>> firmware builds.
>>>
>>> Thanks,
>>> Cristian Pacheco
>>>
>>>
>>> On Wed, Dec 2, 2026, at 4:34 AM, Thorsten Leemhuis wrote:
>>>> On 12/1/26 04:09, Cristian wrote:>
>>>>> After updating linux-firmware (MediaTek) from 20261019 to 20261124, my
>>>>> MT7925 can no longer transmit reliably: on 6 GHz it associates and
>>>>> completes the 4-way handshake but never gets an IP (almost every TX
>>>>> frame
>>>>> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
>>>>> heavy retries. Downgrading only the firmware fixes it on the same
>>>>> kernels. The same new firmware works fine with the 6.18 LTS driver.
>>>>
>>>> Thx for the report. In case there is no reply here soon, please report
>>>> and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>> for a revert while  describing the problem, as this from what I should
>>>> not happen, as explained in
>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>>
>>>> Ciao, Thorsten
>>>>> Hardware / software
>>>>> -------------------
>>>>>    Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W
>>>>> (1.15)
>>>>>    Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
>>>>>               [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
>>>>>    Driver:    mt7925e
>>>>>    Distro:    Arch Linux
>>>>>    Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>>>>>    Regdomain: MX (6 GHz LPI, 12 dBm)
>>>>>    AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and
>>>>> ch 85),
>>>>>               WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>>>>>               (WiFi 6E and WiFi 7) work fine on the same APs.
>>>>>
>>>>> Firmware versions (as reported by the driver)
>>>>> ---------------------------------------------
>>>>>    linux-firmware 20261019 (good):
>>>>>      HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>>>>>      WM Firmware Version: ____000000, Build Time: 20260813113118
>>>>>    linux-firmware 20261124 (bad):
>>>>>      HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>>>>>      WM Firmware Version: ____000000, Build Time: 20261016233029
>>>>>
>>>>>    Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>>>>>           mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
>>>>>
>>>>> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
>>>>> -----------------------------------------------------------
>>>>>    kernel           firmware   result
>>>>>    7.3.5-arch1-1    20261019   OK
>>>>>    7.3.5-arch1-1    20261124   BROKEN
>>>>>    7.3.6-arch1-2    20261019   OK
>>>>>    7.3.6-arch1-2    20261124   BROKEN
>>>>>    6.18.65 (LTS)    20261124   OK
>>>>>
>>>>> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>>>>>    signal: -44 dBm
>>>>>    tx packets: 21   tx retries: 210   tx failed: 15
>>>>>    tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>>>>>    NetworkManager stuck in "getting IP configuration".
>>>>>    Packet capture on wlan0: DHCP Discover/Request frames are sent,
>>>>>    zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)
>>>>>
>>>>> Broken case, 5 GHz (control, 5785 MHz):
>>>>>    Association and DHCP succeed, but TX is degraded:
>>>>>    7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>>>>>           rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>>>>>           tx packets 53 / tx retries 305 / tx failed 7
>>>>>    7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>>>>>           tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s
>>>>>
>>>>> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>>>>>    tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>>>>>    tx failed: 0, ping to gateway 0% loss, ~3 ms
>>>>> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>>>>>    tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>>>>>    tx packets 45 / tx retries 29 / tx failed 0
>>>>> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>>>>>    tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
>>>>>
>>>>> Since the receive side works and only TX is affected, and since the
>>>>> 6.18 driver copes with the new firmware while the 7.3.x driver does
>>>>> not,
>>>>> this looks like an incompatibility between the 20261124 firmware
>>>>> and the
>>>>> mt7925 driver in recent mainline (possibly TX power / rate control,
>>>>> given that 6 GHz LPI at 12 dBm fails completely while 5 GHz degrades).
>>>>>
>>>>> Full logs (iw link, station dump, kernel firmware lines) and the DHCP
>>>>> packet captures are available on request.
>>>>>
>>>>> #regzbot introduced: linux-firmware 20261019..20261124
>>>>>
>>>>> Thanks,
>>>>> Cristian Pacheco
>>
> 

