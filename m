Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882984;
	b=hSNSvBdtuO/nTDn+ZYBKTvd2A4iu/kNHfcieWI67xXEmDa3lbDOopAwlKusXFFqxEzpk
	 Ig9IcK50VtQf3qg+HF7e8kTfJYGM6mi7r2sQoWb5fzGIA9Xlxs2izGGXeun/JfORWnjpF
	 OEHWUlhMvZUVlPMa/BJwbgDurNN0nDY0+jXv016mT7SBXg2RLgn9r+iavg8o7S+/7iDqS
	 9fM913OSqKhD4LK/sGi79jlWFNfcblGWF9b/FbDqlPHoKypb5tMiIsiOjZw0yt03j/lmk
	 bDxIEss/qgVIGcMOGNUvzqfWck5ZvuMtwSFABHSMYtbcoOwrpJhltuJJOc9FHAWIx+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
	b=ArI50xUR0dk7228wLuSBzBwmD2s76XuZZvf/Y4puygqxcUxgkXLXNupaT9waHYxFP9PB
	 o1yiNbXz7N7DI74AoRrfIbFRxgaMUx+YANFmkgwgZ0OVo2uq7QfGNOtt44G4fqOlz72zq
	 EqV6uMinAfiSLLDUroSuE6DcNeK3GBj1pdK8P/FaCwdxBMGlj0/SVF268vhaDa53ryxWU
	 MgIeQ0Zc8KkmguQH0DO1K16mBas41sX6aGI5MftRiUuZqnfszPIHxjGlgZKiXFIDWv42V
	 lKoct9/5rBWsxjNwK5znjLdF3H6uMjk6TF5M0lAFTra0RVpp6SkfGOeRBpB+gRxPinA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWTAhRM2;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0649D606A31D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 06:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0649D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWTAhRM2
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1051413a91.1
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 22:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882983; x=1797487783; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
        b=hWTAhRM2FO83oTx6qWf1mJD5g+qF24aCZYRLZ8AUchXfHD9UcwG3afSUDk7p6o+FGW
         c0uFCw2Cnxw071UKAkrnQIcbyK7ek570mYrfyhkJsPMTAOG9qTfk1zJX0HrEjW+1ocfq
         IlP8MpcyrLXsxLHoAIquhWeKDHnr1rlxUQgz+RHafg19bPr8A7ir6GHpJjkUyF9CSF8E
         4s9Ln3bkTpIWRKg02c+j1Sg0Z6+hghMqKZ4QRyqEZ8mmgU80NXwPbcfKfnaMkCTrmM/A
         dfcjeiI5L7lsDhqtw9Bb/Va7XnarzohZz1TJidiGSqGuYhii1pu//qzMd2+Llvt1SOdT
         S4+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882983; x=1797487783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rA7gLoTodcqrRWGoVzBlxomnubwxFfeLRFJEelvV8dQ=;
        b=x/OhrchYeD/DXu/pkfdCU4vx5QYGu2vakE3CPEUxt/HHANOrHoidyZ/9/UfuMfK4kb
         fhYpgSV64ST8Gfy2S6B1NY1SzG3/MwOJFi/iQfOzCL6NDRZNTEAp77aRHGp6DW9Fzqf/
         nIhBjpT0y0v1vIItSasNqoJkd5bXnTMcHbH4lXFb8HbWJGRl+X5TsZkXtWLS7NYYY+aV
         E4G5rD/K6BLMMFSZ6StEQRc9vpgJPvhuIif/0EZf4LjZE8eDEDHw7H68WOKqbhizXRU9
         JjCGprrxOsfd4uHc2eiAWkhsyE/5J+nW01n7Y9ZT0X5kfgM8hPMj5iC6V2g950Xn8KEu
         GI5A==
X-Gm-Message-State: AB4q+uFLzJxJJNAjEthqDBqKx6V182U9g6vcghtXFYFTdG6M9eD++uYC
	/3pC7rEuQSFf8J5W70e1JFRS35BCNgcave9RxyVRaBqlE8P23442eUji
X-Gm-Gg: AZFdTZcDs8Bn4I3+yOZPvIjaGjdRbQ62kIIWL3UCqkUN6PiA7pdl27wbZZRXMPkBwR5
	Ozbsp1D9z8orYfJeFSi3sjjLHqD0G0W0sa2L/1Y4WiET8sPVkUzj+g2of5XMd1dOD2Mtl0AD9tl
	dmk5z/XAgMCJlOvLPMNM8RXzAkyVcVb/rd0kNQxYvEoCzdZEAkxeeQj342ib6mdGt8t1/NGJVuE
	/k3GUaDZAutfAF+riJIFFEGgOxti9FsiO9HN2AFsveeqDBSFew2jZYI9JImwv5hyzA/GKmMKNTC
	avglEFTO+1TNVkbKV/z+/FPalcXhiC+YACquSIkDx8qyiD1JPwCLQWkqxDAp3/ZbiWHVxlUimer
	6CbYBtCHVp9Db9PV+GLPGnLW3ZGIsjweILRgJtvW8RwBzZoT+KS4U5fOyjPvCi/cJ88sSrsPPOY
	P5jN86Sgt0Ulq0hR2uysBRrNsZ0JbIUzQpypx1zW+sNPR2XXDWzblzGRMJFt5Z+U1UwgjCnGsxW
	9Q2JsIpFLerN6dtp7KWtIpXngrF+PKMMNhjsPPBsd4Qh6rT42bzp2NC/AO81/3TpZDCIMjBZxYq
	T4lNZ9LJZ3lMQPpLlNCIAiwmDecOv0NxcUyPtZ3uY1DZb+8X0SQmEZx7f+BGQSHcjfojkQnERc+
	3qYl14DoWBvXxCqv+pDv6fdUyEIscPOfCYaFFJu7TqfYAxnA=
X-Received: by 2002:a17:90a:757:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b86f35a66emr3937844a91.14.1796882983217;
        Wed, 09 Dec 2026 22:09:43 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:42 -0800 (PST)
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
Subject: [PATCH net v3 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Thu, 10 Dec 2026 14:09:33 +0800
Message-Id: <20261210060936.3482778-1-shunsheng1218@gmail.com>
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

This series fixes missing fep->ptp_clk_on guards in the FEC PTP driver,
disarms FEC_TCSR before gating clk_ptp to prevent level-triggered PPS
IRQ storms and soft-reset state mismatches, and preserves an active
PEROUT reload_period when a competing PPS request is rejected.

How these issues were discovered:
- The missing clock-off guards in fec_ptp_adjfine(), fec_ptp_enable_pps(),
  and fec_ptp_pps_disable(), as well as the reload_period overwrite, were
  found by source-code inspection with AI-assisted analysis.
- Wei Fang pointed out the same clock-off issue in fec_pps_interrupt()
  and fec_ptp_pps_perout() during v1 review, and confirmed during v2
  review that clearing FEC_TCSR before gating clk_ptp is preferred over
  managing PPS IRQ enable/disable depth.
- Sashiko AI reviews pointed out the level-triggered PPS IRQ storm case,
  the delayed perout_timer race across clock-off, and disabling PPS while
  the PTP clock is gated.

Overview:
- Patch 1/3 replaces fep->ptp_clk_mutex with fep->tmreg_lock so atomic
  paths (hardirq and hrtimer) can synchronize against PTP clock gating
  while keeping clk_prepare_enable()/clk_disable_unprepare() outside the
  spinlock.
- Patch 2/3 adds fec_ptp_clock_off() to W1C-clear TF and disarm
  TIE/TMODE/TDRE in FEC_TCSR before clearing fep->perout_enable and
  fep->ptp_clk_on and canceling any pending fep->perout_timer outside
  fep->tmreg_lock (preserving fep->pps_enable for fec_ptp_restore_state()
  on reopen/resume while keeping PEROUT software state consistent with
  the disarmed hardware channel since PEROUT is not restored across
  close/reopen), starts fep->perout_timer under fep->tmreg_lock in
  fec_ptp_enable(), clears fep->ptp_clock in fec_ptp_stop() so
  fec_probe() error unwind after clk_ipg disable never touches MMIO, and
  checks fep->ptp_clk_on across fec_ptp_adjfine(), fec_ptp_enable_pps()
  (honoring disable while clock-off by clearing saved software state
  without MMIO), fec_ptp_pps_perout(), fec_ptp_pps_disable(), and
  fec_pps_interrupt().
- Patch 3/3 moves the fep->reload_period update inside
  fec_ptp_enable_pps() after the clock-on and perout_enable checks.

Stable backport note:
Patch 2/3 depends on the tmreg_lock conversion in patch 1/3.  Stable
backports must include patch 1/3 before patch 2/3.

Scope boundary:
Clearing fep->ptp_clock in fec_ptp_stop() only prevents probe error
unwind after clk_ipg disable from touching MMIO; PHC teardown
synchronization between fec_pps_interrupt() and ptp_clock_unregister()
in fec_ptp_stop() and PTP-core sysfs/ioctl pincfg_mux serialization
remain out of scope for this series.

Changes in v3:
- Patch 1/3: Use the existing unlock label in fec_ptp_enable() per Wei
  Fang's review; set fep->ptp_clk_on = true only after all clocks in
  fec_enet_clk_enable(ndev, true) succeed, and gate clk_ptp before
  clk_enet_out/clk_ref/clk_2x_txclk on disable.
- Patch 2/3:
  * Add fec_ptp_clock_off() to clear FEC_TCSR (W1C TF plus
    TIE/TMODE/TDRE clear + readback flush), clear fep->perout_enable and
    fep->ptp_clk_on under tmreg_lock, and cancel fep->perout_timer
    outside tmreg_lock before gating clk_ptp (preserving fep->pps_enable
    for restore on reopen/resume), and clear fep->ptp_clock in
    fec_ptp_stop() for probe error unwind safety.
  * Start fep->perout_timer under fep->tmreg_lock in fec_ptp_enable() so
    a delayed PEROUT timer cannot be armed after clock-off cancels it,
    and check !fep->ptp_clk_on || !fep->perout_enable in
    fec_ptp_pps_perout().
  * Allow PPS disable while the PTP clock is gated in
    fec_ptp_enable_pps() by clearing fep->pps_enable and
    fep->ptp_saved_state.pps_enable without accessing MMIO (returning 0),
    while continuing to return -EOPNOTSUPP for PPS enable.
  * Remove the duplicate pre-cancel check in fec_ptp_pps_disable() and
    always return 0 (checking fep->perout_enable and fep->ptp_clk_on
    under tmreg_lock) per Wei Fang's review.
  * Switch fec_pps_interrupt() to spin_lock()/spin_unlock() with a
    single unlock label per Wei Fang's review.
- Patch 3/3: Unchanged from v2.
- Link to v2: https://lore.kernel.org/all/20261207114906.2893788-1-shunsheng1218@gmail.com/
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/

Testing:
Each patch was compile-tested with W=1 on x86_64 and arm64 (0 warnings)
and the series applies cleanly to netdev/net and netdev/net-next.
The QEMU tests (x86_64, KASAN + PROVE_LOCKING) link the FEC PTP
implementation (fec_ptp.c) against simulated MMIO, W1C FEC_TCSR,
clock-gating, dual-FEC shared clk_ptp, and persistent level-triggered
IRQ models across S1-S22 (including direct/deferred PEROUT close/reopen,
hrtimer_start under tmreg_lock lockdep full-cycle verification, PPS
disable while clock-off, probe unwind with clk_ipg off, suspend/resume,
and concurrent stress): all S1-S22 pass with 0 illegal MMIO, 0 storm
IRQs, 0 leaked timers, and 0 KASAN/lockdep/WARN diagnostics.  The full
FEC MAC clock-management path in fec_main.c has been source-reviewed and
compile-tested, but not exercised on physical i.MX hardware.

Assisted by AI (Claude/Gemini); all code and test results were reviewed
by the author.

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |   2 +-
 drivers/net/ethernet/freescale/fec_main.c |  29 ++---
 drivers/net/ethernet/freescale/fec_ptp.c  | 146 +++++++++++++++-------
 3 files changed, 111 insertions(+), 66 deletions(-)

-- 
2.34.1

