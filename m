Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562080;
	b=4x72SLTHu7AosGvKmPr6BcHOhYG4YDx2gQZIFc3bfCBLBmQ0rtWO57UvKWteT0swkqCP
	 IFcpWjIqSiFT+LdYxoiUOavh5Ql+uQPsTA8nYxUvjWIaFjfghAtTg5SSjGhl8Bm718tWA
	 V63+HOZ4NeMcSqvAeyES8d5EYDo5rn7lqTI34/bgAul0aRHUXgOhaloRiXpKudcCZpp+V
	 RepDY6k/lYi9/F1DjHSaJJrLwmsQFQ3LVtE8QtWK8DxSHmNk3MzTbj5+j5XvCCEL025aX
	 4WrVhTs0xAGhU8Yoz87L4g4UjPp616lpqvrplgjWDUhyZ0/d2fbAYR+ycN9NlI8O6Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
	b=3fg8j+5Dp/wUzVLFi8LEXpw2jiLCRerdg/UVgFSdfCLZVC9jlS5rVCR++RjU+5n1aGgU
	 san9L8ANVnooTliOU9Uz1HKKYHfZqRT9ImH8aKBDvgt5fzS+Je5+/AamCH8aOTkEEE72x
	 B1BIZX31cgDBkqLHthL8xF3qYb6OuLB46FLQWjI7NTuwjc4nyED41NLwjSqisaV8VlBfJ
	 CzcPpoUHXrlSUzoLF/UneJtUqmrKt3f6SL8Qo7geK/iAkjU796M1JvI96N/eT6yny5V3K
	 fL52RP/iViVF33iEVLjNVKRcVbeU/bsqgd3dXN/FGuMSoW7Us4wQX5jJnS7gLRqvgow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BJnQ4gIr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17799606A686
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17799606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BJnQ4gIr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso50206175e9.1
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 08:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562077; x=1799166877; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
        b=BJnQ4gIrovc9BqUQPLbThOsq8wfbQJAa8Bx5fWFJXrOR9DXRUSoC3JV0uMz++FYcBa
         t+fplOVz3210y4AhSnhS98eSgcbiq3mUKEiwaacqMu0sSPMHXeqOfLoR0h2SsxwtB9fA
         C+UR69AnEnqCLKNhrToWa4DZ2cH9ihz0qVPkc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562077; x=1799166877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
        b=RGoEaXQYhBroXDAne4Nnx+n0HW4vcXACvwFnMgmDFl+Yj9LQqswpoWQcNDf3EV4MiK
         hClAOAhx+5ydR8dF+R6vU3qNMvg/dvPfR3K5ChP/KqOU6mDqsLOB3V8wyJMo5oYjaZtL
         cdS6H8D87n7PoIFZK8dOwVoBtTvwEpeohbQMVAZWGt0NLq/YSM0Omyl2ymSE6qgwg/AC
         5JyW1yIeLD5SBpw3MgbmkuWe5IfSM237fl4GinVpYeBssycGHvwNeNiDKLLnToGjl62F
         iPAaFAC6xVRWHs/jhOpWOI5DT3pO8r6/Bnu9OsJD334WXLR2r2UDfD/F7fD98MYB14jv
         qb4w==
X-Forwarded-Encrypted: i=1; AL+hErGpXbX0JHUAA3ZjHAOUQJqoX8mt6ilDMCvxSIEY0G73DU7LlghW3jrDjIFbaUWeXkjZ/6E=@lists.linux.dev
X-Gm-Message-State: AB4q+uH7k+bQuWyb9bVooZAHSTi1om7oUH+QwPIzwMRUfM09V8vNnZQg
	785ZDptGUtfXiMP2zf8JhUGhkdsl8bgO1sKyQ1m32SDmCI73CDBRpA9BUmeruHFXeCs=
X-Gm-Gg: AZFdTZf+0RyOYTeJcq8Xn6GTBUAEdhTvauHv3059IgqOVtf2Q2y2yKACf4pwC7kqMGR
	SC10suFwVv59GBPzK/G4zn3INQ1K3KUIoIF2tzeAJ3PbnUqOgAtDeSxDdM7OTSYC7ALZuejsEjR
	JtFi+lvV6lBNcrcUghcBEjkcjE5hF+upSAHgIqbpIwf+1JM7ews5e9v+wZ0mV3B9VJlaJ/HdyAL
	qO5KdJbf4Xs6PEVxR62NsAEYFNCgnA02tyAibXC/BUGL27Hv8dFj7lrqV89REgpZuGY0e1txaTf
	kDsXZJ00n7JH8O/j+ZcXaThjKQAxwWQ6Xn4OHOLnYWTAEnz9qW9UgYRqEuhjv9AYvD1ChkqE2Df
	qfVl1zEgkZPpMN6lzL/Tkg3PrFdDb6jG0x3NRsSXItsRUjympHycNOIlMoTVJ0GZN+q3CRbv169
	LnUwq4D+iyEgCkDC/wLJBE0+3GERDi8fj5GHDaUizl9XZFgj3TtW2EOZAsG7Zb/nh5ZrBqe5d0+
	5S+fd7Tf8wCrstbKkSpJdwPHGS2GTn3RLfT1fPXvxb5r9GOVYO6YargcrggGnZbuPwWceggs+8f
	AmUYpwm+m7MC+7nGEo/K+mJUd/iHUnLGm1Zir/fnzI3wC4e9JftpM39nyyCTLgRyJlUHRbxhKPn
	3JPIHfiZUNUYxnwJW1iWjPUWXbY6Wzz0sa6l26Jg3xIhVOU9B0eBQT04GbNt7coXBYn8ZkzCIx6
	PqWMET35W+4GkO3j576m4/tSdRmadXpxeLpuk/YwGy/wDb
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id 5b1f17b1804b1-4bdcf8d76a3mr385321395e9.25.1798562077481;
        Tue, 29 Dec 2026 08:34:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/6] drm/lcdif: Enable runtime PM before creating the initial state
Date: Tue, 29 Dec 2026 17:34:08 +0100
Message-ID: <20261229163429.400131-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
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

The hooks called to create the initial state may access the hardware,
which requires runtime PM to be enabled. Enable it before
drm_mode_config_create_initial_state().

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/mxsfb/lcdif_drv.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 2be5a76e936f..8e263e6589e6 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -187,29 +187,34 @@ static int lcdif_load(struct drm_device *drm)
 	drm->mode_config.funcs		= &lcdif_mode_config_funcs;
 	drm->mode_config.helper_private	= &lcdif_mode_config_helpers;
 
+	/* The hardware is accessed when the initial state is created */
+	pm_runtime_enable(drm->dev);
+
 	ret = drm_mode_config_create_initial_state(drm);
 	if (ret)
-		return ret;
+		goto err_pm_disable;
 
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
-		return ret;
+		goto err_pm_disable;
 	lcdif->irq = ret;
 
 	ret = devm_request_irq(drm->dev, lcdif->irq, lcdif_irq_handler, 0,
 			       drm->driver->name, drm);
 	if (ret < 0) {
 		dev_err(drm->dev, "Failed to install IRQ handler\n");
-		return ret;
+		goto err_pm_disable;
 	}
 
 	drm_kms_helper_poll_init(drm);
 
 	drm_helper_hpd_irq_event(drm);
 
-	pm_runtime_enable(drm->dev);
-
 	return 0;
+
+err_pm_disable:
+	pm_runtime_disable(drm->dev);
+	return ret;
 }
 
 static void lcdif_unload(struct drm_device *drm)
-- 
2.43.0

