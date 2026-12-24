Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075881;
	b=bxI/k4/BP8SsDhZorMutS5Sp0Z395J7WFvgOhN6V+s4N03anyZdVoI1gqjovJ0g0aM6v
	 tA4ibkTBbEFGD7Q+pmrMKpVtSEPKvKyeSafUuMEfAuPQhUKSCUwydVsaTMCctwZXxsZ0p
	 3RLgtbXbVziWgePd2F1FxW0LT3eOVxzb0WiDGc/hn7xfRG7ZuUP5IDTHdPHTZCnlygOGb
	 5iAnOpAH7M9NFAt93a19q+xdfYnN9Lh4IP5T1ocCOEJqYQdMAjynFIqu9lZBseSihhpDE
	 hKk3cRSzKSY3lROfssimCeCTLBScF2WNKzxcGMHOLewkH33Al5X3HOlGSHA5Flx6RfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
	b=nUvZmrXD0xpOiIRAFQ2CpuWjgDLiJ8x6dn2tfzjKwt2lXmeMll5ZNVEuVN+zaV5scCaK
	 sqbil4gaStqwhjiYPrz+J0u0WmXNForO8Zs3TiqQ6vSo0+uvfXZz7QtqUGBwvXslCTznH
	 YTkkQ8g//TJnAlGkwc/L54E9+srcQ7v+ILaKjddw3zSYMqSYDK7jhpRjhvm1CbpeoIDIZ
	 SrPahGCpzqZ4Aap5SNryCXG2TsVCRWytGbJrlmF7gEIPOPJe5hxvh3lAhhY54J79myzc1
	 JB+HPvz+sT+V5SoyWDun2A3tSx3wWvxs9n87ACh9gBF/Tx2oSGOna/U8ojeWJL5NpDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhoMi7aM;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EC9606A33F
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 01:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83EC9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhoMi7aM
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86621a2b4b8so1119480a34.1
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 17:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075879; x=1798680679; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=OhoMi7aMilbvfFA3NOIvwcmJL9cz+WagJ+D2gOmwrZ/wH0i222koM3leGEEorGUUL1
         M1Gg9/Cw50v9gmMNzzdg28n4WthI/DZhDLZd7eHxqj/6UNvEniATmeA3VIIxqdQoeBlR
         oGZOMyv8fdb3nNPFpGrf1yac3qKZW5m6ELvfPQgf6lpJjNdb9bGkkSeuiK1i5WAuX6ZR
         J+ddMpMfgbPTgT6rMRsasOr1wZBNfHScPVU4Ha52OorUbbTrz8jHbmLdCG7Fj9cx0ZL6
         FvvNlq3glK5pFwdmmpPy4Bjd3mbsPJQKQNFK22laHWO1vrVGCtDRMaEKZ3fSh+WgOgjK
         S0cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075879; x=1798680679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=Ua77/JBp3SHhfVeZzhv/jVj3D98vAyfsTD5rAXNVWLmCGiKqSGk+GKz/8YQLuyT+27
         zSyjpt/WDdJTcNjZnePfy9df9lblhCrGGrCuJWmX5gQImYXslpD4VC7tyj//QC8V4ZuJ
         c2c8W3kfmYhZXk0mnewBXoICzr5RuSXRIxI0MjXY9GN8JHroZ7NA5ydd0KWG8JilYbWg
         N2X66A/Rhj7dLtg52I4lqdesebO9TdZ8c+6RHs+W03IEWGqKv0k/zGTfY07XBA2Ysqu3
         Qw3NBQkLK636psnYUDu8vX+3NjOxyV6NG89pnIRdyEIcA63vxbyqJDqTVWBeLh2H3qax
         k2nQ==
X-Forwarded-Encrypted: i=1; AL+hErFDvwPal8TAH1JwFJpnDFa1nxjF3TOi/5tJj4P4rsgVWQvKnV6AnhHvCw1mHrqbAM9YRXk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGRLs5HHrbkIGcXyzppkQaQgWdtmUs791gutwlHMluA5Q0EXPNr
	BGQW37L1DriAglQj9cqEwZsTUqmbAmwyAmRQQwBnwgZoP8G0fMvpqFh1
X-Gm-Gg: AZFdTZdlfCel8Ia+x6Ug1nHdkuC8Zt68xq3yM7q2Ta+VUhNJ8UPgavqZII/3IbAdiHf
	MC3pprKE+lvs6I9VNiZTBmwSL2cHgl1qyVgMUle8Z73zpeaMv/eMEQGAkZ4xsQh0b+KVsDnoB2t
	ttyaImF1082W4Xa3hqlPlPV368bqOyUwNqJJDeN8hs5GzaeEB7XFp8e/5LOsZjgJ38s3GWfYhVs
	2KD5lMsv4kceb/Mbw4Oq3cPGCCCZshLe9JpAZnexzaaxg3P+oweTOmOH2+5ApbjYnHdN0g/P8jF
	gi87twpv3WGnRUV80eMk4dkaQM+03biN1aGViGmOEHj5JxUjuOt8t9+hW79ff6m12s+t5TuNZk2
	G+mp5Dh19AE93CAS00I9+M6genwGHMCqW8zzwa+VYL5+oLSEyhC17jg3a9Fcp4PQf+8K/z3qeC0
	+GDID9m1fdQdXXP1MizV3/O2TA+JlK8CVms6HRyQxHlPX/t+MaSDhPrcIZHSmfqsHYDcXbVUvyJ
	SieWJvcZfnK0GCMbje7u9Md72j233NhRarc+wjQhRxwX0Jg979uAREnXyzMrejvuksV3/Y5TYnA
	Y4S9WAWmr2SbzBc7yOUlBRqadl3gqKrcl5TE7E2VH37KMs4BuZlUXtoTLI2zNu6gG616o1oQP8f
	ZZM5d8wDWFp3GrT0XN2jYHORCY1m3yoPJ48OtBOzvmDp/sZMa34aw83GYCBkLEmWOaQkgZ9x1iQ
	aq9yfzxyaH45I5
X-Received: by 2002:a05:6830:2b29:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866840bed12mr5732247a34.26.1798075879317;
        Wed, 23 Dec 2026 17:31:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:18 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 02/12] clocksource/drivers/timer-sp804: Release the clocks of unused timers
Date: Thu, 24 Dec 2026 01:30:18 +0000
Message-ID: <20261224013057.3518964-16-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

Integrator/CP has three timers and the driver uses two. For the third one
integrator_cp_of_init() unmaps the registers but keeps the reference to
the clock. The same happens when a timer has no interrupt, here and in
sp804_of_init(). A failed clock lookup leaves the registers mapped.

Release both. When the clock cannot be enabled, sp804_get_clock_rate()
has already put it, so leave these paths alone.

Fixes: 870e2928cf33 ("ARM: integrator-cp: convert use CLKSRC_OF for timer init")
Fixes: 7a0eca712118 ("ARM: timer-sp: convert to use CLKSRC_OF init")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-sp804.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-sp804.c b/drivers/clocksource/timer-sp804.c
index d69858427359..b1790edef6b8 100644
--- a/drivers/clocksource/timer-sp804.c
+++ b/drivers/clocksource/timer-sp804.c
@@ -318,8 +318,12 @@ static int __init sp804_of_init(struct device_node *np, struct sp804_timer *time
 		clk2 = clk1;
 
 	irq = irq_of_parse_and_map(np, 0);
-	if (irq <= 0)
+	if (irq <= 0) {
+		if (clk2 != clk1)
+			clk_put(clk2);
+		clk_put(clk1);
 		goto err;
+	}
 
 	sp804_clkevt_init(timer, base);
 
@@ -383,14 +387,15 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	clk = of_clk_get(np, 0);
 	if (IS_ERR(clk)) {
 		pr_err("Failed to get clock\n");
-		return PTR_ERR(clk);
+		ret = PTR_ERR(clk);
+		goto err;
 	}
 
 	/* Ensure timer is disabled */
 	writel(0, base + arm_sp804_timer.ctrl);
 
 	if (init_count == 2 || !of_device_is_available(np))
-		goto err;
+		goto err_put_clk;
 
 	sp804_clkevt_init(&arm_sp804_timer, base);
 
@@ -402,7 +407,7 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	} else {
 		irq = irq_of_parse_and_map(np, 0);
 		if (irq <= 0)
-			goto err;
+			goto err_put_clk;
 
 		ret = sp804_clockevents_init(base, irq, clk, name);
 		if (ret)
@@ -411,6 +416,8 @@ static int __init integrator_cp_of_init(struct device_node *np)
 
 	init_count++;
 	return 0;
+err_put_clk:
+	clk_put(clk);
 err:
 	iounmap(base);
 	return ret;
-- 
2.56.1

