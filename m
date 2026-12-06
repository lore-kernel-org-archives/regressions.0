Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570036;
	b=SMV2oypVV0N5ahxIjEFIq9wuz4butmaWXL8MMQpeX7RuT3+ZbeSBhC+QB59/akb6X3IE
	 xXMxAgkeaQbkxZW7liAWVMGwVD5ubJCSxjJoDQEnEJ4P5Nm8sdstk69/+lkngop3b0iIW
	 QDu/7R3K9FZLyfWyp+hmKnDNKRZjLGee6SmKizqfmD3FUB+96t/eXygQWdh3MXMKCn2zZ
	 S9qtp+6dE6VOQRCm5jB0OrJeDFA/LI8Z2n4NpyxsUg+AIBTsFpeMKBONBTROjxSWFfGDA
	 O80RZSJBTrhpic7HFedBFpqpV8zxDiwxgPKowqZVr4RXpx/SWROPIMG5ZzVykKmvylw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
	b=VjvZwhsRewZhLsP+GiZtDK8MForkIozRS5BG95DF5hZiIW9E1/Tvz0TBrUhoPnPLyQY3
	 db/4MoA2AvfPmj9qLhe5RGXgoHzs9aZwd5pzQbZAmsdS8k1Dn7urEmEsIFkcFroTPCHib
	 M89eTYLDZAQhR09o43CSP54wOBLFJik881pM0YyZoSzGdM2Mv+LAAseY+gfwDFSqJKwdm
	 NBXAzqqPLoHsP9mMc7k8Nc8ZVlDuyV/eapomUIHIJGgHjTULxikWuENlowPvX+ojcTpS1
	 kTlnElfz2nKWsu8qndFvRNcNUd5kezjM5Ye25s+rxaChAD8x2fpQGugmmpNugSVyjzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrPzmujd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E5F606A31F
	for <regressions@lists.linux.dev>; Sun,  6 Dec 2026 15:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E5F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrPzmujd
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2b4a99d4so25829861cf.1
        for <regressions@lists.linux.dev>; Sun, 06 Dec 2026 07:13:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796570035; cv=none;
        d=google.com; s=arc-20260327;
        b=c3yPKQzUKyUG/FjKNuK962Z1pOw6wCR4pNEKrDRCzW4fECSJ0Twbpj4ja+xLbnU72H
         eIn5Ih83uUF4oolSwLt8kfP019x6bCQ/bedU2kD4xMDT6M1hqbok9al/mMFzf2PIO4Mi
         vofFRNBZqvbCqkb2knFh6sJ5cv3Prte8/rXHZQq+K0mCcgsxYWwfgP1i6H9DsnUbQ+HU
         8gYoxa2vgQ6CfnJ5D90ut5ZDVis9lBRqO1sIzFJ5QMvEa4O/pez6LGUlARu/cOToBhFQ
         UPhUCony1M9dtnk9ZJd8FfyY5s9NwlHnqYW8K5PSee0CgsTxgeLHKycx3t4EFRhTY4IK
         Zqpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
        fh=XqxlO08nT7iR4zUjoun/gR8+XzViIkEUwNUlvKzhqwg=;
        b=UG1wfkEDsI6x9Zwri+rCJ/IPEedqTlGETbCgo+ob7A1gkAZ0EV5et8KN9u0yAmUb7t
         vLIwP1PG5yl9pbQWTkM2Z899aASj3cg/R363LNwIhc95M/aCA2uIHUc9b4F0q75B+XX6
         Nzi+Sa6MHM9oNOLMczd7CILAiV1LTW/LfGKUSmUgxjLhU1DHQkPindDwRy6rC50koBoE
         pJ/e0o+jfPGcnh5MZdVTD27slqMQVbSHGHIoWfa26ChvqDKgcb1cPb0KeU9tL2qF0XNX
         75eSM7vYJtffdA1TD+sJCQ/GdwjEONNuvG/HZ/p8Y6IEixK9j3NNA8Wq0WLcPsXwr4FW
         O3pw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570035; x=1797174835; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
        b=CrPzmujdqMM71HR5VSa6aTpUesQ5AMK0Vin5xBr3v2ygCGybL3fB+oeGz4iPEyLhlC
         a2La7c+CNImLTfcKZp3nKVVWvaV6415HyLERN+YJR1Y+oaj7O0GPfnUb0k2gFIJrHIe0
         hzOH7ohd3H9MDqKW3YK1J/4K1Uf3bSd69R1om0EpaNPONUM4kS0ElCDlQWYRzuSRpPoD
         MfZEf7TbYAIxMknTgeyHjs5u0PSwrnRjkNi/3Tm0jijv4/zjqlvSUkNPO+uAOYT7v9nB
         7HtlWlGDVLUVawOHGtHF3Wex2TZBqhr9oLn+fhvRPcSzBS/t8zLlh9wfEaTDo22daxB2
         83Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570035; x=1797174835;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
        b=HQMixOPgZumsup46oNb2XH0ilQ68zEvYHooZWimxs3q5yXNyiNjyxV+OPvHTxEkkUD
         hCaGxCUIdVDX7TMcOoy/ii39zdBzJeJ2q+UdIf70YCqNyHO4r1Ee22JPgzOgS6XjDVfr
         xayHUgdZE/Cv7dtG6552wNqlvpfTB2DpbFhz8ihiVdzBPufGLf/PsGBOM4DGeKhxyk09
         XATlkEAM/QhcRodTRMcN8gaBivegy57xhKFTz9DA/FEtoiMMo67jSZaEYRH+SXMzq9xj
         xAoIQIQgvfb6VTok3rAQf4HjpihuP4Ziim5SqKuznqjvGXGIspFgBYJvohNgmUKVCYdf
         uvdQ==
X-Forwarded-Encrypted: i=1; AL+hErE92wZMbSL9jXOQ/yLIP2NCkPF8MWHgFydrB8+lPMC6eLNRV3OjuzC0gRkFy0hyz+XJ/7tLvRfXwQGSHw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9WSot9oczaT6cKSnPa6JUlCTPgcsS8CWejdTejczZwNvD+tYKq
	PjE3MuriirDt+vYBe05TtIj4lcxBQ5w27mqjjbpj4WZfFzg8k9v7iWQL+dYO5I4xg8Xgujl2N6f
	i3Qz68vIGSFUgN9zfPe8DG+U3pwspwHU=
X-Gm-Gg: AZFdTZeAlmeZ/ooprj1e/ekW9GjICoREMQFg+XdCs2L8yDWyW0V4+z4hKjn+QNk6f5P
	7YS3gpB0zx8Q3jjDoBeu+BGNwsBBBctmy/j+qmYDWh1q1GGEwisLB0rWjgll7K+tNynw/aV7/4Y
	7dlrfcPrOexbSToFv6iQo+Gt1tdnowSphcssSn18fjXBE7rQz/oFSdZTSPy782Z1NLOdmqv3MU9
	FtiygoLjgJmpcNPFswn9jcKO6jlj+TPIY3cwiNly8dO5MqD1wS/gKjcf08F1sVNXTQ/Ok4YacTX
	vKX7kD6Hwge5QuSXVn75X2lNOw14K5vlIrC/xu0uVlVPtHdEY2V7w2HdtXbt+64+5em1JMFHc3u
	UBAEV+zurcUBWVIGLP9uTtb3/8KRxHwdj/SXS5ZRcfcHFaWjJtaV/J0ErbQcp09o2gc5EGDETOd
	8DQTRw65FmAHuYVTUelA==
X-Received: by 2002:a05:622a:5e0c:b0:533:972d:ff91 with SMTP id
 d75a77b69052e-55e3895bf9emr113567881cf.26.1796570034554; Sun, 06 Dec 2026
 07:13:54 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: ukw2d <kromerx@gmail.com>
Date: Sun, 6 Dec 2026 18:13:43 +0300
X-Gm-Features: Aa3M54oYmKV12ZkKTBR-4FxY1wUHTsbvLfUWhq6rnsmUeYFio1z8WHkrrqL-ULY
Message-ID: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
To: talesam@gmail.com
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com, 
	rodrigo.vivi@intel.com, daniele.ceraolospurio@intel.com, 
	jani.nikula@intel.com, julia.filipchuk@intel.com, stuart.summers@intel.com, 
	Navon John Lukose <navonjohnlukose@gmail.com>, intel-xe@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tales,

This patch makes every s2idle resume on my Arrow Lake laptop (Arc Pro
130T/140T, 8086:7d51, GuC 70.53.0) about 2.1 s slower. The time is
spent in xe_guc_ads_populate() for the media GT, which per the
function_graph tracer takes ~2.08 s on each resume:

  $ 2075722 us } /* xe_guc_ads_populate [xe] */
  $ 2096977 us } /* xe_guc_upload [xe] */
  $ 2145782 us } /* xe_gt_resume [xe] */

None of the functions it calls takes 50 ms or more, so it looks like the
memset/fill of the ADS through the new uncached CPU mapping, not a wait
on the hardware.

xe pci_pm_resume, vanilla kernels, 3 resumes each:

  v7.3 311-314 ms
  v7.3.7 2420-2432 ms
  v7.3.7 + revert c760e6b0cb7c 315-325 ms

The stable backport (c760e6b0cb7c) is in 7.3.y since v7.3.4, so stable
users see this too.

Your commit message says a CPU-WC mapping was equally effective against
the stale G2H reads. That might avoid the slow ADS writes. I'm happy to
test patches on this machine.

Details, logs and trace:
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

#regzbot introduced: d5b0bf3f37f1
#regzbot title: drm/xe: s2idle resume ~2.1 s slower on ARL since
Wa_22016122933 (uncached ADS)
#regzbot link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

Thanks, Vlad
