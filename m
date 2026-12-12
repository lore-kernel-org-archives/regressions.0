Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108802;
	b=L4wrdyw73MWCu7/bif3hqjrxFPbFCIc2mhXDF1jidlrS9DDfNUSGZbxkIKc7XhICLxgD
	 dFZkRjf+bnKVlFJIlkaaaK67mzzSZW85Pm3exx+NZKrtqzu1QdxPgeuHZyT8vZhx8IRLo
	 vBL7YDIQCIhfSRZnMqOcjyAwdl9DB+Z3U2PhIbdZWz+MU9+atOZp6tsV2OIZWR8INFjOP
	 LqBgJL2TFHsfLXd5idcZ5gxj9purXhtGE4GjfbTx7sdlf+5CC1RBAhZ+hPWKgaQNA2mho
	 qP3fksOB2Jg9U1gGxZ9nlt88PyQaizCM+PVAGiwLm5NCa00yCP+9DL6DK2DB+I0IrKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U0Cos6mVEkMgB2t7ZifO+AVsShXcJ2a8eBolf3+TWLI=;
	b=NLbOe4XBKr+1Q2p5b0ymSJJbZwS4WZRaZ6moleAUNCNNQjHHTRuM35HeD9MTa+ZQJi0J
	 eWSceDxUb/2eWvlrdV7wxKP75fuHuGTj+d8uFRuHBwwuLz0GcZgCEmje2FJHvVaFMHUhn
	 46AT0lADvLx2+3li87SNz1SReY9SnHp+HCjoTk32YVLPZZQ++j9cSPjoUa9HP4ZNFqAdf
	 FolUy0Vg8LfmE0+FX7OTl3qgPbnm2Bp4ujb3BG8XkZAmmUEKgTOtQTEuFCUL45yFRJNJc
	 Rgwlc9ptuSlFzgb88RPMr7HBhZk2rOzeFrGdKvM5bOm9GXyfRtm6XcLmQDrAUnNCiCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoOV8gXH;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E355606A325
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 20:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E355606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoOV8gXH
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94a7abed56aso243906685a.2
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 12:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108801; x=1797713601; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0Cos6mVEkMgB2t7ZifO+AVsShXcJ2a8eBolf3+TWLI=;
        b=zoOV8gXHz3ZY098ISv976ZMzRR3qQyB5AybcR5cb96dLzPhMgqaGkWRM/yKTgJyxWq
         7ct2jPpXsYL+zd57vg9+YxjpbGfyjdk+wRbjE+8HqjIZKiy2SealZzficE7yPJb70tzI
         15s5DsccgiJ8wmMS1bX3nM2eAGqnUknB1DZ0pCFpRx+4sZgWvoQ5Rj02CzvNCO53XnmI
         5XNpDDOoalBrEgBvojebIG7JIMTmHDubKO02cVvbQSCHxq72O1LXopwNdvQ4WcYvFeUI
         MVGx4HL4ZQ5wa0EDJxYvxzgrfgtwI8Mi1OLvqtcpVrS+UVXE/0LVhoBqqZQZfweHxMU9
         8GXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108801; x=1797713601;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0Cos6mVEkMgB2t7ZifO+AVsShXcJ2a8eBolf3+TWLI=;
        b=IOTWAyn4x4pw8SPmqWr5L2B/MwvmdbAylfJx4DVfjq9dYg95H5OGd54QX0f/iWxiJG
         5raBtvKlf724zOmTh5YXjOBnPa9v7Y2HkPTeBjXU+r6bplvzlBrFEuGSwBKhAwnQRxXZ
         Y1IZtk/+G0IprqO7F9x5/+5njFv9iG3djPHyqq24RwkD60B5XNnmy15+pxnpLT/mQE9a
         c00cVeNU1kE0ICp9tPNUA5dOPlDD59ORwh0ljACSHw0f94s1wI21nneNHf3JnYmBMLOE
         0EH3+RNXmg2TvGyvvqWd7dEt3U4Dk2A/879zUzmj2YezUF/62sntk4NKFPvUW9w6g+uG
         zVUQ==
X-Forwarded-Encrypted: i=1; AL+hErFTa28L5xpkDncfGaba6P1LPUebOtWEYyesdPXYsoRGrMxXuQ5c+jNs6ykOIdxhnpKlaA64dvd2yWJGiA==@lists.linux.dev
X-Gm-Message-State: APuU4Z98jCFKp7o/kTLNicfS+5R4Da4Of6iPwZRwnID0ksrx2HW6Rz8b
	5lzOC3zNPdGTIChRvxoiNKanb88Qm2K1hAEF8YY1VkiFUHd1hNlgBkJq
X-Gm-Gg: AZFdTZd7zj5262nuCJbdXHJA375K8XeLBBE4zMTCSuRQCzobD3PzkymDcYmkSKO8n8U
	+TguOH9gBtveGvhZB4ktRtHiCVz/Ht9QP2HUClmnZnGj4J1zL2LPJcEqZpYWTWHqr32Zr39uDDb
	wRfginsAtjAGzbc19XhPElf8H92+u8upntp51QZpAJiwP+iUgVsTsKRi6DCpnLQ9SFY+/lx9XZI
	7TsHEJbwC/xbsiRrTumbT9aA8dhe8VCxtUc3V+O/DTOnp9fgUi+NlFxoNZrpH6ouc9SuqC7ElDz
	Ist5V8GZlPXkhXePsoZrLCRlbave4HbHUW5pGgqzmg0CKcRU/fF+DR7Vc9iAnCUikZbIPzi7/34
	7vrjcvOGuRUhY8jV6WO3dLW2H8itXOZuCJX0BzEI+/KGeL+s/eY3agLumb5G9PfVf9CuQ45tfE/
	m2C95D+QfQCPVkB74cIROZpNJSwKftyny2RA7J+CxNjhtYXSKAd3IQfn5G32gCc0CKe1baTKxUi
	Yrld9Nc806bMB2TiButgukmk1jR1a0SWiRfriMrAtK0JDIDtzMQjyDPL2C3JMlpBnYDfvVuDFIC
	zFMxZKrh6YT8hHMxiH7sANuldKaShAAX0mtr8saLfqaRptMY2uFcv1immmzeWmtqFpZaowy2qia
	daPtYLdaY9VoFHbZFyL/f0+PNimGNEFVZIq+knq0i
X-Received: by 2002:a05:620a:7019:b0:93e:d364:c9fe with SMTP id af79cd13be357-94b0035d66dmr347139085a.40.1797108801283;
        Sat, 12 Dec 2026 12:53:21 -0800 (PST)
Received: from fedora-xfce44.tail414ab7.ts.net ([2620:8d:8000:1034:c669:8d51:e1df:e18b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94b78dc8118sm21823285a.31.2026.12.12.12.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:53:20 -0800 (PST)
From: Spencer0187 <sviatoslavsvii@gmail.com>
X-Google-Original-From: Spencer0187 <Sviatoslavsvii@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com,
	ku920601@realtek.com,
	regressions@lists.linux.dev
Subject: [REGRESSION] wifi: rtw89: incorrect MAC register programming after masked IO offload
Date: Sat, 12 Dec 2026 15:52:44 -0500
Message-ID: <20261212205245.2691988-1-Sviatoslavsvii@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hello,

On RTL8852CU (USB 28de:2432, CV1), several MAC initialization
settings are programmed incorrectly after commit 6c095c657b31
("wifi: rtw89: coex: batch PTA init with masked IO offload").

The masked I/O wrappers position data within the mask before
dispatch. The raw I/O callbacks consume those positioned bits.
Firmware offload instead expects field-relative values, as
indicated by the existing unmasked MAC byte command and the
vendor driver's bit-8 write with value 1:

https://github.com/morrownr/rtl8852cu-20251113/blob/fcb70aac55585a8e63c72da4e6d24c39d7494307/phl/hal_g6/mac/mac_ax/cmac_tx.c#L489-L505

The culprit adds masked firmware offload callbacks without
converting positioned data to that convention.

Reproducer: on the affected USB adapter, associate with the AP,
then read MAC registers using the driver's register-read
convention (USB vendor IN, request 5, wValue = register address,
wIndex = 0, length = 4, little-endian value). For example,
extract bits 21:16 from 0xce20 and bits 22 and 10 individually
from 0xda24. No register writes or interface claim are needed.

The following results are from three builds of the same private
rtw89 backport on Fedora 44 (7.3.8-200.fc44.x86_64), firmware
0.27.138.1. PRE reverses all four files of the culprit commit,
A has the culprit present, B adds the proposed masked-value fix.
Diagnostic options were enabled equally. The comparison does not
constitute a bisection or boot of historical upstream kernels.

  Field                      PRE    A    B    Target
  RX_MPDU_MAX_LEN             23    0   23      23
  TX_TIMEOUT_SEL               2    0    2       2
  TCR_UDF_THSD                 6    0    6       6
  TXDFIFO_HIGH_MCS_THRE         5    0    7       7
  TXDFIFO_LOW_MCS_THRE          7    0    7       7
  WMAC_NAV_UPPER              196   0  196     196
  WMAC_NAV_UPPER_EN            0    0    1       1
  SSN_SEL                      1    0    1       1
  SS_WARM_INIT_FLG             0    0    1       1
  COEX response priority       1    0    1       1
  COEX beacon priority         1    0    1       1

Eight previously matching field values become zero with the
culprit present, one changes from 5 to 0, and two were already
zero. All eleven selected checks match the requested values
after the fix. The three control fields are unchanged.

The uncorrected and corrected readbacks also reproduce on
firmware 0.27.56.14, 0.27.122.0 and 0.27.129.4, with selection
forced for the older versions. All eight firmware/driver pairs
associate and exchange five ICMP echo packets.

A further comparison on 0.27.138.1 also checks these fields:

  Register / field           PRE    A    B    Target
  0xda00[31]                   1    0    1       1
  0xda00[16]                   1    0    1       1
  0xc340[5]                    1    0    1       1
  0xce4b[0]                    1    0    1       1
  0xc660[5:4]                  1    0    1       1
  0xc090[7:6]                  2    0    2       2
  0xccb0[20]                   1    0    1       1

The byte at 0xce4b was read as bit 24 of aligned dword 0xce48.
The 16-bit and upper-byte examples agree with the initialization
targets in the driver. All 21 selected fields (18 affected and
three controls) were read twice per configuration with five pings
between reads. Each build returned all five pings; field values
were unchanged between samples. The expanded checks were performed
only on 0.27.138.1, not the older three firmware versions.

These registers control MAC initialization, including RX length,
TX thresholds and coexistence priorities, so silently losing
the requested configuration is a functional programming defect.
The practical effects of the individual settings are not
isolated; no throughput, latency, stability or Bluetooth
arbitration regression is claimed.

A minimal fix for the three masked-write callbacks is prepared.
It normalizes the value by the lowest set bit of the final
command mask while preserving raw fallback and empty-mask
dispatch. An independently compiled callback test under mocked
register I/O and enqueue found 601,656 modeled mismatches in
1,256,370 nonempty cases before the fix and none after. Both
builds pass the forced fallback and direct empty-mask tests.
This validates the host encoding under the field-relative model,
not hardware or firmware behavior.

The fix compiles with W=1 against rtw at 2e57a53c00d8 with
RTL8852CU/CE enabled and separately with all rtw89 PCI/USB
device variants enabled as modules. I have not booted that
upstream kernel or run kernel selftests or concurrent Bluetooth
tests. I intend to send the patch referencing this report.

AI assistance: Codex GPT-6.3 Astra identified the defect during
a wireless adapter malfunction investigation, drafted the
experimental correction and performed initial hardware validation.
ChatGPT GPT-6.2 (Sol) verified upstream source, revised the fix,
performed additional hardware tests and drafted the submission.
Independent Astra reviews verified public source, callback
behavior, live register readbacks and compilation.

#regzbot introduced: 6c095c657b31

