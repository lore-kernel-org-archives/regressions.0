Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223349;
	b=s18jVJcutMof+7auIf5YvNsANmKPvmiha7yc5dpJbpiXPBerSNQvVi6iIMbITeDMjGH5
	 ryUckQ5PHjV97gsV41Ahfyxxr8MgVGLbK2vGIFAvRd91MyYdMDq+u4vN9Naj3VlyfNDM+
	 t9F7FR+hV+y0iQ7lQ0jrayDSfvQZX6ZnKD/CS+rU8hkvHlKHhbejMHf8lNwaNZGwRZddP
	 sYW+iMRWF6YR+I3F7nyXbA9+0NCc8iDlu63RZtUETHG/AKHJqd1UNjx6Oqjk4WWCn9+ee
	 Bis0yOu3m53LKg5XtEkU1nZlPYYZVTp/oFAbeizeFo8w517KgYo/aOuc53kqWNs8yow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LKLCDUTkF/JWaarwnklRZW5w/2NNICAoxsVZFwNuEjA=;
	b=Ux8ZD8+CQkq5sqBfEUhxx13vqZHe3UTugAXRxPTkOoQvxUBD9WS2/dFBPkBb7aaS36G0
	 r4fVJNLCT6TU1t+Cr43D1jqqshky+aq+wKnRnafBCQ6W7DYzIeLEdoOptu+78aAat370d
	 QiqwsaqZjQY353kI25zMeoDPtQCzfEjLeyT05syIr8aGJZ9rwV3GZHUOzsQYwJsfIsVhy
	 uN+uptO9ZrlMSw9DFl6rkSIgIHHCevp9qRPgnGMLnK9EMCCKTQmh80BfNTYOXiFYbfPtv
	 uC/GgtEZUftzdh41i51o+6ZN0XeSdFdl4jgOgu5ZS9SWLP1bqbyhL9TdMEn29RPWfBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwwRBjvW;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647ED606A325
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 14:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647ED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwwRBjvW
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so136288555e9.2
        for <regressions@lists.linux.dev>; Wed, 02 Dec 2026 06:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223348; x=1796828148; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LKLCDUTkF/JWaarwnklRZW5w/2NNICAoxsVZFwNuEjA=;
        b=VwwRBjvWV2HVqL0phIvHYNnh0LO+HsTbigUGh8qnmROTKyFWiGBQY1BB3z0Md+EAVs
         5idLe/dpNkyUFUOKSW5H/Hq7ohZjF0rcqrlOqN4koFfl1Mxb3fiurLuucRlX7rblxNRx
         aNTWapyy6mqJ6fHsUX1ifThwCqeLRHwd75NGTpc7VVsQ1R72yCL6UgMsBWjXBWTfEoc6
         uIQaY1W2YuRkjAgnp6a78mi1ky2MeZXQqMyuP0d8zOYdmEZ81jZxXwoM7Y6iG+YTZcGJ
         FyMwKUDY12ROhgqZ+YcwwPBp6loVQuKgWycqHQPZsbYSw5w6d35Ngu6YCwGiwDtj8aSA
         fijg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223348; x=1796828148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKLCDUTkF/JWaarwnklRZW5w/2NNICAoxsVZFwNuEjA=;
        b=Ukp67lO56wVSjN0MBBDDMIkvmjVXamHcwz5l+5a1kVN0fechUNiyJGvAKJIoPiUMHO
         ITkPzJidx44zATyHnNLftiofB2wAXPq9CHcdomUOSQ4AuMeOpnTU7O1RgUpS5AObLi2e
         fnp/+WK+bJH/N8M5r6ciZzOL4K/v6bQWBGnDBjKUA8xc+14p4EhwZSNCYcJ0JuV0lg8A
         JBu/cL69koAFAgkEOkz1VNwo1+BPx9x+eUsiOmhzLi9pY4yUrW8AtCLWfj52lAeAMQ1b
         2Uv5YraF6e6hD0sgl2Uy9cMDdKcs3qpf8B4JFDu7o20zD592fpphk+N6LP8n3z3l3T/t
         GRxw==
X-Forwarded-Encrypted: i=1; AL+hErHnST30dMNh/dFCPNgLwkihK1boZp14nop7ATrpNOmXW+2yuC3Q6xL1VHAwg6fBv1sCFMuhUKrqWIXbbg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/MkvtVhsjpfE5csTa6FQDyt/mOjER+kxZ87J/70BwBCXZSUuow
	Rfl/NK6U3JxYYacl9klXi/nkFs2CJJP1N1XOJSncaNxh0D8yMZh9KPLO
X-Gm-Gg: AZFdTZcxHervadc4xor/A7xq0BdH+KxhvfmygwHKC08aXrzoM/5yfec0Eo8AGSPbeeT
	inh3zUBNz4czzeXZ1UXan59dWYuk09Viaxas73djCQBewQxaL2bC7lHdM8w3WE8E7uGpMeVk5so
	XBMD6+Umx1xK7frSoHUbgKHWSTBKv7wQ4mt126eiNFEC+2BnT1DInoGar3FEIfxlouFVqSLZzXG
	FBwAIO6mb9dGvfCf1kxwJI/lkHSVFeUMQT+Md8xmNnNExDoKKMfuzKO9qgnhntRpcjhQkUMA0+2
	qp9W4x8WvI7hi+uZW/vC02QGpJL+EQAEF6pFU2YFyN7uGB01kAUPUlA8UcpUCLmPW067w7wb4C8
	pFAYaFW0NvSabsyvnim34LuB6yidnQf0/okw+HqZPcobrQQX3lv90qdsHAbw+VUWUMVq/4ADd6T
	qQ0QBWsbvE7XRLNoAvhT39yJZSFQ9iEKlzE5k+R8Be2zm3l4stUpVsyCW7hpB74J7QbhHLO1sq3
	xJOyP9gXtMXgIE8pe72oqJ5n/mIQpQV6HYcgpW7LpbwjjjykZPTVbfoUv2g1LS6E8YH8Cqo1FZ8
	E66hNo9mdVmP8OSSmRMtc4ocxE+tOHbnfv3mR6SCYVJ2JhPs74KdJmZTyMBRh/loLBvXKzFJWKc
	uCFI4ZJYuMhjnkRh1qOM+4E/gglM7gWph35rdrFqlMjt8ZNygu39PI2kJtW0Cscv6CdGfL9FbV8
	MweKJZ+WofVF2FOOKZh7Dqgni3Xiv6vImYDSUzkUSG9gJan+AXCztpIj2nAXTeQ0FE8OEvBbKJg
	QCD9w8PCkTqNy5o/F1K
X-Received: by 2002:a05:600c:870b:b0:4bb:c3b3:13c3 with SMTP id 5b1f17b1804b1-4bbc3b31449mr193315425e9.32.1796223347456;
        Wed, 02 Dec 2026 06:55:47 -0800 (PST)
Received: from px13.tail3a7e86.ts.net (91-201-160-62.ip4.as24916.net. [91.201.160.62])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm1016912345e9.1.2026.12.02.06.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:55:47 -0800 (PST)
From: Lee Mann <leepaulmann@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org
Cc: Baojun Xu <baojun.xu@ti.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Niranjan H Y <niranjan.hy@ti.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	regressions@lists.linux.dev,
	Antoine Monnet <antoine@montane.tech>,
	Andrey Golovko <andrey.golovko@gmail.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND] ASoC: tas2783-sdw: restore the stereo split when no SDCA function data
Date: Wed,  2 Dec 2026 14:55:40 +0000
Message-ID: <20261202145540.121442-1-leepaulmann@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit f42fbd560cd8 ("ASoC: tas2783-sdw: add firmware download status
check") removed the per-amp channel mask from tas_sdw_hw_params(), on
the basis that the channel is selected by the SDCA init table from
ACPI DisCo.

That only holds when the SmartAmp function is parsed. On the ASUS
ProArt PX13 (HN7306EA, two TAS2783 on SoundWire link 1) the ACPI
declares the function type without a DisCo constant, so
sdca_parse_function() fails, sa_func_data stays NULL and the init
table is never written. Both amps keep ClusterIndex 0x01 from
tas2783_init_seq and, with the full playback mask, the right speaker
is silent.

Restore the split for that case only: when sa_func_data is NULL, give
each amp a single channel from its machine-assigned prefix, as before
f42fbd560cd8. When the function data is present, keep the full mask
and let the init table select the channel, so platforms that parse
the table are unchanged.

Tested on the PX13 on v7.3.5 with the v7.4-rc5 driver plus this patch,
speaker-test -c2 -t wav:
  stock ACPI (function not parsed, split path): left and right correct
  SDCA function parsed (via the out-of-tree fallback from SOF PR #5904,
  init table applied, full mask): left and right correct

Fixes: f42fbd560cd8 ("ASoC: tas2783-sdw: add firmware download status check")
Closes: https://lore.kernel.org/all/20261107212552.10990-1-leepaulmann@gmail.com/
Link: https://github.com/thesofproject/linux/issues/6037
Assisted-by: LLM
Signed-off-by: Lee Mann <leepaulmann@gmail.com>
---
Resent as a new thread; the first copy went in reply to the v7 thread
(https://lore.kernel.org/all/3a7685b52ad14928828ff36f717b9440@ti.com/).
No changes.

Baojun, your boards parse the SmartAmp function, so the init table
selects the channel and the split broke them. The PX13 ACPI does not
("function type only supported as DisCo constant"), so without the
split nothing selects the right channel. A plain revert would break
your boards again; this keeps the split only for the unparsed case.
I can send the PX13 ACPI tables if still useful.

AI note: written with Claude Code; I reviewed, built and tested it.

 sound/soc/codecs/tas2783-sdw.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 3f21700..45b45cb 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -995,6 +995,26 @@ static s32 tas_sdw_hw_params(struct snd_pcm_substream *substream,
 	snd_sdw_params_to_config(substream, params,
 				 &stream_config, &port_config);
 
+	/*
+	 * Without the SDCA SmartAmp function data from ACPI DisCo, the per-amp
+	 * init table that selects each amp's channel is never written and both
+	 * amps keep the ClusterIndex from tas2783_init_seq.  snd_sdw_params_to_config()
+	 * hands every codec the full mask for playback, so the pair would render
+	 * the same channel.  In that case claim a single channel per amp, keyed
+	 * off the machine-assigned prefix (soc_sdw_ti_amp.c names the amps
+	 * tas2783-1..4).  When the function data is present, the init table
+	 * selects the channel and the full mask must be kept.
+	 */
+	if (!tas_dev->sa_func_data &&
+	    substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
+	    params_channels(params) == 2 && component->name_prefix) {
+		const char *idx_str = strrchr(component->name_prefix, '-');
+		unsigned long idx;
+
+		if (idx_str && !kstrtoul(idx_str + 1, 10, &idx) && idx)
+			port_config.ch_mask = (idx & 1) ? BIT(0) : BIT(1);
+	}
+
 	/* port 1 for playback */
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
 		port_config.num = 1;
-- 
2.56.0

