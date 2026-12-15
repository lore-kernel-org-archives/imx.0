Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310850;
	b=b6g97BBnEr4B/yzsW4dxmqGvArsaMXvOlZKGjzvQ20BJmmulGCcJIikOVjVeUIhILhsU
	 UIndrqPOg6cLcv0bxeQpPv1IR04yFN9bbG5Huyp4O3dGGmtQ969PKRpjI6+1EJ+ecURac
	 KW1eka3Pudv2S9bDQFTz5sHSBS9U18rDCMAIuD6veIMMCH4CTg9c3hkjnAcDxd3RJmTZJ
	 H4QvOJZmJ2o85qwwjmKsDZ7MweFOZtrnC30vvehSZ6GK8MVWTECZBx0YAvrtZPi4k0yRx
	 t3EwNH8iKL57CPDN+8eesChEZX4o2geUOsvMnv/bd14KaoIoHPBVVQO/pLXFQYxwTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oEpx+ziGN5XnAjyMbafLEz+BItSXaFXAuCBklKML4XY=;
	b=cpUhwzws/2Uugq/DY2Q6e/zwNC6bdP584fMpWkFQIMzodauXsQECzs7gIo4+36F/Fyuu
	 k/OuSW1rbBUPuL4GG5H6tPTlEpTnMo4n7NE/YjVuBIjFib3zySvEPACEr7Mb3TldzwBNO
	 G9Po/87p55qCci03sa4tX/122m3SQ0b1/0wwwHgOIyEQYbknvOHtW2v0SphCs0kpt+vl8
	 m1UaDhu27n1Kd/ZpN2/xLiJsmLZstFhyqUNXjeUppdkYiayX45oB0HHpoq9/6fPST6CzE
	 EueG+OgplVamr00xQpiomvZKEm7bWuWAfp1k+UL9GYTCwfy5D0AGPPrB6O77YHlG1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1UH3R7d;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB08606A31F
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 05:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1UH3R7d
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e647b688a3so448936b3a.0
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310848; x=1797915648; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEpx+ziGN5XnAjyMbafLEz+BItSXaFXAuCBklKML4XY=;
        b=q1UH3R7d0biIZeQYMQPT209MqVRyvLsgnb/FTTSGVZrjIFfAfMgub1DGwanPK9MXYp
         CWT41ZXAZeCtVUBe9GeXpYj1xt9DFUDcvlA5YzWDwzXb5hkvwQPYTRM/uG2vWIemqn39
         nab5As3q46ISkHi94IykCD/Kx52NDhv2aNXMN/KQgIc0VlTs4UNMHNkhIWDt2MIOG1W4
         uy8o5PA6udUFhBtHbFiewWjEMKomIqYmIVCWxzf9bsCUMrQT+U1EPZjLLSNcGfQaV7Uf
         AdDm1NyOV/7rXgR+EkdBa9db4UK71nFXmMmLssHxLBB6RxG8hg7/IdiFG3okphvcNBBo
         b7mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310848; x=1797915648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEpx+ziGN5XnAjyMbafLEz+BItSXaFXAuCBklKML4XY=;
        b=LYQ5uzn+UVi0AOl2rMq6Gje22ti9O8tjL4+2tV+Gu0XSIlR3Cns6lK/0eVNYxBbgu1
         U/NzGBCGgSqzQTw6k4kKZ9FSR3ArXf0Wp+ou6QXmeMBDYuHJUeyZOk6ZuAdOvHyqa2Tm
         ftCPuTg26/uEmJRS9DRmDZAoUyZjSvJcLuHXudUZGyBIxVb1DD0lqGyjAr8comWC/k+3
         naTvsr5UPHODFZTUZuev+qT4gG2PnySWJk6BsvfYLsd2C4RTKykKKcT7PFij1em4uiFm
         2to1zHegEQStMjEIIz3GblcavjO9hWY5jUjwqTU0wsxs+ZzepGv8iWsQXMpWvwDXnuRN
         mXMQ==
X-Gm-Message-State: AB4q+uFT6PTlPQTil1xplcmRha6yc5ozk+aw9+cmq41dZB/XnqGS6rhL
	oGTQWUCNL73MoAigv53klwMdS3rOPGM8j/RKhiE/r8vMRsfBD0ovX753
X-Gm-Gg: AZFdTZdgb6zkDCTMd8h+qW9NjswVZ3qzesFyiIrOCqAd8hKhnaFIzFmijtdElW3d7x4
	fcBDJJpJ4QwsVYdlgJdYXQGMl1hAYWlFO3rZvulrDEFNNcKD5vStBR0tmXL22B5mqrfTrM4hW/n
	C1l2pdG6IzZ2gqTMOUvrxLRVmlXGNCeKEkuVMbsYLx+40B1BkgqmmfVbex+Fn1z8g6FJr4W6cBZ
	R9gkU+sifYxmOmT2FgUO2WZ2uY3W+EJ3nEK15KxNee4vR7PLtsAilgn/40vF9I9g/kQmtKZoggq
	YNTIvJUrvwtf+/z0lyy+RBQKhWsmuxbnQGMyUBF5Wf4zoKzdKuXlcOaK3APt2UamIwjWF9WiRhh
	3ox2jVcfhgFn/wm+1RrTfjaKZuK3cwLThRT3b/v+6I2RGr/sQwpZ6tZCpS5XZc8Z+Ulwn3QYuGo
	NR9t8+c3Xl3eTcAjf7VS4C9ryhKReiCz3z+I0Opx45DRHlR/B+wFlkUftoxMBZsV9mUiY2lCz+n
	K9pVLNvgwNVJ6O2u1699lTO9JHDRKF4tdlUCZbQoNtdv/LWTXKuQzZAX6XXY6+um+VLNTDmDhJq
	tAyuuQudLey0eL5wGYFNYfh9hj2v10wJ0BszG71DoMZiUP0RyqEevxgXFESVlzZC9ityJ0P+SBb
	Gij6JSFPm5RIGYZly9326PHy0mOwaSZF5SQr7S6spWxnUm0FLZrqzxLXeDD6HZgTgu8gtk8ZykT
	SMniWrbpRtJSHZVg==
X-Received: by 2002:a17:90b:33c1:b0:3b0:99f8:72f4 with SMTP id 98e67ed59e1d1-3b9319acdb7mr809084a91.23.1797310848063;
        Mon, 14 Dec 2026 21:00:48 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:47 -0800 (PST)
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
Subject: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 15 Dec 2026 13:00:29 +0800
Message-Id: <20261215050030.1809001-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215050030.1809001-1-shunsheng1218@gmail.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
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

When the interface is down, fec_enet_clk_enable() gates clk_ptp before
runtime PM gates clk_ipg and clk_ahb.  Accessing ENET/PTP registers while
these clocks are off can hang i.MX6SX and i.MX8MQ systems, as noted in
commit 91c0d987a978 ("net: fec: ptp: avoid register access when ipg clock
is disabled") and commit 6a4d7234ae9a ("net: fec: ptp: avoid register
access when ipg clock is disabled").

Five paths still access PTP registers without checking fep->ptp_clk_on:
fec_ptp_adjfine(), fec_ptp_enable_pps(), fec_ptp_pps_perout(),
fec_ptp_pps_disable(), and fec_pps_interrupt().

In addition, fec_stop() re-arms FEC_TCSR via fec_ptp_restore_state()
when PPS is enabled, and writing 0 to FEC_ECNTRL on
FEC_QUIRK_HAS_MULTI_QUEUES parts does not reset FEC_TCSR.  On dual-FEC
SoCs sharing clk_ptp (such as i.MX6SX), closing one interface while the
other stays up leaves the shared PTP counter running, so an armed
FEC_TCSR can keep asserting the level-triggered PPS IRQ while
fec_pps_interrupt() returns IRQ_NONE.

Add fec_ptp_clock_off() and call it from fec_enet_clk_enable(ndev, false)
before disabling clk_ptp:
- Track whether local driver PTP state is initialized and eligible for
  channel use and clock-off/stop cleanup via fep->ptp_present under
  fep->tmreg_lock (set in fec_ptp_init() before ptp_clock_register(),
  and cleared on registration failure or in fec_ptp_stop()).  This keeps
  fec_probe()'s failed_clk_ipg unwind MMIO-free after clk_ipg is disabled
  without clearing fep->ptp_clock.
- Disarm FEC_TCSR by writing FEC_T_TF_MASK and reading back until TF,
  TIE, and TMODE clear across the 1588 clock domain, clear
  fep->perout_enable and fep->ptp_clk_on (preserving fep->pps_enable for
  reopen/resume), and cancel fep->perout_timer outside fep->tmreg_lock.
- Start fep->perout_timer under fep->tmreg_lock in fec_ptp_enable() and,
  in fec_ptp_stop(), cancel fep->perout_timer and disarm FEC_TCSR after
  ptp_clock_unregister() drains POSIX clock callers so active or
  in-flight PEROUT requests are cleaned up on driver removal.

Guard all five PTP paths under fep->tmreg_lock when !fep->ptp_clk_on:
- fec_ptp_adjfine(): return -EINVAL.
- fec_ptp_enable_pps(): return -EOPNOTSUPP on enable (or after
  fec_ptp_stop() clears fep->ptp_present); on disable while clock-off,
  clear fep->pps_enable and fep->ptp_saved_state.pps_enable without MMIO
  and return 0.
- fec_ptp_pps_perout(): clear fep->perout_enable and return -EOPNOTSUPP.
- fec_ptp_pps_disable(): cancel perout_timer, and if fep->perout_enable
  was set, clear it and write FEC_TCSR only when fep->ptp_clk_on is set.
- fec_pps_interrupt(): return IRQ_NONE when !fep->ptp_clk_on and call
  ptp_clock_event() after dropping fep->tmreg_lock.

This commit depends on the preceding tmreg_lock conversion ("net: fec:
ptp: replace ptp_clk_mutex with tmreg_lock"), which is also tagged for
stable backporting.

The initial fec_ptp_adjfine(), fec_ptp_enable_pps(), and
fec_ptp_pps_disable() issues were found by source inspection with
AI-assisted analysis.  Wei Fang pointed out fec_pps_interrupt() and
fec_ptp_pps_perout() and clarified the i.MX WoL stop-mode and FEC_TCSR
behavior, and Sashiko flagged the shared-clk_ptp level-IRQ, delayed
perout_timer, clock-off PPS disable, removal PEROUT cleanup, and TCSR
readback cases.

Fixes: 6605b730c061 ("FEC: Add time stamping code and a PTP hardware clock")
Fixes: 278d24047891 ("net: fec: ptp: Enable PPS output based on ptp clock")
Fixes: 4ad1ceec05e4 ("net: fec: Let fec_ptp have its own interrupt routine")
Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Reported-by: Wei Fang <wei.fang@nxp.com>
Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB93388C602C9956393B26A6BB88552@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/179684288104.3148.2757972105626924328@kernel.org/
Link: https://lore.kernel.org/all/179723042794.3136.11401010496797351553@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com/
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v4:
- Keep fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false) with no
  fec_suspend() changes.
- Keep fep->ptp_clock non-NULL in fec_ptp_stop() and track local PTP
  cleanup eligibility with fep->ptp_present under tmreg_lock.
- Follow the existing FEC_TCSR readback convention until TF, TIE, and
  TMODE clear on clock-off and teardown, leaving normal PPS/PEROUT
  disable writes unchanged.
- Cancel perout_timer and disarm FEC_TCSR after ptp_clock_unregister()
  in fec_ptp_stop(), and note the patch 1/3 prerequisite above "---".

Testing: x86_64 and arm64 W=1 build-tested.  fec_ptp.c was tested in
QEMU x86_64 (KASAN + PROVE_LOCKING) with a simulated MMIO, clock-gating,
shared-clk_ptp, and level-IRQ harness; fec_main.c was compile-tested and
reviewed by inspection only, not tested on i.MX hardware.  Broader
PHC/IRQ teardown synchronization in fec_drv_remove() remains separate.
Assisted by AI; reviewed by the author.
 drivers/net/ethernet/freescale/fec.h      |   3 +
 drivers/net/ethernet/freescale/fec_main.c |   5 +-
 drivers/net/ethernet/freescale/fec_ptp.c  | 124 ++++++++++++++++++----
 3 files changed, 108 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 23b2b0ccd6034..3942a5bad5d6a 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -600,6 +600,8 @@ struct fec_enet_private {
 	struct clk *clk_2x_txclk;
 
 	bool ptp_clk_on;
+	/* Local PTP state ready for channel use and clock-off/stop cleanup */
+	bool ptp_present;
 	unsigned int num_tx_queues;
 	unsigned int num_rx_queues;
 
@@ -694,6 +696,7 @@ struct fec_enet_private {
 int fec_ptp_init(struct platform_device *pdev, int irq_idx);
 void fec_ptp_restore_state(struct fec_enet_private *fep);
 void fec_ptp_save_state(struct fec_enet_private *fep);
+void fec_ptp_clock_off(struct fec_enet_private *fep);
 void fec_ptp_stop(struct platform_device *pdev);
 void fec_ptp_start_cyclecounter(struct net_device *ndev);
 int fec_ptp_set(struct net_device *ndev, struct kernel_hwtstamp_config *config,
diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index 64814d9a0fde4..bae057d8f7d8b 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2923,10 +2923,7 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 		fec_enet_phy_reset_after_clk_enable(ndev);
 	} else {
 		if (fep->clk_ptp) {
-			spin_lock_irqsave(&fep->tmreg_lock, flags);
-			fep->ptp_clk_on = false;
-			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-
+			fec_ptp_clock_off(fep);
 			clk_disable_unprepare(fep->clk_ptp);
 		}
 		clk_disable_unprepare(fep->clk_enet_out);
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 2e634d3effddb..cadc4dc087939 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -112,6 +112,16 @@ static u64 fec_ptp_read(struct cyclecounter *cc)
 	return readl(fep->hwp + FEC_ATIME);
 }
 
+static void fec_ptp_disarm_tcsr(struct fec_enet_private *fep, uint channel)
+{
+	u32 val;
+
+	do {
+		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(channel));
+		val = readl(fep->hwp + FEC_TCSR(channel));
+	} while (val & (FEC_T_TF_MASK | FEC_T_TIE_MASK | FEC_T_TMODE_MASK));
+}
+
 /**
  * fec_ptp_enable_pps
  * @fep: the fec_enet_private structure handle
@@ -128,6 +138,15 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on || (enable && !fep->ptp_present)) {
+		if (!enable) {
+			fep->pps_enable = 0;
+			fep->ptp_saved_state.pps_enable = 0;
+		}
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return enable ? -EOPNOTSUPP : 0;
+	}
+
 	if (fep->perout_enable) {
 		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		dev_err(&fep->pdev->dev, "PEROUT is running");
@@ -235,6 +254,12 @@ static int fec_ptp_pps_perout(struct fec_enet_private *fep)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on || !fep->perout_enable) {
+		fep->perout_enable = false;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+
 	/* Update time counter */
 	timecounter_read(&fep->tc);
 
@@ -396,6 +421,10 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 		corr_ns = fep->ptp_inc + corr_inc;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
 	tmp |= corr_ns << FEC_T_INC_CORR_OFFSET;
@@ -502,8 +531,11 @@ static int fec_ptp_pps_disable(struct fec_enet_private *fep, uint channel)
 	hrtimer_cancel(&fep->perout_timer);
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
-	fep->perout_enable = false;
-	writel(0, fep->hwp + FEC_TCSR(channel));
+	if (fep->perout_enable) {
+		fep->perout_enable = false;
+		if (fep->ptp_clk_on)
+			writel(0, fep->hwp + FEC_TCSR(channel));
+	}
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 
 	return 0;
@@ -562,7 +594,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			perout_stime = timespec64_to_ns(&start_time);
 
 			spin_lock_irqsave(&fep->tmreg_lock, flags);
-			if (!fep->ptp_clk_on) {
+			if (!fep->ptp_clk_on || !fep->ptp_present) {
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
 				ret = -EOPNOTSUPP;
 				goto unlock;
@@ -596,12 +628,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			fep->perout_stime = perout_stime;
 			fep->perout_enable = true;
 
-unlock:
-			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-
-			if (ret)
-				return ret;
-
 			/* Because the timer counter of FEC only has 31-bits, correspondingly,
 			 * the time comparison register FEC_TCCR also only low 31 bits can be
 			 * set. If the start time of pps signal exceeds current time more than
@@ -611,9 +637,16 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			if (delta > FEC_PTP_MAX_NSEC_COUNTER) {
 				timeout = ns_to_ktime(delta - NSEC_PER_SEC);
 				hrtimer_start(&fep->perout_timer, timeout, HRTIMER_MODE_REL);
-			} else {
-				return fec_ptp_pps_perout(fep);
 			}
+
+unlock:
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+			if (ret)
+				return ret;
+
+			if (delta <= FEC_PTP_MAX_NSEC_COUNTER)
+				return fec_ptp_pps_perout(fep);
 		} else {
 			fec_ptp_pps_disable(fep, fep->pps_channel);
 		}
@@ -687,9 +720,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
 {
 	struct net_device *ndev = dev_id;
 	struct fec_enet_private *fep = netdev_priv(ndev);
-	u32 val;
 	u8 channel = fep->pps_channel;
 	struct ptp_clock_event event;
+	irqreturn_t ret = IRQ_NONE;
+	bool pps_enable = false;
+	u32 val;
+
+	spin_lock(&fep->tmreg_lock);
+	if (!fep->ptp_clk_on)
+		goto unlock;
 
 	val = readl(fep->hwp + FEC_TCSR(channel));
 	if (val & FEC_T_TF_MASK) {
@@ -704,16 +743,19 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
 		/* Update the counter; */
 		fep->next_counter = (fep->next_counter + fep->reload_period) &
 				fep->cc.mask;
+		pps_enable = fep->pps_enable;
+		ret = IRQ_HANDLED;
+	}
 
-		if (fep->pps_enable) {
-			event.type = PTP_CLOCK_PPS;
-			ptp_clock_event(fep->ptp_clock, &event);
-		}
+unlock:
+	spin_unlock(&fep->tmreg_lock);
 
-		return IRQ_HANDLED;
+	if (pps_enable) {
+		event.type = PTP_CLOCK_PPS;
+		ptp_clock_event(fep->ptp_clock, &event);
 	}
 
-	return IRQ_NONE;
+	return ret;
 }
 
 /**
@@ -733,6 +775,7 @@ int fec_ptp_init(struct platform_device *pdev, int irq_idx)
 	struct net_device *ndev = platform_get_drvdata(pdev);
 	struct fec_enet_private *fep = netdev_priv(ndev);
 	struct device_node *np = fep->pdev->dev.of_node;
+	unsigned long flags;
 	int irq;
 	int ret;
 
@@ -784,10 +827,17 @@ int fec_ptp_init(struct platform_device *pdev, int irq_idx)
 			return ret;
 	}
 
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	fep->ptp_present = true;
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
 	fep->ptp_clock = ptp_clock_register(&fep->ptp_caps, &pdev->dev);
 	if (IS_ERR(fep->ptp_clock)) {
 		ret = PTR_ERR(fep->ptp_clock);
 		fep->ptp_clock = NULL;
+		spin_lock_irqsave(&fep->tmreg_lock, flags);
+		fep->ptp_present = false;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		dev_err(&pdev->dev, "ptp_clock_register failed\n");
 		return ret;
 	}
@@ -847,16 +897,50 @@ void fec_ptp_restore_state(struct fec_enet_private *fep)
 	}
 }
 
+void fec_ptp_clock_off(struct fec_enet_private *fep)
+{
+	bool cancel_timer = false;
+	unsigned long flags;
+
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (fep->ptp_clk_on && fep->ptp_present) {
+		/* Disarm compare output and clear pending TF before gating
+		 * clk_ptp.  Keep pps_enable intact for reopen/resume, while
+		 * clearing perout_enable below.
+		 */
+		fec_ptp_disarm_tcsr(fep, fep->pps_channel);
+		cancel_timer = true;
+	}
+	fep->perout_enable = false;
+	fep->ptp_clk_on = false;
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+	if (cancel_timer)
+		hrtimer_cancel(&fep->perout_timer);
+}
+
 void fec_ptp_stop(struct platform_device *pdev)
 {
 	struct net_device *ndev = platform_get_drvdata(pdev);
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 
+	cancel_delayed_work_sync(&fep->time_keep);
+	fec_ptp_pps_disable(fep, fep->pps_channel);
 	if (fep->pps_enable)
 		fec_ptp_enable_pps(fep, 0);
 
-	cancel_delayed_work_sync(&fep->time_keep);
-	hrtimer_cancel(&fep->perout_timer);
 	if (fep->ptp_clock)
 		ptp_clock_unregister(fep->ptp_clock);
+
+	hrtimer_cancel(&fep->perout_timer);
+
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	fep->ptp_present = false;
+	fep->perout_enable = false;
+	fep->pps_enable = 0;
+	fep->ptp_saved_state.pps_enable = 0;
+	if (fep->ptp_clk_on)
+		fec_ptp_disarm_tcsr(fep, fep->pps_channel);
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 }
-- 
2.34.1

