Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644155;
	b=UKBaE4QL2TpCdJkbAW/lzlfgF8H71lHBozlH3S6/Gq/BQ3NBHKnYZmpiInNii2UlzXqP
	 Gj5n/k67BS2UI4XB009z/HGK/iH/UAmHLbRx4bwXpfrWdgk7AUUKe6xI72KvKRy55LHSK
	 D2arfUnmR4ujtQ6QNrkfHJhsbHUAPUmbQLWd5NIwk4e+5dpuqSdBTyH7oV/tKw2qP7Ci6
	 XunOaxrABa470I58QuP6R/f55vSWu+2tZuki9kRfmW07XHwPoCdTrYw2dr5wr3u37t2i/
	 qlqkARGvgR93aIdelXeKqxeBtErRbbxxfEV4r3/nYPjTNlWvgurPm91+izUUrmsCvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=boWlwlmWSPlBFxseSYFM88LrzDyWNDymoQP70D6zeDc=;
	b=zTk9jd7DBAQN9vHvEW0PHPDc65u0TYHdVFF10r0TnYQ5L7t3tI+pm3v5hi4eJcHqEbik
	 jFKGwjidj8Rgl9qNPzV+aXCwVagFVmglyFHN9/YfM0YNcZ2j1XN+kUVBeUsyO68HndRXk
	 OBjKKEMkGApDZtzQ2CXJFNdA1xdcAn82FSZRB/LfH3zymS638mkIYB7a+0KMgMp9RXBzw
	 izwz+8JEFpvv4xLwsrUI8GbiX9vbkMXqEl46V4q1p2/02DrOYhtGTJVNFtRKnkYyz/L+c
	 vgqSH8NqoRirr5NlE5FOjxKq/M2XQPITSTnjenBz9tUWu4IWzf3HvdcuiYWAPpogDAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiWGBXWl;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EF3606A321
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 11:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2EF3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiWGBXWl
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so292826b3a.1
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644154; x=1797248954; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boWlwlmWSPlBFxseSYFM88LrzDyWNDymoQP70D6zeDc=;
        b=yiWGBXWlBScMVgUkf9ZK92eBmAItNjzM/7vQvpbCw764HSC6/AdF4At6UI4UGrlgHP
         v6o3H7bLheM0C65NvMCLcHW96ZEUTTy6ynC6wPON7fAXxbojG/VfFsqqKWdWzUTjniZw
         /df/0vbkvI/V19ZBdN2HHoVUPCvc/kT9VpvBRBhiVyvrS7fkcK9A/Yo/G72zhx4WE8Ud
         5AuHiFwUHCVRoMxuGqsdl8SKQsBWqI6s7vwaq4nYuvoMOIipRHpEm8y6mooUk0IaTomb
         reLsVv0NUaGmudF+CQeUxo0/xj/D2mKCWMy48djcCL4FVjolT+QMdDLHfS1jk01rp/fh
         MzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644154; x=1797248954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boWlwlmWSPlBFxseSYFM88LrzDyWNDymoQP70D6zeDc=;
        b=YVo26KhNaiPQacJfgrD+yeP+deoXwgKH0P4iNo66kP9AnpWZx+z2odzZGQRjQVNPSB
         VMazB8il2QHSzkLJzPH4EMHoIWPlnyj23IHQXUyDxN/1fSjDou6uJTG1mMxf1U/xMNV1
         xtqutskt/qL2eUD1UgNMjP8djM119OG4co/KdBkJNSlhXW2oV0Ug4621uX7BQAfW4Y1p
         Fa37WQYVc3yKo1r3Q+6yVw2LAASRhQ+YnvNNSA2x97CMB6MNw+PnAtWF6zvWROTOFUhs
         f4l1MZ6m/KlQGHf5suZJXE6jBjJ+fa0TDcYK3K3rqv7CPhY2wNzCV2M5DH0OTF/gvy1n
         GPrg==
X-Forwarded-Encrypted: i=1; AL+hErFn+18L9dUMCRP0inqlvAdWke66qD5ss8qNAsJZx1drotlnGYp4tu4QfiUdrKgwrxbiHaQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8fJjdtL3nCr7H1Fi4c0kWuzsA5rnYFpKCZhoMsT+iOnwDDDPdr
	DnB7UgxqBUnh1fKIZpnXTaIdvRGsu/uwdEqfOr+vNorSEaTVlsx0CVLo
X-Gm-Gg: AZFdTZe4EQ8WjkD6b1yqzRtxAuUXAOLZr4NZbOddpGim5B9DG+TKr58EhC7HUuxy5F6
	cyWEMTNZunR/sYG4POjaoqS0Tq1ADuh4qSf0ly2YnFMgXANIefLMolw3Ee8Cy1Wmhag50MLEusx
	IVJaecLNH5+B9LahmhXMsr6xooO7xEKtzWH5u034sk99Li0KufpEKsTLAGj0asiDAJqxSQVlMjA
	O+f+XRiColuMC2hMReDPa4yNiSlV91ScdtpJkPvlexMZXP2bQZ59lUO+ZP4S0Jf4oopIkiEH9Ek
	VtPFnDFGkGBqKIJdzS9u9zMgZxqQ3ZQh2unoyVErLzpKns2OXWk23K4TKFicqwqNYQP5eIKAvVz
	MH3bBqJkm/mmnt+vKXW2AD9YfbpYIDVKY4V/StbAP2EPTbw2CfJBdCu+i19ffW0IL5sA3o3WHJ/
	DKuZ0+tRpTY6z9u3xc55FztxdFKFfRkytsM38x4WNVQqwjcq+2xhMevC1+CkPgzxlgCGc9lbFvP
	F8tRUHhlDSSptf+mtD6TkQ/5LwPAsAlHE+Jf3tQIjKPFjrIVJX6AaQdzfjf8gc/a/7CKLrNH426
	LUBfbgbXcSyRfhZXuAfhGaKVrD6ddjwnuD/SmmIPjyOkAzBbZcLXJ0J49aU6BOYb0NKKh6fh9yU
	i9YEGaUGdJhHtCezi87PU58+QmnLen6zDz7r7n164Gef/hgU=
X-Received: by 2002:a05:6a00:ac07:b0:8a0:5d8f:665d with SMTP id d2e1a72fcca58-8de2f19516cmr8199214b3a.58.1796644153643;
        Mon, 07 Dec 2026 03:49:13 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:13 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/3] net: fec: ptp: guard disabled PTP clock with tmreg_lock and preserve reload_period
Date: Mon,  7 Dec 2026 19:49:03 +0800
Message-Id: <20261207114906.2893788-1-shunsheng1218@gmail.com>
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

This series fixes missing fep->ptp_clk_on guards in the FEC PTP driver
and preserves an active PEROUT reload_period when a competing PPS
request is rejected.

1. Replace fep->ptp_clk_mutex with fep->tmreg_lock (initialized in
   fec_probe() before fec_enet_clk_enable(), keeping sleeping
   clk_prepare_enable()/clk_disable_unprepare() calls outside the
   spinlock) so atomic PTP paths can synchronize with fep->ptp_clk_on.
2. Check fep->ptp_clk_on under fep->tmreg_lock in fec_ptp_adjfine(),
   fec_ptp_enable_pps(), fec_ptp_pps_perout(), fec_ptp_pps_disable(),
   and fec_pps_interrupt(), and prevent fec_ptp_pps_disable() from
   clearing the shared FEC_TCSR channel while PPS is active.
3. Move fep->reload_period = PPS_OUPUT_RELOAD_PERIOD into
   fec_ptp_enable_pps() under fep->tmreg_lock after the clock and
   perout_enable checks.

Discovery, scope, and testing:
The fec_ptp_adjfine(), fec_ptp_enable_pps(), fec_ptp_pps_disable(), and
reload_period issues were found by source-code inspection with
AI-assisted analysis (not observed on production hardware).  Wei Fang
pointed out the same disabled-clock issue in fec_pps_interrupt() and
fec_ptp_pps_perout() during review of v1 and suggested replacing
ptp_clk_mutex with tmreg_lock.

This series only addresses clock-gated MMIO accesses, shared-channel PPS
protection in fec_ptp_pps_disable(), and reload_period preservation.
Separate fec_ptp_stop() teardown ordering, pre-existing PEROUT
enable/disable interleaving, and PTP core sysfs/ioctl serialization
(ptp_sysfs.c period_store()/pps_enable_store() not yet holding
ptp->pincfg_mux) are intentionally left out of scope.

Stable backport note:
Patch 2/3 depends on the tmreg_lock conversion in patch 1/3.  Stable
backports must include patch 1/3 before patch 2/3.

No physical i.MX FEC hardware is available; each patch was built
individually with W=1 (x86_64 and arm64) and applies cleanly to net and
net-next.  The series was tested in x86_64 QEMU (KASAN + lockdep) using
drivers/net/ethernet/freescale/fec_ptp.c with a mock MMIO clock-gate
detector, /dev/ptp0 ioctls, irq_work hardirq invocations of
fec_pps_interrupt(), delayed perout_timer hrtimer callbacks, a
multi-queue soft-reset model retaining FEC_TCSR/FEC_TCCR across
stop/open, deterministic mid-hrtimer_cancel() interleavings (clock-off and
PPS-enable), PPS-active PEROUT disable checks, and 200 iterations of
concurrent soft-reset stress (0 illegal MMIO accesses, 0 warnings).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

Changes in v2:
- Per Wei Fang's review, remove fep->ptp_clk_mutex and guard
  fep->ptp_clk_on with fep->tmreg_lock instead (patch 1/3), keeping
  clk_prepare_enable()/clk_disable_unprepare() outside the spinlock.
- Extend disabled-clock guards to fec_pps_interrupt(),
  fec_ptp_pps_perout() (clearing perout_enable when gated before the
  channel is armed), and fec_ptp_pps_disable() (returning -EOPNOTSUPP
  both before and after hrtimer_cancel() and propagating the error from
  fec_ptp_enable(), plus returning -EBUSY if fep->pps_enable is active
  so PEROUT disable does not clear an active PPS channel); release
  tmreg_lock before ptp_clock_event() in fec_pps_interrupt() (patch 2/3).
- Document how the issues were discovered in the cover letter and
  commit messages per netdev-bot feedback.
- Link to v1: https://lore.kernel.org/all/20261207070110.2593457-1-shunsheng1218@gmail.com/
- Link to Wei Fang's review: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/

Yaohan Li (3):
  net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
  net: fec: ptp: guard PTP register accesses when PTP clock is disabled
  net: fec: ptp: do not overwrite reload_period when PEROUT is active

 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 29 +++----
 drivers/net/ethernet/freescale/fec_ptp.c  | 95 +++++++++++++++--------
 3 files changed, 78 insertions(+), 47 deletions(-)

-- 
2.34.1

