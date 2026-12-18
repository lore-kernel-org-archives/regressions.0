Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614228;
	b=0nOW1gdnd4RlkGphLXEtjt5PFNBvxPOpRIEsDOuSzSqFEyZc8OmlXEOAYr1hibqrMEY3
	 UEgCvLbUtk4YCRLQn34vb4ri0Cz/MdyD/A9l1gB1pGIO/ahJpVgDcorSgFo/JyBzjgv/d
	 62lAFJNUdMhodAnAQC/01LN10cBgIlYpCGvcOw3R3jU74YmbCWG5SZLyubCQ10yjb0FtS
	 6MMdB8ICYKQr+R5SaYAkhD2s9/mrzsrQc+mlC7+s36g3qW/Yt8Pboo6oe8xinkKYwOqJx
	 EiC2b5g9DvN1dfc1jj/Jh8LcyZuiUGsKoyGZq5fRQQmB4MfONOtheK2uEVos2YS4rwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Wpkoy51kokm6CXOqHZbzDZJW4oo9fHssBFPLdlxHrnw=;
	b=H11Jf69SZ+pLRQvLKbPkIgBHTbHDPL7mIFAriOGgYRpn3foLvhF/3jLz2wc1Ku1lulSl
	 v1fF+Okkq2wRGUEtVu2c0hy8dGlnAv4J5lVo+xlT6enx+N613vjY33sKzWpMVPCDvOkPn
	 uwwPa7PGC3hoK3whBAehc5CFoD4rtyzJzeDF6qyCKX+oWtoHvGXvPpNU+e7NoEZPT05BX
	 glT/nocC7oJTdqGEo1SBeEFdU5gTVQuqZQoU9kqzmaoMFsCEBU9dap91JYTg3KLq5XbxS
	 XzVwSLtUBjx68nd5pt5Z+REPu5szCbXBhSWm20hwja/yDhq5MkjP6g3F3/q4ew0zqiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRhFe4EH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764A96072531
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 17:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764A96072531
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRhFe4EH
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91c847584b8so8972876d6.0
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 09:17:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614227; cv=none;
        d=google.com; s=arc-20260327;
        b=YuDPoJz98ccc/VDWTjVxZzJf41NBQbOX/8+u8uf1/Fn29ejwdY/a8+G20S8n6/Ehr8
         XkZha6GU6XejtQcw6FB9mGoonlCQ+7v5Gxe9wE0wcehsIl+N+e/0rzvzFasOzycr4Z1q
         in0O69O9yvSLsRNLNlTnMWctPuSBwLc3L2xRC8IgKmuhImGIdgIqv/61kMbySufDfVbb
         MJz6SyWWJ88W3Jre30x3QDCVQ0XE13gOBbVtDf5qQEFscDhmDax7viMtsgBnhKjjmtvK
         rTqEwtOMISi1udWG0ECaDp0sFkwlSgRW2vt0p4B+glgIrj5syh/0j0Anje0+8X9RjoH9
         v9mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wpkoy51kokm6CXOqHZbzDZJW4oo9fHssBFPLdlxHrnw=;
        fh=Hi51YWuPkGPl+o+QQFCkEuCgNPef+ggQN7GkeY6Y8Uo=;
        b=jCgkZvfBkv1aASDWJg0HfrGXFOrmIoWNH1J1sLRcRfraYAFzXcfXaDyCldcjHgfNto
         JT8qvT02rExTu1kmksg3hYft2Uts89JCll9bEUjIkRh4KYM5LeMxkq2fCs1pzJtnllDb
         /OQIs+gELwqmUC8N78Dmdr/n1nqhRdyR0YSBS3iwBWeCG6km1EreuqcJvQ4VH8kJMaJ1
         7no4gg0DC1CU7F4jJEMqiRdGia71PD8yiRvelh2xXXESxSsr5k9t3gCTJnt4IQN81U5C
         AEd32/J+pcCEAEeZFY7pr5zdmmDgUQIXgofVvZQ3BItVD6QjbyJLyE6H7/ZPVloQTW5O
         FF8g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614227; x=1798219027; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wpkoy51kokm6CXOqHZbzDZJW4oo9fHssBFPLdlxHrnw=;
        b=LRhFe4EHkW/UoB5a9nHAVouq+E2mQikFtUY3hKxZ4j3tn4/lbL2h3Yd1HZCFuXehCM
         SU4BJoDLvN2NGQnWOQIv2+ET9Ne7OOVzycaRbk4yP1N4R3/iY1ZbqHiMV/9ANZXDT7c1
         5Ta25FPsRKKe+FNPV+yE+kyODC5cG81ZdVxaA7i1zxz8Vv3SSkrT8ipMgzZSciWhWyRE
         Jcy7aILkYwKNwmfZ1Cf8af8wUe1U9yj9aRp0gJ1y0bnrmzLvLFvJWPbsVFp4PWj1/ncq
         0n3mdydb6eJbi/TTwDhC+6VIw6oF8ZjD/rijn9MKxW5E/ppYwuDyoEzmyDlyBsyakWKf
         ynlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614227; x=1798219027;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wpkoy51kokm6CXOqHZbzDZJW4oo9fHssBFPLdlxHrnw=;
        b=2bxjJfBQfZRS+ZJzLkW8k1TyeAWnyYnhlpVNa4ttbkkeMxZZoPTNWWtsXPHAEG+NM7
         7IIjpJqe3y21Xm6wueiYfe5BwPlvH9UjJ8pIpQQlD2bmZL38epTnCjguaZI142tW88rj
         akkSLN15LtB6taGIQeqBA0ukCM/sd7rvw5D26eJ8MJffUSBTiygmop3sHM5WDNFbfujV
         8FobKPLHjwzybpJwOVQZs0TuBtvhpLv29Az02gMeaMlWzNM8r4ZUsng5Bx3hhUnA8tS3
         xJ3j20YMZ+uLNCE533oExA5ruz39chiTSUQcRp+N9tMpHgo9pD3BYBZyuGu4aakZQ5CS
         lVkQ==
X-Gm-Message-State: AB4q+uFk6PE6d5gCZO7GsXUBjaTYj5AY3Ahfk6OEY6CZbV5DuDEUwR7t
	QTj1TLEm37SBKJYrITOhm5lEGPh7b40dARlSjkIO4YVzj99/bPaklGH1u/ivaMUpdykYvevCuf8
	On5erJXa0B0MIybAukzXJCn+MsALxAWB308dpwYe/aEFu
X-Gm-Gg: AZFdTZdhKO68sBd0po1M5IhaMxxe6BwTmtq9MsQ3sHBe7Lo94eRcXeKz13A0mqiNWho
	ytda95Jp5hpMGXOiKr+szh/jydK3xVNZYUENAF0+5XIOKv1Ns4NI+Wm+7DMq86uskTuNTOA57q+
	SQxyUqmBuEl4FjiKeHtRsqHjbWALqQodDK7406FSopup+T+9IRyeS0sx8OXv9IZyMlZC0Cqvldj
	diah0zgpRfh5lK687XvwNOH+z5nrP5ploZEmq9ItUIKgJzFTCYpv641W+Vm8U5sA3bZV7T7gxUa
	P30nsbafIMoAh8yGn/pT5cOVayssujKvCDkGCyvZZUANxUg8Hy6BXJsZUaSNTEFEroJzL71Vggo
	/zJBvtAgXqXCmpcChfIzx+Mt0xYFafIumG0+/M6sXL2Udjd+clqryDhM9IzVzuUZc1cDmMaU3rE
	tkCZCD+4xQVPMDcm4i171+QVtLz+D8oKRoZ3mewJ4=
X-Received: by 2002:a05:6214:8513:20b0:91b:bcf5:a733 with SMTP id
 6a1803df08f44-924699325bamr8380806d6.2.1797614227184; Fri, 18 Dec 2026
 09:17:07 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207101920.1266774-1-navonjohnlukose@gmail.com> <CA+hdmUPEJuzbnh07wdF92Xm6RfHjY5bxsNx6SJcevGqP4xR9-A@mail.gmail.com>
In-Reply-To: <CA+hdmUPEJuzbnh07wdF92Xm6RfHjY5bxsNx6SJcevGqP4xR9-A@mail.gmail.com>
From: ukw2d <kromerx@gmail.com>
Date: Fri, 18 Dec 2026 20:16:56 +0300
X-Gm-Features: Aa3M54oXSShWGVOoBpqjyN6D9syeiv8YEvhiJjt2dWc2I9U4eTX3RgDcycFnRdI
Message-ID: <CA+hdmUOr_KBxvEp89HMP+H-v_V4kPPCRF7W-BFiMjJJzvJEtFA@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
To: regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Plain-text resend for regressions@lists.linux.dev; my earlier copy
was rejected there as HTML. The other recipients already have it.)

Hi Navon,

Tested your patch "[PATCH] drm/xe: Map Wa_22016122933 buffers WC on the
CPU side"
(https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.c=
om/)
on ARL-H 8086:7d51, GuC 70.83.0, applied on vanilla v7.3.9.

s2idle resume, xe pci_pm_resume (pm_print_times), 3 resumes each:

  v7.3.7, workaround only (UC): 2420, 2425, 2432 ms
  v7.3.9 + this patch (WC): 322, 323, 328 ms

That matches v7.3 without the workaround (311-314 ms), measured for the
regression report:
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

xe probe, "GT0: Using GuC firmware" to "Initialized xe":

  7.3.9 (CachyOS), without this patch (UC): 3.75 s
  v7.3.9 + this patch (WC): 1.45 s

Tested-by: Vlad <kromerx@gmail.com>

#regzbot fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side

Thanks,
Vlad

=D0=BF=D1=82, 18 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 20:15, ukw=
2d <kromerx@gmail.com>:
>
> Hi Navon,
>
> Tested your patch "[PATCH] drm/xe: Map Wa_22016122933 buffers WC on the
> CPU side"
> (https://www.google.com/url?q=3Dhttps://lore.kernel.org/all/2026100322214=
5.67240-1-navonjohnlukose@gmail.com/&source=3Dgmail&ust=3D1797700514756000&=
sa=3DE)
> on ARL-H 8086:7d51, GuC 70.83.0, applied on vanilla v7.3.9.
>
> s2idle resume, xe pci_pm_resume (pm_print_times), 3 resumes each:
>
> v7.3.7, workaround only (UC): 2420, 2425, 2432 ms
> v7.3.9 + this patch (WC): 322, 323, 328 ms
>
> That matches v7.3 without the workaround (311-314 ms), measured for the
> regression report:
> https://www.google.com/url?q=3Dhttps://gitlab.freedesktop.org/drm/xe/kern=
el/-/work_items/9921&source=3Dgmail&ust=3D1797700514756000&sa=3DE
>
> xe probe, "GT0: Using GuC firmware" to "Initialized xe":
>
> 7.3.9 (CachyOS), without this patch (UC): 3.75 s
> v7.3.9 + this patch (WC): 1.45 s
>
> Tested-by: Vlad <kromerx@gmail.com>
>
> Maintainers: this fixes the regression tracked by regzbot for
> d5b0bf3f37f1, which is in 7.3.y since v7.3.4. Could someone trigger the
> Intel CI retest on Patchwork series 175580 and pick it up for
> drm-xe-fixes and stable?
>
> #regzbot fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side
>
> Thanks,
> Vlad
>
> On Mon, Dec 07, 2026 12:19 PM, Navon John Lukose <navonjohnlukose@gmail.c=
om> wrote:
>>
>> Hi Vlad,
>>
>> That variant is already posted as a follow-up to d5b0bf3f37f1:
>>
>> https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail=
.com/
>>
>> It adds XE_BO_FLAG_FORCE_WC next to NEEDS_UC for the workaround buffers,
>> so the CPU mapping is write-combined while the GGTT side stays uncached.
>> On Tales's 7d51 it took resume from 2.43-2.97 s to 0.39-0.40 s, and he
>> gave it his Reviewed-by and Tested-by. No maintainer has replied yet and
>> Intel CI has not run on it.
>>
>> It applies to 7.3.y (I carry it on 7.3.5). If it brings your resume back
>> to ~0.3 s, a Tested-by on that thread would help.
>>
>> #regzbot monitor: https://lore.kernel.org/all/20261003222145.67240-1-nav=
onjohnlukose@gmail.com/
>> #regzbot fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side
>>
>> Thanks,
>> Navon



--=20
Best regards,
