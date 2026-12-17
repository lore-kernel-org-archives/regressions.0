Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532332;
	b=eybM+2ApDL9hcol9wGcdNy7zTpr2dolaHOLisZCdlNLce9QxptuJJm++TihR3tRaDY1u
	 ccQYJJK4sc2ZyXpVQJ9haQ+fxyLFhvaQ8A6zKTREE0W8CWHwHrEId1rvE+qXtr9gPPxvi
	 RG6j1OKyjYQl42WpY9KdEkT5bJVO4BY92lnnUGRKtgRC6JOdPSYEOezyq4Gq6aw+70DF5
	 OPS4AGnNDFMqJK9/42VB0ywqXE9iBea7l4LLF9JEoKrCTumGD0COIJvaDeUZpFF+4VVDN
	 VtQKXd5abcWcZR+jkRXADbGjRhoWpyDl5OoKkuRJi4QDkqnce+wJQUhooLrBkSq+P1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532332;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=pUfcF11zebJNOVGU38Une4q1u9rFJbHHiiM8Dq0eLIs=;
	b=i3imoRfj89VocYBGItq8VBpIK31GQ6JdzY2xZWRMTGhRvtDt55I+XFbKrEFip5rZ0AYi
	 KFyEzbOwsGEXDnArck/PLR5MQxOvveaVYHjddglOHqpF+rWg235wiVW8KgJR3inDG0ypT
	 7zjwmuliwuCnwgG9g5mabfSuYn9X1kfUmwZu6zleuqaG7KxtTWyW80c4p9rYB4vTHdVJd
	 v5WTsoGrRAgdCzFBnbpKJctFanYoLy7lG6IRPCFlBLXGa+Bg0saeyZo8elDoPcnXzxgOg
	 0/dXVaHhN2+T1wigsl+FsaAEh25hhupRcJVgmKMugfQzAexFr1oGfHH/HDpPOmfBwiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hGBnjA3D;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA39606A31D
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 18:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hGBnjA3D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797532330;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pUfcF11zebJNOVGU38Une4q1u9rFJbHHiiM8Dq0eLIs=;
	b=hGBnjA3D5HtrP0o09JAZmCUB4rmWKTEAj+0Z+KqLf456PF9aVzRO6J12aJ2bK/23WkxWrB
	1iHOWdDSIJtkeFrK9JfiVpLafNatEWFXnO9dzRboVEoCZV09Nc5Gn5GRl0Mi4DxM/nyKJ5
	eIVDlbXBBoAihUCEg6nNMw3cCwKgRZQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-538-KuhIlN-sPza0nq6j8hokHw-1; Thu, 17 Dec 2026 18:32:07 +0000
X-MC-Unique: KuhIlN-sPza0nq6j8hokHw-1
X-Mimecast-MFC-AGG-ID: KuhIlN-sPza0nq6j8hokHw_1797532327
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so9339025e9.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 10:32:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532326; x=1798137126;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUfcF11zebJNOVGU38Une4q1u9rFJbHHiiM8Dq0eLIs=;
        b=y2x8QuohSPE7JP5vrwVwbu0aTy+JMzmCiIOgxU25XMasPaodEwyt54bZr5hW3JM4MP
         QeUZbs4d4XAbSc+hn7XsBET1p1SjwPHZZLAO3rt+1Aq0kLH4TnjDYUIvu6PCyMT5idEr
         NANAFM73HXeIQj1yj4CmM6KBvrJ2/fIGFKDPo4WzAw8Zw56+hd3wWlx5j8jKJL6mFgVp
         tD/fZ+3Cvd/tuia59i2Yl/+5SqQz1CThXPS06woh8JoUSlzYw+TgJ9Sxyzeae9lchNRr
         DWNEvEP1YobLjuwd0zmNVUFIzhMcfFnPCq3an+10tqOsCBxprk+2gJWueKz/f50wLiiZ
         BMAg==
X-Forwarded-Encrypted: i=1; AL+hErFRpQxKN5NYdRJwCiAUknv9JXat/Os17dg0UGGLRVZKVUDiwJsv6DxT0ih68OqDoNyULznyXypf62jYNg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGf/J2DrCohMWKekSjHg+BzhfibgVQ6Rk8f74DWuIA5/m+gMpQP
	Z2Yc5ECw4kzIgZ/m+uBcn9hFcdgfvzBa2kQVpYUb2rZclpobbhAm2Wozh9mXr3M12kW+a/1DTKK
	FzrzEl9cvyKX0y92IV5ZYow1N62GYcTbbdaLcXjkgxtoO6qYrW2Ko0l7GSOnwa4im
X-Gm-Gg: AZFdTZel78QQhrqjz8IOTqPTL+RgfjYUmuhcPsFZsYZIG+KTwcp+1qg0WvoVE8P8I10
	uoqQDlPwXprrgZWw7eIY4MLilluR5aE5ueYW/JZspWYMFdjTgAuIMjs4y1IY+OG1anALq+USwrx
	DrMNU3pthMY6jdCfNaEEoIV4CeiOVsjnUyfdcDhpaCqTRi2xGTzY4TJair+ornWuLwpoVVQnzv0
	xd9UfW1QG9P3PPRd46dxYddUb8OntYtSdiYLPOHbETGwJWfZAnTLMgjLI5IQsHoUbY9snDLTzAv
	7/Giev8S0oiD5DadFi2110TOYqqPDQEyu+KkByxyCbgjKBfbO3ZpTzLA3vOZc08WJ3M8LY+8X4F
	GXpg95FbBmyKLGRaN2hgJaVdL9FLdZu6U1KbaCW9Xlzd4B6TAPUI9COy6ZTWoU2145sck2p9WSG
	WHA8tOkgZ8rmcj55iIis8qqoTcd6TZ+iW8ydNK9QeZOe7DKVOVfDhZt8w=
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr51270615e9.4.1797532326646;
        Thu, 17 Dec 2026 10:32:06 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr51269565e9.4.1797532325511;
        Thu, 17 Dec 2026 10:32:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm3864445e9.0.2026.12.17.10.32.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:32:04 -0800 (PST)
Message-ID: <ffcf504a-7a4c-4082-9ad7-3fd56c2eb540@redhat.com>
Date: Thu, 17 Dec 2026 19:32:02 +0100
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
Subject: Re: [PATCH rtw v3] wifi: rtw89: fix firmware offload masked write
 values
To: Johannes Berg <johannes@sipsolutions.net>
Cc: pkshih@realtek.com, ku920601@realtek.com, regressions@lists.linux.dev,
 Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>,
 linux-wireless@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UEK4crCEgJcFH-ffScDukEqAuV95vzUjziBaT3aF8HE_1797532327
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 02:22, Sviatoslav Savynskyi wrote:
> During packed MAC initialization, the masked I/O wrappers position
> data within the register mask before dispatch, but firmware offload
> expects field-relative values.
> 
> Move the shift into the raw masked write callbacks and pass the
> unshifted value to firmware. Convert the offloaded set helpers'
> bitmasks to field-relative values, including noncontiguous masks.
> 
> Codex GPT-6.3 Astra identified the defect. ChatGPT GPT-6.2 implemented
> the reviewer-suggested revision and ran callback and build tests.
> 
> Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO offload")
> Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslavsvii@gmail.com/
> Signed-off-by: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
Since this is one of the few open 7.4 regressions and we are closing the
net-rc8 PR right now, can we pick this one directly in the net tree?

(with your ack)

Thanks,

Paolo
