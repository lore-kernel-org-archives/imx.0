Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837207;
	b=axnk7J7E5TKmarvhZfgg0AX2NkKK/awG6/mkmrndgH6YJciwx3778kwhhD/iCwezuQrV
	 /8rH1MjzGG7+sfdI/3djgb6k+D+OBVNd5/YaHDzDPk8l7JOzewNn89p9NEP0iJLi5wUcB
	 aJp4YOozSUkqL7lVrhaiKgR/D0sppsRf4RdAm/PD9cRmm0KJUbSl3WqMv8Injk1WrAbiV
	 uu3xO4gBQj29UedPG7kVvgikErBEjbzQ/mZdi6e2jtIALB9K09FygCD8fdNOZDDtLp8cs
	 gA5HKCoCpGHl3aTOxIqfprqkACUs/YXFiJ6vepGwGT7M5/IrXaXEFqK6TSurnSWrdsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZfMhuoib5YKYDmQrYVomQgB7WkqoBx0P6vzIhG+IUc4=;
	b=qpwxORM6brGNvCXaOvRZLTiVCHm5p1Ums8Prw68LRYEfc+Zcj/M3akBHVbHjQaarHlH7
	 6kGuFbbkGzYs8kIjI5vYjsQ6/MTzq0/mCuTLbRgYIALnwzFVJqngq7/KF27Xia8nKa4/Y
	 VKVj1UzAVu4W6YGT1ayTF0tG09tZ2qyFqHjs0cHSskU2A1uNeODy8J6pbKvAmNog90WuZ
	 vBQp+p6WXd7LdAN8Wo2JDQ4okkJaXu9p2EA2p10UZXtkRGUJ1N0hJN+tJwXwpgRdfVZtE
	 J+QmsPg5fWakcZIzZF4N8v8PCEkeKwQNgJpygMhvcS5JNvGLxcQvvdZfXy/tmjgvFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q13imPZ+;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15346606A31D
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 17:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15346606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q13imPZ+
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so2184518c88.1
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 09:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837206; x=1797442006; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZfMhuoib5YKYDmQrYVomQgB7WkqoBx0P6vzIhG+IUc4=;
        b=q13imPZ+1UcBmdSh4nVUeTf4s6VxYAEQCOo1he2Jg3c7dQ2KArohPPa2ZW/KqZkLa/
         CHPCZ1+WHVNsQFJ8TxgtRAo1GRVPVJTnacdFq8ZaLNJsBhHBUCgcDvoPhUolPLqB+Xnp
         cMWmK8krQS+HM4hywz2uVKRGoru1AXhmkLDYfrCuVbD/yPBiMbNGI+WaAgs0MRRbVGiE
         Lpp70m15IU9pP+P+/i1urAx5a8KHOceaGlEnGa7FCU+y08aC4dKNwVp6MxVcDlopvz5m
         16Fae3s27CAejxbYlcEu95K9q2iFM3mNz8V6LqmLr+CzPaqUWymaioRXh8aoyGw+q7kF
         vxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837206; x=1797442006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZfMhuoib5YKYDmQrYVomQgB7WkqoBx0P6vzIhG+IUc4=;
        b=ow33rztJRg2rJpv6PzWfHq61wtXdK6ckWRdF4IP2xJxaVLQXqVkc/3gdU129ODedTj
         jxGbtqwFFCjEZAjlVS/VY09/Eemjh68L+w+RJNeAp0Kcsh3EplxTNoDnfvsEQ71fsCBJ
         ObTxJkqEffTnaprZ3ZYTnpY4g/IDyM0nT0dyZZA0/KxE6j6iYC6EZrewzdxHFRecl8jh
         pNRhlAfEuXGEFNsMWwy86kOGifCUIIMzfZd5/Id0tR85uJbY0VAKGl6dIXFmPkzoAhZA
         OlWhOw+KtrfJgQnndmlTR+No+77PSzQKry9IBLK4F9a5jHlrBL9WwuX4HvT1XC/F7I18
         FOFg==
X-Forwarded-Encrypted: i=1; AL+hErEAO8Va0etNHQT23uggHXCrFsYJ3kEWavyuxZdrvM6PS7xAro7zbGpEalxlPyD/Oh0R4+U=@lists.linux.dev
X-Gm-Message-State: APuU4Z9Vbqe7tyl+JwP3+dr2gA9RAL6msTrEcfcq7oVlzaIoXxgxCrtN
	P/e2cUiOHedU/UojwHzh7Fsn/1TQs8s3rZCIpBvFD/7l9MlLIlI1gsxS
X-Gm-Gg: AZFdTZfq58pJO30QIon1Rpw4HvlzEiOpB/iulJshl6e5WRub/oaQx7I3Qk+50Uy89SG
	EspHUAn+5zqGPAkZSvhZrfS3XzsdPeXF4QOTmM6BeNDRSmKqCIBYHNXNKZki52S4ejdZJAA4bzD
	kCNOcGCQcaMMMwHJzmzxFEQ4H3HujCZCivHVYf3ybd1dm7N/4jMSGl7qoaZxQc6zwCTlDGDgjf4
	ARCfI0A3csGJsWLMYbCpDWE9wjZx+gs4yWR4XIHuWIySjBf4un4QjwJhBGENgu6zQ2zTlko9yFS
	pFVQMoCAZCxCXPw0ZcOY7lq3Fr99gNvJ9ZF4cgE7/bjUoCx2sPnwEpg0kxPnn/SZe6AbCNiYZFx
	Pyk4ZSUFL+NEvXa/fl+rJLtBtPtbeVe+amAtQjkGcU8RW/WJTEp0DKZ+jYE/b+XBhMsEA1WZN/0
	5ntrjylRq504uZxV1isQMSASuCOHKF495iba1DUQZvcUoKoCByjNFaxVSIIawYE9sCFohSMEKcY
	rJMT2hJgmOTEnfSKlwIxRu4jy7X+tLUWPoihis/fee3aMd4Qe5PFV8OFaHC5KCNC5x6WR8zn1Li
	OBZpWZxklmIb+qMO+EMaLi+aop6ftimw8heVqtSt4PmMU8P+ZRxGA8p+/+D6itxJp6MGN6Ohs4V
	xakaos0yAW2IZkVuFFDxh6A==
X-Received: by 2002:a05:701a:cc90:10b0:196:e254:db24 with SMTP id a92af1059eb24-1b5fe85bdfcmr2702186c88.21.1796837205958;
        Wed, 09 Dec 2026 09:26:45 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:6177:ba5f:53a:f09f:9973])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm9402355c88.6.2026.12.09.09.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:26:45 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: lee@kernel.org
Cc: jic23@kernel.org,
	andy@kernel.org,
	mfd@lists.linux.dev,
	imx@lists.linux.dev,
	Frank.Li@nxp.com,
	Fabio Estevam <festevam@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v7 2/2] mfd: mxs-lradc: Convert to devm_clk_get_enabled()
Date: Wed,  9 Dec 2026 14:26:34 -0300
Message-ID: <20261209172634.330445-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209172634.330445-1-festevam@gmail.com>
References: <20261209172634.330445-1-festevam@gmail.com>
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

The LRADC clock is acquired with a managed helper but enabled and
disabled manually.

Acquire the LRADC clock with devm_clk_get_enabled() instead of a bare
devm_clk_get() followed by a manual clk_prepare_enable(), so it is
prepared/enabled for the device lifetime and released on unbind.

This conversion makes the code simpler.

Suggested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
Changes since v6:
- Rebased against 7.4-rc2

 drivers/mfd/mxs-lradc.c | 35 +++++++----------------------------
 1 file changed, 7 insertions(+), 28 deletions(-)

diff --git a/drivers/mfd/mxs-lradc.c b/drivers/mfd/mxs-lradc.c
index aa55f88399ef..c3dd2d80e7f1 100644
--- a/drivers/mfd/mxs-lradc.c
+++ b/drivers/mfd/mxs-lradc.c
@@ -160,17 +160,10 @@ static int mxs_lradc_probe(struct platform_device *pdev)
 	if (IS_ERR(lradc->base))
 		return PTR_ERR(lradc->base);
 
-	lradc->clk = devm_clk_get(&pdev->dev, NULL);
-	if (IS_ERR(lradc->clk)) {
-		dev_err(dev, "Failed to get the delay unit clock\n");
-		return PTR_ERR(lradc->clk);
-	}
-
-	ret = clk_prepare_enable(lradc->clk);
-	if (ret) {
-		dev_err(dev, "Failed to enable the delay unit clock\n");
-		return ret;
-	}
+	lradc->clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(lradc->clk))
+		return dev_err_probe(dev, PTR_ERR(lradc->clk),
+				     "Failed to get and enable the delay unit clock\n");
 
 	ret = of_property_read_u32(node, "fsl,lradc-touchscreen-wires",
 					 &ts_wires);
@@ -193,8 +186,7 @@ static int mxs_lradc_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev,
 				"Unsupported number of touchscreen wires (%d)\n"
 				, ts_wires);
-			ret = -EINVAL;
-			goto err_clk;
+			return -EINVAL;
 		}
 	} else {
 		lradc->buffer_vchans = BUFFER_VCHANS_ALL;
@@ -204,29 +196,17 @@ static int mxs_lradc_probe(struct platform_device *pdev)
 
 	ret = mxs_lradc_get_irqs(pdev, lradc, data);
 	if (ret)
-		goto err_clk;
+		return ret;
 
 	num_cells = lradc->touchscreen_wire ? ARRAY_SIZE(mxs_lradc_cells) : 1;
 	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE,
 				   mxs_lradc_cells, num_cells, NULL, 0, NULL);
 	if (ret) {
 		dev_err(dev, "Failed to add subdevices\n");
-		goto err_clk;
+		return ret;
 	}
 
 	return 0;
-
-err_clk:
-	clk_disable_unprepare(lradc->clk);
-
-	return ret;
-}
-
-static void mxs_lradc_remove(struct platform_device *pdev)
-{
-	struct mxs_lradc *lradc = platform_get_drvdata(pdev);
-
-	clk_disable_unprepare(lradc->clk);
 }
 
 static struct platform_driver mxs_lradc_driver = {
@@ -235,7 +215,6 @@ static struct platform_driver mxs_lradc_driver = {
 		.of_match_table = mxs_lradc_dt_ids,
 	},
 	.probe = mxs_lradc_probe,
-	.remove = mxs_lradc_remove,
 };
 module_platform_driver(mxs_lradc_driver);
 
-- 
2.43.0

