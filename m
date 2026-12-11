Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002936;
	b=SubY+VRtfqOXGx0gzJf3HtMQz443zQIf1FWn7jnUwAlPTWxY7107/7wUmR55UTn36hB9
	 v7goWXwns6An7qnlQ+8Ljn6xUnofq0yUTNlUcVq+Wy0pCOT1iSa5VWTJrU5z9YQ2CSncj
	 UqdP8qxDe2Cs5OxDBBb6U3KRrr5cZqZufBE4xRDf+cppw33p2iz2hoUZaYBu/+EkbPrpL
	 5QA5//9PmjnUr4RJJBfb/Lf235kUYAOxWvdk8mfw09nhELKhPujv9yXEa7OKJl2EKQueU
	 MkpDIxmTvrWuYq/7hXTpNhiArQU33RVJGnTIZ75YCynq2cp9HuVqRnRM2tXmv28LDuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
	b=nhg3QK6y4Fbk45eFR4xi0jx8/AsZD9BTaMhO/lY/+jkTn6JOj78/EMjN8a2GzhzRHaWU
	 0nKSXDXuwNGUs/QCi1wr62rcz840TYP40CyKDqgQAYfkb+EVRyENG4XcqSu1dmmTDz2le
	 J8LM9vzdQA02D0UmMOUMN7hqIfOqICkncui6+7wynIeMP7J/B9fa7iz7JlMjo4KPhO625
	 BTmIyAN+O4LbSmt1NQksVeLax9+zDEscDUNT7cp8oWSh6xHzTsj5jB9pyYZd+Sm07HVTU
	 jqow1alIUxCuUo+6G2/vsM/y49Mtg890IlvzfwIld20zKRsHVIcqClsd70OqqSprtYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z57LpXWH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A7B606A31A
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z57LpXWH
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b2d14968c9so9447257b3.0
        for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002935; cv=none;
        d=google.com; s=arc-20260327;
        b=U0MZnq3yD9yadPJa3ngFtLyzGbAyGPeuRWRASmqnLH7DVDboWeRShH8jxHPxfAfVxm
         dDwFl8cxmDi6m5+xkjYawCcuExK1iatA+QBlcFCQMX1YmcUvA8V7F/7V1XgniUAKmds5
         4LpMetjyYhoLvaRCfkNdi+jCcXyfS/dVmh4klmikOuH4tXbRc6K0MUyL9i9SMlepbbuS
         See9Nqs4gbShvWkD9gVgLzAYLNJjXM1KEaoCvXh4dxBOZSYUADexGK9UYLyO16bI271O
         ThJcCf4btjPDCG+T47dJWfuB3WoJ+3oC+qtI4fEpdHrncccFys1SDSshGO5ZBgwMYHGj
         4JOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        fh=RI+3WD0aoSSh0IsplDTu1/IBvH4nUHJ/aL+yxqLTqQI=;
        b=m+AcBs3623/bNzHZQGyaRCcizRq08FEpXw435FF7jU9u/tFdFS0rB6QfW0GRvzgzjh
         Sp0NhruUdzfY63pqIReRI+XKDWS1Kn5M5ri1dhPddTHHoMirUeDH2FPXg9Z32g9aTDLp
         6b2sNusCqm5mi/WLSzdUCWGi89ndETj01v3HiRxoLfJX6R1h1djldA/NcOhfCZ/fvbNv
         fUvXnyBD6uScYLwy+rgYbSbsPMH+vxrWAJLA2T7lSezWDCS/v+5Py9MUaO2dXuHMjgD0
         IQpSF2BQkNA26dbfFpXynrD6z1/I+S42b+i89QbDn+0CaGn/orRv7ffpFtV0q27EMvXg
         Lt8Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002935; x=1797607735; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        b=z57LpXWHaCGKrlCrDqgQuBtjZznOVGSDg/mjx/iGRLC8RzO6rLWZbX5R/oD7rTcDQv
         b9+HBmbc4J1yOoGFzHyrxAKsHZvb0krxo5B2Kpvcuhv38mG8UMlO1BuMa4I0uzdrbJDr
         R5xyZp+du8anYkL3bwthEKE9AgXTNcgDpbg0O/Ue00ZxiYxmE40XUVRZaufKVofgs4Fu
         59ZkDR2rjSh533RDdl0lS49r7PH/UNAib8bLF0rdmDTecFSrBXXF10XUr3gsJFLP9Rd+
         XxUz7pOpwyM2Gjo91lY9k5fhs7LYPmxTpSPEqv7wjUFLtQ2n36HcwTF/ai3CH7FjPPmO
         DbUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002935; x=1797607735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cY04x37eU1GiyZa2HoW1lK0BBnr14Y2EWQMV2+v9M2U=;
        b=OeuGMW2ypN7owyETb3/QONJijqk4XU+1lglnmln6Ug3MXduaHL0JnPQL3QsoKKKZfa
         p2OEb0d+9Q7tQCZAj1+68FOr5jDUWIsEq30CbnKqdN/LWqn1ma9JmDkiB0T3SmHvdFWp
         A64+IRz6MXSKnR705MkBV9YCVjmGNIcY6AIWUmBtVPsK+/XBN89d8uKttbkPyqjxOKii
         lViWzQq2jSLjTuc5IiDMup9DXUbA8np+XA3QukC6MBg57HLuL2AnT+7ATrhDoe8s+Sot
         2Uc7ae42naxXA8qgs2N3mS3wKuWu2vtZDth1pz3TEfSwt1+JEfOgF1lDGD3GpCWOjX0O
         XHvA==
X-Forwarded-Encrypted: i=1; AL+hErFk+vXeegwrko7z5euixMYM4HKM94PiRPBCCtEpDgrlvS73JBruVJxIjDw4otHPN8OKJ321KaZkEc9HVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uErRFd8ABvWrdEA3bV3kr0R1tV/ZRqPZfZE0yP1Qd4WaM5jRJRe
	G8ajCamGBBtMmMU2ui9dyCPmcJ6yYO7J05C2qbsBmcztnvcoqWbifeMC3Ynsl+g7TYcSeagMKhb
	y/X9R3faDBF3MmN6o4zpk9N7cdAGPTMk=
X-Gm-Gg: AZFdTZfwvyC2ga+ZzL55QZ+e1+Bv7O4jQKJCHFjF1ngSuapH+JoMzOGZkx9cF7mpKl9
	95y+WI2uxssY54g5KaYApsB7U/oV6aBVdmVSXqNjZeb4BddQOb4QCZKVGxvQZYK1REmI5s4Dx/G
	hf7upigup2l696PjgouoW0GpLKiikvLVP+EjAl3JxLprsT5DvB5iVSpE3XK2o0ehvDN83eOChZU
	tGNerFOOr4A0qXPIWsG7AbBFISiuKIB7q66Akxp8BN+c7OlmEwwjJTZG5DI/OkW2Ds9Mx2iPFjt
	a4yRfQv1jrNIdzfj75Ct0Pe0NHzF0WCmWUbxN2QdjOabRA7OTdByavLc3of3x2FEvynQ1MtLfO5
	Pz2XQQ9I3k1+W2SLbchDBWtF9adIJSbAJifGjCsSRcZOfs3dR6XMzmrkl8vA5UkH4ZDQa/gOqVC
	ilxkbEyreQXLe8hl5HuG/DKmvyl+Bt3sWxF4tZqtiqO8XmURMHm3tQcEHI
X-Received: by 2002:a05:690c:f89:b0:8b4:e10f:bef6 with SMTP id
 00721157ae682-8b75eafed47mr15106117b3.43.1797002935076; Fri, 11 Dec 2026
 07:28:55 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com> <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
In-Reply-To: <20261210-fix_hfp-v1-2-b1abf827d314@oss.qualcomm.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 10:28:43 -0500
X-Gm-Features: Aa3M54rvTE2vF66nsJd2Lh1WUM5rLC1ggfqsLYCydLoa68m774uD8ffunNlL5ws
Message-ID: <CABBYNZ+m3aWD3-XALg_XJt+zHF4symOyUXTvZ6T_2Z1gPVi9Ug@mail.gmail.com>
Subject: Re: [PATCH 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path
 for Intel controllers
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Zijun Hu <zijun_hu@icloud.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>, 
	Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>, Marton Toth <marton@martontoth.dev>, 
	Jens <kessmeier@t-online.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zihun,

On Fri, Dec 11, 2026 at 12:31=E2=80=AFAM Zijun Hu <zijun.hu@oss.qualcomm.co=
m> wrote:
>
> Broken HFP over HCI data path is reported for the Intel btusb
> controllers with the VID:PID below:
>
>   8087:0aa7
>   8087:0a2b
>
> Core spec requires [Input|Output]_Transport_Unit_Size of
> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> but these controllers reject 0 with "Invalid HCI Command Parameters".
>
> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for all Intel
> btusb controllers, to avoid the same issue on other Intel btusb
> controllers.
>
> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Si=
ze for HCI data path")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: Kiran K <kiran.k@intel.com>
> Reported-by: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
> Closes: https://lore.kernel.org/all/2026120426-presume-haven-a398@gregkh/
> Reported-by: Marton Toth <marton@martontoth.dev>
> Closes: https://lore.kernel.org/all/1796755965.e9e408db17dc@martontoth.de=
v/
> Reported-by: Jens <kessmeier@t-online.de>
> Closes: https://lore.kernel.org/all/8ae088be-b298-4f6a-8919-ccf81ffe06aa@=
t-online.de/
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
>  drivers/bluetooth/btusb_main.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index c18844e3c5ab..0e4c42904f88 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -4615,16 +4615,18 @@ static int btusb_probe(struct usb_interface *intf=
,
>                 err =3D btintel_configure_setup(hdev, btusb_driver.name);
>                 if (err)
>                         goto err_kill_tx_urbs;
>
>                 /* Transport specific configuration */
>                 hdev->send =3D btusb_send_frame_intel;
>                 hdev->reset =3D btusb_intel_reset;
>
> +               hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_S=
IZE);

I don't think we need to set this for all Intel controllers, only for
the EOL ones which will never be fixed (if they not fixed already).

>                 if (id->driver_info & BTUSB_INTEL_NO_WBS_SUPPORT)
>                         btintel_set_flag(hdev, INTEL_ROM_LEGACY_NO_WBS_SU=
PPORT);
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_INITIAL_NCMD)
>                         btintel_set_flag(hdev, INTEL_BROKEN_INITIAL_NCMD)=
;
>
>                 if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
>                         btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED)=
;
>
> --
> 2.34.1
>


--=20
Luiz Augusto von Dentz
