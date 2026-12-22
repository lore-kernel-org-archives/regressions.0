Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948761;
	b=udimOXOmakUP5/keImLsXvvOJWceBEpzf07Adqe+3tG6LSehJobjPbLyxpjziVZEzYn0
	 YGKjDprZYJyFWYHYmOZ+m4J12dS0ESewDZepafKyhPp6iGQubI3WlYYIE10yPcarMm8aV
	 qrBBswAyLlZcaM5dSLlBmJ6Vu3RE1mpUY4C/1vk7REGz+XNdIRDRoEIhsNi9s+6UEqkS0
	 7eQlsUhQi2W9+0lzsb+OXIU1VvUYu1ElfAfaH/Ax4Go5MqKGUGuksF+YoRTU/ps1ltkUp
	 ILQHwlNVqtHV3xmjilVsraqARCzVaI93Kk2uwWIJ1kN053EZvnpmuH8tveVRxC5ZQdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pXWlJXz5zPB/iO7vBKjnvgJ1n7I4krU7V9FrsTjF9lM=;
	b=PKnUDtVYXbrEFHT7n0s6dr+J6cQnDmNmnMkoRfkiQp8QuVzv9frtoFx0F1ApjXYVp4lV
	 0bQucxKGMK2I0DbI4dutF2UQP0ZdgKQVYIlnTlcqgNLbI3IiKCQipOXjqVGP6J5tK4OEE
	 IfshXE0Q/cWHa8xtdODgy1a92NApvSrz+FGv+iteyQsBGfKz0PhIvE2rVfRLvQD+OmU2q
	 BZfRw8sR+eumqh2RwusvZGzBvcxpKmb+VG9EnBX2YJJlADpT/qb0pUTewgr2LR5zRLrW/
	 ekpJcRRl+VbVKSe3EWzIlBO7onAo87SDAN9gksmd7van+mlBWY9P8fUcWWnBCeof1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWpAplpY;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F45B606A336
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F45B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWpAplpY
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598e30a5a8so129402166b.2
        for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 06:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948760; x=1798553560; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXWlJXz5zPB/iO7vBKjnvgJ1n7I4krU7V9FrsTjF9lM=;
        b=mWpAplpYFtGBXUfIjw7hJNyM3duEiiZf7dNYQdrBtpHC9TEdEeCAYRuilasgNQLDEe
         v5dUxgtult117F1wu+fWxMPWZUx8qkgs+EFzEFTG8jTfUr0pgEom+88dH0DrDX9PhnXl
         aueBukmuMZIsGrWVaEyy9kZ2D08uPhX0pHIdL7E3Hpi5OehuLvH9tAVbqBPW+73UJBEh
         P0Od1RxsounesMYgc7K79xWaOvKB2pbW7SiuPRqctqjRmldSTEyNHPVGsFQFBJVop/Qv
         Bc49MAy5/NNYNgPNHtxKaMV4J0c5O6A3X/lZbg3K3M6ALehdNWmxHhiZ2bIdjE8M6xCv
         3HOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948760; x=1798553560;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pXWlJXz5zPB/iO7vBKjnvgJ1n7I4krU7V9FrsTjF9lM=;
        b=mrQ9xm3K10iVigRfRQ1FhBDKjUzYVynKCXOs2j9MK5hvBadutay+ZI9XtI4YaQIYVa
         FFXV7bEjmJtjvIPBiMr4HFEXC0cUMc64/GzPem6eoen/q4e6ufqX99OyIs/TeCsiLih4
         qlCLroEMZBAAjtpUkUBZYjWRPag5J9Ven9k+Zru/XNq3i0NSu5dcieXhARJxyYeN/yRa
         fHBsFzit0daT9PGd+Ns0T3uCTjzDT08xGsdK+uvQG7saSv7iRVBgsX/qBtHaksAm69UE
         vndSb/tk2uGX/dEP+xGee+dHlPyrOdqT3qBbGuMGOkGcChv2G6EI5oREpWGps58N3NeS
         QpAw==
X-Forwarded-Encrypted: i=1; AL+hErFh6WbfFLnShz5qyW0XkDeBO6Vl2/64ND00jdXpMgNKSk9ItIn2t40jv9xs/MP8RO1HP8hEJd46t2V1ZQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0VT+bj3kXQxSnnTipOqro61BXUbThKtXPzX738S8UfA4n3guu
	/6jR4gaIy49F0dm0PwrBKyFRZ7+V8quDxRFgGwsAPwBjo/XR3hH7lugE
X-Gm-Gg: AZFdTZc+xWy54STFPpUANZ7eX7se4eGYkiJsXEgBl1k9lbH24iOxWITvC4I4+dK0EoI
	Ci4xjmWK12J/yAPpn3jtG3kTG1kpmxBAw7wP8RO8fKoN5mfFiKhjcLi9Ngf+uqhA2VxR/mJw5CE
	FUjzkKZRe3omKQXk1SalvqKb38EPS/kkJOqZJxFrWugQgUr+G0hygUKDfCGjYdOBfWQg9dcQAW3
	bATzx6gLj9MAooy2FHiZYtejiNS6Z3zwnvgj8t8LCNzj3XE03hFcyDrG7o2wQoBOU5Kf/XzrLKr
	7CPbvmPIfc4vN6bMkHu+l/K/Ay0JgZaao92/YztlkxA7GZAKqtG9/mUDFDcoROb3+H59fpHdAtg
	Iik9CXIQcmZkvCrr6ZJTE8hAobst+A/CwvclnGh0U5B++gQ6ndEpBeZwbexQY6tumgIFXO3Pbod
	qIXQ1V5N3vW8eMGqK47L7tzdsgjVvuJZjpC0S8T0ka1r/J+KLRiWzIsYapFP1qXsMWiEBZn0mZt
	e1AEY+fxKDjzCq6Rhx42q2w4QaqXRKyH7f6jVUpyo+LaBdfXOJ76/hDz0Fio6p+v8K3GPUhGLjK
	FmKT0c0fIflxEik7pWyaKYVrpk8yEw1nOqoAYYw6+o4rDDdA4QPRxQwfybPjPPk6vYww+eBCP3o
	RwzM63/DPmbeHz6ZZhAQqbEckpzzeQgX7MSXCb9sJ+UAtJ8qrgTK8S2bTcRL7TTyhvnSwpXusBZ
	EMjgRlwwjWtURNSavUsZ/WhskU3VJFA5rtEiNSXSFGfek6FjRqVctIL8os9EAf2diMLb2MjMbRb
	g==
X-Received: by 2002:a17:907:1ca2:b0:c56:561b:7f43 with SMTP id a640c23a62f3a-c59ea807d00mr161814666b.22.1797948759387;
        Tue, 22 Dec 2026 06:12:39 -0800 (PST)
Received: from x1carbon.lan ([2a02:a31a:20de:1400:b208:f138:ad29:cd27])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm251490766b.57.2026.12.22.06.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:12:38 -0800 (PST)
From: =?UTF-8?q?Dominik=20Brzezi=C5=84ski?= <kelloco2@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com,
	uma.shankar@intel.com,
	regressions@lists.linux.dev,
	=?UTF-8?q?Dominik=20Brzezi=C5=84ski?= <kelloco2@gmail.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/i915/cursor: Keep selective fetch area on legacy cursor update
Date: Tue, 22 Dec 2026 15:12:19 +0100
Message-ID: <20261222141219.80706-1-kelloco2@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The legacy cursor fastpath duplicates the plane state but never
recalculates psr2_sel_fetch_area. It relied on the area being copied from
the old state.

Since commit cbe565475988 ("drm/i915/psr: Clear selective fetch area when
duplicating plane state") the area is cleared on duplication, so every
fastpath cursor move turns selective fetch off for the cursor plane. With
PSR2 on Lunar Lake this shows up as a dotted vertical line flashing below
the cursor when it is moved quickly under Xorg.

Copy the area from the old plane state, as before.

Fixes: cbe565475988 ("drm/i915/psr: Clear selective fetch area when duplicating plane state")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9872
Cc: Jouni Högander <jouni.hogander@intel.com>
Cc: Mika Kahola <mika.kahola@intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Brzeziński <kelloco2@gmail.com>
---

Notes:
    Tested with the equivalent change on v7.3.6, ThinkPad X1 Carbon Gen 13
    (Lunar Lake, xe, PSR2 with selective fetch): the line is gone.
    
    v7.3.y and older need a small backport, which I can send.

 drivers/gpu/drm/i915/display/intel_cursor.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_cursor.c b/drivers/gpu/drm/i915/display/intel_cursor.c
index 2f33a05bc76e..e2dbbd57993c 100644
--- a/drivers/gpu/drm/i915/display/intel_cursor.c
+++ b/drivers/gpu/drm/i915/display/intel_cursor.c
@@ -969,6 +969,9 @@ intel_legacy_cursor_update(struct drm_plane *_plane,
 			goto out_free;
 		}
 
+		j->new_plane_state->psr2_sel_fetch_area =
+			j->old_plane_state->psr2_sel_fetch_area;
+
 		intel_cursor_fastpath_update_plane_state(j->new_plane_state,
 							 joined_pipe_state[0].new_plane_state,
 							 fb, pipe_crtc,

base-commit: a7b836958ac4e13950c8aa3bdac2c5780042c3b5
-- 
2.56.1

