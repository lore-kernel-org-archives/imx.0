Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904596;
	b=QYeOoUnZFTitmATUj7qQdcLhnF42fR/LsUtc0MlJ2/Jqnf8zfB0FchJTRKYS9YtKpYXP
	 /2fdFy49lH1hvzWTCiYLWgFZ9Yn5W+IlSM2wbcwGZYsfqWYQEBJ2oOqQ33kHgo1/+ISy8
	 Bep1441iNGiZCWICx3wUv8E5Hrp/tWxwSXUaOA0FNkt1LVFYIfvENOBXsup70654jwW0l
	 MZfjecjwYZ0ALfG8anmDDRK7x2FmrqZ3la3fk3w5BsikEoFQiILfVU17/dmXmA8lnim9G
	 Jb9jsocZtVqmyYwmQMj9JKxOyXlqRZRwtI9gPBSIRBgCTEaqL6lIHg+o2jhwlg2Cong==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zdl4DJeYyIxsua2c2vLZvLhSemASX+BKmdl5yrd2Ooc=;
	b=LG1W8rLIyAlTgQK5yC/NDIIjY25ws32r1cQrDFF4Gp2PRs71VkuPQtxlpioVidkuocPX
	 ytB6WFn7ZW3xy2N0y/i095FS9QbNHSTUBKxeaRzvcKkDi6Z3LO9GX+CY8tf1bO5vnq7Rn
	 upSnRmjDnQCTym+Z8KU39ZB/uX7lzIVxzfyhbq5Jxo+1AFTCxD++VKlhBV9i5SgbCXFgt
	 R5BWl+p9k+iAeay15lRh9icr6/egdX20qyd+6HvSe2CRuOpkN9se2rYD0pFI+cP6xvK7Y
	 CKE/BGnIIkQVOSQcKiUv2z+QU1fjGMPAomudtjZzJXoZh9LnAvBQUFNfbOojbPDPlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjd7z5jl;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E0C606A683
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 01:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E0C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjd7z5jl
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso389053eec.1
        for <imx@lists.linux.dev>; Mon, 21 Dec 2026 17:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904595; x=1798509395; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdl4DJeYyIxsua2c2vLZvLhSemASX+BKmdl5yrd2Ooc=;
        b=sjd7z5jl0cEyRctKQ5x00dKDmv4XHk3FnAjs6K8eY0t+lNXc75KLgUXOBb/ow5nNYA
         WQJZK0qaB8hTIKi7reyVtorwMts0EChLmrIdN62dwDHYsDfSzgWBbsBc029lwyYu84/q
         4KkMXyAhSp5vZiqvIOW5NlYsWB/t8pmmycsnJQXRnZh+NKNJ2jz1L8IHJFZcPjAj3i8a
         9pgD0siS2WiRSe2l6Wpnqi3Ll7Kn543LmaomgzdCIhgCNrH8r+rXXh+W7rGWP+xMO+wV
         B7To3OSauKuRl6357wVM9GIhnnQ9XnhJ2j+OM/yrFH8hMW5UfwCX1tj88izifgKu5l8V
         g7rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904595; x=1798509395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zdl4DJeYyIxsua2c2vLZvLhSemASX+BKmdl5yrd2Ooc=;
        b=rWenwtR4v0Srf+ok0lEZGJFwu9QZ/F1HzA4VQmaKzCB8JnBBBDOnTj9lPHnmahGSII
         OsBiYTgU3Kso0+DXJ/F9P0r5Vr5UG9LZdpxfsWGgOcuS2cET/WIzyUmWEE0/yN0uOtE+
         PAMtByWIs4IyQITz+W46y9uv1CIjJxUfGMDWeNpMr6I93xea5L0ccxqEF1AbYiLkX+Ev
         m1gJO9gEWy3tFaG9iwWYJkxLDWclr8i027c1ARYcV/MQKFTMxJ4xhOpZatrrB95bTzr5
         OkGSVRG1vrS6uUP9MNtki9Yw9YHrkAiMcC1sIB0o8abipfTqrVxNX8WasM7NSi6k5K+G
         S4vA==
X-Gm-Message-State: AB4q+uH6lnLHUhxI2pyqdNCrZ9M2X/aJSqmmdR17lc1KnhqlhEfZ6c0Y
	jj9pGVk+ahq9wDecOEQK9xukDjFv0GDTodB2shVbiewNylOuEK1vRAVJ
X-Gm-Gg: AZFdTZc6Jx2rvjErHeW22HaNFAeX77nFeZ9/uf3OFaOy8lMmXx2QA6N4zcLuscZm9Rq
	2IOClEgSf02z2wm6BdcPvRVRiz9bVcCcCO2CxIYpm6qFMcpw/Y9THlbiw3XSg7wWzvSHADCZCW9
	B+ZUHVZ4m066qdVJHqjS7/RXWtSso42bfv8JX9qHaK8WlFcw3v1RA+5DwMfo172cZVZxqhGAcFz
	ziFCjrmNNORdP4sJsTlIwelC7PiORgACK9iVC338JVTyHQT5p0ai4uqWvlie/cYRPHRJEPGvCAs
	P7SjdJkXITqbJ6mxjRYcbfn0vrG3vcAcCQR7pzM+IHREo4ye2MVfD8IZbvsqWyUuVrpJwR/eWV/
	swgbh+idIe0ESHIANhrzZOObX9n5w5JHdC/AIesvcIL1vvAwCwPOwiJTlvY5IXC3wSYPlZ4JsrW
	OUUmPLqulhNCOe0EFdFtH2Dj1mECmScYG+E1mBYd+RjkYymPLvGw/lCvLj86R0WxSjyY728UIbJ
	W1+rKpqKYNhrpB9gzmrSn0xPhKrSOlvAszNQ1m+amueqcTgoKiw4V0dstwp9uZ2B0bPg9YMWw4R
	D+OIyPd/MKr5+/QVzxx/8eDvOhByzNzo2UQ6IOvja7S6/okeUWXC4fTN1q7PSoE/IBZLaAHUOeB
	mvSygUXKfO4HSZqhq1dCz7rcYys8KEWUMHvtuBSHZSQGllKY+yTPL25xFDo+6c/DraLtd
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr738831eec.12.1797904594672;
        Mon, 21 Dec 2026 17:56:34 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm30703302eec.9.2026.12.21.17.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:56:34 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
Date: Tue, 22 Dec 2026 09:56:22 +0800
Message-Id: <20261222015624.1526804-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222015624.1526804-1-shunsheng1218@gmail.com>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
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

Guarding PTP register accesses in atomic contexts such as
fec_pps_interrupt() and fec_ptp_pps_perout() cannot use the sleeping
fep->ptp_clk_mutex.

Remove fep->ptp_clk_mutex and protect fep->ptp_clk_on with
fep->tmreg_lock instead, initializing fep->tmreg_lock in fec_probe()
before fec_enet_clk_enable() runs.

Keep clk_prepare_enable(fep->clk_ptp) and
clk_disable_unprepare(fep->clk_ptp) outside fep->tmreg_lock so sleeping
clock calls are never made in atomic context: set ptp_clk_on only after
all clocks in fec_enet_clk_enable(ndev, true) succeed, and clear it
before disabling clk_ptp and the other clocks in
fec_enet_clk_enable(ndev, false).  Clock enable/disable calls are
already serialized by single-threaded fec_probe() and the RTNL lock in
open/close and suspend/resume.

Tag this conversion for stable backporting as the prerequisite for the
following atomic PTP clock-gating fix.

This revisits commit b353b241f1eb ("net: fec: Use a spinlock to guard
`fep->ptp_clk_on`"), reverted by commit 01b825f997ac ("Revert "net: fec:
Use a spinlock to guard `fep->ptp_clk_on`"").
Unlike that attempt, initialize tmreg_lock in fec_probe() before its
first use and keep clk_prepare_enable() and clk_disable_unprepare()
outside the spinlock.

Suggested-by: Wei Fang <wei.fang@nxp.com>
Cc: stable@vger.kernel.org
Reviewed-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 32 +++++++++----------
 drivers/net/ethernet/freescale/fec_ptp.c  | 38 ++++++++---------------
 3 files changed, 28 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 8831da3732..23b2b0ccd6 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -600,7 +600,6 @@ struct fec_enet_private {
 	struct clk *clk_2x_txclk;
 
 	bool ptp_clk_on;
-	struct mutex ptp_clk_mutex;
 	unsigned int num_tx_queues;
 	unsigned int num_rx_queues;
 
diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index 2d1478a2b0..804bad7fb1 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2897,6 +2897,7 @@ static void fec_enet_phy_reset_after_clk_enable(struct net_device *ndev)
 static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 {
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 	int ret;
 
 	if (enable) {
@@ -2905,15 +2906,9 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 			return ret;
 
 		if (fep->clk_ptp) {
-			mutex_lock(&fep->ptp_clk_mutex);
 			ret = clk_prepare_enable(fep->clk_ptp);
-			if (ret) {
-				mutex_unlock(&fep->ptp_clk_mutex);
+			if (ret)
 				goto failed_clk_ptp;
-			} else {
-				fep->ptp_clk_on = true;
-			}
-			mutex_unlock(&fep->ptp_clk_mutex);
 		}
 
 		ret = clk_prepare_enable(fep->clk_ref);
@@ -2924,15 +2919,22 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 		if (ret)
 			goto failed_clk_2x_txclk;
 
+		if (fep->clk_ptp) {
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
+			fep->ptp_clk_on = true;
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		}
+
 		fec_enet_phy_reset_after_clk_enable(ndev);
 	} else {
-		clk_disable_unprepare(fep->clk_enet_out);
 		if (fep->clk_ptp) {
-			mutex_lock(&fep->ptp_clk_mutex);
-			clk_disable_unprepare(fep->clk_ptp);
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
 			fep->ptp_clk_on = false;
-			mutex_unlock(&fep->ptp_clk_mutex);
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+			clk_disable_unprepare(fep->clk_ptp);
 		}
+		clk_disable_unprepare(fep->clk_enet_out);
 		clk_disable_unprepare(fep->clk_ref);
 		clk_disable_unprepare(fep->clk_2x_txclk);
 	}
@@ -2943,12 +2945,8 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 	if (fep->clk_ref)
 		clk_disable_unprepare(fep->clk_ref);
 failed_clk_ref:
-	if (fep->clk_ptp) {
-		mutex_lock(&fep->ptp_clk_mutex);
+	if (fep->clk_ptp)
 		clk_disable_unprepare(fep->clk_ptp);
-		fep->ptp_clk_on = false;
-		mutex_unlock(&fep->ptp_clk_mutex);
-	}
 failed_clk_ptp:
 	clk_disable_unprepare(fep->clk_enet_out);
 
@@ -5327,7 +5325,7 @@ fec_probe(struct platform_device *pdev)
 	}
 
 	fep->ptp_clk_on = false;
-	mutex_init(&fep->ptp_clk_mutex);
+	spin_lock_init(&fep->tmreg_lock);
 
 	/* clk_ref is optional, depends on board */
 	fep->clk_ref = devm_clk_get_optional(&pdev->dev, "enet_clk_ref");
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187..2e634d3eff 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -445,16 +445,14 @@ static int fec_ptp_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
 	u64 ns;
 	unsigned long flags;
 
-	mutex_lock(&fep->ptp_clk_mutex);
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
 	/* Check the ptp clock */
 	if (!fep->ptp_clk_on) {
-		mutex_unlock(&fep->ptp_clk_mutex);
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		return -EINVAL;
 	}
-	spin_lock_irqsave(&fep->tmreg_lock, flags);
 	ns = timecounter_read(&fep->tc);
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	mutex_unlock(&fep->ptp_clk_mutex);
 
 	*ts = ns_to_timespec64(ns);
 
@@ -479,13 +477,6 @@ static int fec_ptp_settime(struct ptp_clock_info *ptp,
 	unsigned long flags;
 	u32 counter;
 
-	mutex_lock(&fep->ptp_clk_mutex);
-	/* Check the ptp clock */
-	if (!fep->ptp_clk_on) {
-		mutex_unlock(&fep->ptp_clk_mutex);
-		return -EINVAL;
-	}
-
 	ns = timespec64_to_ns(ts);
 	/* Get the timer value based on timestamp.
 	 * Update the counter with the masked value.
@@ -493,10 +484,14 @@ static int fec_ptp_settime(struct ptp_clock_info *ptp,
 	counter = ns & fep->cc.mask;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	/* Check the ptp clock */
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 	writel(counter, fep->hwp + FEC_ATIME);
 	timecounter_init(&fep->tc, &fep->cc, ns);
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	mutex_unlock(&fep->ptp_clk_mutex);
 	return 0;
 }
 
@@ -566,13 +561,12 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			start_time.tv_nsec = rq->perout.start.nsec;
 			perout_stime = timespec64_to_ns(&start_time);
 
-			mutex_lock(&fep->ptp_clk_mutex);
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
 			if (!fep->ptp_clk_on) {
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
-				mutex_unlock(&fep->ptp_clk_mutex);
-				return -EOPNOTSUPP;
+				ret = -EOPNOTSUPP;
+				goto unlock;
 			}
-			spin_lock_irqsave(&fep->tmreg_lock, flags);
 
 			if (fep->pps_enable) {
 				dev_err(&fep->pdev->dev, "PPS is running");
@@ -604,7 +598,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 
 unlock:
 			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-			mutex_unlock(&fep->ptp_clk_mutex);
 
 			if (ret)
 				return ret;
@@ -681,13 +674,10 @@ static void fec_time_keep(struct work_struct *work)
 	struct fec_enet_private *fep = container_of(dwork, struct fec_enet_private, time_keep);
 	unsigned long flags;
 
-	mutex_lock(&fep->ptp_clk_mutex);
-	if (fep->ptp_clk_on) {
-		spin_lock_irqsave(&fep->tmreg_lock, flags);
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (fep->ptp_clk_on)
 		timecounter_read(&fep->tc);
-		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	}
-	mutex_unlock(&fep->ptp_clk_mutex);
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 
 	schedule_delayed_work(&fep->time_keep, HZ);
 }
@@ -771,8 +761,6 @@ int fec_ptp_init(struct platform_device *pdev, int irq_idx)
 	}
 	fep->ptp_inc = NSEC_PER_SEC / fep->cycle_speed;
 
-	spin_lock_init(&fep->tmreg_lock);
-
 	fec_ptp_start_cyclecounter(ndev);
 
 	INIT_DELAYED_WORK(&fep->time_keep, fec_time_keep);
-- 
2.43.0

