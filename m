Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534589;
	b=hSo7IFa05ef2i3nfUIcNl7fpY7b8ab8ODtd1NTfBOjx1pNqV/Sv9hh8YsWS0QZDvrtCf
	 Hvjw9zw7KaMTsNSv/E9Ekb+6T3VY/tlZrCoS6P9+b863Ug6kQVEhv7NaZUe+OD0B9Kn/r
	 eMwy21874Ss2LTlNRpnZQoIRsUeQfNTP4JT6qo0s7cYXNmIlgOhesfg2748YTqY5R2iC2
	 I1jK2QLI5pXadNRfmoNKmw/PbsAfhG9gqmld+9gFQOouGiYHhG/gXGqKvqM7HA8/jQ/aF
	 XNWLa07IXIjgIeD2BWRNtF5Z/IsOy1AGW61atNit/QgGce2FTN6zu2XCkYmsXSXGszg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
	b=0wWvUNIM9/7cyrRsgzb5JOTlBDXEFPxkRe+a8gBoUUPC1puBsCw0PceTPgvB398mDAyM
	 FrZlktNvDSjS0+wubdG6OgGWr3lEVGzxDCzfWEHmGArwySA8M98Tse2liZmuoAV4nPdkO
	 Wyv0sxV29Ym8GFWuLSSZZLPKd2umbeg1PXycWgIUr12C7i3x5zttXWu/IrvPLKfY7PsIJ
	 DqKQBtDwZfvMMPa7TIpFZLb/sVViOLvgQWrPPMsxGIqXDrmwLjmig7up6vh0QL6N3e1fV
	 2qHfg1YnQLtR6vQpu+Ep3dXuuJEjQZ59EuB0EyTA8W4UwFiodkv9c5lAK60vVnFpSQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bZN1n/oD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83EB606A329
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 19:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83EB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZN1n/oD
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d253bb28so9592066d6.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 11:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534588; cv=none;
        d=google.com; s=arc-20260327;
        b=CgDgB4SH44dIJvME3oI17sHER0QhNk9ArSwdX2lYGmSeZwYhwT7UqjPH9gZiBY0vNn
         DABFo1ljPLMsW5qUOxZvB68wVIYkmr9m4BDxmtbZNHAsyYbBipYkl3pSyWh1xywTl03B
         Be15wLNRXUbSJsqT8pO1+0ZvoNX7qiRP/msZfDqLKX4CdKGTPbwtWtlKNUUzZWaObt+c
         PP+nOW211GLR6me6aWAv1z2UbU/jdW4q8ze1yXdJmMtZ5ORONWMS7ZID6kP4rJVovgPk
         xRYM+5TNZcOWzDHZLJqrxEhBUARzeATeOD5nPNeFiHnsUD196gKREhrel0imkZ8T1E6K
         3gLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        fh=5oJ0/oKc8BlA4O/9FCzgpbB0cOhhkpmT9H5H/9MpW9Y=;
        b=a/r9esxYWLVzXIWoc+xgpqxLhHPMs12erfjGWs8+OUlmvJhUa9etR1AT9aoqTTM3RU
         O+LTwFCh9dhoWF6k9SqL0VzFpCnyXBp1a8EFBXgO2dmljZYighWILRV3jcTTxdKgRXf5
         JUV51JETji8wdTbnliAK711zE0rFzMstyNpNvRSLUYTcLupisqsfw0uwRTL4auiJO4PO
         pLZNReqInpvdQsDlIu4AT65ST8alN+mk4j9F0HQu25Vl59bQ5Yp7UctHZa1QmEHfxdDf
         ScUQ1IZq/ARWkTofnPjbVPs6mLrUkLI+LuUyprrwYzB5vchGqrVVpEZeZ3BMgu7H9hDd
         2UQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534588; x=1798139388; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        b=bZN1n/oDkCkDJOSagBtzf0I2TQk3S7/W8inpwgRlfv811zK+Sx66SudiFzsLjzLIh0
         EbSP9CdMsJ1EWohYO3i6QmCrwdBerwHJ/D1kLeTzPVXmN3HwV55P+nQ52ZT0D4ebw85V
         BMxxFZbvmrubuqUNvgvw15WkLmfoau5izoJbIUS1QzgImOW9QlvYqXrXLynUEj+bONfk
         RgoDwxAki8CJLNjjaCzeZOw10Rmw6GlC1+NMMYzjXL90cvvoLRwek//VUMOOsYQJ6WZj
         tc9Ab1SLCcM372zDEww2U1rGVvzgnWR7UkzSZYfaQ2RRyq39ujVM3J2Gk/TyjvBy7gh8
         OxMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534588; x=1798139388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
        b=aMsDreEOy7AYrhMv22GFPs9+bKMvdUVGbhTQ3HjbzYuXgH82aRkw5JscZ0mId+ntKC
         a/FWEXxApBnce2gfvy33sg/GfPy8BLihw3mHjkcXQcPQ/h6ufeXaktrWrpf5RyEeQT7W
         +NQMZfAUhFcGLfh5BZ9Hxbg3xwbcP50ydWgnEeeSm3MN2RuQ9/f+EQUPXCRCQ3eIzkQM
         rmL0teJGgVCB1PIXe7tcPTejLcYr+SbAcQWeqz4bdiziakVlpm6tU2e7d56THaio3FtZ
         5PVPbhebPWcKyHkCBqDaieXyHVY2giykmyesVynaCUzyWbqIZ/dYb//nxzFRhV11ct1D
         6Mbw==
X-Forwarded-Encrypted: i=1; AL+hErEKvAv+KNlDRBCzbVGUo9fCAYxQwMakMymIKQ7koyGk4fwikqvx4swuLi1YJ3e4eAysJj/le6sHj43l2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGM9XybYE4kyuHllZxzVFHQlUZepxLjS2/WBGw86tv9rsNehRQX
	8oF9SFiGOTrCS4ROVsZgYQr0IWrwb/8M7E0MSMN9ZoqhbX4OQD6OEytJYawNCggDPvdYiMkbAgn
	QHMWuLm1ozEBOdbRTM4Csjrj4Uy/vhXyoAgr2/sg=
X-Gm-Gg: AZFdTZdBqYWr/5ijryYqPQmS1ildseXYZEePjoWIJTmo4eS7Hq0W6jv3xxj11haNlIR
	BG8sl9psS6QQ6MW27qGd2w5L4pke83yZGbWaOAh5AGpGS5ZsY1D5+AduzI9l/EzLAaKYM6HAO32
	48wNBc1UHtoZeyY2GtrwvQlObJYJkAGwPEZGZdi1pn2HERMzwtzXMAXYPcQVJhc7xLyYSaDSfa0
	j1J8NpvcAWzLyURaZbeSgwmGwKN3SQERbZQFQLtcwqL5HBQknpp3o1YIXC3iLsRmLdO5dFKEHiL
	PCS89gu6lAkFs5CX5Xyx757X3AhHlEqjYvAcxLnDkEV7/Evv/4SFdHCCQCRHMoLNH1SBRkTABIZ
	Q5/tSv1UnDeH5UsW+vHR7OmExHwumC+aCOaNkmWE5biwNe7hD8KB6Z4to7LZpm+OgTAc1JeNTLX
	nsUlTjxFqAM+T+Nqe7P16Pl8Nd4dkMdysukqt4xYMlO9gZ4uT4BCrXCO4QM18/jGMOALAB6+gny
	lbskw==
X-Received: by 2002:a05:6214:4a90:b0:921:2fb5:2fe6 with SMTP id
 6a1803df08f44-92453372b24mr50917686d6.34.1797534586827; Thu, 17 Dec 2026
 11:09:46 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
 <ayMIlmrIwHJdMIxK@tern>
In-Reply-To: <ayMIlmrIwHJdMIxK@tern>
From: Pierre Fur <piero.fur@gmail.com>
Date: Thu, 17 Dec 2026 13:09:35 -0600
X-Gm-Features: Aa3M54p5qavgX-sNRroZfs1tzwnnvbjuxW7RVqOqGXo7nF72a1hr6X0R0kQ19Vs
Message-ID: <CAEKsbxKeDXE3oeSxXBg99Dv2z-2rX2hBkWgk62qHoWMfGV=hwQ@mail.gmail.com>
Subject: Re: [BUG] misc: fastrpc: use-after-free of compute-cb struct device
 in dma_buf attachments and buffers across fastrpc_rpmsg_remove()
To: =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev, 
	shengchao.guo@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lo=C3=AFc, Shawn,

Tested both series on CDSP on an HP OmniBook 5 14-he0xxx (Qualcomm
Snapdragon X Plus X1P-42-100, Hexagon v73 CDSP, out-of-tree
x1p42100-hp-omnibook-5.dtb) running next-20261215 (25e3826fd0e2,
which includes e1fc47d7e665 for qcom,x1e80100-smmu-500) plus:

  - misc: fastrpc: Set .owner =3D THIS_MODULE in fastrpc_fops
  - Shawn's v2 1/2 & 2/2 (with the probe error-path conflict against
    5bdab8e3f765 resolved as you described)
  - misc: fastrpc: create ADSP duplicate sessions before registering device=
s
  - Lo=C3=AFc's v1 1/4..4/4 (fastrpc-ssr-defer)

All CDSP tests passed cleanly with cdsprpcd and background CDSP clients
active (~2.7 GiB of live system dma_bufs across ~87 compute-cb
attachments):

1. Exported dma-buf close order (Shawn 1/2 & 2/2):
   - Allocated a buffer via FASTRPC_IOCTL_ALLOC_DMA_BUFF, mmap'd it,
     closed /dev/fastrpc-cdsp first, then unmapped and closed the
     dma-buf fd =E2=80=94 both without SSR and across a CDSP stop/start cyc=
le.
     No Oops/UAF.

2. Mapped dma-buf + /sys/kernel/debug/dma_buf/bufinfo across CDSP SSR
   (original Oops reproducer):
   - Opened an unsigned CDSP PD, mapped a 64 MiB /dev/dma_heap/system
     dma-buf via fastrpc_mmap(FASTRPC_MAP_FD), stopped CDSP via sysfs
     while keeping the PD and mapping alive, and read
     /sys/kernel/debug/dma_buf/bufinfo while CDSP was offline.
   - compute-cb devices stayed registered across the restart (no
     re-probe / IOMMU group teardown), bufinfo read cleanly without
     Oops, closing the client freed the 64 MiB buffer cleanly, and CDSP
     restarted and passed FastRPC round-trip tests.

3. 10x CDSP sysfs stop/start cycles + 3x CDSP crash recoveries via
   /sys/kernel/debug/remoteproc/remoteproc1/crash with active CDSP
   FastRPC invocations in flight:
   - 13/13 recoveries succeeded cleanly (all followed by 500-call CDSP
     FastRPC round-trips at ~76-109 us P50).
   - With dynamic_debug enabled on drivers/misc/fastrpc.c, every stop
     and watchdog crash logged deferred context release right after
     shutdown (~28-38 ms after -EPIPE):
       fastrpc: cdsp: released 2..11 in-flight contexts
       remoteproc remoteproc1: stopped remote processor cdsp
       remoteproc remoteproc1: remote processor cdsp is now up
   - Zero Oopses, zero SMMU context faults, zero NoC errors, and zero
     leaked multi-MiB dma_bufs across all 15 total SSR cycles + 10x
     mid-invoke SIGKILL iterations.

For both Shawn's v2 series
(20261213144138.99522-1-shengchao.guo@oss.qualcomm.com)
and Lo=C3=AFc's v1 series
(20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com):

Tested-by: Pierre Fur <piero.fur@gmail.com> # HP OmniBook 5 (X1P-42-100) CD=
SP

On Wed, Dec 16, 2026 at 3:54=E2=80=AFPM Lo=C3=AFc Minier
<loic.minier@oss.qualcomm.com> wrote:
>
> Hi Pierre,
>
> On Tue, Dec 15, 2026 at 06:28:15PM -0600, Pierre Fur wrote:
> > Hi Srinivas, Ekansh, Lo=C3=AFc,
> > 1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
> >    linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
> >    devices via of_platform_depopulate(&rpdev->dev) (or
> >    fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
> >    linux-next) while surviving struct fastrpc_user instances, their
> >    dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
> >    fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
> >    dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
> >    pointers to &pdev->dev (sess->dev).
>
> Thanks for the detailed report. Shawn's "misc: fastrpc: Keep compute-cb
> devices across channel removal" fixes this: the compute-cb devices are
> now kept for as long as the module is loaded, so buffers and
> attachments released after a restart still have their device and IOMMU
> domain:
>
>   https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qu=
alcomm.com/
>
> It needs c3902eece111 and d344069044e1 from linux-next.
>
> >    Note: This may also relate directly to the active v7.4-rc7 regressio=
n
> >    tracked against 5cb8f2410bee [...]
>
> It does: that's the other half of it. Even with the compute-cb devices
> kept, the channel is removed before the remote processor is powered
> off, so the buffers of the invocations in flight were freed and
> unmapped while the DSP could still access them. On a Glymur CRD this
> made ADSP recovery fail with SMMU faults and a NoC error. I just posted
> a series that releases them, and the Audio PD remote heap, only once
> the remote processor is down:
>
>   https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdb=
c0e1@oss.qualcomm.com/
>
> > 2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): [...]
> >    leak ctx -> fl -> fl->maps permanently.
>
> Note that 5cb8f2410bee and 28b1f55cba43, which fix that leak, are
> tagged for stable; without the two fixes above, they turn the leak into
> the use-after-free you describe (and into the failed recoveries I saw),
> so a 7.3.y backport needs all of them.
>
> I tested on the ADSP of a Glymur CRD only. If you can, it would be very
> helpful to test the CDSP stop/start scenario from your report on your
> OmniBook, with Shawn's v2 and my series on top of next-20261215 (which
> also has e1fc47d7e665, "iommu/arm-smmu: Work around Qualcomm SMMU-500
> TLBIVAL granule issue", which I needed for FastRPC to work at all on
> recent trees). A Tested-by on either series would help get them
> merged.
>
> Thanks,
> - Lo=C3=AFc
