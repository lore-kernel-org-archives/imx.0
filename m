Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310839;
	b=rnuz9vNE91VxRDHBz+8IQkYVAHL7bPd5h+pq+Xkyll3/2xGTPJlE+hNMGS6SVvVpXOIB
	 2qbsux/b+N4DZXabV0w8DTnrFbnOuf8q/+CCjuBMCUKkIuSgRPNxG8Qpv5fbRZR4gSMZq
	 bOUJlLAAi4yqzT0E0ItYFhYK3spKPTBLHkawxr02RPBnudB+AP0DVGmBCYUXo9hYWeXIo
	 XoOgVfhqsdfzbs6WuuFts6oXrnhjjVBDas3Du75BP0e+RCLUHp6LYJQCLhExPtylePhzw
	 BNHLBtQe6NuDeoeEhFXlSeCAXnvBbSf015xDlKYdD2kigEPrW0uXpMzLej2p22rs54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
	b=fao6ey3MLDiDud9HQT8eXTPXynkCrjkqMfGuAXsjpxP14adrrAZ0itcoujagHDflg4uC
	 1NMXWI5pETITciU60FVe5xF3jvZCPHsW45vIk3njnHYEAjrlLkUCsTTkLihdFKc0VrUps
	 1KFUk7uduyY9MTbO9zBL6uIfix7InN0LptulHP8YCPjMQZNNMZIV0c2Q5yvuvjOy4laRT
	 GmRVdRG7k03x+E+gpWuK01qDP71QkvjDqsL0cPG8MUvLJNygy/gI+gpdsqkee5eop7kCC
	 uU1rASOqTVWE07z+ozRM3Zmjkc3hrKrhOaeJd8vUEV1MxxmZ6GmDlyZ43y4ervZouJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhFmA4EF;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A09606A31F
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 05:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhFmA4EF
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so126827a91.3
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 21:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310837; x=1797915637; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
        b=IhFmA4EFmvlArNLvin7AQlsCa4/S7RCyGeZvGBimLYKdnrnaDaecvVOw6DxyBCMB0+
         NVlkA2Fn//qNEqb0JFHH1B4fPYK2oIB6Qbw9CSXUdhsaRar4wQy0ztbUo3xpq0FhwAnt
         IcXALb9Yg0HWZ1OdbBLvI7OP4vLNU/g0P9C5NVT9R2y0MwtHF/ZEjTxfWWw+SPPnN2nj
         mBna81KYHq/IRV8x1uVqu9Sdh0A22trA75wUjmmA6U28nq9/EGEGuYFbz5dO43XXaRGT
         0A08j/sWxmxrkcPSjvBzI/DTZY79PIjyFR0JB46HLrFHMJSJ6PKQh6+oOWJbx10Imc6P
         ovfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310837; x=1797915637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnD0rX1XbDDpFzro87Ft8elBx0jTnVAPGCxOI017Ktw=;
        b=MqxLwNiCANFwP631qSvuvTltJyN3YODngW4oNo55td2dN/Q5oiV+Q5byeavCaX/yF2
         bCkvj3DikBvWJYnAE4O4s9GdLYsdRtIhkYyyZxoCxkqZz1KBndIJu/eGObM6tQFCPxBe
         bc/wEarXqE8HAjl0wtcsqHgICekLa2FxmO5Z2qkDjVr1k1DkrM++aZSN7eQ4MAnycby4
         HclSl/jhTGWsnCcJx/6clnvRjgq2nQwYjW/RK1S1aopBMYqTsVH/h+dIX5F0wrcCvRcY
         24YbYnjODsS7MBX9fbXeshEERkAByLW0/lUokf8vBbw3lEehCVohu6x7zRlw9cGQjuae
         gblg==
X-Gm-Message-State: AB4q+uE9/QVzm7X7XlUWm9vJs+/QXQPpo5jXDIktt9k1S0VOStCKD+q/
	TXu3g2xLdyKxpR84HbTBEskU5dUmqQ2mDocR4n/eHTa5PzgHiaahs24X
X-Gm-Gg: AZFdTZchahUUDO5oUibKr8VXURohkKU7g9FdzpnePSonDEE3HD91NgBg6HhmHS9wP11
	cf09kEhd9hTuMylkmmvPI2W9rvHC810NIFE1g7Cnt+A55INq87E5pUgUVdV449LuaobBtK2Ifs/
	Fh/O4Jpo4bvIsDZ1EDdgEHWLsNsST87u2I83c4+kLEIsQJ53J+38gjXVhBKh07izrgOFzW3Ca+2
	22FL22iesh9uh3WCR2WTYBIXcm57dOCrvpiz/9Gn4lLAuGmK++SRB+UizA0MloAWFOJW/VY/6NI
	8Bt05O4FWMf6nHbW58SvG5Kai0BWmG2dr2nMyW1dr8PXQ9S27JeGElDFI0I8bd3Up+2ifgDe8SX
	5bnCvRKRXfsZwHJ7S6UpV1mUOvX5nCuXSkVyw3zCScsvVEJfYNFIiaJhC4xfXk+AtRUXGM01bM7
	n6s7h/MAR7L8c0x2vZLELggga109yMpbsQVllCcQzOeRALGyVPy8ZwTYYcluT0L2f3XPNL5BJgR
	1PeSJ9Qxhm7s/EHYi0ZPS5xPjrDwbqi+DBYdIlM86SWlDQVQm1CVBShk9puB/7dM3fjrihrDohH
	0+nGQ1kRczUVG7XTXHHKEDMvoYZ4nMaCPx2C6USyMtq9qPDTGqZt+x3nfDiAf4CQMlu/In5eo1z
	XPB9UBh3LVCUyF7PXpxmfRGGbPl7J+PA8RKgDIyYgDYsutflA2pv4GHpqmt+7w9LklGm/
X-Received: by 2002:a17:90b:3b85:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b9313ebbcfmr1074485a91.0.1797310837350;
        Mon, 14 Dec 2026 21:00:37 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:36 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Tue, 15 Dec 2026 13:00:27 +0800
Message-Id: <20261215050030.1809001-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series replaces fep->ptp_clk_mutex with fep->tmreg_lock, guards the
remaining PTP register accesses when clk_ptp is disabled, disarms
FEC_TCSR before gating clk_ptp, and avoids overwriting an active PEROUT
reload_period when a PPS request fails.

The initial clock-off register access and reload_period issues were
found by source inspection with AI-assisted analysis.  During review,
Wei Fang pointed out the atomic IRQ and hrtimer paths and clarified the
i.MX WoL stop-mode and FEC_TCSR hardware behavior, and Sashiko flagged
the shared-clk_ptp level-IRQ, delayed perout_timer, clock-off PPS
disable, and driver-removal PEROUT cleanup cases.

Changes in v4:
- Patch 1/3: Add Cc: stable@vger.kernel.org for the prerequisite
  tmreg_lock conversion (no Fixes: tag).
- Patch 2/3:
  * Keep fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false) with no
    fec_suspend() changes.
  * Keep fep->ptp_clock non-NULL in fec_ptp_stop(), and use
    fep->ptp_present under fep->tmreg_lock to track whether local PTP
    state is initialized for channel use and clock-off/stop cleanup.
  * Follow the existing FEC_TCSR readback convention until TF, TIE, and
    TMODE clear on clock-off and teardown, leaving normal PPS/PEROUT
    disable writes unchanged.
  * Cancel fep->perout_timer and disarm FEC_TCSR after
    ptp_clock_unregister() in fec_ptp_stop(), and note the patch 1/3
    prerequisite in the commit message.
- Patch 3/3: No code changes from v3; update stable metadata.
- Link to v3: https://lore.kernel.org/all/20261210060936.3482778-1-shunsheng1218@gmail.com/
- Link to v2: https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/

Notes on scope and testing:
Pre-existing PHC teardown ordering in fec_drv_remove()
(ptp_clock_unregister() vs the devm-managed PPS IRQ and ethtool tsinfo)
and PTP-core pincfg_mux serialization are left out of this series.

Build-tested after each commit on x86_64 and arm64 with W=1.  fec_ptp.c
was tested in QEMU x86_64 (KASAN + PROVE_LOCKING) using a simulated
MMIO, clock-gating, shared-clk_ptp, and level-IRQ harness; fec_main.c
was only compile-tested and reviewed by inspection, and the series has
not been tested on i.MX hardware.

Assisted by AI (Claude/Gemini); reviewed by the author.

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |   4 +-
 drivers/net/ethernet/freescale/fec_main.c |  29 ++--
 drivers/net/ethernet/freescale/fec_ptp.c  | 170 +++++++++++++++-------
 3 files changed, 135 insertions(+), 68 deletions(-)

-- 
2.34.1

