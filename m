Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608661;
	b=Irh834ylBD1AjnrN9e7c5MUbt9P7QDmzbB7GpjuQ/Qd3KHqIr0pcgx0tpYy2zuekEnR4
	 k6ykulGDPGiGomebHn/WqEjOI0NelxH7vFq3cWUIwwFN1AJakAH3Fzbcjkc6z+/KmZd39
	 vd//xApLlR6UZakfUdPTR1KB7pO+AbQKWqspiG3bX/NKBhEGefGht1QMIGW2JbNAevB8v
	 FApKUVnUGSE+EK52zrJlaa/7GyJqjj6oi5gdWs75OHbvbRJuAfZeTD2bSQG5pXX0ArCIU
	 1B4IaNBqZYihpPz7iz0hNErxT6XDnQMAVpMyLSRFIo6yj5k+xZS23i4wP5nP1dUH6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
	b=YNwnPt+FSg5lBihXxzYHEYxuO780CEOiWA8r+43/F0AmIpvSyfTHi55YbG+bak41Aa26
	 lLZRO9jixQH/wratPfuev06feIgGy/DyZYJ56GoVNbV1oqiBSlIQSD2VKTOwi14HP9Qz7
	 eZpbE+UBFo7J2ky4kQJJJxjYrkt9AAXock28BjKE9wh3NfDz/FFUi9zBO48+guzf8KLeV
	 VcMds9SQty3HtJRFFKQckq+mhKj9jRiuCCh8KyzsMl2sjfMl0B3vnnuQL9nLk57e1whBF
	 AwYrxZxMOgwXO25K3Co9TQC9pbsIKV0uTP6SGnuLeAhmCfTvL2lSDUrWjYE1AI5Rzkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pqPmLCny;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDB4606A331
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 15:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDB4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pqPmLCny
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1252913fac.2
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 07:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608660; x=1798213460; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
        b=pqPmLCnyq3+kxytRwM5KEkKKA07Kw568+uxFPN5JDN7lQvs1iZY4af/+Cm95exMQ6b
         5aBZyS2XDre9vvBWkt1vGQ9d+OIzJvDLS/4yHqzmaJTezukeMQ6p+x65yK5M6riZgAGB
         Bw5GklOGCW26EKEJmzG8bomaiNx7fyr0Od9SKxyUsO3jHlRfBhzwKThLVaw23Z7q/DgZ
         k65aElfcA5bJNEnBBuSGebsblASFO/duh+zNCkWOzBg86Ofctx2nQbJYZ2tm+LEelP0F
         oo+ThY+Azz6XG68lmenxT4xWsY+7BIM90SjmOvM1DIo4gq+9mvU6MKmeUh4sUxq/Ynwh
         q/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608660; x=1798213460;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
        b=S1CcebxGMgc4OH8pGnfqGFBua7O2KAU+bPm45kRb9XInqgGsg0arJ/EDB7NisoG/qU
         n0WwqSDaorAJTYDtHeygdBa+1HwmJDQzUycvtCmjYBpmXooJ2ipZQBjH8A0euG+m9J1t
         gq0lGUf5mtJzdR1lP+CZfKYt+fp4aqEfUa3l8YxLEtBNQe6oZnCZDYMiKhm28uJaK7Ww
         y2Gwj01RduWK0tFcZhc9eQsOHFsBA+g4jNEEE2ZWpVoc/EpmaNw9AeiAQ0sbzoryVD1K
         ySFCBvY9f8Ugk2RLEQQ3qDDa4cVeR9vAoYrZapIkkdyC84rSG/LiCSWwFGYxXQrLT88Z
         P6eQ==
X-Forwarded-Encrypted: i=1; AL+hErGWhWQ7HZFWALneUnsrQdBgtk9bw7EXUoBmRs7cox91wOzwHl65xYcDK/Y9jS3gbOX5XGW6HSgelMyGuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uECLIw3Dc2PChLNSnl+lJ+kWZBF4HfnZwh333F+qrW4vTwpsroV
	JNFDmpHarMJXchS5iFapH22fz8w5PRHUJR3XSU3v+9evC+mYfoNPX/tjQf0jHbMYjmA=
X-Gm-Gg: AZFdTZc+yOrIXBiPEFqcZI3pSVFQpyZ0osqm5+qObirn7+7lPlZjm9pdsrUk2q7IjKG
	8mZjTjSFQpkPeZPII5kzjMaowXHtpWALg0X84Dw6wKd4WkcdVNrBUfzwbNfsrrWcQSkGgBp8gjl
	b2r13iy++c+pZMSwf/ndaaLDokpDQsPXDPeT/PQsg24uegmzai3IARilLc0vkW1+Qhzav3Be4tI
	CpU2JeMq42uHCnl4lnTHoaaEbgDIBRxhn9Lla5BGS0mUxf+J7qVLduRmu7PSNd60zXTicB1JngM
	2CPfaJvBRAbx6dmQBBStw0O/Ai8G30kx2H+iboTV0GZSfU9dqeM7mGGB9nCzO4pz9gu5ZCyoH9A
	fLLgjRiw3SfXd+G9uymxHQzFrUXf6MqMT88JYk7XtYDYjVsLxBIfDYzXCUyrx8hAlpQSzp/h8Os
	g42ldspKzNzLzklqM81MYhsCxLIc92jGdZOb+8WQh0HrG3ENf0IveiLsR2Fz1t5Q1NZFY5J7AiX
	VWIwzFvveiTdXwel1FGzW/bDlIsX4gXGyav1ZHLmGxA++iTWMVLgeBw6aWYojN4Uo70jhUo6sCB
	WeY04QX5ksTnHyyP9dLxUTqAVRlVxE6Qzh2oE5wwVPuUOpVqoQbOUMJ4dX6QYxO7D7+cauZz0Pp
	BW4dae9afkogulx8z3wYuCOihwKtxFOVshMZOPAus+ZHb/0XxMsBdpaO7G67KYa6v6EzO
X-Received: by 2002:a05:6870:3190:b0:47c:f23c:31ff with SMTP id 586e51a60fabf-50c8d17d423mr4603217fac.11.1797608660420;
        Fri, 18 Dec 2026 07:44:20 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50af7968018sm6467399fac.17.2026.12.18.07.44.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:44:19 -0800 (PST)
Message-ID: <4d8534e6-46af-44b1-8a15-39a75a9a4db9@kernel.dk>
Date: Fri, 18 Dec 2026 08:44:18 -0700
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
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Tian Xun Ng <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218080359.19123-1-frederic.nass@clyso.com>
 <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
 <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 8:02 AM, Fr?d?ric Nass wrote:
> Hi Jens,
> 
> What follows is an LLM response to your message.
> 
> On Fri, Dec 18, 2026 at 07:00:18AM -0700, Jens Axboe wrote:
>> What follows below is an LLM review of the patch.
> [...]
>> The last sentence doesn't hold for block devices on current kernels.
>> Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
>> generic_file_llseek_size() only takes f_lock when
>> file_seek_cur_needs_f_lock() says so:
> 
> This was true from v6.15 to v7.4-rc2, but it no longer is. The
> condition quoted in the review was the wrong way round in
> da06e3c51794, and that was fixed by
>
>   1448959fe3d0 ("fs: fix the SEEK_CUR f_lock condition")

Agree, problem is the for-7.5/block base is -rc2, hence it doesn't have
that commit. Not an issue once merged.

-- 
Jens Axboe
