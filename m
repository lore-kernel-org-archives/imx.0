Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959828;
	b=Z6KsRyyMZVwQi6ubg/pM33qUW6i5UYaG87wGYzD6SusBl4Bn8nlNwwlLNtzG/K5tCTPC
	 f/UH+vYV3vBssv9B9nOWy6+47Hi07ejSguT4c+baUnTEEoT3dU4qSa3EbRNq2pymBFhpE
	 rzHF13w8SLEjUV3Fk1xa54rza4hl1gEK4W52c/9eEaAEXKpSIaF/Jk7lOjSlzIzUyxdPN
	 WVw6GLVE7YV8eBc130RqoN1s43kVwxt7wOtWEG/vLsO9YGiwctwQ2l4GWJRQHf9Jkj/cg
	 uLbX1Na5i9IlvK0hgOyfH7s1aUC92+3qkcRmW5726/KrTL+GI5PyM2ArEbgMm5A6iuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959828;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+CyVXCN04ryZx5wWnI72AH5B/0w8MjRG6OOicgHXUPM=;
	b=JeHoxP4FsHy3shcctKZdI7ko+vK2jGN9n1M7BJhk9kOV7iSYAMeJlc6vk1XT8ome6pIE
	 PHlNFPkzkMoFENGWTiASZ24N9G0hNxYCms194+2JSSb5WryCu+wdNp7vO2PB7evWLh7ma
	 8OrCxXoQGTjQfGUzzwRNR97RuZ4b+qB+9mSMukFFjhbzGpI3KN+ffplPr2Fz8xonsbfmM
	 hkvfaKbHLCPG/AJaNzfkDxGOimle/S9ndCcZgRpl2QTwMVLnVmFb0Yk0iMO5cbp+N5jFu
	 sCQ7TKiTLMik8TkM2HxlmXEOqU1aL96cjx4rUJv2x24qxSqzIdPKet2DXEDH+FOkX5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Eye48woA;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C27606A323
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 13:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C27606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Eye48woA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959822; bh=+CyVXCN04ryZx5wWnI72AH5B/0w8MjRG6OOicgHXUPM=;
	h=From:To:Cc:Subject:Date;
	b=Eye48woAwTosaPws5ffuft1Tkbjv6qtEj+5hoO/E9VOHCmPOPmaBNN8PE110dN7iD
	 xESM/RKZgAFtgbPXGZ/+eTuAiB8iYStTQpnqIYEJ7RVOxwVKXhmJUYB9h6Bfuk7mS7
	 e+yDhdolJFgQGy/15MHs22GGjjvFi+ox7nQGG2QA=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id AE63B8B0; Sun, 29 Nov 2026 21:43:38 +0800
X-QQ-mid: xmsmtpt1795959818tl8n2scr1
Message-ID: <tencent_E83A64A52E8D1310A0E3AF63A564FD441106@qq.com>
X-QQ-XMAILINFO: OPDQNGCUQ3qLoiyE+TQo2PJHSGSykrbGf0nXLsCuhrhulyu4WEDZTuVhdZiVUh
	 wm7/VaK0+TwK4/8XkJxAKwn+NhJLukW6/7h2pLD4OOLVNGBuZt+1h5RiVzwDXi5pcXewOCcJb8Lo
	 GHI9IUbdToFMh6UlzypaNgg6A3r3ypPzgcYIj900PfJ3BfDdzMXeHxMasGSuxzmgTeESBouoeuhP
	 acwAGK+jWeQXEg2kds2MPI+uriEZnhZbjsCGx3FARx2oCVO1tbgfDcfHYHsn1if1gmF+qN/nnSX5
	 xoBXzGyNOv/zb2I4it/+5dXiWUg79BiKTalshUELhsAwcH6j5QAWVcCStjHEfb4o3k4uyRNZVV0w
	 UoiZa3EgZ+V4UJEP/5sT7rfa2QljvgnNwr2M3Yd+q+rR1Q+p2zW5TtW8iGGaiVPkN9vRMQaBvmtM
	 v095o8hwDCorx9Cu6TKdX4JW62lHSygMrHsECkqit48hiJ29lw7Qm41Yrazej6byPPVAstnKNxew
	 leQpJZPuvDAL0lJVRwGvaOrq8U5gXSJrK8ffVc9d7F+nF1dBd71PWlXywiQZpG+o0uFi9x3ywOxH
	 WgHCR6PfL7c/3kBDQMe7koVI2yDEXM6bmj9vPFL388hqlXMK4xfYGBdDMN+2MK3LdFKUROSeJ5Re
	 UP+5+WXp0dM5seHFAU8AMypPMR8jdDAQGh7zavREXOnYgq1HuzG0KmaNx9fJe/xfd20vibKIB9Vr
	 grqKzllILtMndhZhPbwyYlw10HZmq16a12fSXYRaWfAI8yUzE67jTMyMPW+YJC1OPliFleAH7l7k
	 m4hLnUEVY3w4RmGdmuncwq4NERrAlpB9AByMu2wgGOxJ3JevQr41t6XbIMKXiM7XOEcvA/WWGpTt
	 gIx4LDly3/QYYKep8H+PLwSnA2ojzylyVoGRfTAtqyuBDZ16r19IBHkajW/0Q2yvHE6Ksn9nD/rD
	 ixfBc0/4CeYj3Fx7sLsCHEMfy1SQSDGQh4FTaxRL0zmgu7zbGpPmnY/oq7ojltFbUkl3t5z0BU9D
	 mhmGu7/6gyMFSuBd42
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
To: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwrng: imx-rngc - fix runtime PM setup failure
Date: Sun, 29 Nov 2026 17:43:37 +0400
X-OQ-MSGID: <20261129134337.1503782-1-1298662399@qq.com>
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

devm_pm_runtime_enable() can fail after it has rolled runtime PM back to
the disabled state. imx_rngc_probe() ignored that error and continued to
register an RNG whose init callback requires a successful runtime resume.

Hold a temporary runtime PM reference while setting up managed runtime
PM. On failure, drop the reference and unwind the manually enabled clock
before returning. If hwrng registration fails, use pm_runtime_put() so
the managed PM teardown suspends the device and releases the clock
exactly once. Release the reference after successful registration.

Fixes: 7a96a64e8689 ("hwrng: imx-rngc - add runtime pm")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/char/hw_random/imx-rngc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/char/hw_random/imx-rngc.c b/drivers/char/hw_random/imx-rngc.c
index 8dfd7821225c1..948f3ef9e8d69 100644
--- a/drivers/char/hw_random/imx-rngc.c
+++ b/drivers/char/hw_random/imx-rngc.c
@@ -312,13 +312,21 @@ static int __init imx_rngc_probe(struct platform_device *pdev)
 	pm_runtime_set_autosuspend_delay(&pdev->dev, RNGC_PM_TIMEOUT);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	devm_pm_runtime_enable(&pdev->dev);
+	pm_runtime_get_noresume(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret) {
+		pm_runtime_put_noidle(&pdev->dev);
+		clk_disable_unprepare(rngc->clk);
+		return dev_err_probe(&pdev->dev, ret,
+				     "Failed to enable runtime PM\n");
+	}
 
 	ret = devm_hwrng_register(&pdev->dev, &rngc->rng);
 	if (ret) {
-		clk_disable_unprepare(rngc->clk);
+		pm_runtime_put(&pdev->dev);
 		return dev_err_probe(&pdev->dev, ret, "hwrng registration failed\n");
 	}
+	pm_runtime_put(&pdev->dev);
 
 	dev_info(&pdev->dev,
 		"Freescale RNG%c registered (HW revision %d.%02d)\n",
-- 
2.34.1

