Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534121;
	b=KudaD8Ye9yCJqvJkoe6eGmI5BVIdf8EQnDZcxDoqVBUBVArpVPIw/pk+ghnunQkMN/ml
	 uDvZD8a7JiWthjtT+eBaVXsEy9Y0BvntAxT7YH2SxqP3Q636J7RyaphM23iFxbg7de7b9
	 NafOl95d1iuj6ZRu7jzdQ6jn8BtiE5Hw4zY1nn0kLNYsc28KHGR7jQGyEvp7dokd9S+rL
	 OBMxqe+3N+HdEQLjzTc195pUPi4BPcT1cnHxOF0SYSyTwa91wS7vRrKKM1iCkdVT1gawd
	 uz9klvoPjbxoiQGBImhCu1dnOfPjAosxZtU9T1V0xVrYmZuYaF1jE2fucoEqyiYmuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534121;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
	b=h+9VY6erCXVmH3SMUELmUkUd/Dyg0FbgR/vqpAMFjbEvyeGQUQnuPWo029WwXpPY5vyn
	 O4mZ/u3ENP0/wE5UAdc+dyPo+WBTNfGA7KojEQeFBDyYpl+ncBTdpYB7Z4jZDTznWZ7PI
	 cBpKQQNTou88BhDXpbxdT4/3Os2XGF9E6AiwxrDEOi1V+ZIbxQ4Le+hz9yzi75rUWrc3t
	 WWic1pZ214L8oZs68EmGIp+bNzsXbg3IfqC/aV5qiffQKXLpDwzWKAtEQPOxsNF9rdwKG
	 hlAv4DQh2L2RhbswQDdEVCET9CXnresfpNHt2EnV3NW0JGCISFg4NbliXaoXUAyM+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SECEZ0pT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45859606A339
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 19:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45859606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SECEZ0pT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797534120;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
	b=SECEZ0pTw5KTX0v3ve29MJDQ5Y/RArbTywA2cd8YSQrd6ApC04KHuitQ8AAU6r2BjcVusd
	TJuXgiYOhZ5DZNaz3af4+P8cLJZVA8C1XRP7L7jjW6srp0YruvWSi8u+RuaMJSmNt5rnSU
	jcsO9W+FUruyh2rm/8ade9s075aBu24=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-365-y7GacmG0PYOd7wsBKVIHsw-1; Thu, 17 Dec 2026 19:01:56 +0000
X-MC-Unique: y7GacmG0PYOd7wsBKVIHsw-1
X-Mimecast-MFC-AGG-ID: y7GacmG0PYOd7wsBKVIHsw_1797534115
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ecee62ec4eso213167f8f.3
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 11:01:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534115; x=1798138915;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
        b=v7A7RF7xxBm9sfoZ9dVm5IZJEZfdHzJo5Umu/aYAeEd94Kbq/vKl96yHNks0p03/yd
         tBG13j1KoSlygR7APYMM4vpeDoxzwbZHc6KPLOdLfChyPSHKV9FYTcFMXqEv1DVp3U71
         22JFFBHfg1eb6KX5FehrPAI+NxTvf0S92C6OovgU/dONsEj4wDBj4Cm6239j+/CNA3Y+
         PbFRqU5SCSRkoSAvdaJh5lw4UL/Qtcfz5KACysVjYprx19FyElee4K2C1IiR72k/Gjs6
         DJDe8EtVfjprsdBNYFyanOnZ0l1bS3yDPfIVq5C64K9LkVl3S4CbYiRBy/NHiWz2u3kH
         MPzQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ9npqnMcpQ99O17xSqG8tkwwf05c7gxPTZ01FD+eFbp86n5DHdMmGVZR6NTEApSM8b94OhIFMTKBU+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGuumTRtRQRIKzOWjMQFYvNb0jADgadi02wb3kbwe5R2c/fg/8B
	cOgqp96G9ETV9e8KnjltS9xf7h3zYg9n/PTK7XPrrYU2zZmC3lr9lFFIi0i1qTmGSMN0wNDRniY
	zWVpBUQfl60i6cuVLtitJZPyIZmrnrBTwiR3kZORaADs1ChlBmD9UQAZM6Oam8ytd
X-Gm-Gg: AZFdTZfD1vDBbwyHlEGgNu3cGdz6sa38ym6AXRufY5qBIe87SynlxJgq5xToOwLjbcD
	S0fO4Ny29Vk0Qg9WKZzrhWkudPDeW5K9Ub9FRzkkJlMAF+6g3nyBuPVdJVFR1AIml5U5WuOrroP
	srSuh5Uvr12kv/TTPY4sPhZhFFjH5j4TTQlCBK3iU8pm2qD8FzzOX9pGaXiBrM5nSIb/2E7zGon
	XHUvSV8Rp/bOpf53Z+409WmL1+7Octe0ky5arzPPKaH6X693R47xEvzZlfRmhnc8m/HZeGcNI1b
	FOuoam0UR9xiawSXAkJ0c1kdXNYylyJ9y4BqCKwz9VI0p5LfArxcNkdVltfbUzT56wVpzSCcczG
	GS2yzzuVnM5A5JrlvvB+IP8TISjU1PT5jWtlwzj5ogXlAGo/kCsWdnMmEkWF9C1MGSjIDJSvYVj
	qgVV2kFXcBJY+eQ3A3hzd4PsE2UgZPSeuJDcxqEBP77aiJuMH5ntqcuj4=
X-Received: by 2002:a05:6000:40cc:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4ec1c92bb30mr5546840f8f.17.1797534114682;
        Thu, 17 Dec 2026 11:01:54 -0800 (PST)
X-Received: by 2002:a05:6000:40cc:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4ec1c92bb30mr5546778f8f.17.1797534114173;
        Thu, 17 Dec 2026 11:01:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm3867245f8f.1.2026.12.17.11.01.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:01:53 -0800 (PST)
Message-ID: <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com>
Date: Thu, 17 Dec 2026 20:01:52 +0100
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
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
 regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
 Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
 <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4mEEqZUKuJjgRZKDhf8mDI2s35oJOQjErJI8PHVB84A_1797534115
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Thu, Dec 17, 2026 at 1:37 PM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> Hi Luiz,
>>
>> On 12/16/26 03:31, Zijun Hu wrote:
>>> Broken HFP over HCI data path is also reported for the Intel btusb
>>> controller 8087:0a2a
>>>
>>> Core spec requires [Input|Output]_Transport_Unit_Size of
>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
>>>
>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
>>> controller.
>>>
>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
>>> Cc: stable@vger.kernel.org
>>> Cc: regressions@lists.linux.dev
>>> Cc: Kiran K <kiran.k@intel.com>
>>> Reported-by: Adam Reeve <adreeve@gmail.com>
>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
>> This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
>> right now, do you have any objections if we pick the fix directly in the net tree,
>> with your ack?
> 
> Ack, please go ahead and pick this one. I assume the one from the
> Fixes tag has also been merged for 7.4, right?
BTW the fix does not apply cleanly to net, because we don't have:

	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
					     BTUSB_BROKEN_HCI_TU_SIZE },
//                                          this ^^^^
	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
						     BTUSB_BROKEN_HCI_TU_SIZE |
// 						and this ^^^

are that somewhat related fixes or we can ignore?

Thanks,

Paolo
