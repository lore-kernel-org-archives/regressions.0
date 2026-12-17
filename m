Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535281;
	b=cx0gf4L4+/fbjy1zikWc0f2poujs0w3HsXpCGtZgbD2d6hAJsAwTgnVPVJW7zoO0pXjL
	 YAXcKFYvPIkmrKm2LLvh+v7QcHU82yN5crY57cCdb2yESrOuGqcvwLJIAIT2oneXZ39Jp
	 2N139q2XulRNe5afS+m9kDvMpevcD97jJJzOS8PafVlsC/wc+I6gv0ypiAHo3mJ9/DONn
	 Xz9EibLQ1COK/rHbFraWxTuFvmJjo1jAThw+oqe5GvDa5T+fccbKupUs//U/4eIo+osXS
	 ID/ltn7RgJweoIeMKzfKeYx8NXAv+dNwcnSycuYZgZe+PDd8LBPeVFlGVZSgfM/Qj0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535281;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=qubTKHiYYmtFiV8ZniWIrDmKOtRT8fxxQGYhO+iysxs=;
	b=EuJgq3dxkuZk6AT9oQkLiNPLMCwWyiIB+shmwwBtC1iXzqqhrLCyBN2sTV6vpARWnDL2
	 mXlXPzKqOaKUeqBOoKqmfIQ8ROnYPX41jcCa7avE2w+yYKqVtkx2S8QColE5jo151SlwS
	 9fQTXdwBdqVMRL4OceKyvtjr2jcQQ97cBxP8mi2TezI9/3TFDGP7d2i2u1Q17zSBGCo9k
	 9cPR4/Xw4GLfOwFipG4UrA3AaCwAxQ2pkD+x8EcixjzUAJPLzvzW24EPMCSSdnhNPxq5F
	 9BP9A9lICCZcMvP7K3ah+CwuqSBTpi3hlUniLjd84Yq2wJdWo1AZuihNVQ85IlRGWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XDp+IkrY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF4D606A684
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 19:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF4D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XDp+IkrY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797535278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qubTKHiYYmtFiV8ZniWIrDmKOtRT8fxxQGYhO+iysxs=;
	b=XDp+IkrYb2xEfaN9HKPXjN7Rths6fjI5NRsAU8UEyyfX7t1dcvEKUzq0fiwOgTP5LQGKIV
	mTN+qJHZVVyR7hI8RvTj4H98DDcJvkF7snDSuQ/tyrWBfIwfhb5lSHouBjOFUuCDT6RZSo
	WIOsa3lc4PLqtg/+noOr1cDRqXSDOgM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-341-VS0_s7SHMk-rqYO4TcgGyA-1; Thu, 17 Dec 2026 19:21:16 +0000
X-MC-Unique: VS0_s7SHMk-rqYO4TcgGyA-1
X-Mimecast-MFC-AGG-ID: VS0_s7SHMk-rqYO4TcgGyA_1797535275
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so9923275e9.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 11:21:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535275; x=1798140075;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qubTKHiYYmtFiV8ZniWIrDmKOtRT8fxxQGYhO+iysxs=;
        b=2z7GO9SfTGzc4IsR2gkrtiSOxjcG47MxPeHPYSm2bXBAq4zhT7CQHnkNZgRTBsof0f
         5gOOZoNHsc+56v4LyiOwkrBGsNmoxsWlQ50VUjKqx1bREWlnOIGav8FGePhIK5NOVDJt
         DMP+TZ5Xdilu0/z75nEAtuGHw/ImF7Ys8jjkOESQAjZ/X4TQHaJWIKA1onq4UmENT7XH
         ib0uIDSC1r/uFIboDZ4cDr/AowqwLIryTNijaBnUtH5EtS9I4LkDMjk/FMZiXKuYXumS
         Ac0RTTwDXfNF2oJNJg2WrhdzYh2nAndN1vPTasx++479+FD1JC0Rw1RBOehSWSvwGODp
         8YJw==
X-Forwarded-Encrypted: i=1; AL+hErHl5lXGCaaDDng9CaAIW5nGQeLnObFEWjbB9b637/SbapVh9/nuSPsYyEJoGE3scQJty+TAi3sV3u+/KQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGaK/b3H4YGPJg4NxMtTp5jFaJsl65qJ/kYry3vur08yO6i/rjx
	2LwZxBGjoIxeYAXyp8vCRTar5YbRa1gtGyNMXm5mUefQxr5Ygv/TSvm31nFujTY0LNLBII3Wl9E
	7B+kcx037hZA07q7rQ7hEVL6kqos9BSvWxGsvWKLjtq+9tOjKoUMWmQgghdEs4KOT
X-Gm-Gg: AZFdTZdHgzG/zhz2rzvkrh+3csXD/bJD0qJzJ6/NGPbFq80TQOimDftd6odrCY4mFaq
	CSanGglLtMLpsefbzZ/ebZ92XFViQ2oWKx4hnoyQzTteSWcjGBDwTt1zgvGsf/Sz0+Isq7OEav9
	SnjU0EXcOQq9YfEmBIE6251I/vx4ygH+igETJvj34owiyK6xY5gZ28a2p1cGzYQnlZQCh1EYWA8
	b/LgN2fPPq/hJa73HVSnn2P1wKKXNfBWsdnwFS+4oUqyI6sJRAzjFhA9n4Lihnu9tCESXuBpHq+
	MYYJt6NhQJQftodjXkoO6ZFGz9id/UcpHeOij1pNiDMoJo7FwsRySGe7xx7wuRMnVgHHdP2abfq
	+i10gX+6a1NO3K7MNwfv/NWTcA6skfH5WdngeKlp07CROv3tGRP0cOW2GT8NaQ6jFhprU0SC9Tr
	KV39aUWESO5+cEChREaY6ImzDlHvfQJcgWHlaY5OUhjCAnOf0y8yj9VxU=
X-Received: by 2002:a7b:cd85:0:b0:4bd:9983:35ca with SMTP id 5b1f17b1804b1-4bd998335dfmr73830145e9.8.1797535274922;
        Thu, 17 Dec 2026 11:21:14 -0800 (PST)
X-Received: by 2002:a7b:cd85:0:b0:4bd:9983:35ca with SMTP id 5b1f17b1804b1-4bd998335dfmr73829775e9.8.1797535274469;
        Thu, 17 Dec 2026 11:21:14 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm8194777f8f.18.2026.12.17.11.21.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:21:14 -0800 (PST)
Message-ID: <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
Date: Thu, 17 Dec 2026 20:21:12 +0100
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
From: Paolo Abeni <pabeni@redhat.com>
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
 <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com>
In-Reply-To: <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tjEoO_x915as32gBRMVnlYpPzzy6CL8Qh67sMznZzPU_1797535275
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 20:01, Paolo Abeni wrote:
> On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
>> Hi Paolo,
>>
>> On Thu, Dec 17, 2026 at 1:37 PM Paolo Abeni <pabeni@redhat.com> wrote:
>>>
>>> Hi Luiz,
>>>
>>> On 12/16/26 03:31, Zijun Hu wrote:
>>>> Broken HFP over HCI data path is also reported for the Intel btusb
>>>> controller 8087:0a2a
>>>>
>>>> Core spec requires [Input|Output]_Transport_Unit_Size of
>>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
>>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
>>>>
>>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
>>>> controller.
>>>>
>>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
>>>> Cc: stable@vger.kernel.org
>>>> Cc: regressions@lists.linux.dev
>>>> Cc: Kiran K <kiran.k@intel.com>
>>>> Reported-by: Adam Reeve <adreeve@gmail.com>
>>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
>>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
>>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
>>> This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
>>> right now, do you have any objections if we pick the fix directly in the net tree,
>>> with your ack?
>>
>> Ack, please go ahead and pick this one. I assume the one from the
>> Fixes tag has also been merged for 7.4, right?
> BTW the fix does not apply cleanly to net, because we don't have:
> 
>      { USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
>                           BTUSB_BROKEN_HCI_TU_SIZE },
> //                                          this ^^^^
>      { USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
>                               BTUSB_BROKEN_HCI_TU_SIZE |
> //                         and this ^^^
> 
> are that somewhat related fixes or we can ignore?
ah it looks like it depends (builds fails otherwise) on:

https://lore.kernel.org/all/20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com/

I guess we would need a small PR with all the tree patches, directly pick them
all, or eventually accept the regression.

/P
