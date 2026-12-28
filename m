Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798478415;
	b=GUwPn3tmWnaIpK0lb24R+MEq1birdcu+k//gFKUhol52mTJiYKPIportzqtEcEndIOKX
	 YYmHLoLJkzcAz7x0fJtstORcmBLfCtIxWc58H1LY81KVFY4L6OppeNlxGttXSqG8XmTDQ
	 OWvUq1vSrbf8k/L0vABiCgwPXrl5WONk8HgKao2yRvGewhlfbTx7yzW4utoxqNYtIFJzd
	 5QdHgJP1wbxQrJKeqCF7hR04jgJMw9+FoEQsLcOlQzpjzw1u0kfMpIQTABmXHC7QxUbz4
	 Gi2/fGIb3pefqafRJHzkmn+cwXPOWu1h/LViCRTmQVw/eiwxeuXz4/yOXlkqFStb6Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
	b=kCWuRfHa34+TecvlThUmKj1ejwYByhM+5elO+nUCLfDcB65APFHyULClzZynPrBiZjSu
	 Mb5jjsj84rUI38Hyig66bFZd/Af7kdX97epnnt6GeYrcKEfEUpYHL8saWM7xyof7aB5j0
	 L3GbfJJ8SGCTrcmCzNiM7rGqCfJ/PLCklGsqR5+tTcWl4lxqu5HhgQrieCpl2Acz78fjw
	 K6Naf+NBuFZDRA7bzy79bcu2Un6BK73eJM/A2MDNPmQDkkO2ABGMHxlpsR6snVOqb2Yu2
	 vMJZomv+G22CTJ6inPR9HH8mHWf3vCTkZVZ3W2wpLfhsk4VsxomBm1HYbS7x+6CD8BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+LNMcdf;
	arc=fail smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1687606A335
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 17:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1687606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+LNMcdf
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681edb86d64so3870194d50.3
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 09:20:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798478414; cv=none;
        d=google.com; s=arc-20260327;
        b=lu5GqYJhuujqrxVtB0IadXu1hMg6hhMOJVOTN3tnwiAOK6KIO9VO4aXlhfQ/xzouwa
         rCvJAFdEA1/qL+kUAkkIX5plpVSbJdoPlLilw/Rhl3Dyytp1hAxsTu8KvW7Wo1PqogFB
         uV0mRksWcCeZALPWP3aQmcRrls6+S0F7Dsg4H5SM3YJgI/EH05GKl0BJOV2DUg8mY8dO
         VsA3jo1tVIJ1baLScfiWbhVtI5o9ehMU2+yAUKVLIXNQtahTDvb1V43MUKsu8ZXh9slS
         E9ChE0GgX14kMsdTQIAMkQ11mMV2ynluGyywwEvy8NoGrhorQz9uwN5mcPUNE5izHF5r
         mOPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        fh=j6CdPW/y2RH4knGTyZsIJruEK3n9ArOEEhDFsh4a/4Q=;
        b=OTu/QQdqBZuHlAGeSLltfvYR4V1K2AfRqSNKSYbVrtHaPqHds47eNdA4GCuTWPj+2A
         LptwhaBMfCuWbawKCmg0IQQQNYKb1mURqOR4CB3KnHMbSfBZnC33WZEBbVPGafwOKBNM
         5rkv3jb28yX13ncTk/3e9fYrkuEMZZU7UA2x54xXZCDcfeRaHfPWBH7DAYTaYb9xalJz
         rsjpxvfSlX9nlEo+DOvBUihmDh2iN179OddO0WUJQxKoaQ3Xivp3X5it92gcTJeXltCx
         a7NDgJRzuCLqxJ8L3Qn6yNQthZTjL6hSP0naLa6MYolGIenGhljFRmX5edALSw8+/wLh
         AmiA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478414; x=1799083214; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        b=R+LNMcdfvVFiOHgLfpFONYsUWTXVmbdZuD0lvPo9jTY3hmiicQRCL/Bt+4PviJuDoS
         QUsqIIVtdi8lkUeMX8kAV7WHyhOq0XyDNAAOl2wth4wmwA1y21mrlYgDAwkGlfX/z+5y
         lGQeVhySj3sYgdI7+EqgPoyv1v2IAoH9YlFV4zRADmo/qQXy2EGl6ff3TOnvtx9mL7dC
         vi2cAa5QbDmwZeObaZWombJd63XnKHhJe93HY/j/YSFs7Eo0S2pNKFQOTB9llJ713TdF
         lLCp+SzZn7frDtoQi/gi8F566Y1Ca2JDoeFo7y/rl5hzCVVYg1O6m7qwgpEq8rQ0TL3Z
         OHyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478414; x=1799083214;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        b=HPQUTh5cL5iUee24wGKirXlY+zE4gLEt4tptgbOMEJd2vg0RUjlsUvHnNdfV8ASbG+
         H3lpdF3ShbQsqDEK8vQucuxR6IYYDDqnJ6qHw7Py6oSI8aEOHL7FRhwGpxO4/DjGSr6X
         pkAdm/TmNQmyBo7eMk8OBiXYDQipfSGtO++ndC0PAQeN+NcKW2OOp0YV5H8WxB3wMazd
         mOWeRHA7y/GPQAEV1Q8vHU0IdwA+wgNd9h1/KJCVYiIwLuidDVdMNy2y9H3o5wtYXZTb
         4WuJ9OTILhOckLfj1zCd5WWtIAydQHAD9YvqjNiGcS5b2RB0bZOroTcKcjqmVoxdsiPQ
         C8Pw==
X-Forwarded-Encrypted: i=1; AL+hErF+gYVMWSERA4InCh2GEQHpQU2AB+LekVlnQ914Q5+dm4tMmEj+PSLGG6tFzP5vd+iAbG3asAqtqJdz9A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqWcpwz2p7eO0YkTtoLrSFUOPM0Ykn3rrCbUBxYocD6zleLYFd
	pn1vByE45M3qb1ePVBE/nbRtEn6m5sRu8xPUZdw8tvUPIIZTVmJ38e+UVj2dAoYp9mkXd13sPff
	Pn4JmPAp7ahpIBSu5gGbLOwW5bC/KeH4=
X-Gm-Gg: AZFdTZcmp0+wZY4jODGuUTPM5x3eutXsgSfiRUsJhcOJ8k1KiRI2gISXIIQ9hO3zsub
	YF4b/AH1rZzPf8zH+7qXMpWCSJHMdVR+dgHT5p4iPSNGwqTZDn41Jt4mJvU9d2MVSKnaEFR3dm+
	/NxItsaJ0pkbMOhQ+p+Ql6ECb70XNow5+fRF1P/X7vQaZMD6ZmgJgtG+5RpbtMoTIhJC0/tK3sD
	8KEKIauZ+nn7NNPhuoi3T9pHoiwb4m/ElIlm4hW0XEbS2GJ449ZKCPZXnWnJd66Jl0mc4pfJR1e
	gVidFHsRhZpnVuHexSP5zWd8HzRQyAQKIv0bnQmOWZqHfsB82b/l3IVkbG2c4TtRPDIBxJ5rShP
	xk0hoz50l6QZn0w4DOfsJM48nvpAvyot89Gb6x0xHI3+qKvBMZRhZGYofUkOkKWJLlin6c08ZCX
	uwKlhp/NA05niP6u5zTgPIWuvxQQYcNAHUTnj7N1/7NjXrZnyOmsIwSu+vxlwLrQ==
X-Received: by 2002:a05:690e:1c1d:b0:680:380a:1125 with SMTP id
 956f58d0204a3-6820eb7da14mr6118173d50.90.1798478413756; Mon, 28 Dec 2026
 09:20:13 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5YiY5rez6YCG?= <liuchunni520@gmail.com>
Date: Tue, 29 Dec 2026 01:20:02 +0800
X-Gm-Features: Aa3M54pXCQukSofXYzgcuMfaeLThTGS3qeXPsl6EvQR6qT90xF2hdM76KHUeftk
Message-ID: <CA+9NNZoDbaLyoEsQRGiFOKkXV9wMcWFJuTZv8YFVhm+5xK2g3Q@mail.gmail.com>
Subject: [BUG] ath12k: WCN7850 5 GHz silently stops passing traffic while
 associated (TX stall) on 7.3.x
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org, jjohnson@kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

I am reporting a 5 GHz connectivity stall with WCN7850 (FastConnect
7800) on Linux 7.3.x. The link stays associated, but no traffic passes
until the radio is reset or the machine is rebooted. I believe this is
a kernel/ath12k regression because the firmware is unchanged.

Environment
-----------
- Distribution: Manjaro Linux 27.1 (rolling), distro kernel, no patches.
- Kernel with bug: 7.3.9-1-MANJARO (same behavior seen repeatedly on
7.3.9 and earlier 7.3.x kernels).
- Kernel currently testing: 7.4.0-1-MANJARO.
- Host: MSI MS-7E62 / AMD Ryzen 9 9950X, BIOS 1.A60, x86_64.
- Wi-Fi: 09:00.0 Network controller [0280]: Qualcomm Technologies, Inc
[17cb] NCM8x5/WCN785x Wi-Fi 7 [1107] rev 01; subsystem Foxconn [105b]
[e0f7]; driver ath12k_wifi7_pci (modules ath12k_wifi7, ath12k).
- Firmware: WLAN.HMT.1.1.c7-00108, fw_version 0x1103006c, built 2026-03-06.
  md5sums:
  1cacb8347a9275aa29f7cd92f1fea54c amss.bin.zst
  2e88663961a1def5865ae92b36bda976 board-2.bin.zst
  2ecd46cdee0ae8de657d900dd9824ad6 m3.bin.zst
- AP: Xiaomi_301; 5 GHz BSSID 14:90:7a:d7:fb:d8, channel 149 (5745
MHz), 80 MHz, EHT/802.11be, signal -67..-69 dBm. Another 5 GHz BSSID
is ...fb:d7 on 5180 MHz.
- Regulatory domain: country 00 (regdom unset). Power save is off. The
NetworkManager profile is restricted to band=a (5 GHz only).

Symptom
-------
After associating to 5 GHz, traffic works normally for roughly 15-30
minutes (I observed ~18 minutes), then all traffic stops in both
directions while "iw dev wlp9s0 link" still reports "Connected to
14:90:7a:d7:fb:d8" with a valid signal and bitrate. Pings to the
gateway get 100% loss; TCP connections stall and time out. There is no
deauthentication/disassociation from the AP and no ath12k error in
dmesg; the only deauth line is the local one when I manually
disconnect or reboot.

Timeline (local time, CST, kernel 7.3.9):
- 00:23:51 kernel: wlp9s0: associated (5 GHz BSSID ...fb:d8)
- ~00:41:30 onwards: all network requests time out (ping gateway
fails; application TCP connections time out / ECONNRESET)
- 00:42:32 kernel: wlp9s0: deauthenticating from 14:90:7a:d7:fb:d8 by
local choice (Reason: 3=DEAUTH_LEAVING) -- manual disconnect
- After reboot into 7.4.0: 5 GHz works again so far (~20 minutes at
time of writing).
I have seen the same stall after a cold boot that associates directly
to 5 GHz, and after switching from 2.4 GHz (band=bg) to 5 GHz.

dmesg | grep ath12k (7.4.0 boot; the 7.3.9 boot messages are identical
apart from timestamps):
ath12k_wifi7_pci 0000:09:00.0: BAR 0 [mem 0xdf400000-0xdf5fffff 64bit]: assigned
ath12k_wifi7_pci 0000:09:00.0: enabling device (0000 -> 0002)
ath12k_wifi7_pci 0000:09:00.0: Wi-Fi 7 Hardware name: wcn7850 hw2.0
ath12k_wifi7_pci 0000:09:00.0: MSI vectors: 16
ath12k_wifi7_pci 0000:09:00.0: qmi dma allocation failed (7274496 B
type 1), will try later with small size
ath12k_wifi7_pci 0000:09:00.0: chip_id 0x2 chip_family 0x4 board_id
0xff soc_id 0x40170200
ath12k_wifi7_pci 0000:09:00.0: fw_version 0x1103006c
fw_build_timestamp 2026-03-06 09:10 fw_build_id
QC_IMAGE_VERSION_STRING=WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
ath12k_wifi7_pci 0000:09:00.0 wlp9s0: renamed from wlan0

There are no further ath12k kernel messages during the stall.

Additional context
------------------
The symptoms match omarchy/omarchy#22484 (Surface Pro 11, same WCN7850
and same firmware WLAN.HMT.1.1.c7-00108, kernels 7.3.6-47/48), where
wpa_supplicant emitted STATION_LOW_ACK while beacons still arrived,
and teardown logged "ath12k_wifi7_pci ...: failed to flush transmit
queue, data pkts pending 51". I could not capture wpa_supplicant debug
logs on this machine yet; normal logs only show the local deauth.
Separately, a 5 GHz scan sometimes fails right after changing band
(NetworkManager reports "network could not be found") and succeeds on
rescan.

Could you advise whether this is a known regression and whether there
is a patch to test? I can collect more data (wpa_supplicant debug,
station dump, debugfs) or test patches on 7.4.0/7.3.9.

Thanks,
Liu Chunni
liuchunni520@gmail.com
