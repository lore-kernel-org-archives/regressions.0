Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590893;
	b=zw5OmL+ZzHg3yLV3UQ5nNGWlOEubY8KAewwdhOTZOXrDBoQ4g+DDeqLP+Jx8qfzEdNef
	 VG1LSCy30GeGKha4fVj47RlH6MyuObRhnCBztH7ekgy4+V2/9U4GYALdSQztvAVgQfUsH
	 yh5Jv5gj5jAxG5AgVUpbaZP53W6JHqnVUQQ5uWJzPXKLxBooYDPqH3//72WFj66zYC/Zu
	 4KWavonLc0nST5LOyIm5CRI2a1BoulTSTRv+NSBVbPfb6PGJBrvapaMz3OQWkoB5L+Qpx
	 f7juPNEDmgSIUok4DVlNfsrWOtxQP7qPbjva4E2uv+IKiLniNxVdj1Zi/cDtkr1qbsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590893;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=7xzzNfQJ30QAlcIyHpYn728vy0uS123WsrI9A0LlDFY=;
	b=W6fNwonzj7W4rmxG1H5/sVmk2oFcMkx2t/GwlIWx8f8Ou/S/MY1Rs/0S+s/oF3hmZGxP
	 8K8x2Pp9yDRADvTOFSxoRpyBrd8qD4UpxPjvXToz2OYFBeZl9dFVrbiIrPeNXeX3tDb1v
	 /dB6nsQm68BZhSJ7dSSuLZRKHTF2YObRYVtOcR7LjXnttNSHuPm6RjOxrnM3N96jn0Mzb
	 r9lKlOKaOAd0v+f++/6tNw8S5aVKewU4GikdfyqsXXl6ylGtZYTO5bxZB/HNjjHyhzitB
	 aLdC8K9wcblp14RReLaZe3R5zKwfviqqfvFMBg3PdnJTmWnDVt4Md3uxPBH8ZLx6h+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=PO0kIdQg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Y27Qup3i;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A248606A322
	for <regressions@lists.linux.dev>; Sun,  6 Dec 2026 21:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A248606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=PO0kIdQg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Y27Qup3i
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.phl.internal (Postfix) with ESMTP id 31B99EC0331
	for <regressions@lists.linux.dev>; Sun,  6 Dec 2026 16:01:31 -0500 (EST)
Received: from phl-imap-03 ([10.202.2.93])
  by phl-compute-08.internal (MEProxy); Sun, 06 Dec 2026 16:01:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796590891;
	 x=1796677291; bh=7xzzNfQJ30QAlcIyHpYn728vy0uS123WsrI9A0LlDFY=; b=
	PO0kIdQgxAjIdmW1NansMOhafzAQqRvzxtt3L7FTIJKSx5ek6Ewgo1wmVIMOu6CW
	NC0YSJpr2FB/MkV9+CKYQXg60Qutpu0YhPk1aEjwleDjml0soMGrPKdyWco78rMp
	GR1HB3+tQlwBekL6RGymHhISFRqoottOqAHtAtz7/0uEZ2GpSKOP2X73U4fESraI
	55zLWzdMM51TNeJybR77k46QP0SwD7sYxY4LAwN9fz1G+tX00og8Y66kcthMc4cq
	/Ui/te7f85sdvNppuEtX0g/PIoU89ZHCAsdAmDFvkTwKy9NS6+pZhw6Kh8H6hCBH
	ZviC5k9I9nRVxXuDuXdYVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796590891; x=
	1796677291; bh=7xzzNfQJ30QAlcIyHpYn728vy0uS123WsrI9A0LlDFY=; b=Y
	27Qup3i6tyO9eTSHxQuHEGHGf5UxfXxFl+Y55e1pBy7OBo2q53znfnWcl5Czsv6r
	rEki4rwPMIsNFVMPcksR0gNVVx35KWGdcjnWZ6HhWLjp7deWk2ggIDoHE1vApMvE
	ABBvrlKa0RHMuJd+y6nJDcC+bx8zCiiNjWjHu9qBUuhcQeW1seVRX3j3oDOFw/Ge
	uE+3E7Tcl0Ip5v7Ypsbh7JUxiKAMQyAXvNR8i3bvjiG3ZnqZzI8UtTpMHxi4FHIp
	yvGlAwnFBlSIWH3YnRkwIXmibBfZBkQ6xoxgfbQzk/9LYh/V4b3LFifM9KOAihKA
	HnFmDNzH7+R5lgkIyCGgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796590891; d=fastmail.com;
	mf=PGNyaXN0aWFucGFjaGVjb0BmYXN0bWFpbC5jb20+;
	rt=PHJlZ3Jlc3Npb25zQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:QnEk2GHJ7mIuhy79eCdqSD3w8gZ6hDw3Es32nWpbrXWLnxi
	uAYwq046XrQfZvUNaj7JAMDSgpO4cIGlPaI2Prvcl/cJFAmU7KQXbrDoPGVUjLgx
	oShz/C3imy6hhTGeBhuL1tq51dWcWt1W7bAJvgDWv+vgsuXDPwH8SwvpWdQFaKsc
	Yj9lEgOXMsckSGwyV5wXGDCRJct8dKczB/vd0kp9pqssdIZO54sMP70sLzyBe5m6
	/JT0BJCYCi9ngExWV+Y/Hi/3vOfCG2In5GmLwzoKVJsXnPn7bMpsy158+MFXVxCy
	rzOqvbr5ipMnDaeYdWw+c2doXwGF6H7IL1kMKYg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:I0Mqoh8zMb01/Hlj1NvJKEoIfBYIu7EbKDlqFb0TyIo=:Gj+wi8D4w9V6zL/147S52W+3PzhLymNx8RQknwvffs8=;
X-ME-Sender: <xms:Kc0Va8Et8UniLDS077ST8iVK1n0OyZtSaDHECqHuxPXj4otakFT2uw>
    <xme:Kc0VawK1RpKBdaCa_uda99kzucqpiFvu1DPC182ePDxSoe9kez4f_-hwjSVnkVLe5
    7iRAi1C6O4pJfNAFCMUIuhANG-MKwgHwailqxHG-dHLbaGVdfJ8bUVZ>
X-ME-Proxy-Cause: dmFkZTGqU9ueYdDEoXqH0uPQ8xLzrG+3icmjNIsTDT3pIjDlEQgfagbv+2+FZgk2XVESUw
    WvEs2Eko8F6RbZDy4FCQ6QMUsULtHa3xPqEY+GX3BS4GZ3ov1Z9rBHYUn2Pa+o5Ej0Dwlj
    eRRP7VxKHDR3wxJdeLHx+7gmpCpIjLTEnVmoxdS62d/f6viZ0WjLpTwI0qw4iC7TozvX3l
    lpJlBMeQPNllJW/h9SaCdUk/cXVZbJIh2jTpp6iNPNl8NzPpoeJyxDrQk3oe9YSKKWCIdF
    +V8LHggRD/35ap24NAKPG1vjvKCUPN5IBOuNPqcQf0M7F03d8mJmQFf3D9o63yc/A490JD
    Sg+5njo0ijKgX9qcF53ML8ZQl1zWOVmQVAmnlER91BzTfT5JCjvfnPmRFhvjdnlb8Lgpz/
    FyETRc86p4lXU4q0ce4Pvb563oFiN3aVll8Cehovl56+ZofCG7usstFbtuimnyG8iP4YlP
    l4I4Ar3n4GqDhH4IYW8BM0/mzhxMgjZ3XHqRSP6GYU1rDssm28pKnz7d0OVDqcdI2wLl1/
    H9GrAgwRHU/XdS8Sjc+pN7qscMa2Ovu+IbE9Ej/EXTrGE+pS09zZcwEr75XhqWFjaalag0
    OaQJUzIVI8Mw1BBJpt9AgElqIB+Xo4uXeVvOdkZrkSZ1+NHIoGk5GTKpYhuw
X-ME-Proxy: <xmx:Kc0Va8WFz27DqkCim1G_12ibmrh1zdXwRWMvn63nDvPpRKs6D_TVbQ>
    <xmx:Ks0Va0Tm7GWgfaaPGTOYS8Ps78BCh1KVZhXjAUUgVDr-xxCZtUGOGg>
    <xmx:Ks0Va5Bw5kKM2kuwmfXLi9-XG3xMFrfMfepYXlFXieewQwtRvX9jaw>
    <xmx:Ks0Va8uUf1pZwuk877z6iuMdXcIoc1fsDGxGiqr5fWs-43OmUAWiWg>
    <xmx:K80VaxT1MmXSkxQUObEDOOZSd6cY3rfAqSlMHMUje1j6MVyT1fXOvKtI>
Feedback-ID: i3a0e4abe:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id CBEA418E006C; Sun,  6 Dec 2026 16:01:29 -0500 (EST)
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
Date: Sun, 06 Dec 2026 15:01:09 -0600
From: "Cristian Pacheco" <cristianpacheco@fastmail.com>
To: jb.tsai@mediatek.com
Cc: 
 "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
 "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "nbd@nbd.name" <nbd@nbd.name>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Cristian <cristianpacheco@protonmail.com>,
 "lorenzo@kernel.org" <lorenzo@kernel.org>,
 "Thorsten Leemhuis" <regressions@leemhuis.info>,
 "sean.wang@mediatek.com" <sean.wang@mediatek.com>,
 "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>,
 "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>,
 "Mario Limonciello" <mario.limonciello@amd.com>
Message-Id: <1a76b229-4db3-44d7-a95b-966c70c5552d@app.fastmail.com>
In-Reply-To: <def5e9e5-e3f8-41ff-ae79-82d022cdebb7@app.fastmail.com>
References: 
 <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
 <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
 <92810cdd-200d-4a93-874d-a3fb227617d5@app.fastmail.com>
 <2359851e-c153-4ac0-bc1c-94cddf2cb1a2@leemhuis.info>
 <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
 <def5e9e5-e3f8-41ff-ae79-82d022cdebb7@app.fastmail.com>
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware
 20261124 on 7.3.x; fine on 6.18 LTS
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Adding JB Tsai, who signs off the MediaTek firmware robot submissions
for MT7925. JB, could you take a look at the revert request above?

One more data point: 15110556 is still broken on 7.3.7-arch1-1 (the
driver logged Build Time 20261126112940a / 20261126113102). On 6 GHz
(6135 MHz, 160 MHz) it associates and completes the 4-way handshake,
but DHCP times out after 45 seconds. This happened on two attempts in
a row. An authentication attempt on the other AP (6375 MHz) was
aborted after 5 seconds. 7.3.7 has no mt76 changes compared to 7.3.6.

Thanks,
Cristian Pacheco


On Fri, Dec 4, 2026, at 12:17 PM, Cristian Pacheco wrote:
> In-Reply-To: <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with 
> linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
>
> On 12/4/26 08:22, Mario Limonciello wrote:
>> I didn't do any commits.  I accepted pull requests from the robot from
>> Mediatek requested firmware changes.
>>
>> If a revert is needed and Mediatek agrees; send a PR with a revert.
>
> Thanks, Mario, that makes sense.
>
> Sean, Ryder, Shayne: do you agree to a revert? Because main now also
> has 15110556 (which is still broken), the revert would put both files
> back to the 3c11e660 blobs (20260813113015a / 20260813113118), which
> work with both 6.18 and 7.3. I will prepare the merge request and post
> the link here. An Acked-by from MediaTek on it would be enough for it
> to be merged.
>
> If you would rather fix this on the firmware or driver side, I can help
> with that too. 6.18.65 works with the new firmware and 7.3.x does not,
> so the driver change that matters is somewhere between those two
> versions. I can bisect the kernel with the new firmware to find it if
> that would be useful, or test a new firmware build.
>
> Thanks,
> Cristian Pacheco
>
>
> On Fri, Dec 4, 2026, at 8:22 AM, Mario Limonciello wrote:
>> On 12/4/26 01:40, Thorsten Leemhuis wrote:
>>> On 12/2/26 21:46, Cristian Pacheco wrote:
>>>> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
>>>> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
>>>>
>>>> On 12/2/26 11:34, Thorsten Leemhuis wrote:
>>>>> Thx for the report. In case there is no reply here soon, please report
>>>>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>>> for a revert while describing the problem, as this from what I should
>>>>> not happen, as explained in
>>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>>
>>>> Thanks, Thorsten. Issues appear to be disabled on that project: there
>>>> is no Issues entry, and /-/issues/new returns 404 even when logged in.
>>> Ohh, that must have changed recently, as I think the path I outlined
>>> worked a few months ago for two other reverts (or I'm confused). Anyway,
>>> no problem, in that case lets get Mario into the loop:
>>> 
>>> Mario did some of the most recent commits, can tell us what the right
>>> approach is, or maybe even directly take care of the revert.
>>
>> Hi,
>>
>> I didn't do any commits.  I accepted pull requests from the robot from 
>> Mediatek requested firmware changes.
>>
>> If a revert is needed and Mediatek agrees; send a PR with a revert.
>>
>> Thanks,>
>>> Ciao, Thorsten
>>> 
>>>> Two updates:
>>>>
>>>> 1. Culprit commit in linux-firmware
>>>>
>>>>     Last good: 3c11e660d3a8 ("linux-firmware: update firmware for MT7925
>>>>     WiFi device"), versions 20260813113015a / 20260813113118, in tag
>>>>     20261019.
>>>>
>>>>     First bad: 5a3f625f2e9d ("linux-firmware: update firmware for MT7925
>>>>     WiFi device"), versions 20261016232915a / 20261016233029, first
>>>>     shipped in tag 20261124.
>>>>
>>>>     The versions match exactly what the driver logs in the good and bad
>>>>     cases.
>>>>
>>>> 2. The newer firmware in main (15110556531b, versions 20261126112940a /
>>>>     20261126113102, merged 2026-12-01, not tagged yet) is still broken.
>>>>
>>>>     Tested on 7.3.6-arch1-2 by placing both files in /lib/firmware/updates
>>>>     (the driver logged Build Time 20261126112940a / 20261126113102):
>>>>
>>>>     6 GHz, 6375 MHz, 160 MHz, signal -34 dBm:
>>>>       tx packets 33 / tx retries 196 / tx failed 14
>>>>       tx bitrate alternates between 6.0 and 216.1 MBit/s (EHT-MCS 2 NSS 1)
>>>>       no DHCP lease
>>>>     5 GHz, 5785 MHz, signal -31 dBm:
>>>>       tx bitrate 103.2 MBit/s 40MHz EHT-MCS 4 EHT-NSS 1
>>>>       tx packets 27 / tx retries 85 / tx failed 0
>>>>
>>>>     The 5 GHz rate is slightly better than with 5a3f625f, but 6 GHz is
>>>>     still unusable.
>>>>
>>>>     For comparison, same kernel and AP with 3c11e660:
>>>>       6 GHz: 2882.3 MBit/s 160MHz EHT-MCS 13 NSS 2, 222 tx / 12 retries / 0 failed
>>>>
>>>> JB, Sean, Ryder, Shayne: could you please revert 5a3f625f in
>>>> linux-firmware until a firmware that works with current mainline is
>>>> available? Alternatively, let me know if there is a driver change for
>>>> 7.3.x that the new firmware needs. I am happy to test patches or new
>>>> firmware builds.
>>>>
>>>> Thanks,
>>>> Cristian Pacheco
>>>>
>>>>
>>>> On Wed, Dec 2, 2026, at 4:34 AM, Thorsten Leemhuis wrote:
>>>>> On 12/1/26 04:09, Cristian wrote:>
>>>>>> After updating linux-firmware (MediaTek) from 20261019 to 20261124, my
>>>>>> MT7925 can no longer transmit reliably: on 6 GHz it associates and
>>>>>> completes the 4-way handshake but never gets an IP (almost every TX frame
>>>>>> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
>>>>>> heavy retries. Downgrading only the firmware fixes it on the same
>>>>>> kernels. The same new firmware works fine with the 6.18 LTS driver.
>>>>>
>>>>> Thx for the report. In case there is no reply here soon, please report
>>>>> and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>>> for a revert while  describing the problem, as this from what I should
>>>>> not happen, as explained in
>>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>>>
>>>>> Ciao, Thorsten
>>>>>> Hardware / software
>>>>>> -------------------
>>>>>>    Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W (1.15)
>>>>>>    Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
>>>>>>               [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
>>>>>>    Driver:    mt7925e
>>>>>>    Distro:    Arch Linux
>>>>>>    Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>>>>>>    Regdomain: MX (6 GHz LPI, 12 dBm)
>>>>>>    AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and ch 85),
>>>>>>               WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>>>>>>               (WiFi 6E and WiFi 7) work fine on the same APs.
>>>>>>
>>>>>> Firmware versions (as reported by the driver)
>>>>>> ---------------------------------------------
>>>>>>    linux-firmware 20261019 (good):
>>>>>>      HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>>>>>>      WM Firmware Version: ____000000, Build Time: 20260813113118
>>>>>>    linux-firmware 20261124 (bad):
>>>>>>      HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>>>>>>      WM Firmware Version: ____000000, Build Time: 20261016233029
>>>>>>
>>>>>>    Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>>>>>>           mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
>>>>>>
>>>>>> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
>>>>>> -----------------------------------------------------------
>>>>>>    kernel           firmware   result
>>>>>>    7.3.5-arch1-1    20261019   OK
>>>>>>    7.3.5-arch1-1    20261124   BROKEN
>>>>>>    7.3.6-arch1-2    20261019   OK
>>>>>>    7.3.6-arch1-2    20261124   BROKEN
>>>>>>    6.18.65 (LTS)    20261124   OK
>>>>>>
>>>>>> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>>>>>>    signal: -44 dBm
>>>>>>    tx packets: 21   tx retries: 210   tx failed: 15
>>>>>>    tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>>>>>>    NetworkManager stuck in "getting IP configuration".
>>>>>>    Packet capture on wlan0: DHCP Discover/Request frames are sent,
>>>>>>    zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)
>>>>>>
>>>>>> Broken case, 5 GHz (control, 5785 MHz):
>>>>>>    Association and DHCP succeed, but TX is degraded:
>>>>>>    7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>>>>>>           rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>>>>>>           tx packets 53 / tx retries 305 / tx failed 7
>>>>>>    7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>>>>>>           tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s
>>>>>>
>>>>>> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>>>>>>    tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>>>>>>    tx failed: 0, ping to gateway 0% loss, ~3 ms
>>>>>> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>>>>>>    tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>>>>>>    tx packets 45 / tx retries 29 / tx failed 0
>>>>>> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>>>>>>    tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
>>>>>>
>>>>>> Since the receive side works and only TX is affected, and since the
>>>>>> 6.18 driver copes with the new firmware while the 7.3.x driver does not,
>>>>>> this looks like an incompatibility between the 20261124 firmware and the
>>>>>> mt7925 driver in recent mainline (possibly TX power / rate control,
>>>>>> given that 6 GHz LPI at 12 dBm fails completely while 5 GHz degrades).
>>>>>>
>>>>>> Full logs (iw link, station dump, kernel firmware lines) and the DHCP
>>>>>> packet captures are available on request.
>>>>>>
>>>>>> #regzbot introduced: linux-firmware 20261019..20261124
>>>>>>
>>>>>> Thanks,
>>>>>> Cristian Pacheco
>>>
