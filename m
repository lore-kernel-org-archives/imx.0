Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981064;
	b=sx0FdOss0r2dc9pINoRXDwlI8NR/8m4BMYCZGmOPxobbJr2Nn0E3gbnvIWxQ1Q0UXiow
	 pS4eah4bfGEqLSrDMoOpLSlNeR8DgG+0fPLzk3tIVYDWkXa/jn+n59blDOo+8xgIdVeh+
	 ul8CXiWIltOGvay93VrXL3I1TYIpUwrVUOatYTIeb3EQ52MqHm21ynEBzNYYZ1bF7tezS
	 yHVcvUwwARZ8GD7gbB5BOMJH4G9GsKv5V+2XYIsk24B3LOKvScQ8v0Bdyl93YNAmnBDci
	 TBxDqdZ660+MEMW7LdugKC9Ufj8qsDazy1ztaJ53XtOs4hMPKpf+PBPBjAkz5Xnfbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=;
	b=W/ZmuPQOITYvGBPvMge+E4M+RWZWgpgrkp4226FliL6522dyiiLyL+O9kFhzkRTGTKn8
	 nGqC7bn0gHuxgqGsGRJNtaK6vr1EKwzbvIyNQXA6t9lA9795cq8OOlGWQ1BE+Ke8p85jt
	 s4Yesl1D6MlQCltgZaOAGB3lzNp2jY+VPIKyqVJr5cmty/2J/zdMkPZkcbOZl900i8qD9
	 sUPLxcZ8Hzg+g6M3RfJHaFfbXPmhWd9K8AhDEoSYPPf3h8gChPWykK337UkgXfTeQPHRl
	 i2FxNTX3X3UAJ3lSJq5WSByJuQsWom7prIM04eErhlNCHoE2Dp3bLl+/c8RO/FtlbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTm4v3d+;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25632606A323
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 19:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25632606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GTm4v3d+
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c126fa1e3aso7309585e87.2
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 11:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981061; x=1796585861; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=;
        b=GTm4v3d+RpVK0AlUchHYUa/6RQ4IygKoSyj5H6CBp/HY/QELccDRkg+C+8xW8JeGP/
         /oVxCgUbaJLiwYp80R9jvon8hjFAeZkAhLNwfUzM7sM46gvlmtRdCq6uMAvCwc/9CE5Q
         y/EWf5yZORygmdcGR9Djy6GGkegDNVrGRMklqjEr8FXvy+4KkFEzr+k5RRCusCvjhJC2
         ju9YFzM8QX9zHYxBO8Us4PlZgYE1KX55p4HR4tzHt3iAu9s1mM+BJ4pVaYwByOjINzi9
         20midM/VoTX3lCzqmghGtVH29J6Y/vm/iADlLzj0jB/d7DU7a74rITDNz5FeI/xph7Q4
         nINA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981061; x=1796585861;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcG6PEvepD8ZLMdIPy+vricEIuYsp5P9RaoprH2rL8M=;
        b=ZN0kqQl/TC1MNSCXgkilAbaNlcNIrYqj68UymODhvGG/SUtXtnbouOt8MpRPiSvSLj
         +PLlB/HWv2sUw2B4F2qzL+YhQZw2MeZw7cdQsrzCM8b+hf5SVU5R8AmwU8me+WPXnIg5
         ImqNSSV8ViPFGZ6q6wXPRJxhYTJUCt8dQg4IZ+1KJ3IXdtHZggL2tuonukmUOzxVVD8q
         iIW40wqjkbc4L9WjZ1qR71Mcz2E4PCKOy1jXpmjaCtBDUGUJvUa4VyCoc18ZZreGibT1
         wmgWBQneSyhiQPNJIFex4h8uIc71xm79PF/MDJoU+wq3w6BAdi4BxViwT+i3EJno+nEm
         Nk5Q==
X-Forwarded-Encrypted: i=1; AL+hErEH8tYLVWGSpRKnEYt8Ei+UpFGRZeUZJEMvU661+TFlX4WGDZLr/k0fVrhqLAzbbZDk75c=@lists.linux.dev
X-Gm-Message-State: APuU4Z8/1LneC8+CvAxxO2Myz7mqgX6o33gt2HZQmcjEYDc8aY6uBXfx
	nVVlqMyrwS0WbpfFecT4Ed91cKY31plC6Za3RNF4CXD5V6B522OwVx8j
X-Gm-Gg: AZFdTZfNcbfAlo7DVqwzo+9Lavt3u1raPBdk+NN7MvL3b0HrZJPrN6oBXFI7G3muREW
	5QgAZapIZt3Tgqm31t/AixwCHtVqO8HOrv2qlXwFC/mlk/8y79mlvP/P64WFctZwVB7cxYiXNQI
	GGN2nzqrQsnCBFYr+h2kVM7YzzzH0ZabPy/0KIRD1/OV6luMwOWuQ+fnJCqLQxEoK7WgBmhGTiI
	4ojOThRrrzjrVY7WxiDPZn1MtLM/thxC58wJ3Krf1/gWws94eEsN0T9wwkF5VboUG5xw3ylLz2y
	8tFuN64smyJfXxSmbk4YOhJxZrJM6b2nZuYJuBbBE33EcndmqeOmAUQX8PV4Fl280SFCU76Ysuj
	f++LnudVyevsYJ7nCNUcIHFytJ+wN7bGEMtIrcY3Ppp530Mt93yFcm3qZI2KPZ0oNEGYW1FLOq+
	fonoNg65Lqleteh+oavzQRbS8ZZhSpO1wUVjyhtmM2JO75airZNP/72yF4+RMEXrmmZAn/0PR3T
	Iu1VYUxIuu2JY0e00dQ9zolwBvpH694UzHiGq5e2OmrBUvD6LyVRaWYPAbk2cQIzdQm2gaazX+/
	1+l4UGEVS3YDi5L4SZsvSiC4GBNMUlE=
X-Received: by 2002:a05:6512:3a8b:b0:5ba:4408:77fc with SMTP id 2adb3069b0e04-5c1bc89cc28mr8843084e87.64.1795981061150;
        Sun, 29 Nov 2026 11:37:41 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.37.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:37:39 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Peng Fan <peng.fan@nxp.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-clk@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: 
 [PATCH] clk: imx5: Check the IIM clock before reading the i.MX53 revision
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034195.2.4863762640537317638.pattern-ext-124.21@gmail.com>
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

During i.MX53 device-tree boot, mx53_clocks_init() reads the silicon
revision from the IIM after calling clk_prepare_enable(). The IIM gate
registration can return an error pointer that clk_prepare() dereferences.
If a valid clock fails to prepare or enable, the callback still reads
the IIM without acquiring its clock and then attempts an unmatched
disable and unprepare.

Use the existing registration diagnostic and skip the revision read
when the IIM gate failed to register. Log prepare or enable failures,
and read the revision and release the clock only after a successful
acquisition. Continue USB and UART clock setup in all cases.

Verified the control flow by source
inspection, cross-built clk-imx5.o with ARM imx_v6_v7_defconfig, and ran
git diff --check and checkpatch. No runtime or hardware reproduction
was performed.

Fixes: b8d4176fa59e ("ARM i.MX5: implement clocks using common clock framework")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/imx/clk-imx5.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/imx/clk-imx5.c b/drivers/clk/imx/clk-imx5.c
index 9c5f489b3975d..d3fc9fcd8ec2f 100644
--- a/drivers/clk/imx/clk-imx5.c
+++ b/drivers/clk/imx/clk-imx5.c
@@ -472,7 +472,9 @@ static void __init mx53_clocks_init(struct device_node *np)
 {
 	void __iomem *ccm_base;
 	void __iomem *pll_base;
+	struct clk *iim_clk;
 	unsigned long r;
+	int ret;
 
 	pll_base = ioremap(MX53_DPLL1_BASE, SZ_16K);
 	WARN_ON(!pll_base);
@@ -602,9 +604,16 @@ static void __init mx53_clocks_init(struct device_node *np)
 	/* make sure step clock is running from 24MHz */
 	clk_set_parent(clk[IMX5_CLK_STEP_SEL], clk[IMX5_CLK_LP_APM]);
 
-	clk_prepare_enable(clk[IMX5_CLK_IIM_GATE]);
-	imx_print_silicon_rev("i.MX53", mx53_revision());
-	clk_disable_unprepare(clk[IMX5_CLK_IIM_GATE]);
+	iim_clk = clk[IMX5_CLK_IIM_GATE];
+	if (!IS_ERR(iim_clk)) {
+		ret = clk_prepare_enable(iim_clk);
+		if (ret) {
+			pr_err("i.MX53: failed to enable IIM clock: %d\n", ret);
+		} else {
+			imx_print_silicon_rev("i.MX53", mx53_revision());
+			clk_disable_unprepare(iim_clk);
+		}
+	}
 
 	r = clk_round_rate(clk[IMX5_CLK_USBOH3_PER_GATE], 54000000);
 	clk_set_rate(clk[IMX5_CLK_USBOH3_PER_GATE], r);
-- 
2.34.1
