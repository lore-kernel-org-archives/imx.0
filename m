Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790139;
	b=dRG+5YAK7gQ7/dXUioTLZB0Wx4yimi+1MHTSzLWAYpvJ1VUnoFUDY7w2Xf6qD+I7OEpr
	 kFA6wOeKr8APq6b+zlM7XFnjdsCQAg2vHO6OZ0xYjS6+pWXMqLfL0zB34TDj/zxf81T8i
	 2U6NzJUfCrneBGPqlBWoSWphFbtq1WQaPyNsBhAyZEzV+gvCnPqEQVf/9oRMJN8nZ2bPJ
	 F3HwR3chgcFlUpaI/SWiMjpI9e0MNNWxI7gGB2xorkp4IBX4RxK8Uzt0NExdGqEZH6dK6
	 GpAvWb4MuNw8Z4CnnVGKy43anel7/BkE0E9pJG/cupnhpa8V6jN54SDIq6bEzPudhsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=;
	b=ObJep8JsVBMW2OVzKXAfgrSRA8fFJW5ayEJx2yNqXdpDi8KIiImtoJB3Ms+lnxvnEchR
	 dDPaQRKVw9Dw5Sz4dot4cwH7BlEep/zJOUNnIyMmzUFxBVpbUuc4cWslGkWRS3ZO9urAy
	 0lfeTcZLbiQPc0Uhp1cwDz9a1lxzTGSXyQg61DkaaBpvO7tkK+/PcjkB2sY6w8VjEZGKT
	 0aKmX8ZwphS5d1atx9FswNSGsbn08Kbxy0yrMsesl4aUdAQpbF2TMxMFinijxAnVOPrpi
	 bS4PgmSDMccVo8oPkQktrGXzIgZbHLqprv0FkbdiMOxyyJy8cv0oMpVGME/hYRYeBxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sI5iAG/S";
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D058606A31F
	for <imx@lists.linux.dev>; Fri,  1 Jan 2027 07:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D058606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sI5iAG/S
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c9deb9c5ccso34466911fa.2
        for <imx@lists.linux.dev>; Thu, 31 Dec 2026 23:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790138; x=1799394938; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=;
        b=sI5iAG/SjuGXLaaH21sYQerPYowWf7JT4FvrmXFHhZiTp+wTdXpZbbBqnTE7WG0cfX
         2BM93Wus6Ij+rxg7zoEAxXUPyZKFcXORokp/mYvaQ3OELfwvwnqTyI1bSTcpEb1DKKsg
         /gghkFW6KnMxdwcuC775xF0gu9fwz5DbqVZoKkT3zipH3/H38woXK+dwzWbinfWCceZy
         S9ff0XxHwLr5cXhk+rnNX/PGAqPb2TAkVWVxyQnuO9DT2clw+KojgWphT7TL7DKFLi5U
         VJSMAOVjSpYZEIFd0bJOMdke0uodA495m7rKwHXZ3X0KmXJukA3eTQ9gXVaCJB9PALs4
         IsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790138; x=1799394938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+xj+G07J20IR943qi5pVNFpM2iBIaBq2toXj3FzkmM=;
        b=q17two3iRawLw6Hs+jDJupUqMyNKpSYRS+e7eWEfi6pq6FjxJc/s2Rz0/Kb3P9KvRE
         dIGbdddSIFRoMPfeGvXck1/u/DPo+hqrL1+6/ZqqzYR1WliWFls54sj8itIvvVkCd254
         Ns04rONKH40akICBW+4vhP+EPmEt9lZphtbtWDpm7o3qxOm0WcxKc6NkFIkQJLQKue+p
         Ronoh5M0u103XfWu1jPWNwRrLIXrEwxHaL9IultLQmJ4b85WLhStMRTz6U1T0NqldW3A
         nu8utXzmnWNtoPUdQqEpPwMY8J9ZwJH8XCGwdsjRBl+S8AYN17UpUqOEH3ZPpj6XLpgV
         OLeA==
X-Forwarded-Encrypted: i=1; AL+hErHrIQuH3tK6b9IKOF+XkwE/pl88CcynQM8Cw2imXW1imkUj+HrXcGnon99Az/0Z4GDMjfc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGOGks42fRw5zWcqlvpaxsN7k4ZGr+L6rjANP04VC0CcQJftzh/
	4fCMvguobBsFoDXJNFOeMU/W+9QfV6C8LHGaotzE19UJHvtROq26XcqZ
X-Gm-Gg: AZFdTZdVErlg3akEY9xQ6/FeAsORJG/dnmIaIo+i6JFR8Jr03MOPzEUjyNlzmaY2peB
	bHBXdy52W9JnsTa6hYAu61RZE9ZBWAvP7oIBSdTVv3COt7PEYwZP3bo2QQXkNf/wqiuIU6KDVLk
	QG7uIyB6PohdajYf/jIb6DwC+1i7rDoEWuTj82C6kny/QG5j9pZsBifuQsj+FkZ5SwF7aZDJpDt
	qwt+R7N1SQy7nNdjCreHTKQfmYbKRoI+qYuxdf0mbQjhUMR1vywqfxcTzu3t8QfuZjBsorRTBtP
	O+Ybx1V4UEqmWe2ylDcMP2rkjHt46Uvqwvn9e8H4ggXAfItPxNlOQZmhewR+LOD/DTYscjhIxYC
	JRKyTim67QyJMWzUyWZTb3/0VlQV61ErNA3eXvbL++Pu4vAL/NTEJz3Y2N+AZB3J5ly7PAsZYCm
	ove4+RDP75uYhzteQnr98oE7ubqLb2hITz6L3WbedXhpZ/WgW/yWvtJukIeCPeiNzgkUlHaeysj
	gheT46lSAKP4fIpgNm+Lume6XoZ+0/IeRx5BDRrL3TzQE03hxiffKk7CKKiIhCksUqLw4nyCcas
	IWvwBd97gW8g9YKYKyKQu3SXQsERSFCAjfs/MN9qN9wQdbGZfDA=
X-Received: by 2002:a2e:a815:0:b0:3ce:e052:98d6 with SMTP id 38308e7fff4ca-3cee061db8emr14093681fa.11.1798790137659;
        Thu, 31 Dec 2026 23:55:37 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:55:37 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Haibo Chen <haibo.chen@nxp.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-iio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/2] iio: adc: imx93: handle runtime resume errors
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.110-2-liu1298662399@gmail.com>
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

An SCMI IPG clock error can make the i.MX95 ADC runtime resume
fail. A raw read still starts a conversion, and remove still accesses
registers and releases resources that the failed resume may have
released already.

Enable runtime PM before IIO registration. Stop raw reads on resume
failure, and avoid a second powered-resource teardown in remove. On
registration failure, clear the PM active-child state after shutdown.

AI helped review and draft the changes. QEMU injected resume failure
into read and remove; no ADC was tested.

Fixes: 7d02296ac8b8 ("iio: adc: add imx93 adc support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/adc/imx93_adc.c b/drivers/iio/adc/imx93_adc.c
index 1ced0c59609c..e231da42129e 100644
--- a/drivers/iio/adc/imx93_adc.c
+++ b/drivers/iio/adc/imx93_adc.c
@@ -255,7 +255,10 @@ static int imx93_adc_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
-		pm_runtime_get_sync(dev);
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret < 0)
+			return ret;
+
 		mutex_lock(&adc->lock);
 		ret = imx93_adc_read_channel_conversion(adc, chan->channel, val);
 		mutex_unlock(&adc->lock);
@@ -314,6 +317,7 @@ static int imx93_adc_probe(struct platform_device *pdev)
 	struct imx93_adc *adc;
 	struct iio_dev *indio_dev;
 	struct device *dev = &pdev->dev;
+	bool pm_active = false;
 	int ret;
 
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc));
@@ -379,20 +383,25 @@ static int imx93_adc_probe(struct platform_device *pdev)
 
 	imx93_adc_config_ad_clk(adc);
 
+	ret = pm_runtime_set_active(dev);
+	if (ret)
+		goto error_adc_power_down;
+	pm_active = true;
+	pm_runtime_set_autosuspend_delay(dev, 50);
+	pm_runtime_use_autosuspend(dev);
+	pm_runtime_enable(dev);
+
 	ret = iio_device_register(indio_dev);
 	if (ret) {
 		dev_err_probe(dev, ret,
 			      "Failed to register this iio device.\n");
-		goto error_adc_power_down;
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
 error_adc_power_down:
 	imx93_adc_power_down(adc);
 error_free_adc_irq:
@@ -401,6 +410,8 @@ static int imx93_adc_probe(struct platform_device *pdev)
 	clk_disable_unprepare(adc->ipg_clk);
 error_regulator_disable:
 	regulator_disable(adc->vref);
+	if (pm_active)
+		pm_runtime_set_suspended(dev);
 
 	return ret;
 }
@@ -410,18 +421,25 @@ static void imx93_adc_remove(struct platform_device *pdev)
 	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
 	struct imx93_adc *adc = iio_priv(indio_dev);
 	struct device *dev = adc->dev;
+	int ret;
 
 	/* adc power down need clock on */
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);
 
 	pm_runtime_disable(dev);
-	pm_runtime_put_noidle(dev);
+	if (ret >= 0)
+		pm_runtime_put_noidle(dev);
 
 	iio_device_unregister(indio_dev);
-	imx93_adc_power_down(adc);
+	if (ret >= 0)
+		imx93_adc_power_down(adc);
 	free_irq(adc->irq, adc);
-	clk_disable_unprepare(adc->ipg_clk);
-	regulator_disable(adc->vref);
+	if (ret >= 0) {
+		clk_disable_unprepare(adc->ipg_clk);
+		regulator_disable(adc->vref);
+	}
 }
 
 static int imx93_adc_runtime_suspend(struct device *dev)

