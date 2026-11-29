Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981096;
	b=BOpRoVDQKjW5qPTbeEF8PSIEwXSlxIBg5xCuZMjpErocoxL9k1Dr3Q+7zZ6pmhP9sZY0
	 zVMPu45zGpBiuab0ONyAh9piZ03a7TKN2WDlCO/cadmNdDHd113NO26KOUM4xv2l989Wb
	 qG92qL6iiixfiA17myY6LYnYSnrOWJN/rzJk84GTCuu+DCoPaW/eZCdKl10tCLEfcXl4d
	 CFyQlUnN4lykn2fxuvUu4ckp/h0+KBJQSY2/QZ0ZL6lb1iu2gb+xlNjiACxxBTyyYWnl8
	 kK8sZCMY6zPex2qw+zJlxgzxluMW7iz9NMk2POZgvYCdhl0qBsj46voivm7rQL2gw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=;
	b=MOIkuo9pIHWpsK1G2y95nVbapu1hbLSDUB0HqHC2HPg0t8+3tQups3rjLcdVTOIcFzD4
	 oYkUWioicpiN2ILyKWctDsICTMPLdK451s/yzdSxZRvxMRomO+yPFpxhO/3wPWsC/hOlH
	 SliRNHnJK3PQ3G1BjIiWDgGPeAchccQi665vxXg2ffwF9B1YtO17ZrhWN05/8oLKZFYX4
	 h63WVD9Xkshl8TDUynmtVoaFqtWlRG7kHN3iMe77mJBLkEfo3WgrUeCGxgYOa3UFXPZ8m
	 yM7GkJRw8PPXkJMYfQOaLIT2rO+YFy8uwpXDZyfAzQ6epzaex/Ib+CXAL/5cvhHDmJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyLZBvip;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402E5606A31C
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 19:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402E5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyLZBvip
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso6489617e87.0
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 11:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981094; x=1796585894; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=;
        b=MyLZBvipSuXnt7DuAKdcrOAFyLZhgjQA4Gi7d38AaqtcTrBKp+gEK313gZTUKlbBIn
         Xi1MpmBP0HZvlDiOyQpEUOhvNnqqbIB9jRGD6aSWHqWaxNDFFYVz59+c4NZQfngAo48C
         1Xbsvp8S3BuIsfCu34C5toxwF2nPcQlWze5vJAN79RjtRKWe98TLQ0YKNmma2Jy9TWni
         O5kCosBf8HWmvT8X9YBwYrGDABF3Ks4ZgBD1PZbyn6Uj9WQ5GZB+S7DxHd43AUWTOQwW
         hPOrvC0ojqRVqQ7zcgVWGpl1JpuCJuUeKgmTtQTmjLfqxk/OrfjwGKvKLFv98FArh4Pe
         ZyWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981094; x=1796585894;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=;
        b=st40+x99AwsWd0u5AnnLECa2DW7+O5gmnuA0RGKWbckeD7R0FjNQ4FIL77az0Jeh7U
         ELLmfLjaXxJ+ygtrOrjENzA5/hPswhowMfWKsu7m46lDx6ULs97N/dqvxkid7fCBqAvP
         sykkJu3vxQ/0dsFP+XQ7Y95mWN0ELIgFM+3/1qTUtFJ/UMLP9HoUkRB8FLkRbplsp2L+
         hqGy1SsKe6nVqwfCiiplw+XEHoCT/LbBvUP0i5FKcpEpbg5Z1+454yGaIaBSL43X+Cv0
         2dVzQKaB0aLbhKVngJIkTBFb755Zj9yPKPyCthmfzEn155YTgSSqag8o1qD/mu2S5QYG
         NAyQ==
X-Forwarded-Encrypted: i=1; AL+hErE19KFusaIHnNDl9h6H7wqLYJdOf21D1L4RBZR8lMDWHQ/hdMJd1TumOc6037Prr6ejaWU=@lists.linux.dev
X-Gm-Message-State: APuU4Z8eg+SRuyX3+AJPPhr9L97EZHV24rbM0NRw3v6Mbf9cDeZvC7WU
	pPN9ghEg4BfLbPiZCoCKYx9XBYX2F0RLd+bTDbotIl7+UOBH7Mj79jj6
X-Gm-Gg: AZFdTZcYsCeGrWjIQ2rL85GhDlGcG/e2Lh3jbIo20At4bc8WlSamZTRz4wCSbZloJcB
	Rr/wDgf7ilAVOgwKyrC0PtDBSaEvk6H/CDmxd4KH1/J1fphJClcL9SJMNFMb5GP+n2iWqokAuPo
	HjKVRZ7bJzhDQISAtwfZ+NgYyzZ8HZumIEgVcN4yfCn5jy6vnkbgAwxQEzacTIs+fYDPXm/TLOu
	8XuopWWfAb7Se/klMtPm4x51VQN5UoHfIvh2Q9DzJdvmG0XTpWfl0Dcd3UOWuiqRHJUqG/DwQSq
	DrlJoiexBAf4xwk1N7GGedvpI27o+gMPrOZH3tVnmBWBh9YdqD99ciFMMqSykAkAT82l5zBLvNU
	olB8KBrbNXMGTFt5mx82bAw/1niJP05lDmtBRi1OQpCmKYiPvluTOlAb5fgUAjzenQMuZ8I5J3j
	aMaon33DYz+lhLJAsqrd/DElG8WGW3G4cipFGPrQZR532SxspuukhQZpjhpITeid8WG+JOZn1Ym
	T2rVIM1jeTfnM2+YxeM/GJjHBNp6cBX0D9MoSrM6TF+gkqq+nwt+QOmJ1snMOk11UMVEEmnp5Ym
	Lsbg6AEg0bWJtcax2xg02SpEN1K9Hg==
X-Received: by 2002:a05:6512:224d:b0:5bf:d0d5:3b12 with SMTP id 2adb3069b0e04-5c1bc805a72mr11263152e87.42.1795981094205;
        Sun, 29 Nov 2026 11:38:14 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:38:13 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pmdomain: imx: gpc: Abort power-on on reset clock failure
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

The i.MX6 GPC needs the domain's reset clocks running during power-up
so reset can propagate to its peripherals. On i.MX6SX, the PU domain's
GPU clock can fail to prepare when it uses a PLL3-derived parent and
PLL3 times out waiting for lock on first prepare. The driver still
requests power-up, disables and unprepares the failed clock, and reports
success. The unmatched cleanup can trigger clock framework warnings.

Abort before issuing the GPC request if clk_prepare_enable() fails.
Unwind the previously enabled clocks in reverse order, call
regulator_disable() if the domain supply was enabled, and return the
original error. Have both DT initialization paths release their clock
handles and return the error before initializing or registering the
domain.

The tool traced the error paths,
ran git diff --check and checkpatch, and built the ARM i.MX6 GPC object
with generic PM domains enabled and with PM disabled. Runtime and
hardware reproduction were not performed.

Fixes: 00eb60a8b4f7 ("ARM: imx6: gpc: Add PU power domain for GPU/VPU")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/pmdomain/imx/gpc.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index abca5f449a226..d881e4d61a40f 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 	}
 
 	/* Enable reset clocks for all devices in the domain */
-	for (i = 0; i < pd->num_clks; i++)
-		clk_prepare_enable(pd->clk[i]);
+	for (i = 0; i < pd->num_clks; i++) {
+		ret = clk_prepare_enable(pd->clk[i]);
+		if (ret)
+			goto disable_clks;
+	}
 
 	/* Gate off domain when powered down */
 	regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
@@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 		clk_disable_unprepare(pd->clk[i]);
 
 	return 0;
+
+disable_clks:
+	while (i--)
+		clk_disable_unprepare(pd->clk[i]);
+	if (pd->supply)
+		regulator_disable(pd->supply);
+
+	return ret;
 }
 
 static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *domain)
@@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 	}
 
 	/* initially power on the domain */
-	if (domain->base.power_on)
-		domain->base.power_on(&domain->base);
+	if (domain->base.power_on) {
+		ret = domain->base.power_on(&domain->base);
+		if (ret)
+			goto put_clocks;
+	}
 
 	if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
 		pm_genpd_init(&domain->base, NULL, false);
@@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 
 genpd_err:
 	pm_genpd_remove(&domain->base);
+put_clocks:
 	imx_pgc_put_clocks(domain);
 
 	return ret;
@@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 			if (ret)
 				goto clk_err;
 
-			domain->base.power_on(&domain->base);
+			ret = domain->base.power_on(&domain->base);
+			if (ret)
+				goto put_clocks;
 		}
 	}
 
@@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 genpd_err:
 	for (i = 0; i < num_domains; i++)
 		pm_genpd_remove(&imx_gpc_domains[i].base);
+put_clocks:
 	imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 clk_err:
 	return ret;
-- 
2.34.1
