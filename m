Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068716;
	b=fGSJtFpnMYuEQyc9lutm4hFwOcQK2Mrv3nY9eOByw+fRt7a7by0guOWi4sCw26AHvAY2
	 pj7I2kLxRChFG0mn1fxtE4Z98V9QL2142qistsJkRfXDYltBYElFBAScviCf8/jrSIPVs
	 tY4CU9TVyqs08edKRFBnHPSnvGyiO2cZmUAKfzYWYFEwc/dWqRiFxGv6FU93CWT/B52iQ
	 oXxPLjbxl169ep9deVbYSAFaNvJ+5OAU7e43fS/ziQS8f2mE05OzCquCkrXBRYAOkuayc
	 2Og8sYUOHLKyhfpoepk4iHwfsLPNpIksa/EEMQzh7WgdjNuX2i6NK5e0OE9NSv3SaeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zeQDxjQX49tw4V47LAQnkZyyszeFkv4dQjCcJxAlkoU=;
	b=fKD30T9PrL0qmhAcTUWTPYb9X7w+gS06fzA6Wwfn8gQ4EW7fvLhgfM5XyOWyR0sMldJl
	 lsC16QigllZvUNPbrdWWx1pNp4m0K1+m4fqYVQKUDdLoW+Oe+nsCd5GqWqz06v5oevLUc
	 TDoI4n8vnNjs6/+jCVaT3f2OPiDMTyMBntTnM/ZU1+NL6AOiHsGTbrA4JG3XMRgkc0/Pj
	 o+v+4du1v/Cbr3AziBgJITLEY0ilD19PaYHym5SiZADgnnD03hRaFLby8jtxcrq7vXODM
	 KqnD6OinR3HYvGIPmOQzsV4o69iilaC3TaOEMsFzNwlqPE/FeWCrULGCyCQ1pWD+Gig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2tOriny;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A8D606A32C
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 19:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A8D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2tOriny
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so103852895e9.1
        for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 11:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068714; x=1796673514; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zeQDxjQX49tw4V47LAQnkZyyszeFkv4dQjCcJxAlkoU=;
        b=q2tOrinyddbzsIrohcZTX46iPv/H9OJiE15SXxm9RYBVzaaCL1v3zNeORYQM9/IzPE
         PILeTkmV9Iyy2QjFGBCsVzOxSPeTRtLZhSjN+MhYJHiIDEiwewMpcbqnH4A7xQoZfoSh
         YE+t7Zc6Cyg1c7NCG/iJE8XFqzOX/LKDZKkkwP6QHeq70YzBnjaR9NvfoCTJlyyLQ4ai
         mFVXEZZlkREhj2/NTjBcV1AeoDvN1gEoyax2zBIWUBviZfSuYLHWuluM1pp6l5iPufcv
         SyPjsjU072ycQntEvf2AgXhQTFTpe/NSB6TH637L80BWn+JKjTINXA3GH8WoRHUoFRCw
         8dfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068714; x=1796673514;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zeQDxjQX49tw4V47LAQnkZyyszeFkv4dQjCcJxAlkoU=;
        b=BNjfKj5bxAHlh74wk5kV7HT58a2qBvxJKTb66E/xHAi5/GeC17hTKsOX9WOx032wBy
         Qqu8rPG433QKMyh2dKHg91CMxPuRJUgXzeRUeHqn8m/jPVeVCbfOQEkFJftYKKnlMHiS
         EfTnNWJrptM6kHbfzF0N9SbCV0AuOLggz8wvgX1swpz6HFW/LHs5TqymqBmjmuCEA2a4
         lie8N2iuJJPDLP4YURDpIoIKDpJ16uR+1/hDUIALixdS33415VFgTGYoc3Y3AE7G4C1B
         JRPzltEHILzTte6xVSiWro74Rf612UyoMgBoULd4Z6enUAeXeYGrUk4wIInrcP1SOC53
         Fvlw==
X-Forwarded-Encrypted: i=1; AL+hErGpCTwZvGB9vm7YIyA46eTX4mr5SiWsYbsjNHS3b4gE8GbeybjFh11EM541R53sNjPgud0BTb9jSFBaTQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9QAOJlzRhGvO5HX1wJeDnJfTYNAUyTrGUU3luIYG8qMNEvEnJs
	63dZ4ZS/OXI0dH3S0H8oSQLCbws0sum8Qqg2HQhJ2B76yhWDTVSZF9b1
X-Gm-Gg: AZFdTZfdx0TwDZc0QkyLADeJYuYGybt9VYCNkQGkoIylivtxVDoTGZvzJyqklmA3KXS
	66yUNSl1ET7sfNyGb0xBBBq36mGe4xrwJDw6OeH6gvob39AjOFl87MqHlABHZ05hstY2jQk2S+h
	pC5VUlk19ERkBSekJ5RxdLNuOZmH0yrhGL5i1IfBZ3/ej9r4s0ZXR09DlaKbxmdFEyjP9cwcKsb
	Lz1tXVZ4TKH+DZ6WywSv7eX7zhzLh7qSS7TWOD37hBfgtnKMj4K/OQjRi/aU0HbJY9BfZpy190M
	kKrWDIPRH5c4SWMRaV2R1CJRhw1KXxgTZHuXNNGh1o3xdWUz4VyZBvUnt5XPYI7oTIFveI3ASj6
	+WDaUHE7B0HB+4aqjkLP0H0Y9j5kxSxG5DbDi1HOOcuIY5xST2QUvd0CpqKbZWif2KjTSQg50P3
	x4t7LTPiXtDfcjHlsH+SV8J2B5i1fpi4Hn8Sx5laDcSZUAoxVhl9oKoCYeTIcg/mQnbg1HCVr+S
	7YRxBysXIBJnDEm17hJT6SBf4YwZg/bLYDGl1UAjsrX28IbB2Cq/rFq2NtbX2c/2vo3sSqh2Om9
	V7JvSpc0gWgCoYsYf3Cg2oHZnaryXi7ZKUb4UsZu5Ce0Gku0rlhAPdurGKIvL55Jbpg9MCdm+64
	9+tsi7JaEhw==
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr756377755e9.7.1796068713863;
        Mon, 30 Nov 2026 11:58:33 -0800 (PST)
Received: from [10.0.2.213] (62-74-22.netrun.cytanet.com.cy. [62.228.74.22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm277411885e9.0.2026.11.30.11.58.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 11:58:33 -0800 (PST)
Message-ID: <9e670a11-7068-44a8-aaeb-d1b71559a766@gmail.com>
Date: Mon, 30 Nov 2026 21:58:32 +0200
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
Subject: Re: [REGRESSION] Commit 16f52863b2ec broke the IOAPIC check in ESXi
 guests
To: Wei Wang <wei.w.wang@hotmail.com>, linux-iommu@lists.linux.dev,
 regressions@lists.linux.dev
Cc: vasant.hegde@amd.com, joerg.roedel@amd.com
References: <d5646630-9f56-4b29-b0e5-56f5052f9f75@gmail.com>
 <TY0PR01MB57633CCFDFBB06DAB5B9DFB4DC4E2@TY0PR01MB5763.apcprd01.prod.exchangelabs.com>
Content-Language: fr-OS
From: Artem Anisimov <artem.anisimov.255@gmail.com>
In-Reply-To: <TY0PR01MB57633CCFDFBB06DAB5B9DFB4DC4E2@TY0PR01MB5763.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Wei,

Thanks for the patch. 7.3.0 + the patch boots with IOMMU enabled in the 
VM config.

Dmesg reads:

[    0.057909] AMD-Vi: Using global IVHD EFR:0x400000000084, EFR2:0x0
[    0.057961] AMD-Vi: SB IOAPIC source 0000:00:14.0, PCI class 0xffff
[    0.275278] AMD-Vi: Extended features (0x400000000084, 0x0): X2APIC GA
[    0.275282] AMD-Vi: Interrupt remapping enabled
[    0.275282] AMD-Vi: X2APIC enabled

Best regards,
Artem.

On 30/11/2026 17:35, Wei Wang wrote:
> On 2026/11/29 5:15, Artem Anisimov wrote:
>> Hi all,
>>
>> Since 7.3.0, my Debian VM on ESXi 7.0U3 gets stuck when booting. It 
>> can be fixed by disabling IOMMU in the VM's settings.
>>
>> I've tracked this down to commit 16f52863b2ec. I've built 7.3.0 with 
>> this commit reverted, and it boots fine both with IOMMU disabled and 
>> IOMMU enabled.
>>
>> My ESXi host has a Ryzen 3950x CPU. The dmesg is attached to the 
>> email. If you need any further data, please provide an instruction how 
>> to collect it.
>>
>> #regzbot introduced: 16f52863b2ec
>>
> 
> 
> Hi Artem,
> 
> Thanks for tracking this down. I suspect the IVRS on ESXi lists the
> IOAPIC under a source ID with no PCI function behind it.
> 
> Could you apply the test patch below on top of plain 7.3.0, boot with
> the IOMMU enabled in the VM settings, and send:
> 
>    - whether it boots
>    - the output of: dmesg | grep AMD-Vi
> 
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index 69f38ca8ff87..1f3a16bf48cd 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -3211,6 +3211,16 @@ static bool __init check_sb_ioapic(int devid)
>          val = read_pci_config_16(bus, PCI_SLOT(devfn), PCI_FUNC(devfn),
>                                   PCI_CLASS_DEVICE);
> 
> +       pr_info("SB IOAPIC source %04x:%02x:%02x.%u, PCI class %#06x\n",
> +               devid >> 16, bus, PCI_SLOT(devfn), PCI_FUNC(devfn), val);
> +       /*
> +        * A virtual IOAPIC may use a source ID with no corresponding PCI
> +        * function. Skip the PCI class check in guests and accept the 
> source
> +        * ID from IVRS.
> +        */
> +       if (boot_cpu_has(X86_FEATURE_HYPERVISOR))
> +               return true;
> +
>          /*
>           * The SB IOAPIC is integrated into the FCH (Southbridge), 
> which is
>           * exposed as an SMBus or ISA bridge in PCI config space.

