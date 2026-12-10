Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922450;
	b=TyFEcSsmt8CjiW0Gfn979/xC4VtBrDzLfmgrMuptMhysAptwCKTydBC/s2jVBp2tLcZm
	 HPbjTRqnaTxvB1DegMhd2LaG8JlgkJkcbERoroMdj3i5dzCxbeW4xtVDr5KrS4utjuNej
	 DLGf9084UxLMzSvEuFUxBpklVgF10NnD1KfBVYSG/70LB97mrRCgJMgX1pnSnC2QfP3Oz
	 YBZRSWasQNLHKSosqLv1f6ecZhxSiIdYLXBX8O3cFTAJxXSKG5hB7FsfgxQabuUCr8tnC
	 zCiSHRquYLVhsJ79Xq0Ae/9GI8qjYUMEV4zlPWf5GJ6u1DMpIXfgQKWmNEUeNAhKpBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8b1PoQmimgBGpKRPzHgL1afdcQqIWs6TPfC9krkQjik=;
	b=D84c38vZZbyDk2rDfNllrRcJWPC7nqfXdAf6ofIZJuypXpOg2Akv/QePzhoZJ4PvgnyX
	 m+vfwvK485HMgjqE7gKidpwdp5aWklL9R30LxBXWqWXe0G10skBxg6T7xt7fTXK72oiDE
	 d6iXt7BABx4Gek1gIECqHuIyoiLUHrdFwfONNKvse1+f1eUIg5vR3TZAtFnkjsuHOMF5+
	 WtJ+ZXhF4AP5hx86Qrd2jvXk6KtbI0mMwUn4a+6ThBqs2nY0b4422JMiO2Vr60ykYtZNr
	 bWlqHZm+GcxMXqL6vdF1N0ubWftjvlbEdSZBBDx+yku6TAyt9Rsp+in1mawwW3YaEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0PVGOxm;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4883606A31D
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 17:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4883606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0PVGOxm
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so123909c88.0
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 09:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922449; x=1797527249; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8b1PoQmimgBGpKRPzHgL1afdcQqIWs6TPfC9krkQjik=;
        b=n0PVGOxm9Xn+BSiyyfCeBdWjLWaC7Sek5ZLBYYufgBnLbKz9gMQlWAtULePcUrEk4F
         cixxNX9VLcPuZCx0Ti0Lk1PVfri5kUbfgNNiYI9tDFJzczVzMoHfVeHQurryV1UBuAoq
         LN1htc1+7/11DlLWFiA9e4gPZl2m84J0I2dUnWwFEp+hEl1pXWQqKLkSHp2Zxhsy61kM
         hCaGAE8nO7rIwJUH12bSBJ/cRaCRzmBXzXw+9Y26w586icbeR6WfjQeKxRDRqb5sZXRW
         wC1/jCLSCS6jwQXKWoqvfr8KKg+zSMODBW0yyM/a30LdigUuw/ww1iVdEL18w7n4PMBv
         AwFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922449; x=1797527249;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b1PoQmimgBGpKRPzHgL1afdcQqIWs6TPfC9krkQjik=;
        b=REKM3r+c2U2FWIWD/h3bD+l8i+Mey2KFMsgFrwaj1qMTlGezpbCx1FEVVStFnVHshy
         Thdll4nd6xGbXnaBQBJ+t97dNzrCj5etXnLp0AiX2hGVbd+Add2zOu+CfgzjZVi4UKXy
         CWNQtDj2WFR/RfZf0x1KzJ6ADokpOgEFmGWrIvNrju7KNeiuMXpCJmj8b1khZXHXJ4N0
         UUzhlqVEWwBvPvRJosC2cYA4v62GCAZMa5C+fweAz8LGkn8z3lqM1sqFWQ5vzWa27AWz
         k0xtE8z0eGaoga70KpJaThdMoIgE53E9ApiAMAXIhJCwrYX8yjdBcyLXJ1ctkmltHltA
         Bghg==
X-Forwarded-Encrypted: i=1; AL+hErHRgA5hk3l4MLLRrPPT/JsTsKZnbom82hlASvRp+wUN3Q5aZhIY96omVCSyDNf71SUGtapejoHbsKlTOQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ixx8JVuwRaHzwFGaW63tuq9ZV6c7mOC9yun8jw+KtWHvv2Iqf
	5B3h1tg6CYijSjD19wR1SV9wHKquNBG5+dEqEMkr02k3+34NXPEXoHyQ
X-Gm-Gg: AZFdTZdKa3FrDVX+KlTCIjWF9F+6JYDsiKfx+IWbRbgYLzeUnG1OFXzmfTy5xvYp2Xz
	wHwYdV7KkUjpz4vfzJpYHss2cxBNYeYKrLCDp+8Ls7eKT6jOlLQGSt1tJcvHb5/RET/t5tctZwI
	vLzmROj6Y2bcOPuvFjsumGibmpFCreHtPqxL2tQ7xk+2eTcVysFEpqasorOmMEpQ7NzGYiVEp+G
	RCjAy+odY3NQDNj7DHES5pwtLS1ukoWMTsDAx5kUrXUylF7VlEI3KA4zM29aqXxq6+sI3elLd1c
	99UYddd2UNnuJ4Qxl0Klj6c7xVPsmf4JcFq9NRP+d4pUTmOV0dOyhk/VqH96Bq1Avjk3nGRi9eX
	3Q3XTfBxdULcIr58ifTDXruWtW2F4r3/b5G7fUltX0f+w04wdSisbLxLLlQPIAbb6bNbn2yngLh
	PFF15SmL5Z+aXy4NAHNX7cdFPE6rdiwXwadjojWyAlYer+ab00KASW2rjWcUkiP6hUg2a9pA8rQ
	H05qSMQHWSBZTdhSR01SpIpUmiZ6sBaPlKc6uSFo7bjwSIMHXIygY8WeZFJ+mwe7DINHLmCk8R3
	Vp5UvAQ60rwoCV+JioomYruz7oLumw1bnQYrWRkkNdm7s/V9WGBlfGFRmUzCQqyPEEXiLWMgV7A
	MgSpVfBzFEcogAvNcMNzX4hezPhGs+7FvP2d8K3N05hfY+XpcbzV6jt3IP3pxOZK5yMxJQfo9qI
	0i3jGT+EtGEcD0/w==
X-Received: by 2002:a05:7022:b188:10b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b614d06422mr203396c88.5.1796922448258;
        Thu, 10 Dec 2026 09:07:28 -0800 (PST)
Received: from [127.0.1.1] ([2401:4900:8947:c5dc:c4f3:57a9:ca7f:fdd7])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe657a6fsm19090329c88.5.2026.12.10.09.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:07:27 -0800 (PST)
From: Radhey Kalra <radheykalra901@gmail.com>
To: Sourav Nayak <nonameblank007@gmail.com>
Cc: Slex <alex22_7@hotmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 regressions@lists.linux.dev
Date: Thu, 10 Dec 2026 17:07:22 -0000
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
Message-ID: <179692244288.181370.13255376090306206345@gmail.com>
In-Reply-To: <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com> <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com> <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com> <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
 <179684187819.274562.15066015654900694447@gmail.com>
 <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On 12/10/26 6:49 PM, Sourav Nayak wrote:
> Thanks for testing Radhey, It seems to work. I will have to see if it
> can be done better later.
>
> I will be busy till Sunday, So i will wait for Slex to also test before
> sending.

Here is a small idea for that, in case it helps with v5. Feel free to
fold it into your resume patch (with Slex's Reported-by/Tested-by and
a Fixes tag) or ignore it.

Instead of checking hp_wmi_thermal_profile() ==
&victus_s_ec_thermal_params inline in hp_wmi_resume_handler(), we can
extract a small hp_wmi_thermal_profile_restore() helper that reuses
platform_profile_support, the same Omen/Victus/Victus S dispatch order
as thermal_profile_setup() (so overlapping boards like 8902 stay on the
Omen path), and platform_profile_victus_s_set_ec() under
active_platform_profile_lock.

That avoids a board-specific pointer check in the PM callback, keeps it
decoupled from v4 1/2, and covers the other Victus S / OMEN v1 boards
sharing the cached platform_profile_victus_s_ops path. The PM handler
is used for both .resume and .restore, so hibernation is covered too,
though I only tested s2idle. If you prefer keeping it scoped to 8A3D
until other Victus S boards are tested, a bool flag on
thermal_profile_params would also avoid the pointer comparison.

I tested this approach on my Victus 15-fb0xxx (8A3D, AC only, no
battery) on 7.3.8-1-cachyos-bore-lto with the same v4 + power-limit +
init-reorder stack, TLP absent, and power-profiles-daemon stopped:

  Before suspend       After resume         After reload
  performance (0x01)   performance (0x01)   performance (0x01)
  balanced    (0x00)   balanced    (0x00)   balanced    (0x00)
  low-power   (0x03)   low-power   (0x03)   low-power   (0x03)

All three reloads registered the platform profile handler with no
restore warnings, and scripts/checkpatch.pl --strict is clean. Slex's
battery testing will still be the real check for AC/battery behavior.

Thanks,
Radhey

-- >8 --
From: Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH] platform/x86: hp-wmi: Restore Victus S profile on resume

Victus S / OMEN v1 boards report the platform profile from the cached
active_platform_profile because platform_profile_victus_s_ops uses
platform_profile_omen_get(), which does not read the hardware. On the
HP Victus 15-fb0xxx (board 8A3D), the embedded controller does not
retain the thermal profile across s2idle suspend/resume: EC offset 0x95
reads back 0x00 (balanced) after wake, while platform_profile still
reports the pre-suspend selection.

That stale hardware state can also break a subsequent module reload.
With the EC 0x95 readback path, thermal_profile_setup() calls
platform_profile_victus_s_get_ec(), which returns -EINVAL when EC 0x95
is 0x00 while GPU CTGP is still enabled, leaving the platform profile
handler unregistered.

Reapply active_platform_profile via platform_profile_victus_s_set_ec()
from hp_wmi_resume_handler() under active_platform_profile_lock. The
handler is wired to both .resume and .restore, covering suspend and
hibernation. Exclude Omen and Victus 16-d boards to match the dispatch
order in thermal_profile_setup() (board 8902 is present in both
omen_thermal_profile_boards[] and hp_wmi_feature_boards[] and uses the
Omen ops). Log a warning on failure without failing resume.

Signed-off-by: Radhey Kalra <radheykalra901@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 621400f..937aa88 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2619,6 +2619,27 @@ static void __exit hp_wmi_bios_remove(struct platform_device *device)
 	}
 }
 
+static void hp_wmi_thermal_profile_restore(struct device *device)
+{
+	int err;
+
+	/*
+	 * Match the dispatch order in thermal_profile_setup(): boards also
+	 * listed in omen_thermal_profile_boards[] (e.g. 8902) use the Omen
+	 * ops rather than platform_profile_victus_s_ops.
+	 */
+	if (!platform_profile_support || is_omen_thermal_profile() ||
+	    is_victus_thermal_profile() || !is_victus_s_thermal_profile())
+		return;
+
+	guard(mutex)(&active_platform_profile_lock);
+
+	err = platform_profile_victus_s_set_ec(active_platform_profile);
+	if (err)
+		dev_warn(device, "Failed to restore platform profile (%d)\n",
+			 err);
+}
+
 static int hp_wmi_resume_handler(struct device *device)
 {
 	/*
@@ -2653,6 +2674,8 @@ static int hp_wmi_resume_handler(struct device *device)
 				  hp_wmi_get_sw_state(HPWMI_WWAN),
 				  hp_wmi_get_hw_state(HPWMI_WWAN));
 
+	hp_wmi_thermal_profile_restore(device);
+
 	return 0;
 }
 
-- 
2.56.1
