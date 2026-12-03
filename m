Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316509;
	b=E8qI3B/yil25QIhMKm2iDU6ogh37+mphqEF9UBRrbVQvv6rDavZ/wHSVUjQqYGDfBQUg
	 CwyHfLHn7YZ+YuLjvOAQ4n0ZS750AAPvMmaS2VSHxIN/imd2RYER8eI7tIv75O+OEhqsa
	 57R86PuiwQoD8Js9C4GzDyNFtx3/E8qUsiNBD3b94GbFhVlBiVsSPloDpo/hxVTphBC+K
	 Sewqf3in6gshqeB4JcQiRXngolNA27r6Q76Ixwyv3bdUqhfHiUabOXk6vKMvVVyY3J42h
	 4eOCnp4cNmzbRei+3+qzpgCxoEia72pwmViDZkKthaBJI37VP8eNzjxeb9ZvueoXGjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=sSQcgMPTEe3WfEeu1+Nll2CFvX/WCLIkdZStI/FNg/0=;
	b=d/aaw8RCLy6uhRTcK2+S9735AvEc6HNLPmN+TmZjqup9JuNrJFysQcZag5tNAm/eiUtL
	 dmSpR256qAF5W0PQbtyDrZaYzFaRYE7qKcDnFfD4Xu5GK/RL7QA/bcTuzymUJvI0hL7sg
	 UkwHjVzq0RQTDQ6ZNMu9qdX6CfoTxJK2HuJlGOOYnoAlLO18W/+oBKto0KGoOPxDb7oFP
	 wsR8QiU3j0E+fPIci9spHEHw0vp5dWotJf88NQplmyGcJunTuRINujzksYyXB9nD8w9tD
	 32V0hK+vGHUTaV/UHY9sMIFURHsfhfGHpk7am7NaFD6XG3LspLfLA9E2Ol7FDJX+eeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTD2b0bA;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589D6606A322
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 16:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTD2b0bA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so81879185e9.2
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 08:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316508; x=1796921308; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sSQcgMPTEe3WfEeu1+Nll2CFvX/WCLIkdZStI/FNg/0=;
        b=PTD2b0bAllx2UGHxL5hCNiuuTHMCQMYdWnlfG35hO8eNpXt4uPIQyaMUqNe7gbyz8z
         f9Oa2viFfMpsGXd+PqXOVA0JIP5ZTXhUyfvCDj6Bf2HdFpy5hfDS122i2fVFJqRr/l6G
         LF/tcOOvfed05Zs8F2acZTtNtp4lq3XIsW+QEWrB8IM8qH/6L4iI8HU9QW7yYj5vYcBr
         3oEiKFxG2aJI4Ques3VEs9RUWUGE/pLmBxDCTKQ20brUUEWgO0rSFbgGIUi9icalwd5j
         CzjQBjl1IzL4QfdMU1JoHp55wLhqOi9X3fBAJrzTRvWj1F32T+9m9f0OuqSQLGGF2gx5
         /H7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316508; x=1796921308;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sSQcgMPTEe3WfEeu1+Nll2CFvX/WCLIkdZStI/FNg/0=;
        b=Jpe1YB+mY40mKoMvSA74MEIjhUVFTblt/kU1YhZsuU2r/c0+59X/Pf6AFKzKSFOXgu
         uU/Xi3qUxjY+5T4q6IYhUj/wnwfLS6L3eh0yGn69CU0LEvoOyw8XTQj2Z/4GM6oD8fQw
         TTYE5y4VWO6SYAQJpUzPlw/y8X0wPqYW4uDVKmOFyQdIuNnsU9z8FX62RhfQiv6bm+Ir
         JWkGvbv+Y5aPzW41Cy/vqjsRX0vvwWBq0oKDqczj5ImhImYfsB8dCvEvN1mxGQBQsTbb
         v0Ry0j8rSomTezyuxLZSHapbkEeD0R51ALy5mqGOISS8/CUTFvhIoDPm4eL2ToEnjyyn
         qcGg==
X-Forwarded-Encrypted: i=1; AL+hErE+mkTCCiU4xh+QB8B9iqGlA2CG5BWZUrKjKmh5Fp3yWpb7F2UY73CaOz8f7g85JffgEkkbK2OP30fgAg==@lists.linux.dev
X-Gm-Message-State: APuU4Z84X22x4ib17jmRgAT0F0vylvDPk0ltN4mKjzv6kzx06hXsgW/V
	jyc+KiEmVFPRzN7GsoRPWkE2zRbWsh09iAB4XHE+h2QelA0ZrQMRhnBq
X-Gm-Gg: AZFdTZfKRD7V3bKy7JJpClce3NeRn3Aqohz6yt6fxHc1NtEUB367cs7FuN0B0pEW/T2
	3OI5lTCN6DbT/4SfPRtOKW6v2lyyBqJjzeEZtiO49n5BiLccPTzdCKvV6t07HpGR2I4yYcjdVIJ
	xRAG05rHgBldVuIM+VaG1qqy754dkz5DwpM+sLC4+ppZkdOYWdZw7V1ZVTC7UIBcfbtcwdLbECM
	lj/wm7ezBY0ePMfeRGIpBn+SKWB5DiMiksoNH6Zpmuc9ODKUQIXwlpS/JzkRyUI+MCd9dLoBChm
	Bwzw1Y9vzmqZq1rMrK/k6c0viaj0Jcpr6vvxShd6DOoPALHz8HAJgHJKRvpGOIeaG0YvFw5hQir
	eehv3M93xEzuQDmCQ7rEHchKb+7iz381y7nBeoUTNBT5PckXFyNQdcghRMM8qCxFkso0MLWyjH7
	86f76V/x8WsbVR+5N5b7LaeC1VAmuPwpeeKaw1SegSEhwApDFhBaMUoVUJ4Gc0PR3bcDHVWl3zP
	RpfuWSE89QK1PJGr44hfoTIx+NGdNUAL9FbZsicVh1eLflFqkYFvLBGJV/L+KQRgPSJLztr21X1
	7zOGn8iZGW1sQsZbi3izlIC2l+KqHJfXaR5m1i4ZB6PCNYd8lL2M
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr856512715e9.13.1796316507584;
        Thu, 03 Dec 2026 08:48:27 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm98594315e9.5.2026.12.03.08.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:48:27 -0800 (PST)
From: Catalin Iacob <iacobcatalin@gmail.com>
Date: Thu, 03 Dec 2026 18:53:41 +0200
Subject: [PATCH REGRESSION] wifi: mac80211: also accept RX frames reported
 on channel center frequency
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
Message-Id: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQrCMBAG0KuEb92BJi2t5iriIk1m6ihUmfgHp
 XcXdfk2b0VlU66IboXxU6teF0TnG4d8SsvMpAXRIbRh8KHt6KWiNBmnS5qZRurJsqfSD9LtZM9
 lFDQON2PR9+89HP+uj+nM+f7NsG0fmrqx5nkAAAA=
X-Change-ID: 20261203-wifi-breakage-7-4-rc1-d46f38f9ed7f
To: Johannes Berg <johannes@sipsolutions.net>, 
 Benjamin Berg <benjamin.berg@intel.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, 
 regressions@lists.linux.dev, Catalin Iacob <iacobcatalin@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4185;
 i=iacobcatalin@gmail.com; h=from:subject:message-id;
 bh=DX7+oxrE+QGecxFRXmX51DXVR5Sp38sXclXnnsWtQvY=;
 b=owGbwMvMwCX261qtXAKXKjvjabUkhmzBeXM0fFe/kZw179UT1SrR8niXL699gkvidvsLlvxVt
 ErV3z+jo5SFQYyLQVZMkeXFuettG/acCbiXZNcCM4eVCWQIAxenAEyk+xYjw9QegRPzTPXXpObP
 VV1yO+jE2mbjAqekx8s8k48tm2x5eD3D/9RTGzY8uHtih/GL9afPPvpjfXzt6RmLgrdZ3BB7Oz1
 OYwEPAA==
X-Developer-Key: i=iacobcatalin@gmail.com; a=openpgp;
 fpr=F609BFABD84EB5C9DDDC37EDE89C6A3571CD0E33

Commit 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
intentionally made mac80211 more strict by checking the RX frame's
frequency when determining the link. However, it did not account for
drivers reporting the center frequency of the configured channel rather
than the primary channel frequency. Relax the check to also accept
configured channel center frequencies, including both centers for
80+80MHz channels.

Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
Signed-off-by: Catalin Iacob <iacobcatalin@gmail.com>
---
Since 7.4-rc1 my wireless card doesn't work at all on a 5GHz access
point, not even ping to the default gateway. This is perfectly
reproducible at every boot since rc1, I just did not get the chance to
debug and report it so far. lspci identifies the card as:

 c0:00.0 Network controller: Realtek Semiconductor Co., Ltd. RTL8922AE 802.11be PCIe Wireless Network Ad

From code analysis I expect more drivers could be broken the same way
though it's dependent on channel frequencies which I guess explains why
this one is rare enough that it wasn't reported yet based on what I see
in the wireless tree and on lore.

I bisected the issue to 6d531b9af16e ("wifi: mac80211: rework RX packet
handling")

I don't know the code at all but, with some LLM help, I poked around,
added some debug prints and this one added to ieee80211_rx_valid_freq
when it would return falso best shows what's happening:

 pr_warn_ratelimited("wifihangdebug: mac80211: rejecting RX frame on %s: fc=%04x reported frequency %d MHz, expected primary %d MHz (channel %d), width %d MHz, center_freq1 %d MHz, center_freq2 %d MHz\n",
                     link->sdata->name, le16_to_cpu(hdr->frame_control),
                     freq, conf->def.chan->center_freq,
                     conf->def.chan->hw_value,
                     nl80211_chan_width_to_mhz(conf->def.width),
                     conf->def.center_freq1, conf->def.center_freq2);
prints:

 wifihangdebug: mac80211: rejecting RX frame on wlp192s0: fc=4208 reported frequency 5210 MHz, expected primary 5180 MHz (channel 36), width 80 MHz, center_freq1 5210 MHz, center_freq2 0 MHz

See the patch for what appears to me as a correct fix: drivers can
report both frequencies so both need to be accepted. In my tests this
works and fixes wifi for my card. But take the code and expecially the
commit message with grains of salt, I don't know the area to trust that
it's a proper fix explained with correct terminology.

#regzbot introduced: 6d531b9af16e
---
 net/mac80211/rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index f8cfd04c0c6c..2d8c160d84b0 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5346,6 +5346,14 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	dev_kfree_skb(skb);
 }
 
+static bool ieee80211_rx_freq_matches_chan(int freq,
+					   struct ieee80211_chanctx_conf *conf)
+{
+	return freq == conf->def.chan->center_freq ||
+	       freq == conf->def.center_freq1 ||
+	       (conf->def.center_freq2 && freq == conf->def.center_freq2);
+}
+
 static bool ieee80211_rx_valid_freq(int freq, struct ieee80211_link_data *link)
 {
 	struct ieee80211_chanctx_conf *conf;
@@ -5358,7 +5366,7 @@ static bool ieee80211_rx_valid_freq(int freq, struct ieee80211_link_data *link)
 	if (!conf || !conf->def.chan)
 		return false;
 
-	return freq == conf->def.chan->center_freq;
+	return ieee80211_rx_freq_matches_chan(freq, conf);
 }
 
 static struct ieee80211_link_data *
@@ -5374,7 +5382,7 @@ ieee80211_link_from_freq(struct ieee80211_sub_if_data *sdata, int freq)
 			if (!conf || !conf->def.chan)
 				continue;
 
-			if (freq == conf->def.chan->center_freq)
+			if (ieee80211_rx_freq_matches_chan(freq, conf))
 				return link;
 		}
 

---
base-commit: 2dcd468aff400f859d8e520e41814e7fd35e35aa
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git main
change-id: 20261203-wifi-breakage-7-4-rc1-d46f38f9ed7f

Best regards,
--  
Catalin Iacob <iacobcatalin@gmail.com>

