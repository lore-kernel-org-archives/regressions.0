Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782262;
	b=XOd9EXvJHsz3kOcVTFZjUoVR2YQrn3D6OUJG6waudRJm5JFOmsXy346A+ILTjiOvy8Gx
	 bVVBAVUStRur6Va0uO6GaxOvStbbMPY2mNK44f+i+iFtUKpHGMKODfk5pMShpS5GgzUQ0
	 8NzHFe12wBrNHhwH5qbfGKgnODcVId47L5MBrHX+r1RhcZ4/zHIZerNFH0vKRUL+6hIPu
	 TGDUy4SAbOsiVc9EXM650QjvrAPyh/a5hGeVoLa2Ow+Sbk3h5WYJNDoQEl03MyaiKq6xG
	 X/Ur+RAXJrYd0XVsiHrHWCiPuX4Et5ZxgiGVnkKf6WiwcRsZJ9tZGOGGoZ5Cb3vBa0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
	b=U6C07BM2c7zxBHhqKpCY9A0mNfdDd/kHwqBvhTObtX4T3JKwGWOD9aOJeh7wnSzC/SsY
	 jtclO4/YYUn18h7VGXbBlweVttosqm4GXskrzuyEmuTCjfgWUbFWGR3DIMv+Nila0IisE
	 gGAE9/Faq6noBlZ6+KSEzCNlyMaq7y5yM8Db/FpUASf7jHWF4eSgD2jfqTTPi1svLaxzE
	 B29YiEttgqx9TqMUMjYvfsGZkchX5qrI1aMF9U7pW+IM+IKCteoNW5FSpWSSJn5FaRMmm
	 qxFWlJrUaX4BP2hmwja2RN7nSe+gvPbTITdYGIPKSXpcLWNCke1C6ZQTIllI7FySJyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nyz3Z6zE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Psi2LvIT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167E3606A31D
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 02:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 167E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nyz3Z6zE;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Psi2LvIT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkMBU3770232
	for <regressions@lists.linux.dev>; Wed, 9 Dec 2026 02:11:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=; b=Nyz3Z6zEsWw/4tqU
	wXsYd+dSTxNgoCar9VCGKcIIYz/UHnxKdBAg9xeqvAA3GZCzW7gl3Vycs6oOiP8q
	S3eneS+c9jXARYHDcbPgTO0uJlPgMlO80T6sdgYp0F02rBZvJa2oAztQgnIcoLb8
	kdfghNWJx/B6cCmi1qcDMDicxPQt45GIyidRxwn9lUn4jXrnLsNbw/Y8jhqWVvpd
	SFqGvM6+jo12rCqeGkYhBbl5E+qOSoFpdkcjFltHkM8dUk3udcYryskjCeOuv3LZ
	Rw9oJ3+V/iuaGt1wjMaCfxzjWRQUbupBxYAQ0e5I5w03QBcP8RtjYtbahN0g92st
	xT8HVQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres96r3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 02:11:00 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04046f427so603245ad.3
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 18:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796782260; x=1797387060; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
        b=Psi2LvITOaCgKgXj6RcWwnwnIPqMExdJq87XfxoyJYpKuKPnFO4zJ0gNwrH1BhsKSd
         oHW/PBSgB1Dm3C3ZT5MnKWEGHXTh9SZWgKNJ284mJGXSJ8G3EMrDIcA2u9EMxi1JocoW
         9pPd1yx/D+zXGQd2elXYLSHz5Qa1T5Urj7jrYAIkds2OLS/YchQ5rPpwQ3S3nHOe6q/c
         3wSvEQm8N+X3GL5SUfmYEPXvsIYIpoq9IFx6JJjQO6kxhe6/dulQ9bxTzwjmjLhuJtjA
         12w/wSvfE4HQPDvsy9r9gmucbVeYJExKKGZSlVdFFUcQgvKFJiezqyZyw0IEhNwccKBp
         zDbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782260; x=1797387060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
        b=gxVePPINk0lrXN4NzNzjsjbJLt+EapWn1aAfUoAf7B5ua6YMdpXL4LpH3xOl7Uu58g
         /RxgjdMboS5crQBS1TR1BhZ5XcCrj2+tCLjPAffhnbZuAntFV+P1iYCNU5ku6hnyunf/
         oEFjNLDs59B7UEwSfPhtgtc8xiqMbSVP+Wsxj7+4DgzTPS2Fb7VcYAQ8EOOAmYIt6asG
         5O6jrwgpQjRdl2wHawu1js3JzdwTHp4I6WLPgXi91vsJAcKQAQOWF0nKMLKRE51JsKgn
         VfkuvHjTDB3SWvIkemWAHcfF2iY/hYJuHg+ME3wLLW+AFCdhHJd/N/BLQkji++y8cnph
         X0yg==
X-Forwarded-Encrypted: i=1; AL+hErH0Z28DzNSfb9mfDnvsiv5npmxS0YUDD9ux/s+aCM2ZLf1fINxRNusiuEf+m9fot+ZoRTn3vdVmysubvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjlt3EJVhhSPg5swS3Om0EXGL8hSQLDOTayYojxxwPI07NqtE2
	YUACA9CJylYphKD9ju4nS8a1vtCxU/GSnZgy1EP+86FVa6UOqyEBlg9gC7Gf9Mh9MBtaB3X3bCP
	8Rsq2EarWkuIocUFfSToBM7QXwP1vsOq/QeNeeCBXyePQDZb82pGcXh+DOAXX3hbK5Q==
X-Gm-Gg: AZFdTZfy4kwr/fcSWviS2IFs+Ofo1TVyZ/RyLG2X1lmOgaF/Um5vghq8DsVFbJVSMML
	luT1Z2Ylqz8QY9nh4cn9wtOUUgZ8CRifiVOxg8SJLny1GYJ0FX+fxWQdckn7S5IL5wRnYcnLOA3
	KwjilhULNywUiUHVdITO+cJ8E03TS69/hidbvUFY5tdVCNUqyTIsxz+Lc0EVMSmL1hI0nUiBFJ+
	uQSzdebB+VE5exbQvGOg7a9PH5y5Y+6K68yducC9eJmzV6HlBUJ7D+x3uHWfhq3BvZIqSFn1DFo
	N7l19ZVpshSSbAWBIBI1QzAUgkkAyNKbA/6YkOXe7uSFSAlMq7/0wbGCaVBXUDIv+w9SBf4k0LJ
	LnRA/29R258dtyPFJe3rREYgc5mGApZ670EyY3DIZMwY7mvhoTMPvHEZWMXrxTHQuQhC1Am3z2y
	doCraq+lm1Dhk1+6882Ur7ORfDcB9qlzuzAEFIMg==
X-Received: by 2002:a17:902:da8c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f42c33bf4cmr21875765ad.1.1796782260228;
        Tue, 08 Dec 2026 18:11:00 -0800 (PST)
X-Received: by 2002:a17:902:da8c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f42c33bf4cmr21875365ad.1.1796782259697;
        Tue, 08 Dec 2026 18:10:59 -0800 (PST)
Received: from [10.249.16.126] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cecsm5002495ad.37.2026.12.08.18.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 18:10:59 -0800 (PST)
Message-ID: <b7a2e639-de3a-4023-8a1d-30f3799a7424@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:10:55 +0800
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
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO
 Transport_Unit_Size for HCI data path
To: Marton Toth <marton@martontoth.dev>
Cc: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Greg KH <gregkh@linuxfoundation.org>, luiz.von.dentz@intel.com,
        sashal@kernel.org, stable@vger.kernel.org, patches@lists.linux.dev,
        linux-bluetooth@vger.kernel.org, regressions@lists.linux.dev
References: <20261125143828.554045091@linuxfoundation.org>
 <axFfOf7RbS51mN8S@x1.ze-it.at>
 <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
 <1796755965.e9e408db17dc@martontoth.dev>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <1796755965.e9e408db17dc@martontoth.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX7AP8FhrHT8NK
 +oaauwO4Udp4c4u8Jn74zvbi7Ldli+j1AGJ3PxhKJzu63p1kpf3Vfxv6P7T1ajmxDlJs5Hu9T6w
 3bJXePFN6wFRUlqQvxKNDXXPAkR2j+o=
X-Proofpoint-ORIG-GUID: 6WHF5gz1-Ay2lfkOhrTE7CP__UF6PS5b
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18b8b4 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=_k7rTUOjGS7FmVsflXsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX+iJfyigwGJAM
 +pwUcFGw6XtjdYUrgw8dOqz3ZcAtk7J6YecA0CSbWjNLU2LWj7kezYOGt5d0YvYTFQom/GMcuOa
 /9Dw3FSIYGFv0/XZ8b8mZcxVgF1eKCpwsg1g1arxgb1texOi39CO+PtGZFxjLdr79xD07KHi2e/
 vFJEePijoDIcxiSij1lCPsn96NaXgit0b0+hPU9Q0oLSuWP9nmXnPifWvKfkGOK+AuA2y0m1a5a
 H/gVw864rxhJztu4QxDovOtLIcaP8LHzYuLgcw8oUo54QTRIl4o4wjvTQLbeCf7xg5/eWuyr8Vt
 qTbnDbO3LNIxHQPaxpazMDWbtuVjWxq6eYK1zpkIb4sjRunSLgIov1KK0W6cxP35tbXv5mAl8Bp
 mCSZsCL3AsWp8teTKm/PebbjFAZktgJ9wZKcv5tRRiAqzeR+l8hcMNDSpIN5TaJrLozgQYAxSy/
 UBrqqpdsxBO/DC/Cm/A==
X-Proofpoint-GUID: 6WHF5gz1-Ay2lfkOhrTE7CP__UF6PS5b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006

On 12/9/2026 2:52 AM, Marton Toth wrote:
> < HCI Command: Enhanced Setup Syn.. (0x01|0x003d) plen 59  #382 [hci0] 1.728987
>         Handle: 256
>         Transmit bandwidth: 8000
>         Receive bandwidth: 8000
>         Transmit Coding Format:
>           Codec: Transparent (0x03)
>         Receive Coding Format:
>           Codec: Transparent (0x03)
>         Transmit Codec Frame Size: 60
>         Receive Codec Frame Size: 60
>         Input Coding Format:
>           Codec: Transparent (0x03)
>         Output Coding Format:
>           Codec: Transparent (0x03)
>         Input Coded Data Size: 16
>         Output Coded Data Size: 16
>         Input PCM Data Format: 2's complement
>         Output PCM Data Format: 2's complement
>         Input PCM Sample Payload MSB Position: 0
>         Output PCM Sample Payload MSB Position: 0
>         Input Data Path: HCI
>         Output Data Path: HCI
>         Input Transport Unit Size: 0
>         Output Transport Unit Size: 0
>         Max latency: 13
>         Packet type: 0x0380
>           3-EV3 may not be used
>           2-EV5 may not be used
>           3-EV5 may not be used
>         Retransmission effort: Optimize for link quality (0x02)
>> HCI Event: Command Status (0x0f) plen 4                  #383 [hci0] 1.729700
>       Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1 #382 (0.713 msec)
>         Status: Invalid HCI Command Parameters (0x12)
> 

This looks like a controller firmware bug

> The retry (#386) is rejected the same way. Transport_Unit_Size is the
> only field 3efdadae3a25 changes, so this older Intel firmware refuses 0
> there regardless of what the spec says. A spec-compliant default still
> needs a fallback for these controllers, e.g. a quirk or retrying with
> the previous values on 0x12. Otherwise this should be reverted, since
> it breaks HFP on existing hardware in stable and LTS kernels.
> 

I don’t think we should revert the change since it follows the spec. Bluetooth v4.1
introduced this command and states: “For HCI host transport the Host shall set them to 0.”

We already have HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN, which falls back to
HCI_Setup_Synchronous_Connection. may try it.

> I can send the full btmon capture and test patches on this hardware.

Please Also add links to these discussions for context.

