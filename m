Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647497;
	b=EHPKumM4h17itftecvKigxU8D0+9HYkk06KkVYllN8nNI622I4ReUObvqVGyueNDy/wC
	 XHP+HNhVsP08j1n4PiOhA0aWq3BPVLrD6e5nEtSQuTWSxCo92h6A3G7hnTtIUZ4p+LtIR
	 489yRJ7FAynxvSRHpEEvAd8DTlpwuPirBVRRVbvFX/xYiWAFzrNdoGRMIqbBTf0H+fGnL
	 jMsfC4z017dDswvd53dR+uAIWEEnCYRAMkvFeeRHoSQt+aZESgkV26LdV+w0YlGTxJ36x
	 kBAm0SUoBeCSObtjvXyIASYZek9rJJcbJSuycDmeTVJ0oQ/YP8gc3RUE7EkBRXhbYOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
	b=iOl/actmUtW6irnYU9lgg9e+7PYHvomleCJWeXCevWs4KTrRe0vVUslHyTIUAUzEuOyZ
	 WLIxkLjr0KdW41RJXZeCWsr2ZoGNpVXKPFyWquvJ1JDDd4YKyOix3py6FqDqtZ/aXBDFv
	 wsu8hfX1fcUUR8TjqFt5z+Vq+BbnUaMRO2SPl8Hkbtim73oX8g0oWIcw4SwOlrr2NeFmW
	 Br9TVgvMZqpcg1VEiDO+gW7Czn+qgoesVYH7lWH3bhc3/PbA8tobCqAVIpyL/P/YYmCSO
	 B2iIFHa7hW0dM3dfUIT42UMmxm+F6vjugFPvlweNH573QMIvzA2MxzkVIGZDJHro4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvfLtuTs;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480C1606A331
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 02:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480C1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvfLtuTs
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d2f3d65dso23510616d6.2
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 18:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647496; x=1798252296; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=RvfLtuTsBOxDVLCHGLspUSrsfKgsB0JvBdm8K+v9/Ch3AEDczYfeF/oqN+W7Y0zAzv
         XBxz6GvtsixLQXhOTaFhjlt6ix3pWqs/WCA46wFptGBglkFexkIHxHc2gg+oCfcdbSHn
         vwN0JLzYXIav4wlY5wxlUs1jBVgQSpCquouOQCjwULhSlJP0F3aQcrP7UyR7+dL6cUlQ
         +Wz9C1a1WorolPr/qBwM5hKOhuzeqylLFFlNp0kfValV9khtnWhcYzNccdJgy2qaS37y
         BY6k3BCdxoQxMmRRwCKpOJuD5oPTf4wc+Tb70wcwPzRMDwPi7FgZprxm+kKWKq2lUWki
         8KCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647496; x=1798252296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=gyBviJlUR5oF0gTV/RzUIiVRvykWYsVraGJGtdWRHlWn2c5gqSbDh/PdH0bGBZte5z
         DfCt0KgSdgH0Ab6rKWHFx5lokk+owKjy4SGm9hlNAJ5DNHMsVKULkh3zTjKpxYK2m/sh
         PzsQJCOoqr502jr3G+uuflfADPqE11B3ggbHV4sMgikj5+59XfkdppIxqmpkazcawUT5
         vQahDfXcZMTarRYUKbs9EfnwFPBwHAKI9j7/u2xNWmcbbwBXwbIkDoi+jlYroGMeotX7
         7H/8F94oWLbP3CewZqC9ubV19tCaUJf+qKJzRcPoFP36lQ1hIJOvZas3Q5zL7dSUklmm
         vN0w==
X-Forwarded-Encrypted: i=1; AL+hErF7gxniwm+q8aToXVGvjILsYqNTHVpRZJ9Bdh096Fc0afRdIQImguh4CJbidetIjKhNBjMZPoPsl2pofA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyV8todS/hB80y3oG7TGMuM73/9SXvFLp3x0M1YsLs+uUuCJlL
	P2OWTBusM8042neK/0Zf3bDF+nY0DKPsQLia+oyYOkIUWQdTZnirgLQzgvQlB+7O0eK2tA==
X-Gm-Gg: AZFdTZcOLSkk87OlU5dqAEQfgxSsfEWxqHZ/nUJanPDpIdqy5cvR1ZvHD6l3JtRZW/v
	Ahq1bAlIQ86EUJw7+9LEAFEF6vyy3yV2J5XRZ7nwoTdDSAXYPmPBC4wAj6SyFRK3XEY9EGG1MVe
	0AYE9BETebSEypUbMdsVYqUaHjsn5Fh8UsIGViT383g/UvY+Hk9lzFbv6XNepRTxE6enuigd98g
	NQjPn/MWXCUtTMse/8n0LEbJdh8MOJYz4M6tdls51PSk+K0cMbFGexaYKasqW7YXngrsH0VOxD9
	6sLzM9dtttjvfjzdrCfUvLVQjFMjVwITx8M0WfTkn01zoGITUm2wTEwSw3h8ZmL4ViTyqE0k+5g
	cfMwE/wCkdpJSDp9s3/8JKoqPAd79iBlYIkbxffOfVL752fi3r20kAkXfhccPrrVep0wD7hcstS
	YZbUXR2lf1ohgjMSFcGNayHV/88H7OXUNtp+5jVn+d2u7yAfNBvOw964I3E2b5r+Grsy/XA2ViG
	bq1FMGxnrMZVGnYRchzChtZLg7Fw7GKttZ2qRgHN5BakS7B1waNw9cAX8VChSnWrH9rFIxbvTN5
	bhRNFsaghrZUPIMz5GtjnG4q8gdWeBDRG+ZoHJXoXMW6Lk2J7Sw3W6gx1JrTNyiK4ImldZZP53b
	7NiPYiVgwtLbKUKuvMuQYERU7MQ==
X-Received: by 2002:a05:6214:e8d:b0:924:4116:8098 with SMTP id 6a1803df08f44-9246ed9d01fmr8955666d6.37.1797647496260;
        Fri, 18 Dec 2026 18:31:36 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef227cdsm2829876d6.16.2026.12.18.18.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:31:35 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Roman Rus <rus.roman@gmail.com>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
Date: Sat, 19 Dec 2026 05:31:33 +0300
Message-ID: <20261219023133.45-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

netfs_perform_write() faults in the source iov before grabbing the
destination folio, then copies with copy_folio_from_iter_atomic().  The
faulted-in pages are not pinned and can be reclaimed again between the
fault-in and the atomic copy, for example while waiting for the folio or
under memory pressure.  If that happens, the atomic copy can return zero
and netfs_perform_write() returns -EFAULT when no bytes were written in
the syscall, even though the source buffer is valid; retrying the write
with the same buffer succeeds.

This was reported for CIFS buffered writes under memory-cgroup pressure,
where the write fails with -EFAULT after several GiB while the mapped
source buffer remains readable afterwards.  The bug was introduced when
netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
path since then, while CIFS only began routing buffered writes through it
in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
the regression appeared.  On the unpatched kernel the same race can also
end the syscall as a short write.  The failure is reproducible on 9p with
concurrent reclaim of the source pages: write() returns -EFAULT and a
retry of the same buffer succeeds, so the same mechanism can explain the
reported CIFS regression.

Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
drop the folio, reduce the chunk size if allowed, fault the source pages
back in on the next iteration and retry the loop.  Only return -EFAULT
if the source pages cannot be faulted in.

At the minimum chunk size, retries continue until the source pages stay
resident or the task is interrupted.  Each retry passes through
balance_dirty_pages_ratelimited_flags(); when that does not return an
error, cond_resched() allows the task to reschedule.  Signals are checked
after acquiring the folio.  A genuinely unreadable source still returns
-EFAULT at the loop-top prefault when no bytes were written, and partial
progress is returned as a short write.  On the same base kernel with this
patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
the invalid-buffer, resident-buffer, fsync and readback controls passing.

Reported-by: Roman Rus <rus.roman@gmail.com>
Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---

Roman, could you please test this patch against your original CIFS
reproducer? I reproduced the same failure mode on 9p, but have not yet
confirmed the fix with your CIFS workload.

 fs/netfs/buffered_write.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
index 42ca521fcad3..cab03444b9d5 100644
--- a/fs/netfs/buffered_write.c
+++ b/fs/netfs/buffered_write.c
@@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 			break;
 
 		cond_resched();
+		continue;
+
+copy_failed:
+		/*
+		 * The source pages can be reclaimed after the fault-in above,
+		 * e.g. under memory pressure, in which case the atomic copy
+		 * above can return zero.  Drop the folio, fault the source back
+		 * in on the next iteration and retry instead of returning
+		 * -EFAULT.
+		 */
+		folio_unlock(folio);
+		if (max_chunk > PAGE_SIZE)
+			max_chunk /= 2;
+		goto retry;
 	} while (iov_iter_count(iter));
 
 out:
@@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 	_leave(" = %zd [%zd]", written, ret);
 	return written ? written : ret;
 
-copy_failed:
-	ret = -EFAULT;
 error_folio_unlock:
 	folio_unlock(folio);
 	folio_put(folio);
-- 
2.43.0

