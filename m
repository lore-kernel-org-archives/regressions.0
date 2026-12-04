Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394449;
	b=Ypag90ZdPmw46R+jFugLw+/gzpjK/q6j1JTIXKj4Ym5CsYt3rDBGPcZU+cgFS/MsQZt1
	 ebr026Npqzf5yg9YNyjrhxjUQY0wGXe7haPUGVF4npZQ41ML/aF7RcVXddIeCmUUr3lXF
	 wTeLSYBhenwSfR3sUkqSBTCXbjc49qkLOO0nSVIoNPnT28h05If3r+1c4/klIZPrDQAdP
	 nvJfGYMVbvRDhwSjFmiirphXmABqnuTZa8CP3b1GA6Wm1AZR3gXhBQ2eH7cI8v/AGr2vQ
	 U0YV1XnUIT3TnP+L70gGxyjsMTGd3avWV5YUdJr3a9+VPOphwo0AX9JAGPR471lfY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
	b=Skfuqx/zu9oF8hYrxe0lV0v5dIIy+XP61awuOooV3RwWPmdjpgbfupUkrA2Ibz9Q8N8k
	 IbabAUV0DZTzS6qEU+XnUeUqiaadlKiKR+WPsF15thakLaVB1KKa8ibIa3nRgaZUcRLEU
	 tpY+O9SBUFgYMZkVZmxYO5IEkR6Ghj3pxsXqs5KbNqep7lamGnobFgGij2KMLDxZG4IBY
	 ZsOMWGFDI5fjneD5mIvqlRUdrB67Nxe59mBpPykm81tNBsVHRa4H/Kk/Xsh5dE6wa/Q6L
	 hEuBFGZc0BZ0omajY1anURqI8h1q+ln7zTE82KOC+Ljv/cVsgsfR1eZbchOOB4QIEcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF0Hn+T7;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1A4606A322
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 14:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF0Hn+T7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so6998935e9.3
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 06:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394447; x=1796999247; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
        b=jF0Hn+T7VxxRJrq35u0EE7jHFdPAGR5TOpu0D70l4YL0ExLDayBHi4uOEYZPyOAavo
         by3vxew5PNSIxGVIFWxqCZU1ishGnniLtXb1OYvzCNytSu0NkKAadCMEb46W/SMX4Ai8
         FX8AjXW4L9OIc4KMWp6xWZXsH16NRl7TB2IqWBjO/xGlLgk7l/aSDn5JpeTyusDloVhs
         b/ICjWobqftAghAQ+xH1eEPr95uM0jAE+zfj5o6xcHMrGuBKSKpX3VlkNWJfrwYGeRP5
         tEWBrIn/K2eLW3lI+y+quDd4X4pp2Qv61kB2YpuPI7MdTsK4bTSyNpVs45nplSmOOiAZ
         Ix+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394447; x=1796999247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I8I41ztnBwXigFt0YhIVn1cck65c1ilr+FkHG5I7Gqw=;
        b=2PQyrowSyMYdvw06Porwg6ofQZoCsYHDA4nVXbD61h4CTz9pJTWn2LBm5SZClocjqC
         HmKsbv2w7Z6BVXFnpUz8cx88hGP3wAX7rNmPYOKa8E2wwZY6BgzmNes7lYycHSsg2ypo
         gtZiUNe8o/0iCxlR3RjHEb7mChQuayBkFKM2BPg16akJVLsiAOlHlS2011Anf2obz08P
         A+f5Svwtla+T2VrxgbsniRYbw1azg6sPRs6p3IwkY0Jot97o6D/vRJyTwtJwDPB1QW7p
         I8t8yJ9tgWp7Pu3NSIK77PJU6eTxjFHeSE2JnTRiCXfw1sfO4jiw6jO5NuJF/ZUsmRyA
         ypUw==
X-Forwarded-Encrypted: i=1; AL+hErGk/lnMuGRNSH66tucifgEtNWzybl5koZ4sjF7tfSgEiYT6ihBygE/Wu60TMVsmi0FtjsBzpAq2ZSNVxw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8JefD/TJcRxsWCJxrx38xNduFTkOT0q8aqRRW9PIUWrqr7/LcA
	juap1JicJ+hB2SZj43Db8P9K08nCBXHtKfnTqPdPhVslHJFtBkvhJB6E
X-Gm-Gg: AZFdTZd+ecnDM20I6B4l2YUtcwtQgYO+tcvV6EKovUq0yR61UZ71tTnvJcmdbumm5VW
	WEQ5M2caS4VbNF8iybzG29EhpAd3UV+831QrOy00nLEn4w6xblV4XRmws1quAGr5JJfor93ueWb
	BaFiZ9q6gSxfwMUZC9QcDf2a6Zjq3LIYFBq3Ph2snlCnARTpwXoLpVZ/4mu2VBSxExbpDow5L+D
	1TIgTQyhI3AUeCWB8VZEaaJwqnOVuEXQz7AIxV0OGFjFe0Kuqe6175Zi5Kw4lDRmKe43pK1t/aL
	AhMy3tWE1Ea2MS9XHSILPTGPOukOPpE0zVFVO7a3HOYNRTyTJXrw8qag7PdE7UpbP1Pw20FVIER
	DH2khAuRN+mJhwqsgiLmmCP2ve5jSL03YIjQZJL3O9BEpgOPa3nP7ya56mTmIt+oDy0qBhwgMvS
	rIzi5ImBR66Pt6pOXO2V9y8hzD+hRd4t8Gr+s3yo9ILFje+YHjIOgB6JSdQBdd1h4Fa+uGQBw7j
	9Sld4lypkQf6UMsYTXybnqnIncLeQ2lFEbfd9SaVg0x5Pb//qsP0OR7ZRXwfM0p6AQKmiBpUDGa
	Rj+vDDfnEST9P9TGNFo1yZgdxJ0UrHyUmM/Ya+R4rFOwdbE9CYrI6MNAshDxJrFA
X-Received: by 2002:a05:600c:3b9a:b0:4bb:f078:9a47 with SMTP id 5b1f17b1804b1-4bbf0789a4amr8809965e9.17.1796394446968;
        Fri, 04 Dec 2026 06:27:26 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch. [82.192.247.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm5989649f8f.37.2026.12.04.06.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:27:26 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Received: by eldamar.lan (Postfix, from userid 1000)
	id B6853DC04A2; Fri, 04 Dec 2026 15:27:25 +0100 (CET)
From: Salvatore Bonaccorso <carnil@debian.org>
To: Julien Leclerc <julien.leclerc@saatchi.fr>,
	Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	1153524@bugs.debian.org,
	Chuck Lever <chuck.lever@oracle.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	Benjamin Coddington <bcodding@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Salvatore Bonaccorso <carnil@debian.org>
Subject: [PATCH 2/4] gfs2/ocfs2: set FOP_ASYNC_LOCK
Date: Fri,  4 Dec 2026 15:20:30 +0100
Message-ID: <20261204142703.1100372-3-carnil@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204142703.1100372-1-carnil@debian.org>
References: <20261204142703.1100372-1-carnil@debian.org>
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

From: Benjamin Coddington <bcodding@redhat.com>

commit 2253ab99f2e978d94693d6f63c83aa5b5d4c7839 upstream.

Both GFS2 and OCFS2 use DLM locking, which will allow async lock requests.
Signal this support by setting FOP_ASYNC_LOCK.

Signed-off-by: Benjamin Coddington <bcodding@redhat.com>
Link: https://lore.kernel.org/r/fc4163dbbf33c58e5a8b8ee8cb8c57e555f53ce5.1726083391.git.bcodding@redhat.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Salvatore Bonaccorso <carnil@debian.org>
---
 fs/gfs2/file.c  | 2 ++
 fs/ocfs2/file.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/fs/gfs2/file.c b/fs/gfs2/file.c
index 0b5be4ad3a96..1b40ab240913 100644
--- a/fs/gfs2/file.c
+++ b/fs/gfs2/file.c
@@ -1597,6 +1597,7 @@ const struct file_operations gfs2_file_fops = {
 	.splice_write	= gfs2_file_splice_write,
 	.setlease	= simple_nosetlease,
 	.fallocate	= gfs2_fallocate,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 const struct file_operations gfs2_dir_fops = {
@@ -1609,6 +1610,7 @@ const struct file_operations gfs2_dir_fops = {
 	.lock		= gfs2_lock,
 	.flock		= gfs2_flock,
 	.llseek		= default_llseek,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 #endif /* CONFIG_GFS2_FS_LOCKING_DLM */
diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 451f0c5a5352..2bebb10a0754 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -2852,6 +2852,7 @@ const struct file_operations ocfs2_fops = {
 	.splice_write	= iter_file_splice_write,
 	.fallocate	= ocfs2_fallocate,
 	.remap_file_range = ocfs2_remap_file_range,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 WRAP_DIR_ITER(ocfs2_readdir) // FIXME!
@@ -2868,6 +2869,7 @@ const struct file_operations ocfs2_dops = {
 #endif
 	.lock		= ocfs2_lock,
 	.flock		= ocfs2_flock,
+	.fop_flags	= FOP_ASYNC_LOCK,
 };
 
 /*
-- 
2.55.0

