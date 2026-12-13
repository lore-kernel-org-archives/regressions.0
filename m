Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177113;
	b=sQqNJTWmpicI7eX/vkUzdiecBQW937Xj6bslfc4FUKCPTAxWtsHPwqJOBezPLZ8E+rnK
	 TaQP6c2l/tcgv+WCPwJ9OrRbnek7Jovh2mgutH1v1Wtj3QMwwShQUoVGe7GMBZq4VdIsj
	 FhTESRziFtN5B//3k9t44ysLXfzYWSM8EHUnscrLtkXC1+/XUzgCoZdk5YA7aQH7QOvU0
	 FIUlWVcBcSvjzka/V+zypZLYzj3LevWE3lwNEunL3Ha4WGpX0PXMpkVqZE0N6eFuqbaqX
	 YQQP7iBnn9xDdl0BpnwIKUy2TzWt6WUB5m8eV8o9DLt2nsz9yQHoq8r1eXBHwozxPRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177113;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=3mkAm252KhAAHSa7kRFp14unta+HUesaR4fU7nmEyDw=;
	b=BGdy7jVqg5kZ5gRHZTQdJ1EB2jUifBiYxSzForzZm3yENggJCENrRKWpxi+LRRJ4AjWE
	 wXAtLB2snjfQfF97wN9lXC2luIY+9YinPcrrPZZ8WgtrCzZh3Kb89LjK3OiTqFqgGKJh7
	 9H8tLhwSUYPg44OakBGaLy4mQvTzyuqCoETU5ZG9zKEm9BPSdkh5sFZJYS+6cQn2L7bjc
	 ANe/TmfN/03ByJZJjrouYdh9ihP9ba57DumuhuD1H9DHmx9vehTME+iSg+aJMh00mAYU9
	 Rq5XodNuTwOzVsslkCwOZnt1AIdocSeNjantWYcx6wu9s3v8GOzO7onYkU+OS078TZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=e6E977Ss;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B917606A31D
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 15:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B917606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=e6E977Ss
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3m
	kAm252KhAAHSa7kRFp14unta+HUesaR4fU7nmEyDw=; b=e6E977SsDt4drQ8Dke
	vsIB+9eopdHX06OUXXK7vgFp4s28FNCf2iJ1tAmgjQxZByaHNZK2rkmoQV26mQzF
	eeQhvLhD0lCufpCmbvPt/zFui2KSoVrpU8pXfI+M2tfAsei6i1m2xKB6Q6ragnFv
	zB3xQtGdlBPI+AnbzA1kSbVYk=
Received: from Swin-X1C6.fudan.edu.cn (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3H637vh5r9KCAEw--.3866S2;
	Sun, 13 Dec 2026 23:51:37 +0800 (CST)
From: Shao Kaixin <shaokaixin2002@126.com>
To: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Zhang Heng <zhangheng@kylinos.cn>,
	Branislav Klocok <branislav.klocok@orava.sk>,
	Jeremy Bryan Smith <helamonster@gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Fix headphone hiss on ThinkPad X1 Carbon Gen 6
Date: Sun, 13 Dec 2026 23:49:15 +0800
Message-ID: <20261213154915.17804-1-shaokaixin2002@126.com>
X-Mailer: git-send-email 2.55.0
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
X-CM-TRANSID:_____wD3H637vh5r9KCAEw--.3866S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF45XFy8tF1UGr4UWFy7GFg_yoWrWw1Up3
	y8Ja4rCFs7Ga10yay0ya17Za48Kan7Ga15Ary5t34Sya1Y9F1vyFyvy3yjgF1YkrsYgr17
	Za1Iqry8ua13ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_5rxUUUUU=
X-CM-SenderInfo: 5vkd0ypdl0x0asqqjqqrswhudrp/xtbBpwtUO2sevwunyAAA3t

Headphones on the ThinkPad X1 Carbon Gen 6 (ALC285, 17aa:225c) hiss
while a playback stream is active, even with digital silence.

Commit 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to
Headphone on ThinkPad X1 Carbon 6th") added a PCI quirk that preempts
the Lenovo pin quirk that writes coefficient 0x36. Commit 715cab5c2b0a
("ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th") chained
the entry to ThinkPad ACPI for the LEDs, still skipping that write.

Chaining through ALC285_FIXUP_LENOVO_PC_BEEP_IN_NOISE instead would also
run alc285_fixup_invalidate_dacs(), forcing speaker and headphone onto
shared DAC 0x02. With alc285_lenovo_dac_rename() renaming that shared
control to "Headphone Playback Volume", it dropped to its minimum on
unplug on this machine and left the internal speakers silent.

Set bit 14 and clear bit 13 of coefficient 0x36 at codec initialization.
These match the bits used temporarily in alc285_hp_init() and the
corresponding bits of the pin fixup's 0x57d7, while preserving the other
bits and separate speaker and headphone DACs.

Across two independent boots on this machine, this masked update kept
headphone playback quiet before and after S3, and internal speakers
worked after unplugging the headphones.

Fixes: 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to Headphone on ThinkPad X1 Carbon 6th")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Kaixin <shaokaixin2002@126.com>
---
Changes in v2:
- Drop redundant codec->core.vendor_id == 0x10ec0285 check in
  alc285_lenovo_dac_rename() (Takashi Iwai).
- Link to v1: https://lore.kernel.org/r/20261212224021.55341-1-shaokaixin2002@126.com

Testing notes on ThinkPad X1 Carbon Gen 6 (20KHCTO1WW, ALC285 0x10ec0285,
PCI SSID 17aa:225c) on mainline c7e6e95444f8 with distro HDA
early-patching isolated, power_save=1, 45s digital-zero WAV at 20% volume
(Master -41.25 dB, DAC amp 0x20):
- Unmodified upstream (2 boots): steady audible hiss on headphones
  (confirmed pre- and post-S3 on boot 1; pre-S3 on boot 2).
- Chaining through ALC285_FIXUP_LENOVO_PC_BEEP_IN_NOISE and
  ALC285_FIXUP_LENOVO_HEADPHONE_NOISE (1 boot): headphones quiet, but
  shared "Headphone Playback Volume" (DAC 0x02) dropped to its minimum
  (0/0, -65.25 dB) on unplug, leaving internal speakers silent.
- Exclude DAC 0x03 alone (1 boot): headphone hiss persisted and internal
  speakers were silent on unplug.
- Full-word write 0x36 <- 0x57d7 without hiding DAC 0x03 (1 boot): quiet
  pre- and post-S3, speakers worked.
- v1 patch with vendor_id check (2 independent boots): quiet pre- and
  post-S3 across all four 45s intervals; separate Speaker (0x02) and
  Headphone (0x03) volumes preserved across jack cycles and PipeWire
  restarts. Mute LEDs worked on boot 1; on boot 2, F4 mic-mute toggling
  required a one-time KDE mixer intervention before normal F4 LED
  operation was confirmed manually. COEF 0x36 readback and hardware PC
  beep stimulus were not separately instrumented on the pure builds.
  v2 was build-tested and checked via x86-64 disassembly diff against v1.

The author wrote the fix and ran the listening tests; AI tooling assisted
with source analysis, test design and automation, and changelog drafting.

 sound/hda/codecs/realtek/alc269.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 522efd599..d4ec3fb3b 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2743,6 +2743,9 @@ static void alc282_fixup_asus_tx300(struct hda_codec *codec,
 static void alc285_lenovo_dac_rename(struct hda_codec *codec,
 				     const struct hda_fixup *fix, int action)
 {
+	if (action == HDA_FIXUP_ACT_INIT)
+		alc_update_coef_idx(codec, 0x36, 3 << 13, 1 << 14);
+
 	if (action == HDA_FIXUP_ACT_BUILD)
 		rename_ctl(codec, "Line Out Playback Volume",
 			   "Headphone Playback Volume");

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a

