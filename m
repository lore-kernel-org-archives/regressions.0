Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161506;
	b=0BDNfDQicEyCMWTnSAs29eWwJO4Wi4SkkMfZX+zxD0g4OKyoyQZMQy7ZMsr9RHnBFmR7
	 6z4ivRhjlnsd4U3rLzH09uDwOC9Pnr47kUR072CqI/Fb9zvCZbbHQBZw5Q4Fg12zFSrPx
	 m2BhCzWfwMUJ4ui/KaAUwJ1fu/jboldq0ah7gBsSHprVms4hT+pzNrWNeVd/806+N+LMe
	 BqwarcTHVbJM+gNK2OPDfTDui+NbRoBGihaHeZnjJVSMrIN15iedD1AL+4ascPw1uOasS
	 2TfF4ICwkJXzjh+Vt+p1nkwjwZ57fk2NkNRj1xlr2TodqClfMksYHrGHVE19wweVwUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=5vkZ2d7fzy4vceB18Sip9NxOBVAib7OTihCE7zFn/t4=;
	b=U6Qvd2ZJvDJZo2SlXkpfpRVOnXpNHdl4bYiVbnxmquFo/SiKM5Dxh2fwtuXcYdICp5V/
	 m1ved+wH2qoieXycXODgptTI2iifa1q+t2SLAGNw9KQeRQJ5TDrY/sQrMOZIUJOxz80jA
	 h4bOvnor5Bi1HdPVNAjpqNRTE0ZHntZS17brVjRAh8hWvTcRkGWzg+trGOGMNHlK5jCo7
	 Zvmc/KES6qjWgfvXkRBdjiL31xeo4Zj0LbxRO42iHiayD7apurKaYpj2YJb9qLel1BTaJ
	 NRqkw3DKEcnAAKI/WJpjYW6xEQ5FVS3uCvbQ4wfW86Gasjiwk5a8n3OZnpzMW/3ZK2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/Q/mf4S";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C5FFF606A31A
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 01:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/Q/mf4S
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso5899542c88.0
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 17:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161505; x=1798766305; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5vkZ2d7fzy4vceB18Sip9NxOBVAib7OTihCE7zFn/t4=;
        b=s/Q/mf4S3sOF261/ERjvVlJGAljTGNrYZhPDeSPDMAsupWS0r635cROkIyKu+7H8X6
         0GRyOWdC8Qu8Adc2ixl6dcYN/291z1BtSLWO9t1wQNk236bcgpsAR6hcNc40ngD2q7uF
         kflJsWpgHQYucXEApYqpVnZ5m8+QBcwfmS6qExBNfvaHB1YIctOq/IQ+Y7bozLT49IC7
         Vo2s1UHyRwLksz/1h7lbT1pdBOrlmLx9tXVfhRe9IhBbkcF1yqxXZ9FKo0t5TUuxvHWO
         ccXwTFUVDWnSoY51RVEAbK6R0Miqbyu0T5eYAZsswYac2RDrptF+QSYN/eiODmy474SH
         yyig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161505; x=1798766305;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5vkZ2d7fzy4vceB18Sip9NxOBVAib7OTihCE7zFn/t4=;
        b=Vqz/auevSA7lTTyQXRrN9k+wDNr8NXwSgMO1tGsGr29Svrpy2LFgH8hBu9cdT+Zlw4
         3KxUg5b1oSDlQ+zxxxevo+YE3/Z7ccDRzdN9KRD3xYe8RDJ9FNggcjrO8snMYwhB1cC0
         xj5Pcp7QLFKlMVb3MhgcytcBh5FIIx7WxL+Eq1O5T8ovMjOnvR+jvgjG2zj1wEPmqZ9b
         z0VVIiOOM9A6aphLEVbd4Q2V18TUPpCty7PfRUmbGt+dU/iyYHqdlCYKG0Kf/n5RXqMu
         OjK9nkP8T74gtv1Q35DVEENc/HoT1SdaPmF7lsUS2qp/GQIlUHvH6l1LxorkO9Vcg6z9
         qxAg==
X-Forwarded-Encrypted: i=1; AL+hErG7M+nfy8QwbpJ8wO956Ta68hay1mXjlMZnh3iLTo0lEfjyzhMu7U9N65QG4TgWKvvgBxelzqiVmzIrrw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG4k7gJqp/Tq+bx9S61VgHgLeHsRnxtiZa1VHAf9CG4/UehFzbi
	u4EnV21dLpHU9kPkDLZ1a3XCEU1aR/2L7IN0n26lwFCBlV8DxWOAapWq
X-Gm-Gg: AZFdTZd2cSzmNfwDDq2Q11DF/n7QwD++/QsukGTf6aQIqfMvF8/elU4tdV/XI8ZnT+b
	W0qoxjCSTQrwBPIefHyQMehWEGoQuaCLXJxpIlcZym0a7cBG0ImN5h3JO5nyb93/AY8SMhyJ1LZ
	2+99L7X1euDJ+rSVC8cv8+QqO6DcLLsgr0guVp12bmwwtp65lCwytX5CB534RyqbYf7LfveaWyM
	MpTeca40B7Rt4NvFIieHtPYH8HNCYvXeJ0z2Bj9vsQ0pLIkcfaZ91ATfnGpnimpY8knAiLXUTS4
	DGm7DKP9p2jEXiKnkVq62OkMjkgypaTLSkvfbEvOCBSKA8p3YRAJKLbhYEbIbe/9rxzItLd6nkS
	Pioo0zF64kSBz+avVB+hLM/GueSFaHjLzkaYF4W3B+CdkeJVZ6MUwNo8vR+ONSQ/jJFLpKUCr6d
	8xr42WUoK8F3MSkWOCZ8+sMhF1aunu8dp6rtKgK4276d2Lw9wxDG0ffCRLmBNSHbY1oUQb2aBn2
	WUWNF3FkHHmM3km6mkTIbCzUkM1yfho8rXSYJGWaHsqeIvC54laA7o8jGLK7TQgZgijgX9+6/uj
	om5tXLD/qooaGcTxqUzGjAnSML/TNHjJ7fnkpbz0nQIyr0xLXcVh1lxFrLVA0nh5llm7KyeZRKj
	0okWTBbqT0wR6aQ==
X-Received: by 2002:a05:7023:c9d6:10b0:1b5:3616:5961 with SMTP id a92af1059eb24-1c9b28bb813mr10083623c88.4.1798161504746;
        Thu, 24 Dec 2026 17:18:24 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm43477006c88.4.2026.12.24.17.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:18:24 -0800 (PST)
Date: Thu, 24 Dec 2026 17:18:23 -0800
Message-ID: <9e19c0580e8466a7b4a8130661c6e605@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: naor livne <naorlivne@gmail.com>
Cc: lovekeshsolanki00@gmail.com,
	István Bosznai <istvan@bosznai.hu>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010) misses short taps over RMI4/SMBus
In-Reply-To: <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com>
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com> <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com> <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com> <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com> <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Wed, Dec 23, 2026 at 03:52:30PM +0200, naor livne wrote:
> So the same doze_holdoff=10 gives different results depending on when it
> is set:
>
>   set at load and kept at 10       84 of 84 (14 loads, in my last mail)
>   set at load, then back to 0      90 of 90 (15 loads)
>   set later, on a bad load         7 of 12 (2 loads)
>
> So my guess is that the pad sometimes dozes at a bad moment while it is
> being set up, and then stays in a bad state until the next load. If
> that's right, keeping it awake only during setup (the probe and maybe a
> few seconds after it, as in this test) might be enough, for example with
> the nosleep bit. The firmware's own doze settings could stay as they are
> afterwards. I haven't tested nosleep that way.

Thanks for running those tests, that makes sense.

Could you please give the patch at the bottom a spin? It keeps
RMI_F01_CTRL0_NOSLEEP_BIT set across rmi_f01_probe() and function
configuration (both on initial probe and resume/reset), then restores
the normal ctrl0 value right after rmi_driver_process_config_requests()
finishes. If keeping the pad awake strictly during RMI4 setup avoids the
bad loads, we can fix this in the core without touching runtime power
settings or adding per-device quirks.

Also, on a bad load without the patch, does setting
RMI_F01_CTRL0_NOSLEEP_BIT at runtime make taps work again, and do the
F01 and F12 control registers read back the same as on a good load? And
after a good load, does a suspend and resume cycle ever leave the pad in
the bad state, since rmi_smb_resume() runs rmi_reset() and
rmi_f01_config() again?

Thanks.

-- 
Dmitry

diff --git a/drivers/input/rmi4/rmi_driver.c b/drivers/input/rmi4/rmi_driver.c
--- a/drivers/input/rmi4/rmi_driver.c
+++ b/drivers/input/rmi4/rmi_driver.c
@@ -115,14 +115,20 @@ static int rmi_driver_process_config_requests(struct rmi_device *rmi_dev)
 {
 	struct rmi_driver_data *data = dev_get_drvdata(&rmi_dev->dev);
 	struct rmi_function *entry;
-	int retval;
+	int retval = 0;
+
+	if (data->f01_container && data->f01_container->dev.driver)
+		rmi_f01_set_nosleep(data->f01_container, true);
 
 	list_for_each_entry(entry, &data->function_list, node) {
 		retval = configure_one_function(entry);
 		if (retval < 0)
-			return retval;
+			break;
 	}
 
-	return 0;
+	if (data->f01_container && data->f01_container->dev.driver)
+		rmi_f01_set_nosleep(data->f01_container, false);
+
+	return retval;
 }
 
 static int rmi_process_interrupt_requests(struct rmi_device *rmi_dev)
diff --git a/drivers/input/rmi4/rmi_driver.h b/drivers/input/rmi4/rmi_driver.h
--- a/drivers/input/rmi4/rmi_driver.h
+++ b/drivers/input/rmi4/rmi_driver.h
@@ -100,6 +100,7 @@ int rmi_initial_reset(struct rmi_device *rmi_dev, void *ctx,
 		      const struct pdt_entry *pdt);
 
 const char *rmi_f01_get_product_ID(struct rmi_function *fn);
+int rmi_f01_set_nosleep(struct rmi_function *fn, bool nosleep);
 
 #ifdef CONFIG_RMI4_F03
 int rmi_f03_overwrite_button(struct rmi_function *fn, unsigned int button,
diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -259,6 +259,23 @@ const char *rmi_f01_get_product_ID(struct rmi_function *fn)
 	return f01->properties.product_id;
 }
 
+int rmi_f01_set_nosleep(struct rmi_function *fn, bool nosleep)
+{
+	struct f01_data *f01 = dev_get_drvdata(&fn->dev);
+	u8 ctrl0 = f01->device_control.ctrl0;
+	int error;
+
+	if (nosleep)
+		ctrl0 |= RMI_F01_CTRL0_NOSLEEP_BIT;
+
+	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr, ctrl0);
+	if (error)
+		dev_warn(&fn->dev, "Failed to update nosleep (%d): %d\n",
+			 nosleep, error);
+
+	return error;
+}
+
 static ssize_t rmi_driver_manufacturer_id_show(struct device *dev,
 					       struct device_attribute *dattr,
 					       char *buf)
@@ -441,7 +458,7 @@ static int rmi_f01_probe(struct rmi_function *fn)
 	f01->device_control.ctrl0 |= RMI_F01_CTRL0_CONFIGURED_BIT;
 
 	error = rmi_write(rmi_dev, fn->fd.control_base_addr,
-			  f01->device_control.ctrl0);
+			  f01->device_control.ctrl0 | RMI_F01_CTRL0_NOSLEEP_BIT);
 	if (error) {
 		dev_err(&fn->dev, "Failed to write F01 control: %d\n", error);
 		return error;
@@ -587,7 +604,7 @@ static int rmi_f01_config(struct rmi_function *fn)
 	int error;
 
 	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
-			  f01->device_control.ctrl0);
+			  f01->device_control.ctrl0 | RMI_F01_CTRL0_NOSLEEP_BIT);
 	if (error) {
 		dev_err(&fn->dev,
 			"Failed to write device_control register: %d\n", error);
