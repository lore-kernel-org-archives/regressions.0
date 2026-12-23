Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798021796;
	b=C6z92AESASehWF5ao8PnrwcrasAJWqCRvKhDAOQ109Tj8PuwfV5hCb4mdiLzVsM5WnPa
	 2+XnNn+bOkoZSpgRugv2Eo0PWjX22bFlgeJXDchvGRJzYYCYodPdnENeYbEXYlAazlTLi
	 TqX4iruW4cQbOEHTfuVyO12C2qk96K0OtMd9iiE3Z3BvmeXxu46WaIuqyIr0Q/urKSGah
	 pWjG+Z7pTBQDP5bzqIYke0dT6trkQcCME71/yi9BBz/gnbALp5w4AyICP41wtr27yI10T
	 OserdRPJcUXFECmxdKmaYDfBdTTPaA0+/agwUE+jMQphbCV5ku+Bst0ZaMC30/qgUbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cdHwY0kawRBvGDjq0D1IYeMnM5+b7bpKJcGyfMFWSA4=;
	b=uZKkgzTquIZeUB6lCz2wfe6Vh8aQp9VFBeOJa9QfeYAaspb6dvtRVXHuVEcD7lvh/AzL
	 frVsdmiM2vPVAxR/kQ7R4s33wq2P6S1yIeDjC/l2A29rLN7UXQwM+pEweqEr1XfDh8kLG
	 1Getx5oNquVVgq/GrG/jgAhIZmv4VFkznHFVED9C7kWRoULTlpWU5w+kVe/Dmox7WOUtZ
	 Yd+2qT7s+9c68iJprbCbug5I1OcFDLrkKEJM7l4izsmZ/wux+FnDvIVijgXKaUtLb0svF
	 tEnyy8/7X0fZn/h81xKsOaymDyUyRtOXFgb9dew9LQSEhba1N7Agv9gHvo2BLBLTb7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9ctRGNv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDEC606A33E
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 10:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDEC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9ctRGNv
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so1379895a12.0
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 02:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798021794; cv=none;
        d=google.com; s=arc-20260327;
        b=PZKgclq4gG5vzqQ4ZfnjMdrUmoUTVTdebGliOe8mXMmn+jWSEvFulFaxkXc7abWmlT
         gnhd8WQXEktpZQG44HUYjsm1UfX7FVB9+zA07q4znylJUkUYOfOoLtRfGXAAQZSwyzNd
         YqdsBM/h8yozbyPa9Lp4WEeQIhSZVF+O/9Yy2kpiH22HGgGRppOCzXlxtQnu9l4873eR
         0zqlsnCGV30IHlLvzdHTSGfwpm8XZnQNdz2w537wh9JzKoQsndkbErg/YWccGWEcd0F9
         pTdLgDpfmNSmA3GY+A5ZNo0Bw1QWkKWRbG3+YL1XQnG4Vw1cfVNx4Du94zB8Uf1PwKRF
         LPDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cdHwY0kawRBvGDjq0D1IYeMnM5+b7bpKJcGyfMFWSA4=;
        fh=EcM07FRXasmZpOcj2PsczHI7wayLKhu2fJWS52kN790=;
        b=C+SmTIVizv4Sc8jOdcK1s44r6JDywMeG+1gxCVbfeJ2knwLM8gallOb/yO/NVgWyBJ
         mkzSYl8BTSX+63x261E/ZcvP3N2ZA8X5GACCzM71oubQMTuqUEcbyAVdwjOItkgscyO0
         Nsc1lTbZlvR8U7VV7EwOg1jYaEbOzA1vCUeotBS/xjASSjT2TpHszWCeoMCNyYC6cK5w
         kDBFLPD+MORVjqjjHuIO4nsifh1TqJGGiPrcKq069x8ou5tvt7o5M9KSgamPtvbKsKBK
         3FN3pX7Ep4Ci5gqqizLjEo+D6VI6WotHjtmZpP25nB5QdiKrk3HYMKKpeEO6MBDnCrTq
         JVKg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021794; x=1798626594; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cdHwY0kawRBvGDjq0D1IYeMnM5+b7bpKJcGyfMFWSA4=;
        b=w9ctRGNvrdaSHIszgFm/vgim4kEyJFpdic0FFsO/ddQ9J9sJ+FioreymnOMbGcoz2P
         2yfl02Pa3fkiKJ0NqZjfaom2OFVl7PvjTj2mXA4ccTJdEJpTVp7XYcAwYEVTPpMrg5Zs
         3owiMEVnJsDEZYQuOwbml5SafOmRq9QvoT9BMDEZsACIMknh5kazbEZx5jqoGmMtXQUX
         R4psuY4VDD3Y0XTyPAqpLcqn5x4Y079LmK1RnTtJOy6z8h3kFRL6Jy05p5DXgp3hyGW4
         XQbt+do6NTaQUEHJj9Ib5kXhHXJlgzMY0fGAnCtZQgWsZVxH8Z8nocWFF/X+JCGGcowo
         bWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021794; x=1798626594;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdHwY0kawRBvGDjq0D1IYeMnM5+b7bpKJcGyfMFWSA4=;
        b=jygFYCH4MjS+Lmk3i5jphEnLWQqNSQHTdnJ/3WWnf+qglgfBTxLl+Y/Pmemikyrq6B
         UisAzyY40/tYefjCIUiYn2RfDQnm2cOjeBTpaK1nqrru0qo8uqZAl/RsGTh32rGSRc7o
         SSJMtxiQH/Ao+8a+znLLcI16Aw/NkN7J2NDTy08kztMDpViwJtXwOYUjRrhDrBcZHzlR
         U6RUsJs6tIPuVtfiRGvY3UhH3zswgH6iiD1Xg8dYeSPQrdikLg05HM5oCgn7osLst9R0
         Wz3dKYB4weXBmffKg0xbFJaOmaEgXzIAqocEeFNC5Eed6OL3mfYTmE7zKO6C0bd6sLqu
         ezKA==
X-Forwarded-Encrypted: i=1; AL+hErFpU4nvVK6ZPqlIzuHvhDlKsKuHuwBSFghZTM4IoqUH6qNjCiZ4ytXMUBf1x0g4RQW6AJLWNvudrj+fuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF5Ys9p3XLQqOpuVf5/UkmbjWT/mlwv2jMK/9TQzkcK5+aZhmGo
	Y1JgVdqFjq+hKKd5QChuPSM7JogEeuiHwd3ENoCKT8PjJh7iXYc94BA1ddGLp+8wHEVtDHjCxVh
	PBvK9xKAJbwBj8jCA+b6yOhUfD+Yt3o8=
X-Gm-Gg: AZFdTZe1hHrgIEfLFOiovivNogq1JXzXgPdMvyPU40WSqQo9+/nbOjlFwaqw3EBY327
	LnV+eboxB0AfePf5ha6YXaFliChu6+L3AYN3Zs8na6f7KITUsTLFZ+ck4kTJOGWOAjdPVsF81So
	jnHwiIOKMRMyXSclXy5pPCFt4YkwULsGBdryWX6jbZ99LY0XfFnoPKe3gY/VqgvHX4x9EY5wh1a
	yPcl7r39ULs62/CLnYcLwNl59RVXLINLFS/irqHR8mMvFweYojBkeII0PulCTbZuUGL/KKp0BQk
	kN02VRbYzmPIitDixIgnl0SmBxPYMvtcmVVIjcSBKJn67I6y+ql508DFNT1wahXLkZjK631r+Nn
	CyYNXrtMSe+j0De4hT9nNoqZ7mYQ30FE8YHRTTjqZEzW3eM45KRaHls8S3QBz03AidsfpNhbK45
	3qRC4h7GSG0RhGH4sFEg==
X-Received: by 2002:a05:6402:50d:b0:6d2:1483:f333 with SMTP id
 4fb4d7f45d1cf-6d265391632mr2901948a12.14.1798021793961; Wed, 23 Dec 2026
 02:29:53 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CADP5X9+SK=hJjUiV3yyRqpHqRT1GKPpGC2BBRGO+Hs+rULD0eQ@mail.gmail.com>
 <b5513920-cda5-4b8b-998f-a35bbd750ec3@leemhuis.info> <CADP5X9JUzpAN3BCJ5z_EpCH6XBgmVoxv0M4VMxXOE1cNLZ+9jA@mail.gmail.com>
 <4a1cfffe-5646-4abe-a685-f74582289fe8@leemhuis.info> <CADP5X9KtTC+xerXub5Re74Z=wmSYmNWAFqwBhpw0syd+=zrP9w@mail.gmail.com>
In-Reply-To: <CADP5X9KtTC+xerXub5Re74Z=wmSYmNWAFqwBhpw0syd+=zrP9w@mail.gmail.com>
From: Domenico Suppa <domenicosuppa@gmail.com>
Date: Wed, 23 Dec 2026 11:28:43 +0100
X-Gm-Features: Aa3M54pWHGMz_A4q3yEE_aXGRw3YKRGon-U13O7fFT_V3YAGL8K7aWz0p8KBYHo
Message-ID: <CADP5X9+EtQ4HBasKGU9Kf6Qd5WuqfCTYXULVwDNEE-_T5zWWwQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_Regression=3A_Bluetooth_Intel_=28btintel=2Fbtusb=29_brok?=
	=?UTF-8?Q?en_on_6=2E18=2E69_=E2=80=94_hci0_UP_but_no_MGMT=2C_bluetoothctl_list_emp?=
	=?UTF-8?Q?ty_=28multiple_machines=29?=
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: stable@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten,

confirmed: the Bluetooth issue was definitively resolved in 6.18.70.
Thanks for the feedback =E2=80=94 I'll make sure to send a follow-up to sel=
f
in the future.

Feel free to close this thread.

Ciao,
Domenico
>
> Il mar 22 dic 2026, 10:22 Thorsten Leemhuis <regressions@leemhuis.info> h=
a scritto:
>>
>> On 22.12.26 10:17, Domenico Suppa wrote:
>> > Thank you. It now (ver. 6.18.70) works fine.
>>
>> k, great; next time you report a bug please write a follow-up (e.g. a
>> reply to self) right when things are starting to work again.
>>
>> Ciao, Thorsten
>>
>> > Il mar 22 dic 2026, 10:14 Thorsten Leemhuis <regressions@leemhuis.info
>> > <mailto:regressions@leemhuis.info>> ha scritto:
>> >
>> >     Hi!
>> >
>> >     On 20.12.26 19:39, Domenico Suppa wrote:
>> >     >
>> >     > I'm reporting a Bluetooth regression between 6.18.68 and 6.18.69=
 that
>> >     > affects multiple machines, not just a single model.
>> >     >
>> >     > On all affected systems, the Intel integrated Bluetooth adapter
>> >     > (btintel/btusb path) stops working after upgrading from 6.18.68 =
to
>> >     > 6.18.69. A USB Bluetooth dongle works fine on the same 6.18.69 k=
ernel,
>> >     > so the issue is specific to the Intel integrated path.
>> >     >
>> >     > Affected systems (Intel Bluetooth, btintel/btusb): Lenovo ThinkP=
ad 11e
>> >     > Yoga Gen 6 (20SES06500), Intel Wireless-AC 9260 (USB ID 8087:002=
5),
>> >     > Slackware64 15.0. Other Intel Bluetooth machines are affected as=
 well.
>> >
>> >     Thx for the report. I'm not aware of problems that were introduced=
 in
>> >     that range, but that doesn't have to mean anything, because it's h=
ard to
>> >     keep an overview of all the regressions.
>> >
>> >     Anyway: nobody yet came around with an idea what's wrong, so unles=
s that
>> >     changes, please:
>> >
>> >     - recheck the latest 6.18.y release
>> >     - check if 7.4 is affected as well
>> >     - bisect as described in
>> >     https://docs.kernel.org/admin-guide/verify-bugs-and-bisect-
>> >     regressions.html <https://docs.kernel.org/admin-guide/verify-bugs-
>> >     and-bisect-regressions.html>
>> >
>> >     Ciao, Thorsten
>> >
>> >     > Symptoms on 6.18.69 (reproduced on all affected machines):
>> >     > - hciconfig shows hci0 UP RUNNING, but "Can't read local name on=
 hci0:
>> >     >   Connection timed out (110)"
>> >     > - bluetoothctl list is empty
>> >     > - bluetoothctl show: "No default controller available"
>> >     > - dmesg shows firmware loaded successfully (e.g. intel/
>> >     ibt-18-16-1.sfi,
>> >     >   "Firmware revision 0.1 build 201 week 12 2024") but the line
>> >     >   "Bluetooth: MGMT ver 1.23" that appears on 6.18.68 is MISSING
>> >     >
>> >     > On 6.18.68, the same hardware shows:
>> >     > - hciconfig: UP RUNNING PSCAN
>> >     > - bluetoothctl list: Controller <BD_ADDR> [default]
>> >     > - dmesg: "Bluetooth: MGMT ver 1.23" present
>> >     > - Bluetooth mouse/peripherals work
>> >     >
>> >     > The rfkill state is identical on both kernels (tpacpi_bluetooth_=
sw
>> >     > Hard blocked: yes, hci0 Hard blocked: no) =E2=80=94 this is norm=
al for the
>> >     > ThinkPad model per ArchWiki and not the cause.
>> >     >
>> >     > Full diagnostic reports for both kernels are attached
>> >     > (bt_diag_6.18.68.txt and bt_diag_6.18.69.txt), collected on the
>> >     > ThinkPad 11e Yoga Gen 6.
>> >     >
>> >     > The key difference appears to be the missing MGMT initialization=
 on
>> >     > 6.18.69, suggesting the controller is loaded but not registered =
with
>> >     > the management interface. Since this affects multiple Intel Blue=
tooth
>> >     > machines, it looks like a regression in the btintel/btusb path r=
ather
>> >     > than a platform-specific issue.
>> >     >
>> >     > Please let me know if you need additional information or tests.
>> >     >
>> >     > Regards,
>> >     > Domenico
>> >
>>
