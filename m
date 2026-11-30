Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055363;
	b=WDErFPSQaHBDnQ3UYpryzi7LWEZCfzRE0eoZ+0MvkeZS2GNDhY/lkTSIuG0ygE4qCQvV
	 i7JlL8J4xg5Xi9b/lV/NWuyHFPm45MxHn0jvrLiGyxHVh0v8nlxNjeQErteX3lqMvOqoR
	 risvaDA0NxwdeMcx4uumXAbR74uH1w6HI9R9DeMG8pXVslSefSf9SCAUxBHrBHfhoUJd2
	 U03A/nwuDyb5s8czSPqtMPU3c5SJX0Vpsc4V8NCi12NAdy6/wvD4EFDiKPIwZktwC6OVx
	 6wIFFqSfPUtTG/aMku9lyKPWS4M27FObh+NEAGgbddXPVqtHGfW5uVX/tcX8+Mb7o+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
	b=ehg0SeFXJ2zfrxzXGjtZRCtU0OwjR85DY2ZPnKRar75PppaPbUJBgHc30lnN2wPNnILn
	 NS025z+mb+sgwtvFX+9ZoTIKwKsDcpc1KYuYGcKWLt8jQmk7B6IMhjHLnr+SwQxQBEo8k
	 9oExoTMK9NKGMEteNCOPW/sv16WYS6gniOL1hQO1WoCLiwggdGs05l/SJ/Mk9OiBTPt2A
	 AX6/kvkfkamyeczQ9SJp8YcCFDhRyVOjLrgBnoIiC9yEpnuSDUvMO8OYkd5xLmRLIBoe/
	 1MiVIrt+P42rPobiP+rM1rh+HvxgxiisBCHZABaplNeEA7HIjYls/aLuMYXLKsCVBFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STVOtOSk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NwYVGNW8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627CA606A32A
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 16:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627CA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STVOtOSk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NwYVGNW8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkGS22837547
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 16:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=; b=STVOtOSkGag8j8VY
	q1kebNGsuMzlN/1j7uL16fHmr/gwMVa5SufmYmRRwxyKB1/SZPqealHIVnAkDwmH
	MD+uKe28pqZ0AlrjxvjLu1dFNJeF7vFLsuL65G8VdB7q6kcKgqelP0HDiUjehZ+b
	0hMQWzEC8dnnYyWJgPLHDKWC8qDy0JnTHGC1mQV0vFRSnSyh57khmOp3YwQffSXd
	LZ7bJBSehwJ63Ljo+YCX23ASpnqHjNgl03rz4JfQ6+KgCTA1zXJKz/wqfeA4lntr
	Jc2OhKEmeEUw5x6X7wXT/P3hoZJ+HdlXdbOMaUF/Flkk++HEmA64GSXC15wp48gV
	ItEBog==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j98h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 16:16:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so91259845ad.2
        for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 08:16:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055361; cv=none;
        d=google.com; s=arc-20260327;
        b=rXNR2yyzjLtZz/Poxbz2ThoiECo2Q1eruM+hyzb0dNxmkWrqiMP6NwNhD8tWyflQbY
         //jMKAX/Vzn4ArD0vLIDcYhDZ4rnALWDViq6US6HJ6W9PfwEpY0MWNv0RYTOQ3LGn/ms
         uw9U+kyT+vzHAoRgVnvVKFhEC4yWIylIdtevadKAqB3FIlSN9yjgogenZJ/yelZ/BkuO
         ZEj2jMDaAo1v3WXHXVoJWxfgA1/sYWsBvrABNjBnpic+RGS9ayHfK5y8i3p4yohyKxPC
         IUhQwBCufqAD2SyMFo6eTqRglZsFaXiZbR3xl2rRSd7fnGAac38zOZGL6Am4AjJ6kNeS
         ulPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        fh=UUyXCRcz+axZbFLjkycKdum3FUEzjBzc8uhUGCe7hFs=;
        b=H44ZzmR6oeV4RLWaTIQsTLi8YrpfDSvnopy5FoINMxlX45v624yKGWvrtZZ3Tk2zel
         BUwaqz1j5ANq6lv7iY5fv9tB+jkPDtmBe4gzfIU0qKYwhPVpOmnK+MOXij8SYUI2ikU4
         8y1tMJPOdYM4WvizKZiMjQbBlYsnoEW5jE0Rgdua5OZdb3n1PBzI5Fbenwx5iqROsc2+
         B0bE8SFcL+Cv7go0XKIR63CQ7yFT2SC66ZIYYHR+YQvct8EgdfpT5yUf3ekFTArIgjCD
         pWdBwUy6j2aB4YeU4Y/nvXZ3v3HAgZRbigvNs3Ckf5M3Ds25vK3cqhOXnE2QjpKILjfQ
         GkUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055361; x=1796660161; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        b=NwYVGNW8Yn2RYWaHOo9MAFmRF3Kai5W26KNzW1IJgqeRUjlIYVyWqkvZO8JmSHeVsx
         IwFtd0/WbMU+GbgoYbPRakzmMQPOW2avmX+6vhOM7J7s+zR6wc1wH64wvUIPLjhIgj4m
         XHic7+ErkzaxmOfd1BRaznJrenNTdGuoib3qoB1duiFTTLaGRx05MhwTY2UwCK8sogc7
         +3GZEgde8MUNHaTXt5nytIo3u01O+j/B5orlPKkduAJ4bnGnYvuyBX9h/MwhwE8yczOZ
         1eSx4xrA3ofoWNcfmEIlp2t1FOfuCFZ3nYRm+O4rmfgmu0KV+FpWETQLIAIndGtSNOiP
         wUEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055361; x=1796660161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        b=t47cv3wf927mG0fP6vd6AgEHALtaZumIiZOXRkOrwMAWUlDsshVQZhRZp4XUxaCRni
         Q2zy2LCgGiX4Kd2AWchzKfyLE9W/4QAtVzk8p6McnxuuF16tdKRwtVqXoiympUgoLztK
         bxEiqeqVvKXIXSoEdhznw5la9q8bUg6AFfk0e66nSIGk5HfzP6Rza2oLyqMoIpuL+pG3
         FGP5Xblgn9Lxn5wb0Ta2R5j30Xru/zTvGVBXiDmnkKgqxYzAo9EIeQNj9S6i2lg6UodT
         A19hrOEOVLWZQoJDFvbTXY+5FGCsL6kUqd4Mq1JiOgxWKvSCXEM/P6VgNQFMRG+VZpYg
         ZhTA==
X-Forwarded-Encrypted: i=1; AL+hErHrOi7s3vDIoiT+dsu+xXcdK6aa0OgZ7lTlLCR3lkCSIAvVDxi/0Op8eV6voj42EN3howL15Wp5S6o3yg==@lists.linux.dev
X-Gm-Message-State: APuU4Z909WR1KsuqScs/6IBMsRNw6rDJ3xbYudNAFmBc8lFSPTPwy8Z/
	zQ4qncix3gMBwyI9n+w/F7fCDAkzJjH/3jlJOj1n4rbgwJZ4dCZrdEpslGMcQLFF+66T14hctxi
	gkkEbrxWe+VfJT859gY16JVnvdpibb9NCPjiPVOXX1M/V0YVV4tMniEcmcR4mCLziWKcUJ/cfnG
	5IdQWw7tsNPzGU0TQkELgLMYlf1eYwC4dHh5taPud0
X-Gm-Gg: AZFdTZfrJQlC0Ax2/mWgs3f3HYq+O5wdYLC+ihvCihL+0YwnFh8Qslds3oVz66Ra+2s
	J2PMfDyQHGsAQZ30SXV0arNDRYEVwfyir1qIwLsPcDJIXY6sDvXx3/8RD8ZRfk1ei+c4m87zL1W
	CWk6ojsBO19zYPNgej8yTL7iUGOZlgs6sJ0USnhJeCcqwhx5kFMZyvWAmg6g==
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id d9443c01a7336-2f03edd6e5amr359437065ad.0.1796055360863;
        Mon, 30 Nov 2026 08:16:00 -0800 (PST)
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id
 d9443c01a7336-2f03edd6e5amr359436335ad.0.1796055360047; Mon, 30 Nov 2026
 08:16:00 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261120155211.2535908-1-sean@starlabs.systems>
In-Reply-To: <20261120155211.2535908-1-sean@starlabs.systems>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:47 +0100
X-Gm-Features: Aa3M54qYh9tnBEhFclrO_Sl6fuKF1weyhLeTQSBUSoVfUiud4Gknqzkj-_A79GY
Message-ID: <CAPx+jO-Ocpq7K-W45adznCXJG-8K1Vh6xJxfjGcyV7uWpg86Bg@mail.gmail.com>
Subject: Re: [PATCH] mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout
To: Sean Rhodes <sean@starlabs.systems>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Philipp Jonas <pjjonas@web.de>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        regressions@lists.linux.dev,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: LwB2h9R0ix7WasPsHM_ON0yknADiaYXD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX8dIaAHdIWuwa
 yGX75Dmr3+arFqanPUJi65vdtcnmUgFQMohBPzfl4IYfMyL9baPUJl0xB5+IsW9vIH603NbNWcn
 pxtxzyli1rwl1y5nZGGVzV4fQbiwgeA=
X-Proofpoint-GUID: LwB2h9R0ix7WasPsHM_ON0yknADiaYXD
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0da142 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=-DhXo_vjHdASzozNos0A:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX9wME9m5gwWA6
 QWlemU2o1gPUDwxEKWZxuGbUhkW6ZLRgNvyY2RDwt9szj/rJf3zN8VuB9svzd8tzm924A1VqDVu
 Cyiyni9E8AJmcPZqjWzi7TSMQXPuDZqy9FwrOAeM2wrkcyUl/4KR1PtDS9eCMWj3J4svqvbPIEQ
 trsz6Dnbj/HHsMDywz3XvuCsPW3WIXUHgwoDC6WZNw1CpLyYSAAQklB7J0Cp6swXLoGNC4Qkv7y
 iJCoGZzkpYywnzNmP0T1nlNDAnjKDvHSEG9aXMLweTLSG1z+bS4yaI5xdC9KrZ3hYTADuwyk2NT
 wfZCnrw22z+k3/JUIlTvfZexPqROcFkge9MxQlaS669tuQnIvFtk+WAiO0yZI7LcIo8N6SZmv2w
 Tc91DWGGqVWFCu4W4GHTnOb+Rc3Z9sKYE5vDeY+h+QxuTgc9pJ6jBBhbQjXeezLznmDxi6hJtV2
 bTxMTmtyGHZIAo4SPXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Fri, Nov 20, 2026 at 4:52=E2=80=AFPM Sean Rhodes <sean@starlabs.systems>=
 wrote:
>
> According to the rts5139 staging driver, SD 1.x cards do not respond
> to SD_SEND_IF_COND. On an RTS5129, a preinserted 2 GB SD card times
> out on that command and the driver then rejects CMD55 and subsequent
> initialization requests with -ENOMEDIUM. This prevents MMC core from
> trying the legacy SD path.
>
> Do not suppress card detection on a timeout from a no-data CMD8.
> MMC SEND_EXT_CSD uses the same opcode with a data transfer, so retain
> the existing timeout handling for that command. Keep refreshing the
> physical card state and retain suppression on other discovery timeouts
> to stop repeated probes of an empty tray.
>
> Fixes: 7185b6d33b17 ("mmc: rtsx_usb_sdmmc: suppress false CD after init t=
imeout")
> Reported-by: Philipp Jonas <pjjonas@web.de>
> Closes: https://lore.kernel.org/r/523eb7d1cc0811df4a5e4c534538f3dd@web.de
> Tested-by: Philipp Jonas <pjjonas@web.de>
> Signed-off-by: Sean Rhodes <sean@starlabs.systems>

Applied fixes and by adding a stable tag, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/rtsx_usb_sdmmc.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/host/rtsx_usb_sdmmc.c b/drivers/mmc/host/rtsx_us=
b_sdmmc.c
> index bf37fab233cf..55fb83f29328 100644
> --- a/drivers/mmc/host/rtsx_usb_sdmmc.c
> +++ b/drivers/mmc/host/rtsx_usb_sdmmc.c
> @@ -879,10 +879,12 @@ static void sdmmc_request(struct mmc_host *mmc, str=
uct mmc_request *mrq)
>  finish_detect_card:
>         if (cmd->error) {
>                 /*
> -                * detect card when fail to update card existence state a=
nd
> -                * speed up card removal when retry
> +                * SD 1.x cards can time out on SEND_IF_COND. Leave card
> +                * detection enabled for the legacy initialization sequen=
ce.
> +                * MMC SEND_EXT_CSD shares the opcode but carries data.
>                  */
> -               if (!mmc->card && cmd->error =3D=3D -ETIMEDOUT)
> +               if (!mmc->card && cmd->error =3D=3D -ETIMEDOUT &&
> +                   (cmd->opcode !=3D SD_SEND_IF_COND || data))
>                         WRITE_ONCE(host->suppress_cd, true);
>                 sdmmc_get_cd(mmc);
>                 dev_dbg(sdmmc_dev(host), "cmd->error =3D %d\n", cmd->erro=
r);
> --
> 2.53.0
>
