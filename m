Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882994;
	b=4M4GN2VC3WSCWuRoOHVEVu4nc2kzEbLR0oyeP0t6uDSYe+JZSKdTEh+KNEXXnXhMAREz
	 IA31ZfR4p0cB76qZE/HcTHivrduawOOyd8n5EaIuNHIcjEz6dSiErK9fxUWRRji4kZHYL
	 xp13U9HsmatYUqdFe0cqxH3Cc6fs9nfQdI3f+Vp2emlbO2GsLmK2yzhVAvlQt9agYwV1p
	 Q5a9C1+/UJIkFbckUPwXJa2ozCszAQxKEWkTKNEHvMgscymQOtFEqnKSV1+qRyy1M8s2/
	 mXtyx3PLYTQaQVT9er8CuAdVkJYy4zmi8kuuuvxHEYW37ef6LB0ynzqHkd4BPsKmJlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXthlpKHYn59DMYK25Q5v2R4SIdS6VLh4foSRDolA+c=;
	b=JekFsynB2GvAoeoivfIc37G7kWvry/tw8z5S2MsuoJK3Vpr/CL+53wj7dObB6KPoZ3vs
	 DOlsAfU4fVNDP255NFmeoNRxa1Gc9Ao+BPlPXiUJTWcZH9OnDTrsHqQh81KJk4+L+4R0H
	 ENCkeuub3uCnNkGT9hbi4wEINlocPqi/Lx0oq9gzvkdW0uw/LeZ6sOwx1yKifKklw/K4E
	 i+WhJ/kKZ0V99eLykKp5gtPge8YT8iXam369KbJrsk82eLRoakcRUDeg8kr2KEZUYNBEM
	 /mWGGb5ZHi1wv4TL+dX/+CkGLsvFcRUx4kJ6rrULFTY8nRrfcGijrAmygRSt3k3/X9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgo9Gfbi;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4631606A32F
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 06:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4631606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgo9Gfbi
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so827303b3a.0
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 22:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882993; x=1797487793; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXthlpKHYn59DMYK25Q5v2R4SIdS6VLh4foSRDolA+c=;
        b=xgo9GfbiDprJXR+lf4rSthPXfAwUdlWb/w8J9W5R4g76/xLSKPe8SkD3xZ0bBtHFB2
         gj80hf/XOTlrprFXMai40znEKr3y2TqUA1C7rpv5lbQP0j6tHCf2pTlTXTnAyllzgl6A
         FFNDCDG8o8RRa/uqbEbFn/c+6bgGWPcyUZq0ydyifEPFay/YXjv0B6BBgn2OAGSIJxg2
         VobY1Tk619T2Yz10zlHZsK1YQCyTZf0hgfgoG5U5v49JErYIsrdNwRAU7VVBbUCb6mq/
         PYTcm4m0eHedIdl1JFRTKeLVn0WafiinOuk2WSEPTCVfUmCCb5Tsg+dbtYTLzqzxDcgj
         Qc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882993; x=1797487793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXthlpKHYn59DMYK25Q5v2R4SIdS6VLh4foSRDolA+c=;
        b=xJyuR8sGR3A2To5ZJ/QLk2RBttOzPWdiYVCeD3rQskE+jQJVe2RcqT6TbZnVJp4BLE
         ZuUL9aaRnp4Jq96m33SyIkhFN5+qxFhO4PCtMh+0FavqgDOCYHCJ8A82WPBAXZzityab
         ISSbYhAEuFOhYzUq0La9amzU7PZDnCdjWvX5tpSe7Dq98PpvEzKKrEEMdbYieLLLqgeM
         mF88GbC51t9B6eMYPwNY+PX0G02loEbrWcMZPsFsijtkv4aPOhscglSw0fffOd7szL5l
         aqJgaq7GCfbJDlkgSRURaecPuQYA3HHEZHANUbmSLD3hknbRn/Z4E9oWJZ2lxP5q/+75
         swgw==
X-Gm-Message-State: AB4q+uF8+O41OpTTk4OGRc2KnSSGVoFg6IuckXz9yihZG6eiGHdClzRI
	9+h7NijA2kBssavvVKgYBfYFQ61vJI0pRoskMPrVaoqwbtMSSge4aUow
X-Gm-Gg: AZFdTZf+H1AdQR55Bsuzwobs0UFbSwNNFj+AymYEaJTRpZhFteYXY8E0y4OkSK3BYZc
	uTVr4x+4a6DnW0jj29aKg/MvSfbGs+g8OV9E1hXOoZkGnnAamPBPlNDN4hH43VSbUpcd8Q1rpXn
	E9LcCFHXFt2tdM58kn452DsYWGY7qdFVvvYj+CNWStoxbsR1EIR3Vea6N7AcygGmtxPacUKKW0E
	ibPEQG9RLPhzjsLxFnR4R0JudSXzmtsmA0EvDAecPcpyst+dvEK+YtFYVsTbOm4WBef9i9r12EK
	TXLTHTKjhGMCfTZwOm8JRnreBi02296xgQaDsoy41Tl/9ku13UH/JH1vfTrjEUMlUZRVVzv4eAF
	GSZ5CngeEH2u/r4hpRQuim64H3IsL/e7VOFcn8GRWMXs8x58aVpSyhehWQvtdrc7EtegNIa/RdT
	tmozAtx7AF+PJu3tLrIYWv19MSvP/ZgXG9BBcBpu0uO8WTbGzplyfdeJGBo1qBi+mYK94b+RZfR
	4WpVLNJMgFt7304WxoxOvBObDwyRfPkPahVtyUmuw1u0gxPYAYZFq33Z2oaHgzMM5jErvevBpbC
	J1y2FIELZJJdnKyVWimPmqFvCZgoTVZjRnsJMQwCyQMKPQPJ8H8aP93/AszdVcWmadgsKLJop3D
	hZRNOwX+BknjDhJC9hvcXkHObXluLlYTziOcCNQAdzbr7SUs=
X-Received: by 2002:a05:6a00:806:b0:8dc:bcd5:73a5 with SMTP id d2e1a72fcca58-8e4fc864345mr4953481b3a.52.1796882993048;
        Wed, 09 Dec 2026 22:09:53 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:52 -0800 (PST)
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
Subject: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Thu, 10 Dec 2026 14:09:35 +0800
Message-Id: <20261210060936.3482778-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210060936.3482778-1-shunsheng1218@gmail.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com>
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

When the interface is down, fec_enet_clk_enable() clears fep->ptp_clk_on
and gates the PTP clock before runtime PM gates the IPG and AHB clocks.
Accessing ENET/PTP registers while these clocks are off can hang i.MX6SX
and i.MX8MQ systems, as noted in commit 91c0d987a978 ("net: fec: ptp:
avoid register access when ipg clock is disabled") and
commit 6a4d7234ae9a ("net: fec: ptp: avoid register access when ipg clock
is disabled").

Five paths still access PTP registers without checking fep->ptp_clk_on:
fec_ptp_adjfine(), fec_ptp_enable_pps(), fec_ptp_pps_perout() (from
either fec_ptp_enable() after releasing tmreg_lock or the perout_timer
hrtimer callback), fec_ptp_pps_disable(), and fec_pps_interrupt().

In addition, fec_stop() re-arms FEC_TCSR via fec_ptp_restore_state()
when PPS is enabled, and writing 0 to FEC_ECNTRL on
FEC_QUIRK_HAS_MULTI_QUEUES parts does not reset FEC_TCSR.  On dual-FEC
SoCs sharing clk_ptp (such as i.MX6SX), closing one interface while the
other remains up leaves the shared PTP clock running, so an armed
FEC_TCSR can keep asserting the level-triggered PPS IRQ while
fec_pps_interrupt() returns IRQ_NONE.

Add fec_ptp_clock_off() and call it from fec_enet_clk_enable(ndev, false)
before disabling clk_ptp (and before disabling clk_enet_out/clk_ref):
under fep->tmreg_lock, when fep->ptp_clk_on and fep->ptp_clock are set,
write FEC_T_TF_MASK to FEC_TCSR(fep->pps_channel) (W1C-clearing any
pending TF while clearing TIE/TMODE/TDRE) and flush with a readback
before clearing fep->perout_enable and fep->ptp_clk_on, then cancel any
pending fep->perout_timer outside fep->tmreg_lock.  Preserving
fep->pps_enable allows fec_ptp_restore_state() to re-arm PPS on
reopen/resume, while clearing fep->perout_enable keeps software state
consistent with the disarmed hardware channel since PEROUT is not
restored across close/reopen.  Also start fep->perout_timer under
fep->tmreg_lock in fec_ptp_enable() when setting fep->perout_enable so
fec_ptp_clock_off() cannot miss a concurrent delayed PEROUT arming, and
clear fep->ptp_clock in fec_ptp_stop() so fec_probe() error unwind after
clk_ipg is disabled never touches MMIO.

Check fep->ptp_clk_on under fep->tmreg_lock across all five paths:
- fec_ptp_adjfine(): return -EINVAL when clock is off.
- fec_ptp_enable_pps(): return -EOPNOTSUPP when enabling with clock off;
  when disabling with clock off, clear fep->pps_enable and
  fep->ptp_saved_state.pps_enable without touching MMIO and return 0 so
  PPS is not unexpectedly re-enabled on the next open/resume.
- fec_ptp_pps_perout(): check !fep->ptp_clk_on || !fep->perout_enable
  (preventing a racing direct or delayed callback from re-arming
  FEC_TCSR after clock-off or disable), clear fep->perout_enable, and
  return -EOPNOTSUPP.
- fec_ptp_pps_disable(): after hrtimer_cancel(), clear fep->perout_enable
  only if PEROUT was enabled (avoiding clobbering FEC_TCSR when PPS is
  active on the shared channel), skip the MMIO write when clock is off
  since fec_ptp_clock_off() already disarmed FEC_TCSR, and return 0.
- fec_pps_interrupt(): use spin_lock()/spin_unlock() with a single unlock
  label, return IRQ_NONE when clock is off, and call ptp_clock_event()
  after releasing fep->tmreg_lock.

The fec_ptp_adjfine(), fec_ptp_enable_pps(), and fec_ptp_pps_disable()
gaps were found by source-code inspection with AI-assisted analysis;
Wei Fang pointed out the same clock-off issue in fec_pps_interrupt() and
fec_ptp_pps_perout() during v1 review and confirmed the FEC_TCSR clearing
approach during v2 review, and Sashiko AI reviews pointed out the
level-triggered PPS IRQ storm case, the delayed perout_timer race, and
disabling PPS while the PTP clock is gated.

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
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v3:
- Add fec_ptp_clock_off() and call it from fec_enet_clk_enable(ndev, false)
  before gating clk_ptp: under tmreg_lock, W1C-clear TF and clear
  TIE/TMODE/TDRE in FEC_TCSR with a readback flush, clear fep->perout_enable
  and fep->ptp_clk_on (preserving fep->pps_enable for restore on
  reopen/resume), then cancel any pending fep->perout_timer outside
  tmreg_lock.  Also clear fep->ptp_clock in fec_ptp_stop() for probe unwind
  safety after clk_ipg is disabled.
- Start fep->perout_timer under fep->tmreg_lock in fec_ptp_enable() so
  fec_ptp_clock_off() cannot miss a concurrent delayed PEROUT arming, and
  check !fep->ptp_clk_on || !fep->perout_enable in fec_ptp_pps_perout().
- Allow disabling PPS while the PTP clock is gated in fec_ptp_enable_pps()
  by clearing fep->pps_enable and fep->ptp_saved_state.pps_enable without
  touching MMIO and returning 0, while keeping -EOPNOTSUPP for enable.
- Simplify fec_ptp_pps_disable() to a single locked check of
  fep->perout_enable and fep->ptp_clk_on and always return 0 per Wei Fang's
  review.
- Switch fec_pps_interrupt() to spin_lock()/spin_unlock() with a single
  unlock label per Wei Fang's review.

Stable backport note:
This patch depends on the tmreg_lock conversion in patch 1/3.  Stable
backports must include patch 1/3 before patch 2/3.

Scope boundary:
Clearing fep->ptp_clock in fec_ptp_stop() only prevents probe error unwind
after clk_ipg disable from touching MMIO; PHC teardown synchronization in
fec_ptp_stop() and PTP-core pincfg_mux serialization remain out of scope.

Testing:
Compile-tested standalone with W=1 on x86_64 and arm64 (0 warnings);
checkpatch --strict 0/0/0.  The fec_ptp.c implementation was tested under
x86_64 QEMU (KASAN + PROVE_LOCKING) with simulated MMIO, W1C FEC_TCSR,
clock-gating, dual-FEC shared clk_ptp, and persistent level-triggered IRQ
models across S1-S22 (0 illegal MMIO, 0 storm IRQs, 0 leaked timers, 0
KASAN/lockdep/WARN diagnostics).  The full MAC clock-management path in
fec_main.c was source-reviewed and compile-tested, not run on physical i.MX
hardware.  Assisted by AI (Claude/Gemini); reviewed by the author.

 drivers/net/ethernet/freescale/fec.h      |   1 +
 drivers/net/ethernet/freescale/fec_main.c |   5 +-
 drivers/net/ethernet/freescale/fec_ptp.c  | 100 ++++++++++++++++++----
 3 files changed, 84 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 23b2b0ccd6034..6706bf5e822f9 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -694,6 +694,7 @@ struct fec_enet_private {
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
index 2e634d3effddb..9170df7b4cb83 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -128,6 +128,18 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on) {
+		if (!enable) {
+			/* The compare channel was disarmed before clock gating.
+			 * Honor a PPS disable request without touching MMIO.
+			 */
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
@@ -235,6 +247,12 @@ static int fec_ptp_pps_perout(struct fec_enet_private *fep)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on || !fep->perout_enable) {
+		fep->perout_enable = false;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+
 	/* Update time counter */
 	timecounter_read(&fep->tc);
 
@@ -396,6 +414,10 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 		corr_ns = fep->ptp_inc + corr_inc;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
 	tmp |= corr_ns << FEC_T_INC_CORR_OFFSET;
@@ -502,8 +524,11 @@ static int fec_ptp_pps_disable(struct fec_enet_private *fep, uint channel)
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
@@ -596,12 +621,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
@@ -611,9 +630,16 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
@@ -687,9 +713,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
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
@@ -704,16 +736,19 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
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
@@ -847,6 +882,33 @@ void fec_ptp_restore_state(struct fec_enet_private *fep)
 	}
 }
 
+void fec_ptp_clock_off(struct fec_enet_private *fep)
+{
+	bool cancel_timer = false;
+	unsigned long flags;
+
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (fep->ptp_clk_on && fep->ptp_clock) {
+		/* Clear pending TF (W1C) and disable TIE/TMODE/TDRE before
+		 * gating clk_ptp so a level-triggered PPS IRQ cannot remain
+		 * asserted (e.g. on dual-FEC SoCs sharing clk_ptp) and
+		 * FEC_TCSR does not stay armed across soft resets.  Preserve
+		 * fep->pps_enable so fec_ptp_restore_state() re-enables PPS
+		 * on reopen/resume, while clearing fep->perout_enable since
+		 * PEROUT is not restored across close/reopen.
+		 */
+		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
+		readl(fep->hwp + FEC_TCSR(fep->pps_channel));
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
@@ -857,6 +919,8 @@ void fec_ptp_stop(struct platform_device *pdev)
 
 	cancel_delayed_work_sync(&fep->time_keep);
 	hrtimer_cancel(&fep->perout_timer);
-	if (fep->ptp_clock)
+	if (fep->ptp_clock) {
 		ptp_clock_unregister(fep->ptp_clock);
+		fep->ptp_clock = NULL;
+	}
 }
-- 
2.34.1

