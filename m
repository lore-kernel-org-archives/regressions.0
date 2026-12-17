Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533183;
	b=Th6TvZX3tR6vV2/2XiwXhYGcTDIOFbtl9B5SAojFk3UZ0ICd4SmPq/TxQgwSwpvXf2aX
	 SYzjp4bKTK79YWZkYXft+zSROVa6bIuP3d3e+LC6P5xj4uVRq41rSnp+MGh0j26qkEBHf
	 enT0d8njLqSeHrhRYNTp9SNNToyNMmxDsUtaAoyOnX4u0KIwcqHrODs8Q5AKjWrgxCAXb
	 sgic0ke7BE6iFwEbTSU+isK73s1P0Nor6vE0SL/AUxIED6eyqf2+2xB4PL/mBPESy5Qwx
	 YlucwGsu20P+IOIEr6iinpwmII0bQo4T2qwZx3QC+09OVD0AY/aL5JdYVx42nbgQHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533183;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
	b=y3nV0w85z0YJcnbrIwtuxeZg9rGupQXRTS+/Jkt3tTPGF5OIv0Q4X3H6tn0s0hxxO1F/
	 iYyuhiC4xNESqW6plDNmlggVAG6Em7XSA8+aAYs1KPCqyKkA/KPaoy2XvrKfqpuR9L/2G
	 W6QPuC++VSQPN0SGN/NUt2K7+H0/MVGJ79Og45bJFb4dd3OeH7Lo67FVf1ys4e0uFHLcY
	 dJ4vPXl3QpKVnUz5yp6Vj7XpEtXefkSN5scIn8cEtDwbPByrF+oEGN/k4KOskVkohAL1P
	 uzYaCs++S8Lj8GwtLJTgIU2rGXsaVqn8hURl4blgrFeAZE6+PCv0ANtY647eiVZEeGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DUWokESQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13572606A32D
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 18:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13572606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DUWokESQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797533182;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
	b=DUWokESQ9ht6tb5zjN116c0UDt+7yV2P/WIfcBuQDB9wX9TXtkf7V2JcAWw3bWuW5MpayN
	OG3GhNAT8qP2ScsZULyOhyhbvw3FVYngcNg5fMr5+THavIFrtj1Wo6z1UMgGbrlVwjR1ma
	ghlsogPK7gE3ZAjgbGq4P9Fx0esgCpw=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-679-ST6IOMu0NhyLQzyV4kRQ7g-1; Thu, 17 Dec 2026 18:46:18 +0000
X-MC-Unique: ST6IOMu0NhyLQzyV4kRQ7g-1
X-Mimecast-MFC-AGG-ID: ST6IOMu0NhyLQzyV4kRQ7g_1797533177
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e3359d4d4eso823528f8f.2
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 10:46:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533177; x=1798137977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
        b=rNuvn2DGSrGaePAzOoYuLiluMtnUU6wSzGOd9kRVLuXxbZ5QidlcNqUY3qHUWyFVWs
         rVm0YRP3MclHjyFdBVrpEvXrI6FosX93VeKLJPYX4rCIpd9657zANz33Ed2i6vJYV5mr
         czvbvrMdwQMBD5ZMY2/wo8dKGl6p9pbjTPfssgbhfOW93tV8A9Ylo+HL8g9O71VaEjng
         NCQZXRxsEphoG9ARueiaLGWUkP6uehg3LF+qPL8a0KX9xS81kdgWSXPhsskSp6kKbCFp
         dpDBu2SSReaztKbq92SviPJpAazAGruJNcsfue9B3/8Tbig14dQ5O8X/K4JDB7pGiak5
         vq8g==
X-Forwarded-Encrypted: i=1; AL+hErGUtHfW7SmM8U9zFUlQu2ScCIOzBsE31q/nwJkQaXHV4ySkKIP0Ah7zd/YBK2u6krQ1f/9de4Hf//SK/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGj7JR5JtQq9vXO7zN7RkmxJBXtKSt7PH2qrs/u8I3a5+9Jqh9n
	3Ye+EN4kzIQCF5XFPho2Kzg5EXgv8np1nFiZPdPjuK3ahIw0nxstLa7V8Sfw0QUy2IEiOX/SQQQ
	MdjtGRCBbDk3cBMTUdBmicbm/m7q+pnXtJjN6+S03j7N63LSN8tUIBDoxzkzl2gRU
X-Gm-Gg: AZFdTZf99QsmiiSvo6HOXyafQaTTg/yf280vUwkNqABp3AmIPu12dsjgqbtn+tbxVjy
	umsc9wVmQlgn6mlaB/dzGw1kZWRLp25JYLzQpNtDkXa9A4Ph0Ua36ZWI9nQa/OKu6HXjWfAN0Ky
	jBVRvNU8KhfCAlnDTbDBhik6HUOTmZBZ8sjd7ii+YdTWrZDdqb5Wk9eVT/+hZt+equw8unieKzE
	jJfjw1xi6mVI8a2M76d1AcYqtx7ko0vbgbkywHvYF2P5bz/DckIrHy1Uwfnq/f5vLIHpVngCKnO
	fWkKbV5q9NL+xGpyk/Dnf86lGRKVvo3FXYWLN3dS8gwQAATCsh6lfMtVuiIEqEEjMj9UP8sxi2m
	Qx//f2kmD0EzdNnlfaffZnquitBihXvIyABX7Ulc73JA9yqFj9gJDL5zk9c4RW0gaGGi3CtIura
	dX/zyF+R9bRlH2mdZjeSL60caoKNnD2Xk9rBoz0y7C5jn1ClnQ9wm35dc=
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2014 with SMTP id ffacd0b85a97d-4ec55622151mr3914375f8f.3.1797533177275;
        Thu, 17 Dec 2026 10:46:17 -0800 (PST)
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2014 with SMTP id ffacd0b85a97d-4ec55622151mr3914333f8f.3.1797533176823;
        Thu, 17 Dec 2026 10:46:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm15274239f8f.7.2026.12.17.10.46.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:46:16 -0800 (PST)
Message-ID: <eea30cff-6992-487a-95fa-3f6911195f45@redhat.com>
Date: Thu, 17 Dec 2026 19:46:15 +0100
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
X-Mimecast-MFC-PROC-ID: ggih6tp3h4E2T6dmcnfpATqGwucZWykRgN2x9pA0fEw_1797533177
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
Yes, we have 3efdadae3a252b14ca1f62b16e31a9aa7c5d30cf in 7.4-rc3

I'll apply the fix, thanks!

/P
