Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424123;
	b=t/qCuVUVszJ2916W8voE6d+Vbj+fW+t2s2CV87ZL+yD1D3BjbAk1LFM/tEeSEHi758cY
	 nPbuG1WXPxURqQmVJ0PLtXvISKyYvHYYs2/STYYeR55aVFxnrb4zBRRjOLcCo/YgxQAoC
	 muDQEgO+1NG7r/4uG9AykaWH8x59njthIRq6WNTuF5vpE2R68EUdHKz5nzY6lFS5/yrEo
	 8o+iXQvx7hfl+WOaGnlwZ2ANisNfCdwazYzK2XcuYuggldeZEv6jF1vikN52b/S6Emxr/
	 5WZoarVuFd5yksovRpAS41BF6bM/tBV6YTv2b+zLTsXef24BPErTMzuKE9oaqrGT65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424123;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=zhsjFXFgnu+JGWEnjLWW/w1Pt3jDW0zIfy3In8c0rug=;
	b=Tu/2AMjUDK7PKx2noVejvIn9emgF0oyvUpGKhcB+CEsa+gT/FomRRPelNHr8ZMNAOzDS
	 fP6UXQzrPPsn1RNiYusDYgwD8Cbi4lmx7YHC3ptxL6beeU8EpbNxGu/fAqVVF1k3Wcb0a
	 PeCuf+B5hbZ426v6jzCs3H4K8VWXkHdQdIeGcj1CNpuVQ9wTjF00J3i8BTMYKU5UQitLP
	 5S4QoveNDQ5Gz0KNtRXwHuIUxHhZAjKk7nhRKO2mWJsdDg6eAqLhx8jIsZG1z3j4II/i8
	 z3EAIUvYxMia8lcyrvN0wulN7cavthhAGnUwHlQQ/HEvm68yT8G0/ZcHZM+r+jvEuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hyxfPvlD;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF49A606A32C
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 22:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF49A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hyxfPvlD
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261204224200euoutp018b810b347bfb776844d354d54ab394e9~uLjgl9Sux0165101651euoutp01i
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 22:42:00 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261204224200euoutp018b810b347bfb776844d354d54ab394e9~uLjgl9Sux0165101651euoutp01i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796424120;
	bh=zhsjFXFgnu+JGWEnjLWW/w1Pt3jDW0zIfy3In8c0rug=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=hyxfPvlDraIxqA94h2otHb9mRIHZG5Byq3bNGFcBh/92Riqc/G+kJ1g3LSKPaMUB1
	 9eiLRXi8Q9ZThVoKgUZfT2e5hfLtYP3afUmLwvxIR460asZ5GWGIzMv0Fd4idwYhaI
	 +g7r7iOdNBNO1C88rmJWgPh2RSdyFPnZKUwTUkEU=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261204224159eucas1p2f0808bfb9b92a70c0bf5d720358eddba~uLjf8T6301296512965eucas1p2I;
	Fri,  4 Dec 2026 22:41:59 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204224158eusmtip2d5c0f408064fc5eef7d9176dd05f78f6~uLjfUibWe1137911379eusmtip2W;
	Fri,  4 Dec 2026 22:41:58 +0000 (GMT)
Message-ID: <8e314075-b032-4956-9f6a-7338178d6242@samsung.com>
Date: Fri, 4 Dec 2026 23:41:58 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [REGRESSION] of: reserved_mem: allocate and map the
 reserved_mem array early
To: "Padhi, Beleswar" <b-padhi@ti.com>
Cc: linux-mm@kvack.org, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, rppt@kernel.org, Rob Herring
	<robh@kernel.org>, saravanak@kernel.org,
	oreoluwa.babatunde@oss.qualcomm.com, chenwandun1@gmail.com,
	akpm@linux-foundation.org, regressions@lists.linux.dev, Nishanth Menon
	<nm@ti.com>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <b6c27681-f4c5-491a-82c0-7475e256f881@ti.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261204224159eucas1p2f0808bfb9b92a70c0bf5d720358eddba
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda
X-EPHeader: CA
X-CMS-RootMailID: 20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda
References: <CGME20261203193005eucas1p1ecfa9dac4a598a7231bd575954f5bfda@eucas1p1.samsung.com>
	<b6c27681-f4c5-491a-82c0-7475e256f881@ti.com>

On 03.12.2026 20:28, Padhi, Beleswar wrote:
> After commit aa05faf815836 ("of: reserved_mem: allocate and map
> the reserved_mem array early"), the boot has been broken on TI K2G EVM
> boards on keystone_defconfig.
>
> 1. On next-20261103 the board prints nothing after "Starting kernel ..."
> Same can be verified by fetching data from KernelCI dashboard.
>
> 2. With earlycon enabled (the only change on top of next-20261103), the
> log ends here:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc1-next-20261103-00001-g1fac120bc25f (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 23:21:13 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] earlycon: ns16550a0 MMIO32:0x0000000002530c00 (options '115200n8')
> [    0.000000] printk: legacy bootconsole [ns16550a0] enabled
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
>   <hang>
> ```
>
> 3. Reverting only commit aa05faf81583 on next-20261103 makes the board
> boot fine to userspace again:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc1-next-20261103-00001-gddae9990d91d (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 12:04:37 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
> [    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
> [    0.000000] Reserved memory: created CMA memory pool at 0x000000081f800000, size 8 MiB
> [    0.000000] OF: reserved mem: initialized node dsp-common-memory@81f800000, compatible id shared-dma-pool
> [    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff (8192 KiB) map reusable dsp-common-memory@81f800000
> [    0.000000] Zone ranges:
> [    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
> [    0.000000]   Normal   empty
> [    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
> [    0.000000] Movable zone start for each node
> [    0.000000] Early memory node ranges
> [    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] Initmem setup node 0 em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] percpu: Embedded 16 pages/cpu s34252 r8192 d23092 u65536
>
> <...>
> ```
>
> 4.The same holds on the latest tag next-20261202: reverting aa05faf81583
> together with the two follow ups that depend on it: e4c9df05d81a ("of:
> reserved_mem: Drop node_fixup, CMA can handle it internally again") and
> c025fbcb8c91 ("of: reserved_mem: mark the early_memremap() array helpers
> __init") also boots fine to userspace:
>
> ```
> [    0.000000] Booting Linux on physical CPU 0x0
> [    0.000000] Linux version 7.4.0-rc5-next-20261202-00003-g15aab7f330d7 (arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 20:47:32 IST 2026
> [    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), cr=30c5387d
> [    0.000000] CPU: div instructions available: patching division code
> [    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction cache
> [    0.000000] OF: fdt: Machine model: Texas Instruments K2G General Purpose EVM
> [    0.000000] Memory policy: Data cache writealloc
> [    0.000000] Switching physical address space to 0x800000000
> [    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
> [    0.000000] Reserved memory: created CMA memory pool at 0x000000081f800000, size 8 MiB
> [    0.000000] OF: reserved mem: initialized node dsp-common-memory@81f800000, compatible id shared-dma-pool
> [    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff (8192 KiB) map reusable dsp-common-memory@81f800000
> [    0.000000] Zone ranges:
> [    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
> [    0.000000]   Normal   empty
> [    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
> [    0.000000] Movable zone start for each node
> [    0.000000] Early memory node ranges
> [    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] Initmem setup node 0 em 0x0000000800000000-0x000000087fffffff]
> [    0.000000] percpu: Embedded 16 pages/cpu s34636 r8192 d22708 u65536
> <...>
>
> ```
>
> Board: TI K2G EVM (has Cortex-A15)
> Defconfig: keystone_defconfig
> Toolchain: Arm GNU Toolchain 12.3.Rel1
>
> Do you possibly have any ideas as to what is breaking in the code? Happy
> to run any experiments or provide more info if you need any.


The key here is the "Switching physical address space to 0x800000000" line. It
turned out that the address space switch on ARM 32bit omits updating the fixup
PMD.

This patch should fix this issue:
https://lore.kernel.org/all/20261204223725.2775648-1-m.szyprowski@samsung.com/

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

