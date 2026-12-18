Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608604;
	b=dUv8pe9gn5yZQK1SnZuK1Kn8E5smJuRy86d14bl4B5QEWbacjv8Daw/QJrshrDJ1noAZ
	 V2KL5LiaXDh1Y0wcZuNZFEv/yT92gG9jMPJgG6Hau1ZbC45RZh2MEQjB82HfNARazqULM
	 Fyql9ySRvvhFwUOM7ZIqXIIVpPmVBM7sLcvE98WaHKW6i21smx40ojguUMXTuNDmDroa9
	 UUORou9NIrHQm1lLphgU0uNrmTxQANAPZwjyrPBEsaGKj2Ei/bOaumqhHbF2EwZDu2QhH
	 cMZWNJ+lxOmpRTngt6gvW6kqiAlsiY4qVbfGW/gJP4rV0ikXLIMfHKFWEsklVZVydWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
	b=AySVDRjO2T8H9h63lORw8p5aefQ3OpUQ+IKRzf2nOqE8uwHQkkn3K4cLnvmVpV7aZAEc
	 ZZZ57tORMbS15oKMSrGjHPhjUl/Bw3Z+orTMtpr8tgWbyKYSr99948x5V7amQSmps4lQV
	 61M7oLzkbeWjCVylN2JRBSYcsdd5qpjtgsI07hY8fWu7K8o2P2ovfdftX6yUP+cXHjH3g
	 32QCEscklVMyQs0bpZbOaQdBbzDj3Oa1JOBbHCVenl9bKMdRRQ1JUalDGHhzknLuy3f4b
	 yYE6U5cBvpQMOUWUUdb/pF/b2Y4Ydqf/zVJOJRRBbZGmOGlDaBcFK1eA22Mjl8xFOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ymDmhko5;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A491606A333
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 15:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A491606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ymDmhko5
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-580417d2c44so1235318b6e.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 07:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608603; x=1798213403; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
        b=ymDmhko56JqwT2R/mGqmaUtkYGEhYpvylF2ahhZ9pJlg8cXENpRA2Ea6oeYRya37gN
         CtdLaW2nx3y67RDc0co8pWzdxUv8Lzawv1sXFSu+jvyjhUIqz1ItlwA+nEmpATIl7fYG
         txU4eS3YrZ5M7xJRDWc0Ri+teJQkZtXQr8p1wlSxchIQypwn1zyVFBphFXFGbRJtrT76
         5aWiWs9db9WcdT6edJzGDLtl3dIjNc2uR0MoiS+1Q4KNmzc8HpEh3DA1dzA6hM7d+WB0
         y8ElGdubkp+cj29IUbmiDdQSGfQ1ezxUZetTWccj9/D1bjDHQD4yVy7VkDdq/pgwXZrB
         hOrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608603; x=1798213403;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
        b=tbBwOK33EdFkeutuKSg41iq7Z3WWxfnyreH6KPkHdsfC4QzYbzhZdoti3t6c0TsB3U
         NMNpYnUNCLN+9xxUfYV3AA6cHb3XU4AVwd62/tObYR14roCbK6yuiWHnX4KBMwVW11C3
         t9dDOjjTpJgmWHr5s/L3gJFGmB4uJeLjr8Zw+SjIA4LP1k3bsJklfwdMXq4+rfBDdqjn
         0QiS989E+3uqvGZQSvrWjzLysfW4+0H1uBcPky5Geey4sOtD7BX39ll3iBeMZkbyzM1V
         059J8aKbUTLoYxzRxd2kIY+6o93tAgIDXnOY1p/hfe+C7yteoIEHUAEOwDDTYJumZvWX
         hu6w==
X-Forwarded-Encrypted: i=1; AL+hErG20jAWcj9TM/izPRZ1YWsJoYPtRr1qk5I1REpCscyx2vkkFWtlBfNxLOVo5KUyUDTErXbjwq4GLMXk4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uG/qeoWAznEj/Ym3e23jyO1yRQF66TlCz+Mc3n+lVbZBQorWa+h
	E5C2QX3TVM9rxyfj2L2vRkTMcXnBXYEFo5M4mAqQgSKmSeAWUGFAIzmST3PENIXETqI=
X-Gm-Gg: AZFdTZdO8ZvJz4A9ktT83EkbyG7JfVA/9zoy1cRbr9tP7/tCGhcFP1kiMm7gWiF3Hcd
	oxZdsA0TWOFjnkNOBah/2y76OK6HH5vy0teixt4v3tPwI1biF+E51Z/G1kLFrt2FKL/Wxv9NnUz
	bDDHden6EJvStt9cOLHXp+UcLtJBjpl2Zfw5czqZXiotlqbO82Ofkg8ohXLYnvku3GYfIGkuplN
	I0+SU41vneckLF7eShlAKJQW4KhnnIvZy+5frtO573yNFDfyjnewDhlRub76vc56cJhe0Jpzj0k
	wLHy+MxuXaCh7p0nWNPxqYznbT23t0/fdiqEUSmMrCTdOAbO1mLnrJYYe1IKFoa09EeS7R9TRtx
	jIvGWMj8U6eBtJhMRsYn+QS9Fmjhyt1fW31mN23H+NR8zYxc0JDfUDXlUvVZMAZAp6DoSn3J46B
	FVCV7SN/yQIQnnVTfWX9DXoLDp26RcoDk8pMDTFIiEShobDizg4yjjAR5wONGadyfvZlrG+R0ZZ
	P2iY5UcodVTW1iB5IWuwZ4nr8L/zQ9GHhc6g1b5fsh3Bmnd7rPMPqg0HqyQMbqBkIsjOfbYpaFD
	c5RsGw8uHpk595bGIeJb1e5fVWKKOHRdxIZ2oQ3g9W+lBYSn+cSPnVNt2l39A/Hv+to1PYqrcuZ
	N1hzkrGElCXxhb54rQXEi4zDelGTYFGhexS/GkovpcYBAo5NCmAAN7odMAbzrzA4KNXtb
X-Received: by 2002:a05:6808:3082:b0:4c4:c7cc:f8ee with SMTP id 5614622812f47-5827266c0e5mr3780226b6e.13.1797608603532;
        Fri, 18 Dec 2026 07:43:23 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d496c0sm8732886b6e.7.2026.12.18.07.43.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:43:22 -0800 (PST)
Message-ID: <bb4e86fb-4c78-4087-a6a7-915e0c44f1cc@kernel.dk>
Date: Fri, 18 Dec 2026 08:43:20 -0700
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
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>,
 Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218150519.74965-1-frederic.nass@clyso.com>
 <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
 <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 8:35 AM, Fr?d?ric Nass wrote:
> On Fri, Dec 18, 2026 at 07:20:58AM -0800, Bart Van Assche wrote:
>> According to Documentation/process/handling-regressions.rst, Closes:
>> is preferred over Link: for a regression report that the patch resolves
>> completely (though regzbot currently treats both equivalently).
> 
> You are right, that one should have been a second Closes:. Thanks for
> the review.
> 
> Jens, if you take this version, could you change that Link: to Closes:
> when applying? Otherwise I will fix it in a v3, with Bart's tag added.

Done, and I also axed whatever LLM blurb you had at the end, please stop
adding that, it's useless noise.

-- 
Jens Axboe
