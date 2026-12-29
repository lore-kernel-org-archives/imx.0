Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565562;
	b=E4v0Cp+yrkCYtANQhSYTwbwR/TI+u+cbz5+qcAYQm9fvmjY5FI2GbbZk5EAEgvHUOIng
	 pq1GuohIx4DpZWXgbSCePmccVrcJ3Cnmknv6xzOdzMcJRS+62qzxEKqQPu4p4TCKX6qc3
	 XczSRurb/qXxGVJHOqgGGRhe1wMFmJAVSkZgcfgorrm8FrLBXvvYw7OB2yGeUNc7qkBia
	 b4t9NvRovvE2Mh7jprQPf4rlj3oEmCvX1nwUGdKFv+z5OuElmRnCRkEp7UGyaZfr1Y4oT
	 eFEY2y8uxcftRpa++eJjrgbyH5E44HqsX0YrUJ4vsUhCq0Uf5t132n/C9f1npQ66pzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=;
	b=Wgllpdr0Cm+wRr6K2XYtjOq8gIqY5PCrACEyHH07C8LzVo5QfVP2TWD9i6pdpaAqjp2y
	 qr93o2xYPoww2GrkqWMERJk8sSfNFN5O+NL1D4wgNl/8/doEESkQb8e8Rse0dmiP+Qkf2
	 HICoa5lHJX5ECfyrS8pZhZznU4hCh/WUx+vJW0ygCgRHB0qozLnP1sF5JxwcNB8hVsNtW
	 N759N8dc9FR+zb5nSOKBGZaWYBfnvCuRfErM6KMGjXDaNo2YoumpCK72paIkfH4/g+ToA
	 rqoYy5+G/UFgB75CKHsU+9JGgsAESg8ri60YW7hiBjh75/qVqsAPV2VgR9dpRBtrbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aXyc7BUi;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79157606A683
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 17:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79157606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aXyc7BUi
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so42925535e9.0
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 09:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798565560; x=1799170360; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=;
        b=aXyc7BUiVB7r18uy4BKigj9kinMMmbKl+/849reQwstr3+UvIKcGJIw/tC/Mf4ZjH9
         3Lim/k7V4zYwODVYU6m+uKTCPAoyMO8O8g0I5LtBF9H8WT+OXHzNAAhAb3bA1ZFiTdkF
         6OpB1wrmr2JROklOCFnL7HLvBB1YksaK28gV4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565560; x=1799170360;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=;
        b=r5jftTlthrjG2CgwceaeSuxKZc3KX9ivpJV/7Ms2P8O9coM0cSuKicPNgIb4RoyoQc
         6kyGC+bMxAJlfkpXpE8Wt9EFzoYFUSAspH8LmRcUyVoq5jVZi0Dwt1S6a4sdLBDqV+bV
         YkB97r4DwsKEAxofsM14os4qXTH7lgg7TLz2xzn8s/EoTD0Y7+TXL5Sy/rpgx3bDFaaj
         G/bsij1DoB6aYUN9/3axNvgJSms5HKvinzQwVZUOwNU0ycYD5HzyJXI394LprbzzPBuH
         U2j54iHYVcerjLe7wngbMNKgdx8rFhXAK85CDC3apD3MPl9FflmaxuMa3bqE51Az3DTT
         Kdww==
X-Forwarded-Encrypted: i=1; AL+hErGCJGa+5wUBGL5H8RyOSTK9BV90nD6eHR3EZTLg/undL1VHrVmfOQErzp7MSVl38jigBiE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGOvi1oWUDV+qDJWTT6/LoQcyrzcM4Aia+EFpb9k+4JXFMyTiS9
	riPnbVv8V8s+GaOHWYvw+JIcqMk0WI8ZpH5UftFuEAagGLREgKuPoB1v3+nyEAifWyg=
X-Gm-Gg: AZFdTZcdGTrf7tU9hIohXAsQc/NuAamNBQuVci0sKifZJkhhwpVnqvAufbut1ErYRw6
	W6bvsU301hCFxtSGN3WVlWfbjXz6De1tIN+zdFqJeU96eq1r7NXTh8LGR0SA38so1Xn4SqC6RzT
	sDEeXGeJzbI/3N81lYa2CxF3x1oOebTFk8EBZjRXsjR6x8+z11RtJzDV2foPWBwgPhYF6vlOS55
	S0aS5k2VwJ5wscK5XJ/xTnY5kZCOraCGJphqF/duwdY2+ZhNdqYjfYx1zkFWmUMGJYiIyod9KWV
	kchjmORMZoGSMHvV8kMDsngMxsG6rhYccUhM//MJWjHix862+eYGp+mTeFrG0JBi087HA46UuGY
	kHFMgOtBqqN9RkBxKd+VYKzRsSjhxItWqH8tFJ0syRIkP4YXb2LxKUGmzdlLyKGIH4fYjCxWvkZ
	861TVqE9aLJSUr8nPsK6rOuVhTqT/LCOJSPy1tQZ3dRQeJqqI6n/B81MBMILYxGhwFmpYelZ427
	ziDnUnSaJx9OjqtxxW9jip3wpmimQWD0IXYxJ54CoAWbiXj1I9kvukWR5xBo1rFZireWJHsowYg
	CUYenACy7aShmqcE+Iz4l576cK1K4gsyw5/1lvYVvNl7d+VKIlsMHOzQUEYvdkXhWVKI25f8d7b
	eOWXzImq0vGKmMBtFooQgphI+mOjMw5AppJIlWMarEWqblMMcYDlPT824oVzUwI/XeipsDBlpbH
	rBtFsuYZFyk7dGYiSnafZJ5ALQ7mjcN3iWWcTV/nUvszbIDNYNHMbcKl0tPmMSPvsUsA==
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr387243335e9.0.1798565560108;
        Tue, 29 Dec 2026 09:32:40 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm66924770f8f.9.2026.12.29.09.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:32:39 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Lucas Stach <l.stach@pengutronix.de>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Vitor Soares <vitor.soares@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 1/2] pmdomain: imx8m-blk-ctrl: Run the power notifier for boot-on domains
Date: Tue, 29 Dec 2026 18:32:31 +0100
Message-ID: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

The power notifier of the blk-ctrl runs when the bus domain is powered
up. A bus domain left on by the bootloader is not powered up at probe,
so what the notifier sets up is missing until the domain goes through
a power cycle.

Run the notifier at probe when a domain is found on.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- New patch. Without it the panic hurry levels of LCDIF and ISI are not
  set on the i.MX8MP when the display is left on by the bootloader

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 4f961dd74c09..e1990adb05a1 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -470,6 +470,10 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 			goto cleanup_pds;
 	}
 
+	/* The bus domain was already on, so the power notifier did not run */
+	if (boot_on)
+		bc_data->power_notifier_fn(&bc->power_nb, GENPD_NOTIFY_ON, NULL);
+
 	ret = of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to add power domain provider\n");
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
branch: imx8mp-media-boot-on

-- 
2.43.0

