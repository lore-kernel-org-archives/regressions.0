Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326394;
	b=YPujiUnzocy4fnjq+AYUa5vMTk6rko3fTbe5qhkRxW9x8Wp6ixs4DD72JzUFnV4Ku1RF
	 7pVXBupItDlBoQGqVsn6utWIyuKAjI+Ej4AfpNSrPmM9A7dpa2YbRHGk3QrUIPx8D30+l
	 bhAhpRZ9K89gg6ArVgUK/jfGK96WXKXwWLG9JxQeVziln2n0+A7sk1j50DO796bs9UgqV
	 v2I2KQvna23f5O8s7vA/kEhchKmjqJJKwrrzRND3pSxzFkzs2d6TzSR+w4bormJZWXOwq
	 GWy8qCV9ImBbpmNm+C/ROudiPXd4thvvFSy7mbOv+RwB5962rIb6Rs+TWkIRK/BGsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yp1kFUS9DGtdUEe8LHqDTmaLWun+ASXZX8libQyy690=;
	b=O54NMLzR94HCYsMvn9ourHFF8B8LLzjk7Q2hGYzDtIASrgfWmgnf5k052B5avY7N4wh4
	 8P7XpR6zEjc1gzScF3blPy8Rvv3vInQlA21o67jlXsvaN5ZfjgA8SxTLNzj8l2oKt+YUn
	 S4/tuHWDUbiE1JH50hOdvh3SzPIm5tsys+ks29wBtjQjDIpdMlU5rccKwkCeUkNBXeA2T
	 Lyw0p6fQakkHiYPIgCpl6XY89flCx+vmX+Ld75bePx8Ah2RxDh3gkC9P/w6v9/dWxTEAm
	 kfnU6e+AyjV2BSA7jT+nYaTzOfenQwc23slqUhtQ6Lq6oFYyp3Vzen2vq5rjEZ88s1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sF5YhsUP;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9AD606A687
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 23:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9AD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sF5YhsUP
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38acbc73b74so4245725eec.0
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 15:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326393; x=1798931193; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yp1kFUS9DGtdUEe8LHqDTmaLWun+ASXZX8libQyy690=;
        b=sF5YhsUP19lRhJOMAh0RYvCve249/CfIppHjmf1ybl+Id6BWASp9dCCQ2Q14gfLbxQ
         Gm7ipEl33nGF/F/BGn9u6Q1jDgJSk8GKLbxLOWKBK93PZZWMomHRIHmpJVjsnGyGAdAC
         mP8DGK+0kTBf9Ym1F6RltzvlgPww+JlRTabkrYHAHlQPbwtuTQqOkYKrzi2RZq17qPfW
         0a55Rj1c6WHZV4aQIWAsMcpb17Byh5U1lzgJT2enyNqU4g0QDQ5Xs5ovHHKdPJMmYVcR
         AKjafC9iwy+EI/qiXft3f29i6SV1CZ6Znrf8bLeR52XQKlq02XjfHUuCIchyQnRpWGdO
         cM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326393; x=1798931193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yp1kFUS9DGtdUEe8LHqDTmaLWun+ASXZX8libQyy690=;
        b=nZarGNprtKMbB5nYvR+Ca8LoGv/q7KioyLRvRZiAYRFIcXmAJL9kz7lk3DtbLubLgy
         RT7G7dVYibYbi5kUgLoC3o2+KLFLNiy0oe/6L2UktzbwqF198mIl7ltMbDtvtMlY/MNM
         pxRaj/qcECf1QjMf2n1X2IKY+iYTN1HLWxQQzWvRYPkqY3GF7XuC9YTdrDao87r2twvF
         fzULvUbElQNyoUbh4iivynrCKaWMVVvmudytHsHBsvcYQ4s//Hy3pAeYpAF61cQblcni
         7HROg11p2FceTncWf+X073pK8jKy3VLa1/S3gCHbVSAEUa7/fByFF5dFWk7osdestn6q
         ngWA==
X-Forwarded-Encrypted: i=1; AL+hErERgC/IkDDIcZAPjQ8mtRgMcc0gZteLYnZlgXTnT8Q3JsTk+4/Hpqh+WDjnvDGNwITjha/ipufmC5umpw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF2WyVLcLNNaVr0ennRIhS7CNfG3BRcmqzArhl5Znn7fU490kwi
	dYk3k7JQLjHWYXdmL5PnE8OlBjyNJKkyoRWvkW6kRvjeMW6GPl8qoWny
X-Gm-Gg: AZFdTZe60G4fTA79mtzZZnGNGEOL3V1hZY2h4RVJhY4ftxzjKhYW7NSi+kXMQNS7YDR
	kxF+IF6mcoRw52+/ghTVK5qlsV8VUzrVIhsiZPSnvNj6wNA9Q+Id9QUf6rCQNaXcmhxmNOYwXgk
	MZ6z5lw/zLMLJUq/4u1dCxfglgGkOLq4qFWlflKl2TsnNOs6cHEJN+RkW/zVs/7EioMzaCj+Qia
	CnOV9og5aepd0ZSyHshAkzrRa+7GWyC5HkF2snimKptAjQkYWD9/SYOa5dJkNed9AAkoyfb/0qP
	P5dy5eBWEeWMNB2QX9euV25CQN5fVOJI3wMfNEO9lqutInGAmUqDMu64Cougw5gmqJpaT5c0CHX
	T0U9ttDUtEpROMs59fpEhXB4F2itUfu21Td7OvSboHufGjyhKnmzCoAvy5znmFigAljMkvQEE7B
	Go/0c+wL7MJWAqlmqO1rs8hkOXubkpf8bHK8PXZqp5YPpS2LR3PWedsjWVGVVBaaA7UpXK5ozXJ
	PYPgoauKBpj/e/wKmBcmKKbwS4zSmGyoJsRFK/6FM0wO5wiJtEVJl+3X4QSHDxoMk4WE9DCp8mR
	BLmTdWzq+yFaVMuaH479vBBgMQhUJ7uRMASXiUhMzl+Mht8jgV+3olrF9ks8E4krP0vf6VQ38Ie
	rjKXyLFac8GZJUazuURAeqp3g0KVq7sZ6ALLgUw==
X-Received: by 2002:a05:693c:a78d:10b0:386:6685:1492 with SMTP id 5a478bee46e88-38ad4b009d1mr17303559eec.12.1798326393450;
        Sat, 26 Dec 2026 15:06:33 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:32 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] Input: synaptics-rmi4 - only write configured F01 doze parameters
Date: Sat, 26 Dec 2026 15:06:21 -0800
Message-ID: <20261226230621.1562985-5-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

rmi_f01_probe() reads doze_interval, wakeup_threshold, and doze_holdoff
from the sensor when platform data leaves them unset, and
rmi_f01_config() writes them back. None of those parameters are used
outside probe and config, so leave unmodified firmware defaults alone
and only write non-zero platform overrides in rmi_f01_config().

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 107 ++++++++---------------------------
 1 file changed, 25 insertions(+), 82 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index dd8bf4574810..a1a0cd910eba 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -473,57 +473,16 @@ static int rmi_f01_probe(struct rmi_function *fn)
 	ctrl_base_addr++;
 	ctrl_base_addr += f01->num_of_irq_regs;
 
-	/* read control register */
 	if (f01->properties.has_adjustable_doze) {
 		f01->doze_interval_addr = ctrl_base_addr;
 		ctrl_base_addr++;
-
-		if (pdata->power_management.doze_interval) {
-			f01->device_control.doze_interval =
-				pdata->power_management.doze_interval;
-			error = rmi_write(rmi_dev, f01->doze_interval_addr,
-					  f01->device_control.doze_interval);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to configure F01 doze interval register: %d\n",
-					error);
-				return error;
-			}
-		} else {
-			error = rmi_read(rmi_dev, f01->doze_interval_addr,
-					 &f01->device_control.doze_interval);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to read F01 doze interval register: %d\n",
-					error);
-				return error;
-			}
-		}
+		f01->device_control.doze_interval =
+			pdata->power_management.doze_interval;
 
 		f01->wakeup_threshold_addr = ctrl_base_addr;
 		ctrl_base_addr++;
-
-		if (pdata->power_management.wakeup_threshold) {
-			f01->device_control.wakeup_threshold =
-				pdata->power_management.wakeup_threshold;
-			error = rmi_write(rmi_dev, f01->wakeup_threshold_addr,
-					  f01->device_control.wakeup_threshold);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to configure F01 wakeup threshold register: %d\n",
-					error);
-				return error;
-			}
-		} else {
-			error = rmi_read(rmi_dev, f01->wakeup_threshold_addr,
-					 &f01->device_control.wakeup_threshold);
-			if (error < 0) {
-				dev_err(&fn->dev,
-					"Failed to read F01 wakeup threshold register: %d\n",
-					error);
-				return error;
-			}
-		}
+		f01->device_control.wakeup_threshold =
+			pdata->power_management.wakeup_threshold;
 	}
 
 	if (f01->properties.has_lts)
@@ -532,28 +491,8 @@ static int rmi_f01_probe(struct rmi_function *fn)
 	if (f01->properties.has_adjustable_doze_holdoff) {
 		f01->doze_holdoff_addr = ctrl_base_addr;
 		ctrl_base_addr++;
-
-		if (pdata->power_management.doze_holdoff) {
-			f01->device_control.doze_holdoff =
-				pdata->power_management.doze_holdoff;
-			error = rmi_write(rmi_dev, f01->doze_holdoff_addr,
-					  f01->device_control.doze_holdoff);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to configure F01 doze holdoff register: %d\n",
-					error);
-				return error;
-			}
-		} else {
-			error = rmi_read(rmi_dev, f01->doze_holdoff_addr,
-					 &f01->device_control.doze_holdoff);
-			if (error) {
-				dev_err(&fn->dev,
-					"Failed to read F01 doze holdoff register: %d\n",
-					error);
-				return error;
-			}
-		}
+		f01->device_control.doze_holdoff =
+			pdata->power_management.doze_holdoff;
 	}
 
 	error = rmi_read(rmi_dev, fn->fd.data_base_addr, &device_status);
@@ -599,23 +538,27 @@ static int rmi_f01_config(struct rmi_function *fn)
 	}
 
 	if (f01->properties.has_adjustable_doze) {
-		error = rmi_write(fn->rmi_dev, f01->doze_interval_addr,
-				  f01->device_control.doze_interval);
-		if (error) {
-			dev_err(&fn->dev,
-				"Failed to write doze interval: %d\n", error);
-			return error;
+		if (f01->device_control.doze_interval) {
+			error = rmi_write(fn->rmi_dev, f01->doze_interval_addr,
+					  f01->device_control.doze_interval);
+			if (error) {
+				dev_err(&fn->dev,
+					"Failed to write doze interval: %d\n",
+					error);
+				return error;
+			}
 		}
 
-		error = rmi_write_block(fn->rmi_dev,
-					 f01->wakeup_threshold_addr,
-					 &f01->device_control.wakeup_threshold,
-					 sizeof(u8));
-		if (error) {
-			dev_err(&fn->dev,
-				"Failed to write wakeup threshold: %d\n",
-				error);
-			return error;
+		if (f01->device_control.wakeup_threshold) {
+			error = rmi_write(fn->rmi_dev,
+					  f01->wakeup_threshold_addr,
+					  f01->device_control.wakeup_threshold);
+			if (error) {
+				dev_err(&fn->dev,
+					"Failed to write wakeup threshold: %d\n",
+					error);
+				return error;
+			}
 		}
 	}
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

