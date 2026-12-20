Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777593;
	b=mMQzbAjtGID+JDgFLIdUZmc7tSFGkqcTjQVnNkjXuqX2SJ4/jnSgaNQ9Y26TxBOlPA03
	 +Di7qR9rcsTm3Xk3Gxp2WkIm9PqkEn4vx00QqEuS5ibtBltMZI2s7UpzPS/fZgpSJ7ZYy
	 edZNGOIu+HhLfJzD7KhvivrG6l/GABnNCm5/xYvZODpKhzoAVXxS3GUOdQ7sPtlqURXdM
	 zQ19P0FXygnUIyzuDd+zDQsWH9FfdewaInJ7ns7E14HNKtp79YXq7Ybu+5FaFWR2NdHEa
	 Hf0c/r7LtcyKeL5o3Xnn9k1RnRemgHOCAuQwPt/7n4LGTlSYYOghUKMNOg/hWd4E6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=;
	b=K0uVicxAGsJmosxGFKKK9U0LsRlTevgvotuAMgQmzeJ5HeJq5sF4sZRm/5/BtHDy3chj
	 mGcBa/dMUBpmqkTGYxrRF9yeHclKMxsHF0hFS26G7PoItovoe/7tUJWdRNL2NdyIsiY6B
	 tocTW0ugXzvqbRCdd/M5qCigaNZnCkpVDQIm0T179/66uYkzA20UWS6plbdSHgz9cpDTi
	 kxoaGh71lokEAI6kSIo9rIz83UolFkBlH36nJWyuHGx+UHpg8p3IF68I8SAwe6qM15uzf
	 TeFfXekTFQ9ALHpwD5jticFGWv4U/Xh0RBMBzBjze6jlJU5C6DJPRHfGUbCRWG0afHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfaWaf9;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CC7606A336
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CC7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQfaWaf9
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f0389a4086so2161547e0c.1
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 06:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777592; x=1798382392; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=;
        b=VQfaWaf9+ntCwYO7aVGEhrj+ruI3MHgLfKtior0q1lmLTjICr4gJ3czLcvqJbHA4FF
         NMgVx2e1aOg1YcL0XDy/OW79saGmmHirrcFM9WL4vqNhpYnLhQcAMU3Dgm3UeYIn0bwO
         /l4wzrOS4mvL9IGCgn8QGXVWdsORSiZrceO9JZXVCFPsK3g9yClYzYcRdy/kFfJOQ/s3
         uMqplSjK0mPfsugQ3ZoRQojsViJcdgWDZqvIM5ywoJVc9+/017C6KF/DBeVkweISOM8a
         rQebecEMWHueXeXITNCEQooXDn9wU10E7guTX27L4vSo0i4FY1wI7PBdlsvM2cnVVPxt
         wXQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777592; x=1798382392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=og98moQFpQEUJs5+RzZ3YsxC9h3rY3koUf4GjW8GymQ=;
        b=asDH83pGiU3lxEIXREz2o5I+54TqehKn7hi1Jg84hFgtViL9H1IfnXLTC2tMGxaOg/
         KsyoFh7QVWHiVD56SmIjlrlsaj5mSzY5OqC6/RoA2Gs7IAoy9kGI/wKFBfKD1sahKKE5
         CzOnhQBKsEkVRMLsN7QpkQEc3VGQU3l/PnHhUjgG5f7qrsy6KwoCyQXzuJSBrXhd1VOR
         nvsL2p+IAkcIZBxSj0cP+eHoLvSoj0MkJnw1karGThbw33w00ucfq/qQ+8WjZa5KO250
         txDXtwwynOk630RdNsUR4UayvWRJ5sk6gbzHOzwTnLP3hgGtycKcxp1y1hKu1FCfJVVq
         MU9Q==
X-Forwarded-Encrypted: i=1; AL+hErEcW+TX0+GnuwTxkVYxLNWgkWzbdsMOl3kZh8IVIKOC60RMeP/hlXUdXT5uyk2lBpnszo0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHU9K7SlI40VzFVMtUUk5D03lE4fna+3eQsSu1nHSfgRsUhAGM3
	T6+RA1BTGmYsoIv7G5PzoGTCCpL3fCfViElF8Vd/XWwuRA5knUXH8yno
X-Gm-Gg: AZFdTZczuNH0stmyGMbnrC+gA3pGaTYPeGjJonZFIAV9aNS0jYqcOtKt2ZjJi0g5ivW
	Q+j3bnjBJygNsVqpwFBr0f25kJfBrnscNCgy+aiQHU13xon6bE2OnVNb3D7d/sUtaNBG/M3Z+wV
	Me6CcMcfhSn3vK7KiP+RUI96aqHLp8ujwoTXh4l0NEy7MxkTWqTbOAWFgVM5RU/iY7e/WKAnZGE
	bNjauuDGwuqRSl5/rUEMK3D+1TtwsmmgRgxhgAXu60QEuOaXTlRPR4M/UrwaWuk8SX108w25M9q
	dZHOlianyTJUyoRDfXWMnd8v/Nkv8iAIhqbTuiGm5hCgiQNSwvAw0uXqymWDGWGDyx5sF5w1HIX
	ZPnhYpDm3gVAXtue7UHj8UIIf/R4c0JfJ0amovt1AKS4qlI2VZa8JAzDHvg/ZF9cAyaYhQqs7X4
	jz+/oYDlmsqYDzWIFfF7xMTbrznefLjq8r5R8cxKclqDt8FG2WEPAzOY8TJGgETz3reNi5Dlb58
	4PabYBdTdm+IWbDrngmyxnIkuWE161nAXYLjWUoUNYpjHKcJ3y7i4Rw6ET3nDxDwRA3raaFqVsB
	Txn4p/s+yGHLGk/1x3JawB7lnxsY6Q85QsZXL6tTLjINSHCLY0qiiLW1cjo88efTznik8Bbp231
	InsWoEokphssFCwemYd0uR9wp6IWGfEl8duqDsfbbSUAxQuHINuQCWicXcEpb3UAIHAEOv7/lwl
	8GCA4HsQpQARaAmqtV0WfsmMXItzhZZkkGfW0jHIlmcIr0
X-Received: by 2002:a05:6122:4f9c:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1d9f49dd2mr1357163e0c.18.1797777591731;
        Sun, 20 Dec 2026 06:39:51 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:51 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 2/6] ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
Date: Sun, 20 Dec 2026 14:39:22 +0000
Message-ID: <20261220143926.15706-3-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In imx5_pm_common_init(), if any of the ioremap() calls for ccm_base,
cortex_base, or gpc_base fails, WARN_ON() only logs a warning and
execution continues into mx5_cpu_lp_set(), which immediately dereferences
all three pointers via imx_readl(). In addition, arm_pm_idle was already
assigned and gpc_dvfs_clk was left enabled.

Return -ENOMEM if any mapping fails after unmapping any successful
mappings and disabling/putting gpc_dvfs_clk, and defer assigning
arm_pm_idle until after the mappings succeed. Also call clk_put() if
clk_prepare_enable() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/pm-imx5.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/arch/arm/mach-imx/pm-imx5.c b/arch/arm/mach-imx/pm-imx5.c
index 6f0de45b7..8f4dd82b9 100644
--- a/arch/arm/mach-imx/pm-imx5.c
+++ b/arch/arm/mach-imx/pm-imx5.c
@@ -381,15 +381,27 @@ static int __init imx5_pm_common_init(const struct imx5_pm_data *data)
 		return PTR_ERR(gpc_dvfs_clk);
 
 	ret = clk_prepare_enable(gpc_dvfs_clk);
-	if (ret)
+	if (ret) {
+		clk_put(gpc_dvfs_clk);
 		return ret;
-
-	arm_pm_idle = imx5_pm_idle;
+	}
 
 	ccm_base = ioremap(data->ccm_addr, SZ_16K);
 	cortex_base = ioremap(data->cortex_addr, SZ_16K);
 	gpc_base = ioremap(data->gpc_addr, SZ_16K);
-	WARN_ON(!ccm_base || !cortex_base || !gpc_base);
+	if (WARN_ON(!ccm_base || !cortex_base || !gpc_base)) {
+		iounmap(gpc_base);
+		iounmap(cortex_base);
+		iounmap(ccm_base);
+		gpc_base = NULL;
+		cortex_base = NULL;
+		ccm_base = NULL;
+		clk_disable_unprepare(gpc_dvfs_clk);
+		clk_put(gpc_dvfs_clk);
+		return -ENOMEM;
+	}
+
+	arm_pm_idle = imx5_pm_idle;
 
 	/* Set the registers to the default cpu idle state. */
 	mx5_cpu_lp_set(IMX5_DEFAULT_CPU_IDLE_STATE);
-- 
2.43.0

