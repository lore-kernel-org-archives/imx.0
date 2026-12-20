Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778990;
	b=IR6RfLzV9IvMNStkwiXPdyxRYh3USqt/NUbbTN5C0vr+lip8PXh/IeqM8ZUFGECULUhE
	 +CoBZNn8vNZrMEb6ixBw0ut6rc0vrDKrpAxkGhdsc+9sfB0u7I4fuX4aqXu/ZKfa9GXVn
	 fh3QRK4+RRttltG/MLbWiLdhU7MqSwhYSnPVO0NgyGrTKnyhkulicCR2TemyrYNrE/38c
	 wT9gIHCkKR7NwVHCBO/cGB7dWLA84NVP+WbjJKuFGrIUB+vRXNjRUmj8xNheAgaZHyT8k
	 lD8XSIHcd8WTUm4cglggBgkVWtjPDyZ7UDiKr2U7e/xaWl7MfubxmutRcFeg4Ykcfbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=;
	b=MzpfKSnE4MAL4KVajVjCDj4+BXm7PPsw0MeurU6oEMxKLSJKquar41s+/QofyIk0Ka8O
	 v8RBAS08CQXycehurnfHdGz1cF31oqG7M5BYMNw7Imx0Z2xZcebxFKgbbUY2eUh7zjePC
	 54hORyoDv7xIR4ttdexHxyopqRayv8JeItVP6R0K8ug/bs3No0ktNKenlPtIi4CULy2C4
	 DPU3x0reg1+hM1d/yHuz1f4JzGZMVa0QFdqrGX9BCrZGSpkn0PPe5VJF3TqhyIJf5tYyr
	 A7iY+2N6bKLu50DwvGW7d1El5zb+y3o3lQ+u4MDbAyko6gGw2+iExBN6dmTy7cWMdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pkcb4qcb;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B20606A31A
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pkcb4qcb
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso2110878e0c.0
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778989; x=1798383789; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=;
        b=Pkcb4qcbIzt0XMT41Kb24o90DGXt/RkbGcU0VkUuLdS8LtaDrdWPA8Wl6YyL1cwgf7
         Brqwjg/OOy1Qehx2t4YenoxCTEWaJvDUrTNu8WcD1PDlYaafmjXtgkjgkoqpYADtjY3O
         CcYlk64Hcraz80Q7vGwoAzyTDY2yOHCAH5SaMh0NO/+VnB0baHTdPPWo1Oqbtd1dt2VY
         0Y+qgEbVlCNH2lLTG6UYLoXxRTbm8vh2UhneZRsaJipq9brdR6so3RIENo9Rx3GOjKUv
         jG6xsq8ptS+9kVRD8lxn6d5Jnet3ATczVuEV6pkdz1PguQ0xmJJ2PaZe4hQ+t/Yh6H48
         my6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778989; x=1798383789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dfSNTW0WZqFo67gN+Q3uk3iSBeQLohRoJ+3YNacZiCs=;
        b=ZdSk6UbN8PqKaBVowFMm6zJfJZBBfuLDCPm7acqgOU3sn/uf1bq7ZekeR0+9jWuw5e
         QlzFMghmFrqJswewVThbYrkB8vueGEtgIfYqp6m8ZXhImKsb8/cg9oCzZVJgMKyuOgLw
         E6fqtRnZkKOuRGt366i4jPgrqmxCbKtQfozyvP1eLoqIDRQAhyY22CmcmjpscANfP+Aa
         qdDyh3yc2sMUGpmliTMuYI7sCxx8xlNi+Df04V1UORXi2BBlYGbfhZ5J3Vn1XDRGRzcZ
         BwoZ4UpTBSi3Mox8A8ys17ns5D0D+MZMtV9yW+yEGX6CMgZFE9MqoHBp56J7zz+BUA3X
         X0jA==
X-Forwarded-Encrypted: i=1; AL+hErHjMHkpYD0VM2CdQZI9cTDQL9TzJ3EIzl9xm+1rKv8IfkkYZXGZ2Z0r3mnwVKHpjK7BwSo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHmpfSDi7hUVynknMl/Ak17P/8QN78m8XC6vZujMgjk4DxDGvcp
	/Vs6UTqcIbrEzmPk5CUXVxp+WncabdVrFaYXPfjXOcgBVxWGOkLVf4Wl
X-Gm-Gg: AZFdTZdjfoDL1zh26IjPD8zZhm19IyyLigIJAUIA2v+6hBH1qTl0s8Wrb678J6dkKSr
	OB+s3o2b+egN8Th53/jSHWvq0rhLOxxLC3mHlqT0LThgOw8AUgl8+T5M7dH5fYrKhj9fKKqXzAK
	3Ps6GYD13AVte/fXl+y6Vi0VzfZAmNMy0vVESQUnd+h/s2k/GQhjV5mVr6f6ESa8AzBoHNP3mQo
	+R8vemowJ3cRyXI0wCd/lk4OmUQNVKb6S9bOX9aVUjuBNY9m1gQmrPYY4aFqmCo8qhkKR2ZDpNH
	/K3haw/1sK/cwcrXKVBc5PJCjZ1LKAO/CZEPkNmsjxHlq1fmuJNzWa3GiKooV/idYVTmi7v++7e
	AibNrHUW/Q1E723MPrsVByxjkbZFVrdFAVxwfWhvJHpQA5pcItT0Pr3IIzxhaNpdFe0qj2nJhrn
	xXOVZBl4wLOUn0N1B3NkJYwm68jvRiyPAwxfOMFwAUdMWfOyGw6Ese7DH9qD6HUhvKAPHs7aCKc
	0CMSM+WJAAnzdeTL4FtY/WVnr6SQJQAT9rYCo7avOGY95VsrgOAN/gvdDx3UJDZAWngaRg5Riou
	ItYAy6P+k2HdZDnI9s1xJ5uWArBGsooo7We3JTpAtiBG6f4vHhufAvADPE/bRcmBku6Zvus535g
	S+EceUHz+o3ky3GN5uVY4NYElSGS8bvI8wUr3OOeGOgte+2C6CegzRMlVNjJJHAZIUW1ugqv7w1
	zgoJFc5TSqK5Dy/KxLizAohYxT9VsbV+lFBb470LWNJIw=
X-Received: by 2002:a05:6122:f1b:b0:5f0:3964:5bf6 with SMTP id 71dfb90a1353d-5f1d8975a75mr1403212e0c.14.1797778988998;
        Sun, 20 Dec 2026 07:03:08 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:08 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 2/6] ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
Date: Sun, 20 Dec 2026 15:01:06 +0000
Message-ID: <20261220150110.17055-3-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

Fixes: 36b66c3fc20a ("ARM: imx5: use dynamic mapping for Cortex and GPC block")
Fixes: 565fa91f2365 ("ARM: imx: clean and consolidate imx5 suspend and idle code")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tags.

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
