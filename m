Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373505;
	b=D1Ve9SD2X0ZAuDJxb7aqWHmIGR1R+QevpGIdA9zeWuEqwC1dDTrjnd+XnNrLY8f9SuF3
	 z4a7aEO0HJrvUvgWPUTfdn+ppd+YwNCPANHNB8keNwJqyLdp3c7LHwn5jHqIzDlGlYxc3
	 Q2PxcKLqeZ72wnrBp1VI9B/Dn9EfrOew4XkGQUPA2Hly1/I6egiXpAXxgUmJMQn2lkEyv
	 vMWJxpiYqw2IePvhiWin/14lYM8b38frxh95q5uw7++RAqsY7h2/FgSfedf5klylvmnNX
	 mTgfrqkRWz/VfSmcZe1FWWln17cQWRir1Md2gboJx4Nc6arVxPF15qL0VA/tPoNchlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
	b=TUi7sAPTyDm50XU1XABWZ4fMlGGQlZndkbeUJa6eLjSEbGVUD+aPUmgH9gIHJ5v1BN19
	 JcmBpY7HHbCWueXBtFJaj1xpfV7M6Uhd8DKUCNAH1YoDuTZFIVbnyT9z9r1tYN6Blugqg
	 hSV1Et9dkpRm/6JOUFLY7V6VPT8Fx1Fvtt9TkmmAtNOMaWECZyAVnWlhxuDoclq82yDxf
	 c90keJY73tSA1ufrSKl/U1YHtqKhSq/Em36tytmMkdKIsxYqaD1MLE5TFwbQp2kojTnva
	 UkiSYOAfwgULmxq4NA7EPMN2xbXucU70jvR4F/rkWUWVUdzoWozTh9C0idtZnd0wfZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeZc1TPJ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98FE606A31D
	for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 22:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B98FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeZc1TPJ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so1671770c88.0
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 14:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373504; x=1797978304; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
        b=KeZc1TPJ0DZwxo3AczWW0xBaNmlE9UdkFWfabtsSnk9HXoPRRqfCz2VfO8VTEYD4uS
         iVwO++VrkFpdf3QLCqx5TcA9M9wtGJ+3qB6f6qgP/w6UML9BU2A5y4MYayiZUcliKmtC
         d2vjpVELejOzvH6xl5epyaDWCqdyJp6wlwqDW0OBCCfj9MlmKAwqDZhW1KFlpV3XawKS
         2KAWF+oLBH33K/KE4iIyoI5u1abTjuSWBeZUZjw/Kt2YrKQPRvJ5qF1PZT1qTpKa/SXe
         sqfwp4MAonLM1Isk9qSTgzeY+LbqghakhE0f1ymKFwyb4JJT932w65XaXIDaxjPGYkTI
         CjeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373504; x=1797978304;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RUaRQ79oFsP/T3OEdots6wlV65y1VN426iMbJ9VWPbo=;
        b=jJixhO1yagP40De+5wPOSkifNNcwdeutUfgMPy+TEqIcmd6rBm1mA+/9+ADm+yDfty
         ZI+aCSa4NBWDgQxDdDtoFdpl/UcFB6s6BHpai1l6WqxOPn79SQuycfUwmbV413EaoaaV
         psn7WdQM0/E3eGy/DzH0C2HjG5xk7rAwXrnK6fhcMXMRrOuHObgL5KscOa8GU7aWK9QQ
         FOKyNyjhI4m/lTKTVFpNH/RJyS1+XhrpggtvAnmkERCBAwq49BNXaDxovQgiuPVtk+cl
         rVf0YpPnliRzXypp/yLxtbrwjXWsZxeE4IWLTNfr9Gm87D0woHRFUc5jxOVugwt9AXRH
         FzIQ==
X-Forwarded-Encrypted: i=1; AL+hErGkQThh0NPLInpGXwskOqEaIj/JzvNLmjXDHdLiPVLTiDtLlO/H5R/ExH3cUxP2HTW7UkwFH7bbjn3p7w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGYmxhPbwBykCsGEj8U+PJq1/jGwrHLqinOnl8GbIfOcCY+0J6t
	NDGqd9CpUtD5Ki1tyNCC8Htgfy+ILVvxzRzYRKuYWIRy37pkC8WKSrCa
X-Gm-Gg: AZFdTZeN1rS4/+UxfUNJjYoH+pDkFFORvxOyiLnkDlvcfmxUxXSFcI8mVTDYnQ1ZSUq
	PKekemsbsYAjNFUmfoB/T+9KUc+/T/VjHyugdAjtP+5gQwMYbDOXuAt7jByaXPOgQWZfHSSgqHG
	mDYG+dwqRf+Khp5HSJoMjUHIvVzdBGHhUnFHVJMWgHjw/x2mTaRs4l1eFlD0E+26KZHZGDwhYwn
	M9q6DiX4lJE2w/kSVNqB+snVb2YOEDFNRRb+3R8+Xk5zJQnTcc7BR/YWNNtWjVzL9rXt//5GheW
	ROTh+/nXVG2mkH3SZIr1TtrcrMCU4CoKRLQjDmcViKJuS4nynKGSLsvv2tWSISFdLHzGY4b39h3
	YWHTKlTi1RWuhmnZDHUdG+KsLS7FNNqEZsL2/ZyiSj+UO2oBMIb9uyVsFY24QVXQ9JyN/Ps8O0M
	0rXSsFeVm4SZJlHHwp4GM+trcx3bVGjlumgLqFiwN9WIXAww9j9XDLOLi0/6nLTTW+8uwZOKMXV
	dOJB1cTGT0yCcCA9XI9FmCxqq7CDYJIU4VqAH1gnVdVbiaBl/M1La1FRGTl8Bl04X4prCZx+/1w
	hhW2AvmPD8CvFXrvnEP0Q/oA4Z2wbhG6iEaY6kLujO1icnDm0TkLlvPBKMQJGTYR
X-Received: by 2002:a05:701a:cc01:10b0:185:b157:f271 with SMTP id a92af1059eb24-1b8eddf572bmr162967c88.23.1797373503626;
        Tue, 15 Dec 2026 14:25:03 -0800 (PST)
Received: from ehlo.thunderbird.net ([2804:2bf0:60e7:ae00:cb5b:a9d:ad2b:101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm6374937c88.3.2026.12.15.14.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 14:25:03 -0800 (PST)
Date: Tue, 15 Dec 2026 19:24:57 -0300
From: Arnaldo Melo <arnaldo.melo@gmail.com>
To: Namhyung Kim <namhyung@kernel.org>, Sasha Levin <sashal@kernel.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>
CC: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] perf build: Do not use the mypy cache
User-Agent: Thunderbird for Android
In-Reply-To: <ayFx70vmWfAxqcQJ@google.com>
References: <20261204164752.853673-1-sashal@kernel.org> <179654151587.3099664.17751006330912880418.b4-ty@b4> <20261214203934.2469454-1-sashal@kernel.org> <ayCrpX097Kxubzhy@google.com> <ayFx70vmWfAxqcQJ@google.com>
Message-ID: <73011CEC-A367-49AD-BFB2-3C926A184EB4@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On December 15, 2026 1:59:27 PM GMT-03:00, Namhyung Kim <namhyung@kernel=
=2Eorg> wrote:
>On Mon, Dec 14, 2026 at 06:53:25PM -0800, Namhyung Kim wrote:
>> On Mon, Dec 14, 2026 at 03:39:34PM -0500, Sasha Levin wrote:
>> > On Sat, Dec 05, 2026 at 11:18:35PM -0800, Namhyung Kim wrote:
>> > > Applied to perf-tools-next, thanks!
>> >=20
>> > Thanks! Could it go in through perf-tools for 7=2E4 instead?
>> >=20
>> > b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=3D1)=
")
>> > is new in 7=2E4-rc1, so without this 7=2E4 ships with a perf build th=
at
>> > fails at random where a recent mypy is installed (2=2E4=2E1 in Kernel=
CI)=2E
>> > Their arm64 perf build of mainline has failed this way in 21 of 29
>> > builds since December 5, the last one on Sunday:
>> >=20
>> > https://files=2Ekernelci=2Eorg/kbuild-gcc-14-arm64-perf-6b1ed5201849c=
4b8720d6d9e/build=2Elog=2Egz
>>=20
>> Arnaldo, can you pick it up to perf-tools and send a PR this week?

Sure, I merged it locally, synced a one line CPU features=2Eh patch and th=
en got distracted with that python bug [1], that I'll not workaround in per=
f as the options I considered may be a trap in the future, as we discussed =
it's a matter of distros updating their python packages=2E

I'll publish it today so that it soak for a day or so in linux-next, then =
send it tomorrow afternoon or the day after=2E

- Arnaldo

[1] https://github=2Ecom/python/cpython/issues/160719


>> I think we can keep the duplicated patch in perf-tools-next rather
>> than updating the branch at this point=2E
>
>In case you need it,
>
>Acked-by: Namhyung Kim <namhyung@kernel=2Eorg>
>
>Thanks,
>Namhyung
>

- Arnaldo 
