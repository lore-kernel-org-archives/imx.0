Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790153;
	b=OKQenOO+t6XmPHEhP5F2cmK/Ewya37cGfmbjRf2z+AJoOUVfCbnMRirR75e0RZ9xJG8P
	 DH6XxjYkOWaoqBJBcEc8UaZnFwbQtEh4PV8FFVPQuxaiXblepZTVPkR1hQjh3ryq1kdLy
	 Ym/Dm2N3J8FpQd4Adde3lnv19eengQCcrP62l/nkbOfd6AKAo7K45hWecSCfiptSFgWyz
	 3zFsxPlbKB8mqX6NR9/3dMSUV3YmmItzwVrKhxtvdJM92+VYIsnKxCQESGQ1RH0UP4lPr
	 AJpODH2Nmhk83tc+4mLmcGVtJaUm3RS68rI7fxF+VkSIiKkJi5IwPk8jV/ByPbjy2zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=;
	b=PtGWVg4IvAE/6JHpy4v62IIOugSuRLlcORbkmyy1OKFxahdcEg2u0adexixRCsxsKt+J
	 RF7e6k0HSlyeQAf26XwB/tEMIcMOSc7D+UZFzHvJBhYP2L4MiY1oAhryYoW1oFQO1wHe5
	 uHK6o5dJ6oNrkqjCF0zLlwwJzeTeYv0QPHsmvQKyCcnsGUJ1PYDnvQqsYTDwe3RQLOs/b
	 i9uAwH826zNAkE3CSufWG8iCg4p7RygWn0VQeWt8Gawmj7WbTzVWvBI6KBRh8dfkjiTfz
	 DqhZ4FCr67i2UwCrukNOfCdFVg2XFYX+B03K4jQkR6oxHtPAXFVseeO+5R88tYEAA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCT8f3yQ;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7304D606A31F
	for <imx@lists.linux.dev>; Fri,  1 Jan 2027 07:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7304D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCT8f3yQ
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3c3d6b90f8eso44710831fa.2
        for <imx@lists.linux.dev>; Thu, 31 Dec 2026 23:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790152; x=1799394952; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=;
        b=JCT8f3yQr8nP3RW3Nvm45ZxGs1x6E81/zQeuUOsiOpdCYcHInaUYrSFhRkwBN8M8Ld
         cKWnX4+N0JYTXU4OzkrWMxubnEb005u6CZDRoCm5dNinMmuwyvOlc3WHIXsVJH4AgU6z
         /LNiC9p8uNgPYdb1cZv0avDaxeyUk+54g272RQLoEV7XZZS8sGBSNFfgaVCBNpGYcrFs
         bhDTMBA/PvQKx/QGmzi3EiC+ljoxyz8xcsn32QOJt0hByCbXjgHL3pn03yiAGEdzUC/M
         YVrYPc7hOnBoLqlMgaSjyy9NjHyoFR40U2hzfK/CNNWZUiI81cxeG482DrquE0DV3m4j
         A8Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790152; x=1799394952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NZvHgKetZzry6wYA2SfEV4QlR365mWswui+WH9xcOE=;
        b=St60lUgGaEeQfMQBBv6x3XuAU9z4gMDTEcFXw4Ftcxvr/r1FyS/7U8lQqaiatdlzC3
         sGp1rIDJkvdaZPviZ70YI9c+NqXlFf/k9aHRhNivqcPz4p320P2qYMftWaWsiFJ1nDkw
         P+e7D9cGTU9RQm4x/ifRwYT7zkw85v6+3UJa8eAcZFfbgsTmwcQpUZLY1Rjld5ebN9im
         ksUWg321UEVHUQQXUs+Pu91D1tNCSa4K6AotyH49OJZBOjc1u54lJFNsQ9l/L5/+xpUS
         B/gOiVjFZmebQLGWzWi3lv1rD4oXpKnOeq3/DwF0rfYgH6T87fb9FeWOWpIMIrn1C6oV
         IPLQ==
X-Forwarded-Encrypted: i=1; AL+hErFOoIK7+ySbeb+23PGdC6N/bhkm75HJDH3cNM7zJMeUcYrFE/p100kaFoAdrtURnsaoQZM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFPOGj60aQUK0dAifx603OgBDyPMl/VScXLnQYk3S6mrL1iHgmD
	U/01hRIlVERIMbBqlvBoIVEmsxfxzE8ed68qKa56GfXtlYp/XdMK/giT
X-Gm-Gg: AZFdTZelwIJ+xm8yKgW3npWXUeWnYSG20VzbeNYO9UXoV3EaqfnrVE1PUnof53bS67B
	49ts3oW/2DXhi/Jr9ayQod7lgd5mss8Bn8MCeheCygpKdFVeFmi33AfEeQ6SfRgdN3PrPcmlcNt
	nOj3UFfwhp28yW7zSG+4drQLatLLfRHKU1nEzVxu3B3QZy1ieVZheR0CEM8DDCwm8UL3gph3zN1
	sQVRpS3fuPzrAqg7X8p5OiL5k17CH9FGkdoxnYWVM0JRlVrUNdurLBAigjv5Lq8nU6EQOS1kL4a
	cTODsZoYJyn03zvTGzsYS+5/SmkFG/+4I3ul4qkwMZ2g3Pw2W2RUfZyvBakxRV0FzFgA9pVLg24
	xD4g4huXcRJf/Drd7hxrfKK2c68G0IQlwO5DzNFs5pMQsqGpz3nybtw86q1J215LRzFMqcHpHS1
	NTuhWg51yvfPAIJ8W92bs1PKNpw0Ncih3kJ/hVsmB1BFhUYwXkgJGZqs7y690WQAlfSx8XlyHBb
	KvUTFA85lFmBsut2IUASSuvzBZoRZPq8efrWWMRHNsjl5j4z2vVQi00pVwuJAlf7nODgTkIiqMi
	y1UMB9e0iqFRSgdOUrXJvGZXjoJDTOrkwQ/3rQJnkkQKy+ucQCg=
X-Received: by 2002:a2e:be05:0:b0:3b0:2d2f:19bf with SMTP id 38308e7fff4ca-3c254333274mr67765421fa.21.1798790151499;
        Thu, 31 Dec 2026 23:55:51 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:50 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	Cai Huoqing <cai.huoqing@linux.dev>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] iio: adc: imx8qxp: handle runtime resume errors
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.110-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.110-1-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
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

An SCU clock error can make i.MX8QXP ADC runtime resume fail.
Raw and debugfs reads still access registers, while remove accesses
them and tears down resources after the failed resume.

Return resume errors before register access, and avoid a second
powered-resource teardown in remove. Enable runtime PM before IIO
registration; clear the active-child state if registration fails
after shutdown.

AI helped review and draft the changes. QEMU exercised read, debugfs,
probe and remove faults without an ADC.

Fixes: 1e23dcaa1a9f ("iio: imx8qxp-adc: Add driver support for NXP IMX8QXP ADC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
index d7cc9774359e..ef4920abff46 100644
--- a/drivers/iio/adc/imx8qxp-adc.c
+++ b/drivers/iio/adc/imx8qxp-adc.c
@@ -209,7 +209,9 @@ static int imx8qxp_adc_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
-		pm_runtime_get_sync(dev);
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret < 0)
+			return ret;
 
 		mutex_lock(&adc->lock);
 		reinit_completion(&adc->completion);
@@ -285,11 +287,14 @@ static int imx8qxp_adc_reg_access(struct iio_dev *indio_dev, unsigned int reg,
 {
 	struct imx8qxp_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
 	if (!readval || reg % 4 || reg > IMX8QXP_ADR_ADC_TST)
 		return -EINVAL;
 
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return ret;
 
 	*readval = readl(adc->regs + reg);
 
@@ -308,6 +313,7 @@ static int imx8qxp_adc_probe(struct platform_device *pdev)
 	struct imx8qxp_adc *adc;
 	struct iio_dev *indio_dev;
 	struct device *dev = &pdev->dev;
+	bool pm_enabled = false;
 	int irq;
 	int ret;
 
@@ -375,26 +381,34 @@ static int imx8qxp_adc_probe(struct platform_device *pdev)
 
 	imx8qxp_adc_reset(adc);
 
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto error_adc_disable;
+	pm_runtime_set_autosuspend_delay(dev, 50);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_enable(dev);
+	pm_enabled = true;
+
 	ret = iio_device_register(indio_dev);
 	if (ret) {
-		imx8qxp_adc_disable(adc);
 		dev_err(dev, "Couldn't register the device.\n");
-		goto error_ipg_clk_disable;
+		goto error_pm_disable;
 	}
 
-	pm_runtime_set_active(dev);
-	pm_runtime_set_autosuspend_delay(dev, 50);
-	pm_runtime_use_autosuspend(dev);
-	pm_runtime_enable(dev);
-
 	return 0;
 
+error_pm_disable:
+	pm_runtime_disable(dev);
+error_adc_disable:
+	imx8qxp_adc_disable(adc);
 error_ipg_clk_disable:
 	clk_disable_unprepare(adc->ipg_clk);
 error_adc_clk_disable:
 	clk_disable_unprepare(adc->clk);
 error_regulator_disable:
 	regulator_disable(adc->vref);
+	if (pm_enabled)
+		pm_runtime_set_suspended(dev);
 
 	return ret;
 }
@@ -404,19 +418,25 @@ static void imx8qxp_adc_remove(struct platform_device *pdev)
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 	struct imx8qxp_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);
 
 	iio_device_unregister(indio_dev);
 
-	imx8qxp_adc_disable(adc);
+	if (ret >= 0) {
+		imx8qxp_adc_disable(adc);
 
-	clk_disable_unprepare(adc->clk);
-	clk_disable_unprepare(adc->ipg_clk);
-	regulator_disable(adc->vref);
+		clk_disable_unprepare(adc->clk);
+		clk_disable_unprepare(adc->ipg_clk);
+		regulator_disable(adc->vref);
+	}
 
 	pm_runtime_disable(dev);
-	pm_runtime_put_noidle(dev);
+	if (ret >= 0)
+		pm_runtime_put_noidle(dev);
 }
 
 static int imx8qxp_adc_runtime_suspend(struct device *dev)

