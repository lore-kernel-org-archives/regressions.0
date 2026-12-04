Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408249;
	b=GeI+pvQlm1NhBtXPDfcn6jQJ4TMB5jsFsySUf0IwpY789oa5W36Y0uZZm/vqnMzBxZSK
	 UumU4R/OA9oyIbUgZ/WJO12DKpAJb/1tlcR8eP+Sow06CFtBalQaEHWVPsTrj4WeXvyN2
	 Neys4wCAJ4jpZJMCblgiHsaZsw50znSp8zE/bdiVn2mTSApecECpBL/HZ7J+JjX4IS5yo
	 yEQis72IplR4A24SfxFpbDSSjMPz4Bs1wlZU6NvgwTsmFbaib6tDAHpP/sLebeDZlOj/L
	 /HSSxnL3PeHeUGTd1W7KxhaxHxc7e5z7mP3a5dzf9DnGVuWlCWHcu8afG272phFHNxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408249;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=UFTcFJyb3GaN9snWenITyeSa+YOdE8wMP2bz64KFnNM=;
	b=koa+B5E2Mij+ILL8bkQ6CrwX3Tdu3eLFpV+keYKS90RqHzCLUyffCaGefX1IIWerI7NU
	 tWbtfsBt2Wra4sZcY+jk8MZqlPkrKQq6Vpr5mJ8IOB+dXiwSZ+XfezWg0taKZsjZaDB1W
	 rruKecKUueNVusjlsgZo/XprPVUlwe73zWxwSrhTZ+pVfBper8NqS043WuRdpJjaxLaUu
	 9h290xhFU51wBjVIhpm6wIXZAPNtIv6FWyAw+4wyHwZy/WRW+g5BEfuniksRfQUjy8Pb+
	 cWPAaj3oGXv726wVOGZujtpFaUnFKcANbwRQCFsQ/wcOvXq5fUM3XMY0q3akPqXkxXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=XU8iH6fq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zmYySDou;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C3C606A32D
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 18:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C3C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=XU8iH6fq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zmYySDou
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.phl.internal (Postfix) with ESMTP id 1407CEC2BEE
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 13:17:28 -0500 (EST)
Received: from phl-imap-03 ([10.202.2.93])
  by phl-compute-08.internal (MEProxy); Fri, 04 Dec 2026 13:17:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796408248;
	 x=1796494648; bh=UFTcFJyb3GaN9snWenITyeSa+YOdE8wMP2bz64KFnNM=; b=
	XU8iH6fqnuJyAoBfrl92fBJANSMZmDMWzxjWfua1AWfVVyVhVQyKTKMiEz5NE5Ig
	dfixHXr2D47s4kIjNkkRHdBtUuBMDJ670ElfBTJvvGU+hPffauL6jjTZzr+sAfVT
	ue3XGQ7OjrjqHNhVsjb0u6kqbcZxT6gB/IFzuv/N8tgBqPZf0zj3/5zehk8BzgvL
	jMLoLRJ55VmiJDAUDrjff+/nMcPyUAhQxENdKjZXX6S3bf9lDgYfbXAM+1G1akju
	QEuLthw270MKmD7LfZi9Q6zPyLyLsdN5AKfNLyQXmUya9Y3ZlDDyEAWuFzra/978
	R2pJbCRp/tbSQCPitZa4Gg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796408248; x=
	1796494648; bh=UFTcFJyb3GaN9snWenITyeSa+YOdE8wMP2bz64KFnNM=; b=z
	mYySDouIs1Bhf47B8s4ZpPgV0yfaDEv+MdhR4FK5QZWg6tfqZ4jdPBxCRCR6urqe
	dWWd2kgt4iRY9Qz5WlpWLWljijDQAuGci2HDR4VkYQu/NrOShzu45sqI4X5x9B5p
	kq9SrxzXnZm/BgGxKJ2b2vW7jdtXzf33WD93jShQZ0s2deUdX78ATgiNXGaud1cC
	2cbn2szRWSRR633wqL8B+Lnb11ydTDzJ/0OMiE5bxg/jcBzOAALxTYQNLV748sbE
	cPzm/qBhZEL+7yzh07Q0bmqT08y2NgCKDCP9CX7IdhPvN7pOxDrZg2+BRAS/7ThO
	m0t9kAU/eWaSeLycUaj3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796408248; d=fastmail.com;
	mf=PGNyaXN0aWFucGFjaGVjb0BmYXN0bWFpbC5jb20+;
	rt=PHJlZ3Jlc3Npb25zQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:JWSZrVihqC1lQxSaue4HyDZi97EySRI44/q19wct0pNtLhJ
	SUx2sk4GIIBnXYjCvNBcXkgTfNQ+ILJQnKl/tO4mACakzCix/Do5Ql9UPiI1qNkJ
	EiMrIgRSCKkK+ItBJGSwRU9bGJyM/UJNc7CigUXmkf1kwepAnkADvil7zITK3aYZ
	hnUQM7sKJb8aNlubYfysftvzD5QdHOE698CLElWtShWdZAfsjD0o+gE0L6Y8vAHX
	dHE9A81leeTx91G3EBtEgv3f9aU+fOD2LHZq5u5HCaJ+mh4j048Fa/EurrZRTrVh
	KZLi79VMzUzjZPcs1KCODU+Ycm7xKxrezzORyYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qraVjavDd9DOpCLB3/Pq4t05Y63IZAkUEpQyJqgh4yw=:SBoIBZ/+Us/LwdM1e523Yh9cTgd4I/xoOCKZE+UUlrI=;
X-ME-Sender: <xms:tgMTa9QS8fSno3yHXX4J31NWlXLU9xZLUGqD2Yy_4LjNYbXstDe-9Q>
    <xme:tgMTaxlQjvDxiSzHsrYzWQw-oQJexjG28_g1EngOM5O4NW5QviOXCuY78OtAJAEU8
    dBrOOOVWGp963QlCI781VsY_HDrp5qUShcI56WYJPt8ORmkjag7XdYS>
X-ME-Proxy-Cause: dmFkZTG4Bgp/P9AWSo3JhMvpIs8N3q8ta+nVDkmLRFJjPWr4113UDmCcMDnb5u+qn1Mlhh
    OoOy1Z4mhOFlWvVh2QqMu8WvjwIRGKierzCxubttfBHBCSrRobOYBzJrC/WTBpWCYipbu1
    h4wudXADQcms+Wc0PSAlLPEmoNZmqs1wboDuHufOYFNgKuZgAiSs4FDyLWKDs9AvK2NuFy
    NEwnZqdoC1o+kBQTqBt8ZA6V3wer+F0YArIK+75zTgmo64dZO2zXj9qioCdEfKu5AAl5+b
    VN52Uvmum6MJZ0wGxgZXF2C5EJBdgR+6Dyh/UEnfWhl9YP/bV7Q0kDTa9BpDn+TVKVqUBB
    a8zuArEzrl+tU2MOnSTsNbPPYu/I0hdpXZxE1umH/KhOoaV/xN0T7AcRhPZjBDrJakuU8O
    x/yXCh4tZeODgIGpZb34elNP1iXWQ1Mf08Ghl4axme/MNgqQwSsRKZCfJ2XemAhL/Qr3il
    Ev0sdFUToZJmCpOv/eBklIL7XDAdOly5aMTVxtK2ZxIDQVxIu6pAoGkC54mZREHFsQCTdT
    nBzZwCWBkhgvKz3hYyDmxEYaAr3n3FkO3o4kFg70Skdap5R53y+pUsSDSgAc9eFZ5IQ93P
    xOMFE9a6vVkHGwpFh3cZ6O/t7Hc5iVA7KqLoePazS02gXRXvHPyJyLsesfiA
X-ME-Proxy: <xmx:tgMTaxNVmZ-rDgq4UvmpE71QVf_IrLHy2sIs5WZTwAeGkSi2DyaWCQ>
    <xmx:twMTa6XJpvDNngxNRRLhahU1x5ei35NTOUtorujxC4iVbznZHmI2mg>
    <xmx:twMTa8g6Osc_irowyZwDrGZDZhZbwzAG91AQpcuJUUEabxxd540Bsw>
    <xmx:twMTa7hWaCpw73qQOpNxIui1sVaWRAZOWy-m6G3lsV7zOXcUVPhPkA>
    <xmx:uAMTa3Y7V0hQI9Jn7w_1y44zKdXmbpf0t2HldmTjKI28ngiZyw5GMcTU>
Feedback-ID: i3a0e4abe:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D7AD718E006C; Fri,  4 Dec 2026 13:17:26 -0500 (EST)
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
X-ThreadId: A1-x0njZ8fEZ
Date: Fri, 04 Dec 2026 12:17:05 -0600
From: "Cristian Pacheco" <cristianpacheco@fastmail.com>
To: "Mario Limonciello" <mario.limonciello@amd.com>,
 "sean.wang@mediatek.com" <sean.wang@mediatek.com>,
 "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>,
 "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>
Cc: 
 "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
 "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "nbd@nbd.name" <nbd@nbd.name>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Cristian <cristianpacheco@protonmail.com>,
 "lorenzo@kernel.org" <lorenzo@kernel.org>,
 "Thorsten Leemhuis" <regressions@leemhuis.info>
Message-Id: <def5e9e5-e3f8-41ff-ae79-82d022cdebb7@app.fastmail.com>
In-Reply-To: <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
References: 
 <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
 <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
 <92810cdd-200d-4a93-874d-a3fb227617d5@app.fastmail.com>
 <2359851e-c153-4ac0-bc1c-94cddf2cb1a2@leemhuis.info>
 <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware
 20261124 on 7.3.x; fine on 6.18 LTS
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

In-Reply-To: <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS

On 12/4/26 08:22, Mario Limonciello wrote:
> I didn't do any commits.  I accepted pull requests from the robot from
> Mediatek requested firmware changes.
>
> If a revert is needed and Mediatek agrees; send a PR with a revert.

Thanks, Mario, that makes sense.

Sean, Ryder, Shayne: do you agree to a revert? Because main now also
has 15110556 (which is still broken), the revert would put both files
back to the 3c11e660 blobs (20260813113015a / 20260813113118), which
work with both 6.18 and 7.3. I will prepare the merge request and post
the link here. An Acked-by from MediaTek on it would be enough for it
to be merged.

If you would rather fix this on the firmware or driver side, I can help
with that too. 6.18.65 works with the new firmware and 7.3.x does not,
so the driver change that matters is somewhere between those two
versions. I can bisect the kernel with the new firmware to find it if
that would be useful, or test a new firmware build.

Thanks,
Cristian Pacheco


On Fri, Dec 4, 2026, at 8:22 AM, Mario Limonciello wrote:
> On 12/4/26 01:40, Thorsten Leemhuis wrote:
>> On 12/2/26 21:46, Cristian Pacheco wrote:
>>> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
>>> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
>>>
>>> On 12/2/26 11:34, Thorsten Leemhuis wrote:
>>>> Thx for the report. In case there is no reply here soon, please report
>>>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>> for a revert while describing the problem, as this from what I should
>>>> not happen, as explained in
>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>
>>> Thanks, Thorsten. Issues appear to be disabled on that project: there
>>> is no Issues entry, and /-/issues/new returns 404 even when logged in.
>> Ohh, that must have changed recently, as I think the path I outlined
>> worked a few months ago for two other reverts (or I'm confused). Anyway,
>> no problem, in that case lets get Mario into the loop:
>> 
>> Mario did some of the most recent commits, can tell us what the right
>> approach is, or maybe even directly take care of the revert.
>
> Hi,
>
> I didn't do any commits.  I accepted pull requests from the robot from 
> Mediatek requested firmware changes.
>
> If a revert is needed and Mediatek agrees; send a PR with a revert.
>
> Thanks,>
>> Ciao, Thorsten
>> 
>>> Two updates:
>>>
>>> 1. Culprit commit in linux-firmware
>>>
>>>     Last good: 3c11e660d3a8 ("linux-firmware: update firmware for MT7925
>>>     WiFi device"), versions 20260813113015a / 20260813113118, in tag
>>>     20261019.
>>>
>>>     First bad: 5a3f625f2e9d ("linux-firmware: update firmware for MT7925
>>>     WiFi device"), versions 20261016232915a / 20261016233029, first
>>>     shipped in tag 20261124.
>>>
>>>     The versions match exactly what the driver logs in the good and bad
>>>     cases.
>>>
>>> 2. The newer firmware in main (15110556531b, versions 20261126112940a /
>>>     20261126113102, merged 2026-12-01, not tagged yet) is still broken.
>>>
>>>     Tested on 7.3.6-arch1-2 by placing both files in /lib/firmware/updates
>>>     (the driver logged Build Time 20261126112940a / 20261126113102):
>>>
>>>     6 GHz, 6375 MHz, 160 MHz, signal -34 dBm:
>>>       tx packets 33 / tx retries 196 / tx failed 14
>>>       tx bitrate alternates between 6.0 and 216.1 MBit/s (EHT-MCS 2 NSS 1)
>>>       no DHCP lease
>>>     5 GHz, 5785 MHz, signal -31 dBm:
>>>       tx bitrate 103.2 MBit/s 40MHz EHT-MCS 4 EHT-NSS 1
>>>       tx packets 27 / tx retries 85 / tx failed 0
>>>
>>>     The 5 GHz rate is slightly better than with 5a3f625f, but 6 GHz is
>>>     still unusable.
>>>
>>>     For comparison, same kernel and AP with 3c11e660:
>>>       6 GHz: 2882.3 MBit/s 160MHz EHT-MCS 13 NSS 2, 222 tx / 12 retries / 0 failed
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
>>>>> completes the 4-way handshake but never gets an IP (almost every TX frame
>>>>> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
>>>>> heavy retries. Downgrading only the firmware fixes it on the same
>>>>> kernels. The same new firmware works fine with the 6.18 LTS driver.
>>>>
>>>> Thx for the report. In case there is no reply here soon, please report
>>>> and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>> for a revert while  describing the problem, as this from what I should
>>>> not happen, as explained in
>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>>
>>>> Ciao, Thorsten
>>>>> Hardware / software
>>>>> -------------------
>>>>>    Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W (1.15)
>>>>>    Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
>>>>>               [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
>>>>>    Driver:    mt7925e
>>>>>    Distro:    Arch Linux
>>>>>    Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>>>>>    Regdomain: MX (6 GHz LPI, 12 dBm)
>>>>>    AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and ch 85),
>>>>>               WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>>>>>               (WiFi 6E and WiFi 7) work fine on the same APs.
>>>>>
>>>>> Firmware versions (as reported by the driver)
>>>>> ---------------------------------------------
>>>>>    linux-firmware 20261019 (good):
>>>>>      HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>>>>>      WM Firmware Version: ____000000, Build Time: 20260813113118
>>>>>    linux-firmware 20261124 (bad):
>>>>>      HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>>>>>      WM Firmware Version: ____000000, Build Time: 20261016233029
>>>>>
>>>>>    Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>>>>>           mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
>>>>>
>>>>> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
>>>>> -----------------------------------------------------------
>>>>>    kernel           firmware   result
>>>>>    7.3.5-arch1-1    20261019   OK
>>>>>    7.3.5-arch1-1    20261124   BROKEN
>>>>>    7.3.6-arch1-2    20261019   OK
>>>>>    7.3.6-arch1-2    20261124   BROKEN
>>>>>    6.18.65 (LTS)    20261124   OK
>>>>>
>>>>> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>>>>>    signal: -44 dBm
>>>>>    tx packets: 21   tx retries: 210   tx failed: 15
>>>>>    tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>>>>>    NetworkManager stuck in "getting IP configuration".
>>>>>    Packet capture on wlan0: DHCP Discover/Request frames are sent,
>>>>>    zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)
>>>>>
>>>>> Broken case, 5 GHz (control, 5785 MHz):
>>>>>    Association and DHCP succeed, but TX is degraded:
>>>>>    7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>>>>>           rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>>>>>           tx packets 53 / tx retries 305 / tx failed 7
>>>>>    7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>>>>>           tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s
>>>>>
>>>>> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>>>>>    tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>>>>>    tx failed: 0, ping to gateway 0% loss, ~3 ms
>>>>> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>>>>>    tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>>>>>    tx packets 45 / tx retries 29 / tx failed 0
>>>>> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>>>>>    tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
>>>>>
>>>>> Since the receive side works and only TX is affected, and since the
>>>>> 6.18 driver copes with the new firmware while the 7.3.x driver does not,
>>>>> this looks like an incompatibility between the 20261124 firmware and the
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
