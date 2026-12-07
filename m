Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638774;
	b=fkQMt+A49rFHEF4hHAmYNq07SsGJBHxWD7/6IcTCUDKMrR4zsdNWXNW8XSCpP4a0L3sN
	 T58mGeNx/iA+nezyp4AR+2573nPz6z0/MNKCi+svVmjcQuN1uw0YMX+XxTE4ClX9AGEq+
	 1lK7herMjTLavkJDwGjf3yGTYNJhahr+gHmKv8AbUjByBPK1R7oqNt/P1uE6H+Fb0QKeu
	 ayl1oiYovzRZJ9AhVkbrRrVveYspxER983hOPzP5AmWUVTRpi1v3LwSN66hHtzn8u4uO8
	 mbyISLKhQiKTzpYgJwtij1D4OBYryayvLbzmRmuo7i+Abxwl21AuxKz7FyNI+0n2wfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
	b=GV6WGdn45O7YB5rE6J5J6pUJUHyo/CZ70lRQ0ESJ+LFPK+ZLALbsx8HUBHMJYXOCxUyt
	 IM8amIcq1lM5014rv6zmQkSPbanHzJ0VnaxSOyn1VoBY0DoxbbrGYqvtbVY2hw9LKKtkU
	 TL3uniOzKne8lWCBEXs050GPRhLQYmnMGE3UyRbabD5jug9qswA2QEjoF9pOFV1c8N1SF
	 +xVcLILOCgyAN7h5TCvpxofMSoIY76rlE+h9iPcv2jcAe7J1RpxStC0n1SvCs/En+i2Ec
	 asQA+gqbvyMZkHML/vCgTyVH+3/Yy8Yx2N67AYH4/Y0Rb4bnvl7np8PLGRE0lU4IWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yZMkL8/T";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB7A606A31F
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 10:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZMkL8/T
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33c10faf6easo436892eec.0
        for <regressions@lists.linux.dev>; Mon, 07 Dec 2026 02:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638773; x=1797243573; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
        b=yZMkL8/Tha1c3hC88VWhNs9InbW7X3ICpSbwhtex66lDs0TOyqnfx7Zfd2H167eM9K
         MwrwHlVAC2qNtGSgupUH2u5cWuwtgEd/haTNMKTa0Y1RNFXd5xLnSU5ndRedBMFSKbjw
         DAFrMdazX0AINcynsiWBmK+n8Usa19stB44R6DUw9c1X//ih5e9f0HT2AgQAirkR7AyQ
         p20IFy8sYkHB5voaTbH8qHkpIP5w6t+wfOu2uYSu7gzcFUYtRK1YE0Md+o7w/g6zWTud
         6FRoH4a3YtCZIbO6W/c+iX+aFJgmYlx+sm0F0r8PWiOezSE31eH7a/3BHtwWit/AUSOJ
         Dasw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638773; x=1797243573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
        b=bLtd5TCc08OAVJHLg5GfiCcmemgDwJE8gtPA3Y5XUQr4Ns7JDPvr4GRU/oLHcg9E2g
         YjrFCMW6V1JXfuH10DFDLtcFFFK3muptgn/z/IcE6FKC8axgHPYWZBNox2wxq/nEAtj3
         8Hgt37iNuk+Rm1VxrXbyA9pJtF9BeGFv/P09hSKcxOmGqmaXiw/RJQWOA55er+1SNYIt
         ANLmO+1cUTAD+7tiMCCdqEDPZpvrPTLxG3WFNTbj2ijC6/0/IPm5yNUdP6Jdk/IXGpqv
         FTvdlAgBi0aUs8n5SvcUFZP1oKrWFTKqvSP9Ii3oHEbglhEnmrw4YsHj+SjzUD3qj2SI
         HQ+Q==
X-Forwarded-Encrypted: i=1; AL+hErHYhvs/O1VF+wAcSQqm3SHtyffvOJV2qgnWqjzLrY1KzvnNUhK/ycDN5f8QmOSHZ1pFg8hRbLSfc2JzJw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/VARtOHzuKAxPYTeltQkSmSGc7bGdtefVQnm+lrlXR0/0qQZAS
	i6ylq4sjByRCBFShsYluPbFBC6fxHDJhF5zQf6q95P//fisEhE3HjdJFN4wQd+2lcNw=
X-Gm-Gg: AZFdTZfFMfe402n4NzZSa7ni072WAu+MMadPpwDt2VPC+C7pp7Cqs6UMPohry0X621N
	PkQ8VEu0qCLh3Rk0fQ4G8Jc0N0XQ/UYhmktwek3X0d/HV3MT0nmSOlHqrlfF0IFXM1cRRgQJ1Bt
	c0nEVDdPEIDTZTLrbR6lpRC/1YaHXpOpB7/PpY1vfXSV7UDptB3jwqB1TcVri96/XDZGuKVYe8f
	eLXdNMQWLa/xdFcuuvDQdk+ItDxTtIstuIUj6hzfqirXx6JSW0Kfl1YgU6CFzh0stGQ7sLgzhab
	jChdRjq8cQK6yjzh/IQJDZ3Zr36UgX3SF7pw/Sum797/855ef99MlJmA27z19kEpZUC0DfxfLvQ
	PywsvgpYKOgjUk+0FWQddkGfupjGktLAbxJzkEOBtrRdAUYCWIJaLHth7MKFLLR2Q6J7IHjFUHQ
	3IEmXPb23QlZPNTwlQFm/nuFiTTZiYt4f7GwsDwrMVa5Up3wgUpLbw2ZPQ5MHEwWhD0t9KW297U
	rjtMQMUpfc9AFMQPtL0bOZr7YV/OLPO7IhEx6iSBgjRaMLqc4kIu3GbEg25Ph0ZXyBrQFHIs7Hz
	0rJ5oPnwCiATx2ChhjD/DV6OMPEeSmC87EGuDOeqAeQ3fgQ0IZs9vTxcoTeo+0OttlPBLrxSWGw
	/O7jejjmzVt+e+G1wryeeH21NFCFNLOhhL+VQf+33+/2ZAu+vuK3Rx5yBdEKw0XstTX/3RzmRhP
	DIUpFTsIjaDHvZ93s3njD+gY5HA++G66/08VGqwIOtwpciy5FkVuOGqcEBJNVD+8fAg8qNNgBZO
	fGY0GiVYf8w68XXaqDXvFLk
X-Received: by 2002:a05:7300:4718:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-38760710baamr11040160eec.2.1796638772691;
        Mon, 07 Dec 2026 02:19:32 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1440:6287:3548:2f5:38c6:3cfb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39615587eec.15.2026.12.07.02.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:19:32 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: ukw2d <kromerx@gmail.com>,
	=?UTF-8?q?Tales=20A=2E=20Mendon=C3=A7a?= <talesam@gmail.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
	jani.nikula@intel.com,
	julia.filipchuk@intel.com,
	stuart.summers@intel.com,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
Date: Mon,  7 Dec 2026 15:49:20 +0530
Message-ID: <20261207101920.1266774-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
References: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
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

Hi Vlad,

That variant is already posted as a follow-up to d5b0bf3f37f1:

https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/

It adds XE_BO_FLAG_FORCE_WC next to NEEDS_UC for the workaround buffers,
so the CPU mapping is write-combined while the GGTT side stays uncached.
On Tales's 7d51 it took resume from 2.43-2.97 s to 0.39-0.40 s, and he
gave it his Reviewed-by and Tested-by. No maintainer has replied yet and
Intel CI has not run on it.

It applies to 7.3.y (I carry it on 7.3.5). If it brings your resume back
to ~0.3 s, a Tested-by on that thread would help.

#regzbot monitor: https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/
#regzbot fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side

Thanks,
Navon
