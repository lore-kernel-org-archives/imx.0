Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560762;
	b=rwZw7MKad4YZGmX4tP1gFib2XzRxF941QPwgDwvXQEnL3Dc1VsHKoS6V7Mr5DCUGreex
	 jRETiJtJem/uzsYZHclyVPSbhuplG05Yq1f4dl1jK27tKXiUErPITxxpM0lgwhU4ryacW
	 7OlCZD1onnUI66EWZ3PPkFscsYOech/YMzdBmPtvUrjAFYOl5ZEi6g4ziaKrB9Mz6vTki
	 9IdtuNzk4hQbn4V+2vlAuw/yLmZse7qlmdkZhDmriV5A9TGtgt8bDVpqp+/xTg3uxWWu0
	 EWwkG1iji8gZ2RRromn1mvh0Ipww+csVvr+Wt5/xtlWxxXjht6zasBpm2t8AWrSfpcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=;
	b=FIBQ749InEtS1I10sR+B+MY8TPqExHI/3n70NOn2naYgsI2yeMZMiiIKXUV0ZuLVHEmY
	 b4mTdCzIp4eAvvfwxiJfNtvnPmnR69YvYlHLnYz6i8ovKLCoHRFK7nvRI3hAqwnZmlVAZ
	 EWmkePN3aThlXYhiIAf6QyjG5AKubZBrf8v6dchouHg9zI8blqftNdt0YLg/hlcvhakJm
	 V2f1BIAgi2zOIjXb+dfyljHAJZFEC/v3npK1vCnPqmiNkoNrbVx+euMBsgrOGJHZv3flv
	 MJkxKERctxD60F6fCKyHqUfXr/Yt3dI8IwO49FP/7KsPlUagx26eTQnKNS4kLm8V1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QmxGNZpT;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BD4606A682
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 16:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BD4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QmxGNZpT
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso45689645e9.3
        for <imx@lists.linux.dev>; Tue, 29 Dec 2026 08:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798560759; x=1799165559; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=;
        b=QmxGNZpT83Z/gRWE3CveRHn4qr9AMuq0tvC/fqqLc/QEZtMNnFkjswvUuvr3qcbF5u
         pK1vJpBxQfnXjvQ6GKLzu68PyFGJaVNa0SOKwZWAbpBKOP8a3/PjdA7fmuxw2IAnZt3b
         /YKIA+h0ObR5su7TYUT1JhYfzBXXdZ5cBb2no=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560759; x=1799165559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=;
        b=UK892sSa3hyTfUcoOcrtGpoHmEOnRD84N64Mv+8UztiDf6CaU4g8/xxtPxoJvzU1N0
         2lz9gc391yRHFs2MaFRJsdgJO9bUmuI6RCQr5UAm+L1po+0s3YyceELgv2oGIdZRUnmM
         ZfAzEG6KGeF4cujTMojBuZYC1uLb42bFpKtM2EuXgRn79wAOlsJ/33bd1jOnJwwLvNeG
         8AuN0rXCckUk0xsSGr/xRYkTFvKa/IDwdOM66JE8iqDzddPCtowy0wYq6QHkKjhiw2nB
         OSo0+Hhm8v0ou53Jrf0Q39iCFB8abhcrN3ilz8Z3GtHUT+IPHQFgmhKGYKH8llD8gDgx
         Fm0A==
X-Forwarded-Encrypted: i=1; AL+hErEmoevmjERjGtvtlafA5mkXuWD9Lqcow7aKC6e+gXRJlICmr/++fnASgKXd1cF5nKcrE9A=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqOdAoR9xlAg3oJFPyFWbqUQwpPW3mKASBFhoj7/6x43M2/wZ/
	XTJRNZgahQvgkeAgNdbLs/gwNwvwZSmvdvjxyVQqR2vMLD7Z2eJgmcpKNel5no8uiVA=
X-Gm-Gg: AZFdTZdXNfNwKrCdcpkHzHmdD73ZkLDwnzHdbsYc9WOjbz8XkHGzqnZ7ipQVAlDiSMo
	dvyRF970YeuOF5rSvPNCXos+qhaX1KMoqxfYMxxoteNS1LJotQ9D5JB3iLjt/3f4rqvqKVkMmYS
	gF+I+o2zhnEl2sW02xAQbUVLE75tXYMsDQ9njf0ydDauneFF+VMdrkeeGyx6Y9zd578VXJFOlaP
	t8MCZ64smzG26VpgEecYLbVLjQCZXjqSiHvoc0BHunVbvcq/AwOPARx9nS/ew+mORRRriwPwzuY
	CQsCajJgvSaAjI2158q2t8v6ZkTkjscih+d8ANGM5WUkpH44xgoNkCM6YCmlFdu2qROO5QR4B5b
	enmyElRw+8h1Qycc1HF1zmwAH5q5MIpU7GkgxIJItBFu7mDwWzp+UpxOf/ySwsAwqQEasPSF2EI
	X2oi5V+kM8YUzw9FntOCPpbNB8B1k/okXPeCADfzzAW1D0ep5wwJdVvenli/izN5nBicM0FUTdl
	zblEnGqegO6HcLvqjTJQGgqzWltCSls2I15la2X+3vXBHR2JEeDyHZLPTiAO0IpsQaSr/fkhid5
	YUu94xGqr9JRWTZLlw3NuCu57LKBV1j9L161lBUy8PZN158rOPhWejrCSCvlHXBAee78rvZ14ou
	SUjKzNzMQvwlr0a8VDnHfgVRGnwA2CqfQAAjbx0dmfhdKX765ngcCafdQGeMjPwMU/u5OM1JIDm
	M5kF+W+M5qAcncUc+HZRp32WbE7/lxvi7F4jHhYGaFm4hN
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdcf8ccb48mr354538155e9.21.1798560759377;
        Tue, 29 Dec 2026 08:12:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm504749205e9.1.2026.12.29.08.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:12:38 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: michael@amarulasolutions.com,
	Lucas Stach <l.stach@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] pmdomain: imx8m-blk-ctrl: detect boot-on domains on i.MX8MP MEDIA
Date: Tue, 29 Dec 2026 17:12:27 +0100
Message-ID: <20261229161234.381463-1-dario.binacchi@amarulasolutions.com>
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

The domains left on by the bootloader are detected only on the i.MX8MN
DISP blk-ctrl. Enable the detection on the i.MX8MP MEDIA blk-ctrl too,
so that the display pipeline set up by U-Boot to show a splash screen
is no longer reset.

SFT_RSTN does not reset to 0 on this blk-ctrl, but CLK_EN does, so a
domain left on can still be told from one that is off. Reword the
comment of the flag, which only covered the i.MX8MN.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
Tested on the Engicam i.Core MX8M Plus FE C.TOUCH 2.0, with the LVDS
display left on by U-Boot and with a U-Boot that does not use it.

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 4f961dd74c09..b51c733acb47 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -89,7 +89,7 @@ struct imx8m_blk_ctrl_domain {
 
 struct imx8m_blk_ctrl_data {
 	int max_reg;
-	/* SFT_RSTN and CLK_EN reset to 0, so a domain left on can be detected */
+	/* SFT_RSTN and CLK_EN tell if a domain was left on by the bootloader */
 	bool boot_state_readable;
 	notifier_fn_t power_notifier_fn;
 	const struct imx8m_blk_ctrl_domain_data *domains;
@@ -1008,6 +1008,7 @@ static const struct imx8m_blk_ctrl_domain_data imx8mp_media_blk_ctl_domain_data[
 
 static const struct imx8m_blk_ctrl_data imx8mp_media_blk_ctl_dev_data = {
 	.max_reg = 0x138,
+	.boot_state_readable = true,
 	.power_notifier_fn = imx8mp_media_power_notifier,
 	.domains = imx8mp_media_blk_ctl_domain_data,
 	.num_domains = ARRAY_SIZE(imx8mp_media_blk_ctl_domain_data),
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
branch: imx8mp-media-boot-on

-- 
2.43.0

