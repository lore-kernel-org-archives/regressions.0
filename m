Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115363;
	b=ltuDlPb+uoaPKiDoS7F6BAFkxpqTWTG8IQF27matgm10gQ254pZhR2+qKS+rgbCz7b/6
	 kEXxh6TkaVQdIqMaHiVjjejam9g3HvZLQCwJHn1ScbvzhzvpG4Q2KmPUMhytzohb/TydD
	 p3NQAfzy0PsPtfbVOboV+PtLTBqh4ILT3Sj8xHEwM3YG8OeinMyFhJQF4FmOnVyrREXN8
	 wEtVScX3LpQ+dRxtLcPc+1lZU9xlGhsMlc08/u6wQvhDoiabyggyknP+TLhpcJsO4lnBm
	 2lDWYqSGimKb/3Hn5dVUgjStn0TARVUR5FvlTrMUStj0xG9N292uhatW7SPpLcFAi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115363;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=kBLIuqaMsTrBnPL9qJuQGB15OMyrfxgN09eApEmdUk0=;
	b=D2z6qXA4yg5rs7oCIyxa3kwMXN5Iht1pGlgJ+tyVQAAx5/q0W54CyHScNF41ykdbQwJR
	 EEi8q6JysoIkrAGm8of5VMI6QxLhhypXrkXnNiEtNFEQPM6b22RUa0TWE8VnZ33PB/LVi
	 NidwZt/wrztKDPbLlFUWcbVXfebm9LgbJKpZbHNxbTlxXddIamgG9ldbPdYq9i/KOUPk3
	 SnC076KX2CI1hOjRWmi+y5oVI43HRGTBhIZr8k+2GG43hh+5vp1yPyn3aLkulz50fvQ5W
	 R2T0B1inroN5Dl1DsoJhT/h9V3yBn9/8mngxUYoIkCxdLI6XXVQjUue5NkeF2gTfFOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=nv9iqBZN;
	arc=none smtp.remote-ip=117.135.210.8
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76DD606A31A
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 22:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=nv9iqBZN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kB
	LIuqaMsTrBnPL9qJuQGB15OMyrfxgN09eApEmdUk0=; b=nv9iqBZNfQIKKsydsu
	e+DpdK3sbbXCuxWM2GHIdKYb8v4VLOB86RSHbhBTXGbIsLvr9hDGYz6HUjg3bgKE
	zG/6eyGaqDXL4XmOlpSu3rDc/8V/eGvB3yKzxs3eKy7yNW1jbYTGxzL2gAHdmC9e
	/DV9gHlQ5mJGon+Aa+wOdIBdk=
Received: from Swin-X1C6.fudan.edu.cn (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3_w7QzR1rb52GFw--.47145S2;
	Sun, 13 Dec 2026 06:42:32 +0800 (CST)
From: Shao Kaixin <shaokaixin2002@126.com>
To: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Zhang Heng <zhangheng@kylinos.cn>,
	Branislav Klocok <branislav.klocok@orava.sk>,
	Jeremy Bryan Smith <helamonster@gmail.com>
Subject: [PATCH] ALSA: hda/realtek: Fix headphone hiss on ThinkPad X1 Carbon Gen 6
Date: Sun, 13 Dec 2026 06:40:21 +0800
Message-ID: <20261212224021.55341-1-shaokaixin2002@126.com>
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
X-CM-TRANSID:_____wD3_w7QzR1rb52GFw--.47145S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF45XFy8tF1UGr4UXFW7CFg_yoWrXF13pa
	ykJayrKF4kJayYya40va1UZa4Iqa97GF45ArW5t34Yya1Y9ry8ta4vy34UKFn8Cr4FgF1U
	Za1Iqry8Ca13ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_rchUUUUU=
X-CM-SenderInfo: 5vkd0ypdl0x0asqqjqqrswhudrp/xtbBtRnLsmsdzdkBFgAA3g

Headphones on the ThinkPad X1 Carbon Gen 6 (ALC285, 17aa:225c) hiss
while a playback stream is active, even with digital silence.

Commit 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to
Headphone on ThinkPad X1 Carbon 6th") added a PCI quirk that preempts
the Lenovo pin quirk writing coefficient 0x36. Commit 715cab5c2b0a
("ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th") chained
the entry to ThinkPad ACPI for the LEDs, still skipping that write.

Chaining through ALC285_FIXUP_LENOVO_PC_BEEP_IN_NOISE instead would also
run alc285_fixup_invalidate_dacs(), forcing speaker and headphone onto
shared DAC 0x02. Because alc285_lenovo_dac_rename() renames that shared
control to "Headphone Playback Volume", userspace zeroes it on unplug
and leaves the internal speakers silent.

Set bit 14 and clear bit 13 of coefficient 0x36 at codec initialization.
These match the bits used temporarily in alc285_hp_init() and the
corresponding bits of the pin fixup's 0x57d7, while preserving the other
bits and separate speaker and headphone DACs.

On two boots with this change, headphone playback was quiet before and
after S3, internal speakers worked on unplug, and mute LEDs tracked
state. AI tooling was used only for build and test automation.

Fixes: 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to Headphone on ThinkPad X1 Carbon 6th")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Kaixin <shaokaixin2002@126.com>
---
Testing & tooling notes (for reviewers; placed below '---' so git am
omits them from permanent commit history):

Hardware test summary on ThinkPad X1 Carbon Gen 6 (20KHCTO1WW, ALC285
0x10ec0285, PCI SSID 17aa:225c) on mainline c7e6e95444f8 with distro HDA
early-patching isolated, power_save=1, 45s digital-zero WAV at 20% volume
(Master -41.25 dB, DAC amp 0x20):
- Unmodified upstream (2 boots): steady audible hiss on headphones
  (confirmed pre- and post-S3 on boot 1; pre-S3 on boot 2).
- Full historical chain 0xad -> 0xa4 (1 boot): headphones quiet, but
  internal speakers were silenced on unplug because shared DAC 0x02 was
  renamed to "Headphone Playback Volume" and zeroed by PipeWire ACP.
- Exclude DAC 0x03 alone (1 boot): headphone hiss persisted and internal
  speakers were silenced on unplug.
- Full-word write 0x36 <- 0x57d7 without hiding DAC 0x03 (1 boot): quiet
  pre- and post-S3, speakers worked.
- This patch (2 independent boots): quiet pre- and post-S3 across all
  four 45s intervals, separate Speaker (0x02) and Headphone (0x03)
  volumes preserved across jack cycles and PipeWire restarts, F1/F4 LEDs
  functional. Hardware COEF 0x36 readback and hardware PC beep stimulus
  were not separately instrumented on the tested pure builds.

Tooling disclosure (per Documentation/process/generated-content.rst):
The driver code was written by the author and evaluated by human
listening tests across independent hardware boots and S3 cycles. AI
tooling assisted only with reproducible module build/test automation and
pre-submission changelog review.

 sound/hda/codecs/realtek/alc269.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 522efd599..af221c31e 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2743,6 +2743,9 @@ static void alc282_fixup_asus_tx300(struct hda_codec *codec,
 static void alc285_lenovo_dac_rename(struct hda_codec *codec,
 				     const struct hda_fixup *fix, int action)
 {
+	if (action == HDA_FIXUP_ACT_INIT && codec->core.vendor_id == 0x10ec0285)
+		alc_update_coef_idx(codec, 0x36, 3 << 13, 1 << 14);
+
 	if (action == HDA_FIXUP_ACT_BUILD)
 		rename_ctl(codec, "Line Out Playback Volume",
 			   "Headphone Playback Volume");

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a

