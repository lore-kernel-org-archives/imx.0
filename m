Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644160;
	b=jC/Qu8068RBivvSZFBwng4mseCvraxxM4srMm8j5kMt0ZTKyX5Xr5I4jxg7/OazD31pU
	 LBQySyMqtXMIsK89gl+wMt1jWE6xSF+ZxyDtRMyyyc/pFIx4C1trrGRMo3tPxLnYJ5RtI
	 IFA9LncYPBFL6ss1ZEBD8GVq47zO+cdlACQbCiHWEnHhn67ymJk/XSjsIU0wfT1clldaJ
	 3jJDBRcfu5tJKM1vb9wCJg57lBpzuHI4ubXsW+uvd0q/ePFI5JegvcVUqJPieTO0FjAj3
	 saWcoSosc3++nc6c8VmwrHFkzTPgb6a+u/loycxbFusaiJTaDVDCK5UtX2jNZavAMCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
	b=FPMm0pKXOV9mIa3h2+WasAK1v/CBDMAIL490pYFTHFDBKMffLARS7w+jtydHiiCJ9RPs
	 Y+aobSzxcn4Kxkk5VqmBUDCoF9uspYr+hRldZ1RJ3Mk7UjB4Swkw2S9ns3LYQlO/T+2ae
	 6rds2KN5UOBEmf72tTaqKcIOm9LgJFCUK8GxiOg/CH/H9IGtQo0DM6lvNSNLWtIrvyvKX
	 aGSh7r9m80Aofby55w6df/4JaFbgZRvZrRdkdjwbLY4GosfS/0HpNCuR1NPBTuxE9Y5o/
	 wceg6bU3761a+MMtPQ9g/bwB1N0u2R2wMOgq/Tm7Viq2/vZdJ1nT/GDySzXEQ4P5/zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Kc/WrW2f";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76700606A31D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 11:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76700606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kc/WrW2f
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso547362b3a.3
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 03:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644160; x=1797248960; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
        b=Kc/WrW2freyIA7CGqv43y8N+HxYykIPUglgPI+B0Lft2ra6iEk0IoZ8+MECxQ7uOGi
         VNrGBmuI+px7zzOBD7o8TZRwt3xHIhXqFpaIqF+xEeFp7LIzrVxPGMpPyBYdyTc0QezP
         W8mE00qegh3OnnQwOEqzHJ18sw1hNma/ms0uCifakO8Nvl2NF2Dbl9caB9v7a+v7nvLG
         tmIFFM1W+lCPNjKJDWxnKwB7O+f14iTeC7emaFa2jNcDyjGl/KQQ4tAPBmFaodN0KimF
         RyOxqUJj5QgKUE5f/sXm6LaYDgaTFvRkbIgbPpNX3Hesg45VFAHMH7kSEnWbQ040PRJy
         Kv/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644160; x=1797248960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
        b=Eog/VjZXZBYCsZZC2O0vAfxNHC/YjFdLou8XsRr7v814RGyLpfs2HqvG5u8zhnL8U9
         ZPUHiKFivJohqN/ofNy9IzG8uE5u2cSG+xvD7IsOvEIA78oelZisr9glRD8NDyyJP4lF
         v1kftAzoHKDobSlBZWXV0MzudB0fMwt/X/GvFD+GXReMIvT4atfbaksYJG7Ra1CkdfJR
         H4jb06oHrijElNqNHMNmh3vOouZ0o5epw9yYn5j7p3tmQvOl9tE7nf9Jw1mhnhMr7tso
         Tro0yD0dlAy2qvN8F3OmwSUPB4NjMqHJQPff9HYUNAa8lv9TKl7Hl/Ginsi677nYBxXe
         kPTQ==
X-Forwarded-Encrypted: i=1; AL+hErFbOopcuhSfOn5+uIGsJYwZPUIg7aCYBoX3Ucb1LYQ5m9qA2I1NY+xFLdrCTr/kQ4wrmGk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+LBljB0P6O+WqpkdRQDtRKI0r3t/muxbbzM+jC0rrXGy0EUXJN
	X5p1lrQ6+OVK8CYR560GghCF5PGm6pT57iC+MO4xr5QIzSJefEQNly7s
X-Gm-Gg: AZFdTZfDEky61gGDoEtnNSIHuDlegznS7gyyG6eGDKRFj2i9OhgsHPoa+QAQmP0aAhd
	806d6Sid9ZMwCadVe4mLrJ8l634ZN+qWWKFWeDK/VByK4Ni5NUVzD66LbK3+aw4XJjbvxNQs9hG
	NBBjvWXzDDumJACMV0p6mwRBfVMN5vcuZ6zu8Mvj4/ApGDa+VLRAhXuqD1C5nwKwEqtF2UYekXs
	72Gjzz4kY+6g8lb1v65QUhjsZ91pnfSqAc+QDmoYJz7caDuL8HkUjhOmT7q4FtONjJpf1Dg7rBT
	IFMhIDTOGDKaFbmd9y51kmJ9P02oubCIt/FOhiOOgrGoIdHC8JTZ+05maVutzxI33xk8NH0KyWU
	Kx9RtEHH924kx9oJoBMrZEKE+Sxu3ldKkpMFfrPBpHozy+NNJ/5D4xfuVfKI1Xh71ngJI5o3O5b
	srQfjAAHrDVAkaPVtabHn6sJhx8nGLrqjZp7QpwkoayqbD278EZKl0JojRjfstg4CBpTsx7yC2P
	PskWGzzUhRMYfAcDXoYTXaqlVLvCaczLbLNSQR7mGusTas6dTBQJ6jhiOGaOkHGjeq0yEcEqxBu
	DpKf8Y5Q2aEC4jwA+Az7a4f98nCdYFhbLg09A9Avl/0RaNTFbGmCU6MmynEwsuoZrXNomxHkggi
	yUoarbc3V6gY4BY+FXEP5NgDiQdnggsE3s7aoR0dvkeCzbvQ=
X-Received: by 2002:a05:6a00:2d21:b0:89e:ba55:119a with SMTP id d2e1a72fcca58-8de2e5ccef8mr10135513b3a.47.1796644159573;
        Mon, 07 Dec 2026 03:49:19 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:19 -0800 (PST)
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
Subject: [PATCH net v2 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
Date: Mon,  7 Dec 2026 19:49:04 +0800
Message-Id: <20261207114906.2893788-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207114906.2893788-1-shunsheng1218@gmail.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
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
clock calls are never made in atomic context: set ptp_clk_on after
enabling the clock, and clear it before disabling.  Clock
enable/disable calls are already serialized by single-threaded
fec_probe() and the RTNL lock in open/close and suspend/resume.

Suggested-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested individually with W=1 on x86_64 and arm64; applies cleanly
to net and net-next.  No physical i.MX FEC hardware is available;
verified in x86_64 QEMU (KASAN + lockdep) with fec_ptp.c under concurrent
hardirq, hrtimer, and /dev/ptp0 clock-gating stress (0 warnings).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 29 +++++++++---------
 drivers/net/ethernet/freescale/fec_ptp.c  | 36 ++++++++---------------
 3 files changed, 27 insertions(+), 39 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 8831da37326b2..23b2b0ccd6034 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -600,7 +600,6 @@ struct fec_enet_private {
 	struct clk *clk_2x_txclk;
 
 	bool ptp_clk_on;
-	struct mutex ptp_clk_mutex;
 	unsigned int num_tx_queues;
 	unsigned int num_rx_queues;
 
diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index f7636f23d1ebb..f4152a94cea41 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2892,6 +2892,7 @@ static void fec_enet_phy_reset_after_clk_enable(struct net_device *ndev)
 static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 {
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 	int ret;
 
 	if (enable) {
@@ -2900,15 +2901,13 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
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
+
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
+			fep->ptp_clk_on = true;
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		}
 
 		ret = clk_prepare_enable(fep->clk_ref);
@@ -2923,10 +2922,11 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 	} else {
 		clk_disable_unprepare(fep->clk_enet_out);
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
 		clk_disable_unprepare(fep->clk_ref);
 		clk_disable_unprepare(fep->clk_2x_txclk);
@@ -2939,10 +2939,11 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 		clk_disable_unprepare(fep->clk_ref);
 failed_clk_ref:
 	if (fep->clk_ptp) {
-		mutex_lock(&fep->ptp_clk_mutex);
-		clk_disable_unprepare(fep->clk_ptp);
+		spin_lock_irqsave(&fep->tmreg_lock, flags);
 		fep->ptp_clk_on = false;
-		mutex_unlock(&fep->ptp_clk_mutex);
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+		clk_disable_unprepare(fep->clk_ptp);
 	}
 failed_clk_ptp:
 	clk_disable_unprepare(fep->clk_enet_out);
@@ -5322,7 +5323,7 @@ fec_probe(struct platform_device *pdev)
 	}
 
 	fep->ptp_clk_on = false;
-	mutex_init(&fep->ptp_clk_mutex);
+	spin_lock_init(&fep->tmreg_lock);
 
 	/* clk_ref is optional, depends on board */
 	fep->clk_ref = devm_clk_get_optional(&pdev->dev, "enet_clk_ref");
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187020..860f4b6955229 100644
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
+				spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
-				mutex_unlock(&fep->ptp_clk_mutex);
 				return -EOPNOTSUPP;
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
2.34.1

