Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532670;
	b=4gKI99kPHVP+B+E9k/qG8SfuM9vaDaMoagPNLgR4YwqstS18XsXb5pcujunnTmrz9rl0
	 Lk+ERHS878HlpV+EfDOvP3NQI61k9USssSai3OacN72lYZ9BDiNArTkYALJ0vdJ5DobrF
	 sSZOEcuVxlbNwE93cAlY8L1KJkyncJh4h4rPKWU/cdZHbwCyrHsn5iBCkQKkx8hxyMXFP
	 2cOgkc+TPPhN9s7zSwb+c5xfaGu4nqD3GEzedT/qVg4jw4eeI0tKogONjpabht14rFCyR
	 dM/9aqzj48wrLhkq4mASrNO5UkRMdasGfiXkeF4MWdzEQ+Po0Bqmeqieohx22npt2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532670;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
	b=N+iE6UZNt5I8FDrhlu959S8oxclIATOKMMucq9SMcGczuNYAXWMCJXUgmFhox4gSE4kS
	 /wRuFqazYavngkNk/x/ludHsgGiV5dOO6cEtg56dY7Qhwa/VqzhSo0D0IUopkD9gHjatc
	 IYq5ctqak1vhubwo8tnKmoMVcpxLaiL5x2XIal5e22h5iRMmp9wjpqqiWJAv0unCr6KWI
	 CLaotMreyRSpOMke7M8PVgtkPfYz7RFgKEhGPgbRWcD1/gBm1gx29WoaF3h2J8wXYbdKx
	 u+FeJ1bmojjqsTm8oR/1aQnhIxfw9oWFHAaJo/yOxl2kntt9YEhpZ4X6Pl5tPxO8Naw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iljzN6n+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CA5606A331
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CA5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iljzN6n+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797532669;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
	b=iljzN6n+j8MoFYYaD9DfvQY3o968Rhhi/5eHSJ1Oz/X/W3KHje+lWJFjifinT7FLZ1M9BU
	sWLjyciVQu6lgJnyrAwN3a6pbddFmFMrE0b/lrFG13edDfCqRcUUUEg0WY0zNxknNL8qP7
	He/4+f7fxXRA3j3giEGyO29EDRPwWXA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-311-UydPIo1uO_u5rL6AHkNGfQ-1; Thu, 17 Dec 2026 18:37:45 +0000
X-MC-Unique: UydPIo1uO_u5rL6AHkNGfQ-1
X-Mimecast-MFC-AGG-ID: UydPIo1uO_u5rL6AHkNGfQ_1797532665
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bd98d7bcb3so9984725e9.2
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 10:37:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532664; x=1798137464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
        b=FswT49vC5Dh3KUfaXoBSf9/Yw4Hu3LXWqnE/KumARyIKZkWSh069ic9j2ngPywcUw7
         DAm6CegebaIi8AHrWdxbT+Zwhvvs+4XL8n1xJQUK9AW2SmgAq93bj0/WAzkQPhm+KIAa
         zb/oC0xcvZ1zLiA67L9DCUGM/GUbW+b/OFEIvA1Al/6uGWwzIpIe3FBvto+mdtgxCYMh
         ejEo82xzeLhmdsIvF20LG7ohUop2P60AV/dEwppmTCsdaIofi2t9PvvAGh2xt/LpXz7m
         JrAl4m1rq+tdAnyh8qFQg7JpmRrS30c7qQ7Z9Y2JVbFYF9FykaEuvaie3ozpmRRhLTxG
         4Vew==
X-Forwarded-Encrypted: i=1; AL+hErEBU8hUi0Hzo8Lid+s/7ogp42NhcJ+8dP8QL03UCnWemuYfooyGFWgmGoGLAXX/dIK8gf1oUgImrv/zNA==@lists.linux.dev
X-Gm-Message-State: AB4q+uESv7NHpIoqEeAPf3Q237Qach5WGw4486PvqzbU+ERpz476a8VP
	Y0JRNN6+2ra1OjUe60A4eMcMiyvwomWvzx49pIQLpHCj6dgkQpa6eUee/DsHRvsIUFQZ8OytJZl
	1pW/8HAvIbNkCeV932kmAtYt2a5HJplZziBUdgWBt0aAwgAPTHMZNsAsxiTc17sB8
X-Gm-Gg: AZFdTZcLqZ5e3bMvzHGSL68ERNKUlspU9CF7g59tXySns8zl8faMaIYOfcbNMGdgf37
	KUhJbb5mfYt6KmVpS0PYGrEXsmG8tCpYTpzpw7BQvq+NenNX/SUoORW03gXwDQTAXHlNDBKlGRU
	eWobjoLey4SyCS5QP7cQ/Ocj4jHTGzvD8a6z9QnCnLf5JKI/hU8dNs5wcIH5UtpLh4r0W11Voya
	tq9izqsJmszlT+06HfIDLddqD74ucbxnt60dY1HGoD2M0R9l0Q+L2iOWwprou9+Y9B2sjU/nlLY
	o/yzBjqVXd7a79cqn0T4NyjQ2HgLvqnLGIk3A27R9yO0lYRdlnjfS1Vx91sSrrX7XifJyNwTO77
	ci0nipFuCdv+eokckBWM4kX+wNXFQ/IMBph8iYRVBwpiOuN+e1ch14IAKU4TdR4PlLpDXz7EK2Y
	YmqH2SCwJsRXfGDcwdzUN/A3erqJVU8dZOM76/ltaMclzp0YZWPE7Jrz0=
X-Received: by 2002:a05:600c:3f14:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bda312216emr16298145e9.4.1797532664652;
        Thu, 17 Dec 2026 10:37:44 -0800 (PST)
X-Received: by 2002:a05:600c:3f14:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bda312216emr16297685e9.4.1797532664264;
        Thu, 17 Dec 2026 10:37:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm253094315e9.1.2026.12.17.10.37.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:37:43 -0800 (PST)
Message-ID: <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
Date: Thu, 17 Dec 2026 19:37:42 +0100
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
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vE5OPxIN2lqkMGRG8K2oHo2TbHGUtpuG5KroOjcoA_k_1797532665
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Luiz,

On 12/16/26 03:31, Zijun Hu wrote:
> Broken HFP over HCI data path is also reported for the Intel btusb
> controller 8087:0a2a
> 
> Core spec requires [Input|Output]_Transport_Unit_Size of
> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> but this controller rejects 0 with "Invalid HCI Command Parameters".
> 
> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> controller.
> 
> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: Kiran K <kiran.k@intel.com>
> Reported-by: Adam Reeve <adreeve@gmail.com>
> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
right now, do you have any objections if we pick the fix directly in the net tree,
with your ack?

Thanks,

Paolo
