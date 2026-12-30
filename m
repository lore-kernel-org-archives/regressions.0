Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624779;
	b=de2tI+cpD2o8rGTnupA5uaoEM+2S3b0JUydkMGTfBFl9/caXzzLV5oodWxhQp98VsOVC
	 P45sVCNelo/cn6z+FN9wF713Xj1GOnDuugBlWDfjtJX2VSbxC4xqjoqd1odXXHvEh0VNA
	 82bHnCu7Mt+aMo6tHpaMk/JUrbj6MhvMQzLu/tQ2QMxBpH75sH4cKAFOcYq/DKqON6dKt
	 rVSD6Fs7B74fDHFTxR3/63RX7Zbwnr/wXdBG89V2Zx0OJmRrpKEBDvA09CivYINOngGiZ
	 eca2VNj49Nac8QVAILrL4p/xQqrxETZyxdE9fAslsHrU3VVNyK/F0k9iMeiIRSwxfcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624779;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lwx62ARdA9oH3DcgX0h6GtAkRDexpfTZDL2nO13v+GI=;
	b=4ndp8pBJHsq5TkOc97YVYLliuLPN8acm3lJ/pdw7lNy8PhA/G5EZ+v/asH68cB4toKcu
	 jQbZpgMcj1lHs2NfjmRmil/XnelH4zBO8vlJone6IJ5U6Rc/VEs2q9lFbMeeDsSctkjkX
	 IKBkQJJrpZ5J7rDUIzkYQt6Stu67XTPKID3Msm2SjgbXqZvdigUX6vDDb8QilsKJo0tpt
	 ULTNTdq3StaRx6eNqFLEVGnN2zx23CGqRU4QYKSDGYNZwxNg4WafItWpTRa0zFuL2wAOQ
	 yybrckHXwTrglercHIRx2X7Td7GYL5i3F4HP4yrlaqq3MnX/HiFOcsi0rLl8Joej6GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2924606A687
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 09:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2924606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so46072985e9.3
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 01:59:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624777; x=1799229577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lwx62ARdA9oH3DcgX0h6GtAkRDexpfTZDL2nO13v+GI=;
        b=1aZP1OPq+vHEvnZuqEeQxhKOanGrfocwjBJSxE2fp6HoJT4rfx2gAYtGdkcVM+GBKZ
         zRjfDJ0gfaZEDjH4nUsfW6CJjw5+jNy9mCEtNZMUP7mRtKJlafuMIf5O7zArurdQ4rAV
         0+GDIHwjNB43FWtiv6hd305K+l69tN7L+y3tgv+8gT6qlgqJVNb/Te8LabKcqb8tvSIJ
         u4Eprdcf3GY34dkXylT0vY/0m/bMibxc+dIGMOwd6SanNR204uJPeYM3kxkWYT77pEZm
         wL+mm0veUB/vt40rBAhEBdA8JfUCqyF1siUyzZ8/+GgTz+BTnfiH9ndIzYKQWsg0gYrB
         zZKw==
X-Forwarded-Encrypted: i=1; AL+hErEClvep4IwblJmoplwXTpbWNfHxxe8zB5b9bRVDppBb0B1C8t0geOPTPcFUNsTWsre9yLABo820dHfkTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE6rbvhMcoSHHUC/QU7f8Z+tJNOQ5MtX7aU+9ZNT2mbcWZGKQyS
	Fkdc0hWTgcq7MT1iErF57ESo1B/Xvj5D/m5R214FYKsCBpGhXdds/Ht+
X-Gm-Gg: AZFdTZe5T6w4vztZu79BbGqt+tpDeFqadYhbMEnDikByUlvFLDjlPFGGAJ36cF1sxYL
	BMWv5081j5q2FivaccO5/wL05WrC9MddO7UDPwmx0uKktmq3BMP4Pv+BfrGDyL6UeHAtZ4WMyLk
	Eu8Vvwp73pjLPys1k5XIfIygFEr9SARFlyGILw9GxWcUaPLD1ffhq+FxymBQ6Y1fxCYSbqWCIkW
	/6Pt1EFL2VTgN+VGLpNVIiKwKYLzhyj8kZN7GDaD9GV+91Rsr55LuhyjZkH4xOLDWSq6zkwrxfj
	7PhvhyFzSBosXMvhYTwWYpLN2vMs9Ft26ja+2zQneTYXZVob3Hg3lxDRJylhp0mpkiJeH9ckNGI
	Cm52MipKTI1gcR2ig5BjiT7kaq3owz7EvSeG2pvXDrNliOjthQhh0HTAz7+QoE3mr3B23asFjF5
	bHH1iOXqI3Za5aBh4e2ZHd3EDEj2sjCdg05AAxWsUJrVSYn3DeJeRMotpPQwCwrynOxzmbk5Tjq
	/25KX0QRQh7klOaSsJ6DLRQnmRCJJJzr97XrZEq9UF5ZhNQ3h/DsUJK9yCv4suqCZE0YnyIHHxi
	MdeAR6qd+tuK+QlnzMwqz9GHhCP+R8a3pQNxW85MNfcAgHZKPCv2jXayOIhILCGP
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr397622335e9.26.1798624777263;
        Wed, 30 Dec 2026 01:59:37 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:36 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: <linux-mm@kvack.org>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Date: Wed, 30 Dec 2026 10:59:25 +0100
Message-ID: <20261230095927.237372-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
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

From: Michal Hocko <mhocko@suse.com>

Robert has noticed that their arm64 systems with many cpus cache
excessively and this is especially noticeable with smaller memcgs. This
causes a bigger discrepancies between memory.current and memory.stat as
well as cause early OOMs.

There is no specific reason to cache 64 pages. This turned out to work
quite well on typical 4kB page size systems. With 64kB pages this is 4MB
which is a lot even for systems with moderate number of CPUs.

Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
current 256kB size so there is no difference on 4kB page size systems.
Long term we likely want to make this more dynamic.

Cc: stable
Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 include/linux/memcontrol.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 932f24f38c86..82c971e5cabd 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -360,7 +360,7 @@ struct mem_cgroup {
  * TODO: maybe necessary to use big numbers in big irons or dynamic based of the
  * workload.
  */
-#define MEMCG_CHARGE_BATCH 64U
+#define MEMCG_CHARGE_BATCH (SZ_256K >> PAGE_SHIFT)
 
 extern struct mem_cgroup *root_mem_cgroup;
 
-- 
2.98.0

