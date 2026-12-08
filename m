Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752877;
	b=kyinneEsE25aw9XY5nM5J01BOlkjMjoWg5DrUqdZ2Xbd+zzykziHgJSaRlwqvDpxUyNp
	 OANTRnei73wqApcO8x/Xf/a1kKZqu2RcbsToHwUv9N+FElIFDSwA2wd+BbZmOoMsqEdPE
	 QlAr5Qgkua8dd6D5Rpv+4ypMo/1VfRRxraOXS9fj98XF3CUouZiTuYAhbMEnBpzgWQLAz
	 yzelk78lvRRV5+Uw4hzUZ29gW4P1wAGD/Th5pyjJ2yoclFZPYpgyJHDzx+ehtlEPiemlc
	 F3qIVqkX2WDjtWil3tCO7sXBpl83C0QfIhKLcLOTUJuyJzbt8QMxpkCTvar0ZKucxAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=i5+jDctsa1hLmWOPhV52c706bE4/71F3YuDKI6IvnNg=;
	b=MvvuQiQcc6YTmqgstMb6iy7sN3eCz/ns6oc+cowBqpPBmwWfnCv3Wk5ajH54KSUu5tC6
	 Z6HVwYJEpi97TB4PTPRzIC6JD5w2OHJgwOXWXr+tKgynW+aAApU2I07Gez/S3NrBaWeeE
	 tE6n4rcUkJJ5JBoZ9LmjIayOhoaGoPMdKe8z4vOxomIZJlUR252vlAxVde4vts31BodrO
	 B3BsppkxK/vFOnJ0PtL704qN0QZLZfNTh10b59TXHbzDVWEEReORwPc1qYz/xro5UH56y
	 h+Q2bfYZbgYFQiYmbwyYzg4efGeVFDJe35KyU+vw4qf0Gr9OJ0tu4kzFOlc55P8+Daw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlB+llSU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC50C606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 18:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC50C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlB+llSU
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5552751333so393637266b.3
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 10:01:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752875; cv=none;
        d=google.com; s=arc-20260327;
        b=o0jCPxQSVhHhhtV8jSOMBQfs4qR/WsOZ8jooH2ElDJs3CdX9WyWHTP+Kt8Vug2UOwZ
         JIH7Wj5LU8jIcBToop+j0uMfSCFedEYo/buq+Ve5ayIAI/Ujj8huYxSKwh1Vkbx7fG8E
         cNWSG26WTifVoQ1Hm2SBBc8iGjo6/TX5AVLulRNcaNUNLJsXmk/80XYv//gop6onYg0Q
         Qu42juTni8HxeO8DFt+keGY+4RtSaPUiW4skueH6Vq13aUtEvtVuxZZ+lwM1Hmhpwq0O
         YAakRkx8asLepyykjmVKsMjUPvDUYKSVYfUh9Q4LACh3Nt6p7iUvXOZIktDpj31RizgU
         1UOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=i5+jDctsa1hLmWOPhV52c706bE4/71F3YuDKI6IvnNg=;
        fh=Hi51YWuPkGPl+o+QQFCkEuCgNPef+ggQN7GkeY6Y8Uo=;
        b=UghbiMc1JhYe+nOm/HGqG8JTNv3kqf8U+CIaJvxK5xEij++jK1UG5DvSHYVS1uB27l
         Ajrwx+gWZMJd7m73P+1QSz4pv0JH3Ce7hFYwb9KNmv4tnLhFCPGdFxhO3yXqgy/KqyfD
         wepvurZc3+XGmoMgDF/HFtSZA9Yslg/d+QeIamM7ZpT876xsDs47dK9ahR+edAAC0EsH
         HYc4n1D8Wd/9wcIvf93spLfcXd5r6DfclcQmHfORhVyF6sibjXSOQfLDzhSnqELpMcZa
         kMucZ5pghq3KPNggKDwLO2S0JIui/xHJWQLjRjufXvhrNnNfk/FFxPJA7E5veHAzz5R1
         Jp6A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752875; x=1797357675; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=i5+jDctsa1hLmWOPhV52c706bE4/71F3YuDKI6IvnNg=;
        b=JlB+llSUcUMVjSbDuqbxYC5rRaNbt00oWkrKYznxqsCSzadBKpf8iwc1ZcQs1c6+iI
         QeDd5FFWNiQvvefT8krYdac4vAdtCp54TD/ygQVEAoAkRa2yvp5OOvt9AMcj/ZK0lDIJ
         mHUg1A85i42UVIiilIWksNMpDKsssJSsIXJlbDuBQ+z7iTQ+hivqtRfFHzQn2GgKSwcC
         aQZG/9dwZ+FFo35e7lPL2kOTYNQdSziENLi0NjWyprIEZRNEQRHr/o8gtzKaUVFEWMdz
         dAV/lMU3ia+nBJ1SMD1jwK47ByiGAOXMVqkbrHeCcRYWqUCpnNFourhvuoBnyFJ3JPer
         AwLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752875; x=1797357675;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i5+jDctsa1hLmWOPhV52c706bE4/71F3YuDKI6IvnNg=;
        b=AP33V18EXMlxnIyiqjCgIE0x1+n6zzGr/RT0wlD1HKnHEWYeiRNWdRsfYF6iM5ACsg
         77f8OgJcHJr7NPdcCGU8RPRM6D8tcjmErhZHy5V5XNNtERVePv4YbtWRZ9s3izvjy+i7
         15sdJMMGC7Tj54AjRj5ddtkAnWWr169B7Y9U1ca6DBi3pdVFyORZB7CpGIq7DWXwhonv
         wabBtqvk1u5uRdg2rmRKDXKTYrkL6u3zMhKpE5VfG8G2gOlfQG9iAe8MNFuykCd98qzq
         IFcR05kpmUHEt79lUSdLFwy9391xICV90ZH+0b7kR/lfFqp1aVne3PHN0MpjN/ZiC6AQ
         6ziw==
X-Gm-Message-State: APuU4Z/H3jwGL7x4pJLeYEsSl9fX771YshpWxdgu8M1gdZ9FSHlEy535
	RNp4YKKDkvIc9Xm2lRcUypwDBSVRsPT4dbUryfT2taoP8SHst6eNx3dwx1uz/AkqItOqb0oEsrd
	9hFgyoNPC+uZ4tfjdIPst5HZbHw+cyu4sYQ==
X-Gm-Gg: AZFdTZcOQCAx7+nFbUfsYyESpuZwqhdmQHZriPbeu0xa3fVzBYt1hZEbzy9tOOizdyk
	+ns4Qh8/g8dWlRqULGMuK9FwSIYSREu2v5yE27gFFJfZfPq0Fo2hb3toknrnpKWX0mQ8uHPb+xp
	uT9pEnuF8Fw/hEFkpqBI9mKbLWIpMsp1Lq3OtzgIJGd8LYMLJ2OQRXxp9NtV4pyaLrtREJGUPpY
	1qbLzDDSnrjHB7wty1kMwNgzOht4uBedPW1KH4GyIlb9ksCmNeOgYplxuOf7cjgcEWcRIyGNiQY
	oPXyS6XjPbFM+F9h+PvdGjEP54bP4c4kWaZYM/yGtyqfPZCU6WaPmWteOtROED6ZSdkSKCAj1fJ
	aHxXbke51sLfbn7uDfyS5miRFRLIEK6AdB25Gg/hYLZi0Li1o2NiSeN1lcw==
X-Received: by 2002:a17:907:1610:b0:c51:37ec:380f with SMTP id
 a640c23a62f3a-c5595e02372mr29676966b.0.1796752875228; Tue, 08 Dec 2026
 10:01:15 -0800 (PST)
Received: from 801862187583 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 10:01:14 -0800
From: German Pacenza <germanp1982@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 10:01:14 -0800
X-Gm-Features: Aa3M54p0Z-wbTPkUB9pmPOgJM1RDg25qqAm0xz6nSVF-5gZUM3tfKZUXEL4zVIc
Message-ID: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
Subject: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,
I've encountered a regression in Linux kernel 7.4 affecting PipeWire
startup time.
After performing a kernel git bisect, I identified the following commit
d1706f9da9f40dffe8621cc0ee03b847f41f1d6d as the first bad commit.

The regression manifests as an increased PipeWire startup time (about 10
seconds) when booting with kernels containing this commit.
Reverting this commit restores the previous startup behavior.

I'm happy to provide additional debugging information and test potential fixes.

Best regards

-- 
German Pacenza
