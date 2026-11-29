Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961500;
	b=e6xL7IoWMTcnjuG9yEK7C3AwyLPpqIlcdDQYcqtyTlD3EP6G/Bc5zoaiSRMnuHhZ3GTG
	 DHTDNxdtYpO7Fl3gG9jhUoRGuLLu1yhXN0QZIQ6Rxg26w0sXJkyD2TlppOOYwNuze3k3I
	 SAycFLjq3oDjyiNc9K1zWN7O4Na95A/pN4CnOWblAt2j/vr0vM/jWJ3ZQjxjED/sCCkMe
	 doKMdlPJiq6NIdEQpQsKiHagsFD0zM4/fHBOogVsg1y6UYtlJdj3NbwT+UD+F0flyoMzF
	 +Bj/8fds/3GwYrbdQVmUCbo5hfi35y6nDMNM5sZtt1aInoFnYF6gl3dFnPp8lpR7oXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961500;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=FSSaPd1F1ycuS9phOTrFcEs1EgYny1FG+QhI+g+5WoQ=;
	b=M7BhzMeEXxQCSHZQ2Cj8mi8aNJ7llQFplO1LTqaRshPPoQkr4p8ekyYBb943O3Kokbxi
	 6YddLViYJ2Mr4RpJ86TW5lJaO+/48aapr7YTmbIyaTxQcvbD9Dn9Rkn0ssPQKY/Iv10j/
	 cKmu0PJz4oXi3+ZCoVzqpQSlpHaygwCl2O+h2vQpPkkDBD0/FRynfcDcoTRK2SAyehgld
	 U/fv8e20/J3L/e9rmHKT5dUUACYc3lsLYT0MNHtX46dKsPXjhI9MUqKWIyf44Ka7oGuCn
	 2VK66vqA39DT9QGi2+AyZ7rxOCRLn37040Ypq1e+oraN2VWAyD5Qugfb9sb2THXggsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X6h2EjIs;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFC1606A333
	for <imx@lists.linux.dev>; Sun, 29 Nov 2026 14:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFC1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X6h2EjIs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961495; bh=FSSaPd1F1ycuS9phOTrFcEs1EgYny1FG+QhI+g+5WoQ=;
	h=From:Date:Subject:To:Cc;
	b=X6h2EjIsy0OXWbjR3nV8zWvjsPCK+b0TdNoxiVCCQxlO/7Z+jzm5ygHk9W5anXNz9
	 JXU/3a5kEQvI9WFAvP3GNBCEl9EDhGHi2qejyFSTJXpH9LpqVL6Dyvf3EAOxHMFMk3
	 gHj2RjaGsiehoDr0bfNHA+vxZZ0vqjJHugaYpN0M=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961432tb00og2in
Message-ID: <tencent_24E5EB338AE8217D74299CA400017E9D2A09@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ2Rmj7y37I5Z9WL4FrjQBRdCFY1mGJ029T1WG8YhCBT9dm296Fl
	 LPPA1cM2DiLgbsroqsfJ4wkPwk/Qqu6xBT/TFnnZSBZShMQ3n7Q7M0GiSeW664m5SWQZmGQZNzxF
	 gGCR1jzqDNOTFXhsowZ3sJc+39CfVxRHSiRWdjE9XO/JNJnVH7FOJ4T5pw8jR+a0diWJ2Skur/P/
	 zOl1c4sYGjffqh2pRdz+LRXLz/ou2kVJ/v4rugdJASWbK1cchAf9WynsvGl8UscWI6PIC4A+EtFP
	 pVTeyJeKmJ0LYGEwYUdCg2XtyhmKZAu9CoIN3xUMhuCpE0ntc7LVWe3kcdnLNgfCHTyjTQ2QU/po
	 32wtp09Mt98CKKw9m5L4JmqssWSBMrcirDcXAkT/OUcB7aCULCrA2cB2hfa8hu2kTLDoYM0kpf4T
	 tmJZbXkVGgcoVnUP4YZIYifIqDUjmoe2R6lpGrzkVUwEUUhgG1sXm9GfIElp/A1mhGXqhNh9RA1G
	 zW2hOzCgCh1DNizlJiZlBabCWpb49YMOkZMgeiBVOR0PczaW/3Gi6R/HILHO//OIGsU924uvxUvY
	 DrNCCXpv96FKWPvsIE0Zjxzk/ftRcncjMLsScTp6bK6eVbuHS23U2yZ1QHykICmOejLQnjIQVCN0
	 uctY7fIP5IBCAIjS+NeQdqg+iIZMV27m4SJsI9yKUEJenvpWEIYAIqxxwIypTHt68jJT168/Vc7K
	 9lAOmxzeftS9DxYdqz5HuHnwTj4gWTksXF4GYy2rxwBrWSSlAfckJy2NgFHyXv06fH1e0OhZHFFn
	 p+7ZqpZxOtNNhv1BE/Bo4huSGi8Zj6WH277Mz8IGru+ZSjMFPlhb1bEiC5oUGKjVvVZ08Wu9Z2z+
	 pozmyIQC++B5UlQKbRgKdBM3yVtSdNnV/8cMY/nRYw0AOG+/NbVHRtbylvE1hl5Qs5aeBJxmumRF
	 JBlm2WdM+qCX6vfG72KomCpItZENaGhapZmXmuh87NqfmIaJbsaGdUxNXhXKJbr4v0w7U5sHNb/0
	 lCVUluhxa2Gjretfui+JLkHPoDbvgrgNzK4IpqSRaGgtrHZFA3STso4Zdekqb3eN3OiCkcYA==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:27:15 +0400
Subject: [PATCH] dmaengine: fsl-edma: avoid double-disable of channel clocks
To: Frank Li <Frank.Li@nxp.com>, Vinod Koul <vkoul@kernel.org>
Cc:
 imx@lists.linux.dev, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <00d921267423c8f9157f.1.20261129141032940714@1298662399.qq.com>

devm_clk_get_enabled() registers automatic clock cleanup for each
i.MX8ULP eDMA channel. The probe also manually disables the clock after
channel initialization, so devres teardown executes disable and
unprepare for the same enable a second time.

Obtain the clock with devm_clk_get(), enable it explicitly for channel
initialization, and retain the existing manual disable. Propagate an
enable failure before touching the channel registers.

Fixes: d8d4355861d8 ("dmaengine: fsl-edma: add i.MX8ULP edma support")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/dma/fsl-edma-main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/fsl-edma-main.c b/drivers/dma/fsl-edma-main.c
index da51399114884..ecbd5b597d8d9 100644
--- a/drivers/dma/fsl-edma-main.c
+++ b/drivers/dma/fsl-edma-main.c
@@ -815,11 +815,15 @@ static int fsl_edma_probe(struct platform_device *pdev)
 
 		if (drvdata->flags & FSL_EDMA_DRV_HAS_CHCLK) {
 			snprintf(clk_name, sizeof(clk_name), "ch%02d", i);
-			fsl_chan->clk = devm_clk_get_enabled(&pdev->dev,
-							     (const char *)clk_name);
+			fsl_chan->clk = devm_clk_get(&pdev->dev, clk_name);
 
 			if (IS_ERR(fsl_chan->clk))
 				return PTR_ERR(fsl_chan->clk);
+
+			ret = clk_prepare_enable(fsl_chan->clk);
+			if (ret)
+				return dev_err_probe(&pdev->dev, ret,
+						     "Failed to enable channel clock\n");
 		}
 		fsl_chan->pdev = pdev;
 		vchan_init(&fsl_chan->vchan, &fsl_edma->dma_dev);
-- 
2.34.1

