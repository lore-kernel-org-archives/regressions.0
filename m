Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336316;
	b=OSiP66t/IrZN68OuJsKrhpkQKa2bWKAn6UjUiiUvPrBLmoM5EGEcYW/oSWcpVveiiVsy
	 tGttXAVODKOu0UbNaYiqQHN5RG7TasMuSiA+0/muGm5/QXMM2QSxdkazq0FEu+9wza47y
	 hhbM8yPPpjiQcIlVeYNlUsiidln1fs8eOcpjhYCnMWxp4HV1CAWbRMZTHCP/b1Pmu6FHc
	 HtngZbHmGkQkFEFSAKRXdosyEBNzKifHVudBVjE+EnmRoNh9CVpj/T/C22oaa1aRg8Jc+
	 5DSRm+QdIdX2OzAoiy47P4PfCC+mH92QZWCj2wREKQuhAU/o5SQPK8jqqJwnT6RqX0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cIRT9kv79QFxwAeGTj/jp5gTUrBSmtJj9F0hoj1fDQE=;
	b=OmvhLqs5vPIySm4o2uJz5EvMWNEp2Lu35D+Ifhl46x+txhJQ2u1eF302jrGOe59Abmsk
	 2GR3qkvZeQbL8DhpdQ2J9NpvrIrXqSIMMWhrXJzPwV0jYL4hvnM2yJEcSoGuLb1z4QlFP
	 nkiilQRStEAFyxg+vsDAaa7ZnTmsjxE4OmCnEbZ09KuZhGu/jreajynq4/zx0rRX/0pPw
	 4v/oUllBpq7VQqby5fzqjNnGoH74ZT0pSj+BuYaEMTThv+9e/teiidWwlguK405MRkUEO
	 GmJQKhvCnGEVXGVQepj3fcd7tmmEPk9M+/gJV++S5sUeWMg7pdSkADkG/gOVUzzAmxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqBrYXcP;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F13606A32C
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 22:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F13606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqBrYXcP
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so2743985e9.2
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 14:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336314; x=1796941114; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cIRT9kv79QFxwAeGTj/jp5gTUrBSmtJj9F0hoj1fDQE=;
        b=aqBrYXcPwxxF5XeGbuM1ClWXPo8ctDvnfObY347rNRjSRdtqWpKAi1NGFMpOkH6Tlv
         v/lWuLoP/MjawUG/ncPw0fziQXD3AE1SiRmwICtkCM39mJ7dd2EwH+1wZes0ICFJtps4
         nEk47sCGLl68o+ILUxL/uJfnOkbBuLhLqU8Zj0qMIddkNUvV/lYOaZXbL+C/+Er/VTUs
         rnBRgJBgwEmPJYhhBM1csRuC6gjZMnCRLEUSXWZ5YZVt+ozqcVus0z96Bt7cNeU/hn2f
         g2tVAnRqOWxob6iRgNPU5hMYjVyRlUX5UvvZaLOCOQVLrf4corEjMHioGTwVKA4uswGo
         3t+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336314; x=1796941114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIRT9kv79QFxwAeGTj/jp5gTUrBSmtJj9F0hoj1fDQE=;
        b=jyiBsxtMKJ4tIODUKtu0/arIdEsfKtjKtV5Q0NoAp+RaoiZFbLPyjNU6XMB+M0gvCD
         Vf9LwGe0E+VDcWT+OJS19hm42vyWNjODScNJlU7yu0Agv1PBBGQmgN5/ESNy7zuS6QOr
         1fVrdW4zy6aHx4Ccf+DcekKmExFYRbHo0xAS8qP0V1h5rvF0MMKxQwMoYg5MusZNCmRS
         shDX97OtIBrfsbJj0t3hrQNtIyVJ8JZ+R/mObgoHrpv4PW/IEtObEVeXjMXtJN8r3RSO
         B8sa3Tec40xGdfvPP3Oax0PVlsi9ee/rJYZrNdmbjlWJ8fci7Z7Avu0BlylclKkxS7vn
         WArw==
X-Forwarded-Encrypted: i=1; AL+hErF2Tr1bXW6o9wCaGg1+gBJIX4vdXPaJ4+aQ3Mp43p9lAgkqGXRKefmbkN9F1ufw9X31YtxKdEj+HFFZJg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8xwUnvvtEWgy8Shu+SlPaBOoMI+01DGvrYKgGX8XquWBUIMPqH
	cY2n+hboVNll6KIMd5mcukhTFkRjwVkDi5c1u2kRT/DL19nwL02D7xuT
X-Gm-Gg: AZFdTZfx2SCk7dxfxkHxFAeGzH0icUaAF9fdDXLrw92NG6pnabD04DPES1b9bboS3kM
	nM50coxLE2FScm/o2KjSP/354rDt2Yiy7gIOgL4nCHkFGyzZfTzYWG43IRRxSJkU6d6JMzT/Yg5
	LkTBgEmdCr2LaoyiXwnsLKqycZifoisQ08K/L6WF/2VS1DAnzfUSXhjqG4llKsfVs4OfsTx+1oD
	0+Zvo9JadAPnR2/Owhj8tUloFLSerwuiyG3avSlCQHj+rcq1rx6U7zP84M3KOKNFa6Ncce3pBtc
	KKhwcUCGcfPCoyf4i6Z8qQNNM/qw4ihXYi/h+58yYFo/PIw3sfdTNyzMXyVeAXPwuctvB+yFRTz
	GbbZbCm2jEZwOMA1HKe/bq/QyLunGz7sz5x4ZvFD/x4UIc2O1//Omc4NGyjH/XYpZZqOODbNX3E
	yW5Z4tMQQaTDDxCzdfdPtB0aciVAx7kAM3R3DHEFeVWdZUSCluAK3NR7Fz0y1oj8554rfapz5dd
	Yop09dewVlkOVhSik1kQ13Oqvo+Xfj3xocrMfhor9qKibehDCPGAJwGYfLSG0kOT9873qBjRPhS
	ZzzxHzx8dlpcKVfl0OQDo6xZ/Qbf45HBHVp8YLr1G3w+UpJbeb0dC5sLHVUBQJqTZ7r/yYChhMF
	k8YvjNLu+flIJ1D5D0o6oVf5vhQGSFAxw9JjMn30ARfCdetiJRtZ5QVcIxHz86VOUR819jhA3gb
	RPDwxyg9o3QuqZKVL+YENi6HUpzxzSUIRDDaGISeBWrWvkKx93RqJ2NkoFMOrjDvC4gU/+orUQw
	qdgqLmcyKqxjJvR0xI=
X-Received: by 2002:a05:600c:3487:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bbeb8512d4mr728485e9.8.1796336313963;
        Thu, 03 Dec 2026 14:18:33 -0800 (PST)
Received: from px13.tail3a7e86.ts.net (91-201-160-62.ip4.as24916.net. [91.201.160.62])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f9fesm7590045e9.10.2026.12.03.14.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:18:33 -0800 (PST)
From: Lee Mann <leepaulmann@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org
Cc: Baojun Xu <baojun.xu@ti.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Niranjan H Y <niranjan.hy@ti.com>,
	Waldemar Hamm <waldemarhamm@gmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	regressions@lists.linux.dev,
	Antoine Monnet <antoine@montane.tech>,
	Andrey Golovko <andrey.golovko@gmail.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] ASoC: tas2783-sdw: restore the stereo split when no SDCA function data
Date: Thu,  3 Dec 2026 22:18:26 +0000
Message-ID: <20261203221826.32755-1-leepaulmann@gmail.com>
X-Mailer: git-send-email 2.56.1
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
table is never written. Both amps keep the PPU21 Posture Number
(0x01) from tas2783_init_seq and, with the full playback mask, the
right speaker is silent.

Restore the split for that case only: when sa_func_data is NULL and
the link has one amp per channel, give each amp a single channel, as
before f42fbd560cd8, and set ch_count to match the mask.
sdw_compute_slave_ports() then places the amps in consecutive slots
in link order. Links with more amps than channels, such as the
four-amp tas2783_2_adr boards, keep the full mask: there the split
pushes amps 3 and 4 past the two-channel payload. Platforms where the
init table is applied are unchanged.

Tested on the PX13 on v7.3.7 with the v7.4-rc5 driver plus this patch,
speaker-test -c2 -t wav: left and right correct (v2; v3 changes only
the comment and changelog).

Fixes: f42fbd560cd8 ("ASoC: tas2783-sdw: add firmware download status check")
Closes: https://lore.kernel.org/all/20261107212552.10990-1-leepaulmann@gmail.com/
Link: https://github.com/thesofproject/linux/issues/6037
Assisted-by: LLM
Signed-off-by: Lee Mann <leepaulmann@gmail.com>
---
v3: comment and changelog only, no code change (sashiko-bot review):
 - PPU21 control 0x10 written by tas2783_init_seq is Posture Number,
   not ClusterIndex
 - the slot each amp takes comes from its order on the link; the mask
   only sets how many channels it takes
v2: https://lore.kernel.org/all/?q=s%3A%22PATCH+v2%22+s%3A%22restore+the+stereo+split%22
 - only split when the link has two amps (Mark: four-amp tas2783_2_adr;
   Waldemar Hamm's report from a four-amp HP board shows amps 3/4
   silent with the split and correct stereo with the full mask)
 - set stream_config.ch_count to 1 to match the mask (Mark)

Baojun, could you check this on your two-amp boards? I expect them to
log "Found Smart Amp function", in which case nothing changes there.

AI note: written with Claude Code; I reviewed, built and tested it.

 sound/soc/codecs/tas2783-sdw.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 3f21700..cc9a3e1 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -995,6 +995,31 @@ static s32 tas_sdw_hw_params(struct snd_pcm_substream *substream,
 	snd_sdw_params_to_config(substream, params,
 				 &stream_config, &port_config);
 
+	/*
+	 * Without the SDCA SmartAmp function data from ACPI DisCo, the per-amp
+	 * init table is never written and both amps keep the PPU21 Posture
+	 * Number from tas2783_init_seq, so with the full mask from
+	 * snd_sdw_params_to_config() the pair does not render stereo.  On a
+	 * link with one amp per channel, give each amp a single channel, as
+	 * the prefix-based split did before; sdw_compute_slave_ports() then
+	 * places the amps in consecutive slots in link order.  Links with more
+	 * amps than channels keep the full mask, as do platforms where the
+	 * init table is applied.
+	 */
+	if (!tas_dev->sa_func_data &&
+	    substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
+	    params_channels(params) == 2 &&
+	    snd_soc_substream_to_rtd(substream)->dai_link->num_codecs == 2 &&
+	    component->name_prefix) {
+		const char *idx_str = strrchr(component->name_prefix, '-');
+		unsigned long idx;
+
+		if (idx_str && !kstrtoul(idx_str + 1, 10, &idx) && idx) {
+			port_config.ch_mask = (idx & 1) ? BIT(0) : BIT(1);
+			stream_config.ch_count = 1;
+		}
+	}
+
 	/* port 1 for playback */
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
 		port_config.num = 1;
-- 
2.56.1

