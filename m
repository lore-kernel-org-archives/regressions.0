Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176863;
	b=uXHjsXrMrHCyjD23jaFOVkdsKWEGSemcKO5izX4q40CW4Gs2I9+uWq/HxOHijsALL+xW
	 v7ooBIDjpmHFWGoc88TElc9jRr7sYlX3vq0WsScS9HTYA+aacmwiNNeMMSGuJAfz8ZcRS
	 a+BfjDeXNjTljN2qC5Ocf3GT+XU8L/9n5IY22/JWGB/HWGepBDVk1tHIociqZJ/wDtSe5
	 4NHSU0DNkxVZ3D3TX7nbOwZsSDqXe3OQyGkjZgZGBHfNqN3oe8yyJO3JoPl94S5IqYZG9
	 Z5N60tRIdKk2krejog1GKVfFzBhpz3w9maRPn/5CCew7TaF3rlEagD/YJ9FGodTAVHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
	b=WwErCEaaMyZ7ouvx2gxV6LsmuQJ5PD2eNycAt6yiuwn34xdzJrPMTFIllfcBCx5PIyiW
	 a9acXiaWdH5RvmR7xTX8I+Jg8n1l0hErYTvozhkuGRYZgUq4VMTj94w0H+thm8jUbIW+b
	 I3O9nkQXC7EY2bhhGtz1jmuYawXnXFLc6AzVM+OEKtRT5wAZNWcely+wyL8XLOkYMxnxB
	 vvnTfemrDhPE84h5FRJVQpOf3lJJVS86UnHUE8XjpHGWsO3cCtLZTj/3jKpY0q2pr4rh+
	 tsBhIlVyy4C6wN+utnUP6DGWEJnmL1O6QzsOJ5Cgy1imvA/J/BNqGVtmsJAISfd7MFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnBnenJj;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1391606A320
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 05:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1391606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnBnenJj
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3058371c88.1
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 21:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798176862; x=1798781662; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
        b=jnBnenJjkmHu/szccrMukeV3aW/YRnqSa1hlex71BbnloI/aNQyF6YqLJsK72mtajN
         Ef/CzxboS44unXwQL9Nr03tiGfInbMUhlnVs4STsWMJEV/M2mfD23AF54pD592ULLMlc
         F+ejhb20t6fqkXAY8QQe60utRkB8apw14LQgDw/aTnAp/0CTd/8x4mXkHX3MgEzC1qFF
         t9Z8BgINhjxtWNAm4YXUIYbol1ypgBoUrb6u8K+xCIwy/sIKv/p/TXfUNJDJ+JHEAwkb
         VR2DPU3YKhLpGN+tcHpPDpqe0ImtoGoITdQQvozbh2UGQTUAU91CMc9XMuUzPUt7y7z8
         ljwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176862; x=1798781662;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
        b=FemJxwPA7l+j7JlO4u/mffJsrMnJVGwJ4KF2VLichikVvLLZFNA0Bb2UZtOIPEMN64
         apsIhKH3ze/Zuu4uZXMCSzN5dXMYp6UVZOmChg3/rki5DeMcMfpGziT0HQregD6954N5
         x38y806pe73a6Fk2NWFOLXd2uc1Do6NCkWWY7FRjlha0KIDzyQlLhCkeBKqirbXbWrRu
         yyZjnH8QqM/likP/ha90fBc0j0IbGcz3hw8zS6OTT466cP7bpTKmSBrCPiKTQqHdJ60d
         Jf5L3R5Ue0rmSz76Rocogxihmyxt1ETNTNxB8xR1dH+cLr5a/OBJ6hA0Tmbik4zkQuN8
         Xrfg==
X-Forwarded-Encrypted: i=1; AL+hErGPgDhioM+Va7827tybbAO1wxLHhFArlN/2u3nWstWJkFkCgjCGXPvVaoLGMIuFntjiCxr/PJqVR08p3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uETa/YVCxU67LUHSUwOip8IpcrQDFjL+XNgYmt0Urb3Hg6Zxqu0
	V9uOatJ9IZdtdTvXLIlCap7O1w9pZTB9QLMeI40FN9BvcnaphlBg4DzL
X-Gm-Gg: AZFdTZfl3AB1A2ya1DJHPf2e/fQSFcs8BAlLPT5cJt0+OltOrKi3Ka6z2Y9KFdx7kNW
	di2QhLx2XKpublYgvs9H1DFzwSEqmr52wSRBIDZZUiK353jto5N5d1MhO2N02dJWlE0NrG6w7QL
	SUA59oDBhs/kJwsrWHMvUAt513/4KsvK2ixyk2YdEEPUvso78bfUBXO8GikyQO3C0G2TG4LHus/
	/cXx1ByvOuCEdytaXyk2UYKPP1td2XQzDDTSwCMJHRR7BcEQ3y4YwSdyQQkAqRzfU4spT8obDhQ
	25/It9RxPhMN+Xj/V4LyB4wOVPMUYfamytQkJGH1QoQxWGqRujB3yeurs8fblHt607vfHOo25eh
	lOJmmWou8YgJDykBu1evJoZybxcOgnO3oSDgmOQsZCYStfsNvu1b9z8LDMJSsbTFELFod+q8oma
	2lluWezSRxkUJZH7YaVIB+6idwV1Yv7cEb6gXy4hxcBSro/OL3suz5kklC87AxLSIAXz3pKYA8j
	tHU4krQFEasw5mnO/w5+gPpKrw2m+DWYJkG+iZtD06otsp3tqrTLlfk3c+igZFLlgkX9XHJX+gx
	RhzG7tLtXwdeW6w8gD5VnsD+lMO8qRh1vJK/NZ5WTFnbPHroJ5y3UKBaR6v0A9uF/0CHuLEu3Z8
	1cLgDkwQ/1R5igg==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr11785882c88.11.1798176861782;
        Thu, 24 Dec 2026 21:34:21 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm44982875c88.4.2026.12.24.21.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:34:21 -0800 (PST)
Date: Thu, 24 Dec 2026 21:34:20 -0800
Message-ID: <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: me@maltehorst.com
Cc: Malte Horst <maltehorst@gmail.com>,
	Yuan Yao <yaoyuan0329os@gmail.com>,
	yaoyuan@linux.alibaba.com,
	Vishnu Sankar <vishnuocv@gmail.com>,
	Vishnu Sankar <vsankar@lenovo.com>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume on ThinkPad T14 Gen 5 AMD
In-Reply-To: <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com> <324b70e749adbbe5ef17c000013d4c89@gmail.com> <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Malte,

On Tue, Dec 22, 2026 at 11:49:27PM +0100, Malte Horst wrote:
> Hi,
>
> I reproduced the issue on unpatched openSUSE kernel 7.3.9-1-default with 
> i8042 debugging enabled.
>
> The attached log includes four s2idle cycles. After the third resume, it 
> reports:
>
>    [1514.625058] psmouse serio1: Failed to enable mouse on isa0060/serio1
>
> The preceding f4 command has no acknowledgement in that sequence. After 
> another suspend/resume, the TrackPoint worked again without 
> unbinding/rebinding.
>
> I haven’t tested the proposed patch yet. This capture is from 7.3.9 
> rather than the requested 7.3.8; would it be useful for investigating 
> the same regression? I had difficulties downgrading my systems kernel 
> version, so I would prefer keeping to my current version, if possible.

Yes, 7.3.9 is fine, no need to downgrade to 7.3.8.

The i8042 trace was very helpful. On all four resumes, reading
press-to-select via 0xe2 0x2c in trackpoint_sync() gets ACKed and then
never returns a data byte, hitting the 500 ms timeout every time. Right
after that, cycle 1 loses the ACK for 0xf3 and cycle 3 loses the ACK for
0xf4.

On top of that, __psmouse_reconnect() currently ignores
psmouse_activate() failing and leaves the device in PSMOUSE_CMD_MODE
with timeout resync disabled, so the truncated 2-byte packet on the
first touch after cycle 3 shifts all subsequent packets off by one byte.

Vishnu, do you happen to know if JYT_NDT TrackPoints support
press-to-select at all?

Malte, could you please give the test patch at the bottom a spin on
7.3.9? It drops press-to-select on JYT_NDT and makes
__psmouse_reconnect() fail if psmouse_activate() fails. Let's try it
without psmouse_reset() first to see if stopping the 0xe2 0x2c command
is enough to eliminate the dropped ACKs. If it still fails, please
capture i8042.debug=1 again.

Thanks.

-- 
Dmitry

diff --git a/drivers/input/mouse/psmouse-base.c b/drivers/input/mouse/psmouse-base.c
--- a/drivers/input/mouse/psmouse-base.c
+++ b/drivers/input/mouse/psmouse-base.c
@@ -1703,8 +1703,10 @@ static int __psmouse_reconnect(struct serio *serio, bool fast_reconnect)
 	 * PS/2 devices having SMBus companions should stay disabled
 	 * on PS/2 side, in order to have SMBus part operable.
 	 */
-	if (!psmouse->protocol->smbus_companion)
-		psmouse_activate(psmouse);
+	if (!psmouse->protocol->smbus_companion && psmouse_activate(psmouse)) {
+		psmouse_set_state(psmouse, PSMOUSE_IGNORE);
+		goto out;
+	}
 
 	rc = 0;
 
diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
--- a/drivers/input/mouse/trackpoint.c
+++ b/drivers/input/mouse/trackpoint.c
@@ -211,7 +211,8 @@ static bool trackpoint_is_attr_available(struct psmouse *psmouse,
 
 	return tp->variant_id == TP_VARIANT_IBM ||
 		attr == &psmouse_attr_sensitivity.dattr.attr ||
-		attr == &psmouse_attr_press_to_select.dattr.attr;
+		(tp->variant_id != TP_VARIANT_JYT_NDT &&
+		 attr == &psmouse_attr_press_to_select.dattr.attr);
 }
 
 static umode_t trackpoint_is_attr_visible(struct kobject *kobj,
