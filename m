Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006655;
	b=PN5XkUGREP1HBoGnQgit5KwZhhaPedipqyrNtT5ANoRLMYOUpE4iGkregKS6q4aitiPM
	 YroNgjJTL8Ym/OYBlL+7IQvZGtgvKGqMR94/q9afBC/3lS7d+VXCgPSJtTHbA3/xatT1o
	 ZRoGxH+iz2379wV5tQeRBZRvcSdh3BCvol7UP9O0uCklHGJjlOwaIqVv+83hDa9oKsXjO
	 rlepqsHVT6IQ06IHw2H1hS3dMxPsyhS6MCZtVq1UsWSSZ1TxioNv5HN6ncGiv9M0DL08b
	 HFY4y6MNLy00Iii2G33cGFDwkfzS+ANw11dG91mqFCU3oG05t4I0C1iMaKLrOcMd8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
	b=CpGZNTuZw611iJ0xEXMcChfYh9OEPk6WSRU87KjjtnbHBac3E5DggRH5bziX0qcl1rP9
	 oELImnKhwG/xCIBqmyFbTpMvE2WxaZ5WYjlLMPEq9H8TEuco0GjwWeQtjQlAC9Qk5cpmy
	 +iNkhLg++PCtDccj9udTvGsmyIQRH7zzPz8TGyqtNuO/rPzrtNm/wJp8N9SEdd95+vGEI
	 GOAi7VBKbOaftZxwacungy/BEnp+AvKwANRpXcVDNcaINr8Su0Pme+CGQK0F4zm2zK1JH
	 +mIphCpDETGRkQD11mBvgp1AaCrqy7MZrnbHw9sFptPfkcTcwTCUfwxxmWvt+LTXFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nx+CFH2P;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D31606A683
	for <imx@lists.linux.dev>; Wed, 23 Dec 2026 06:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D31606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nx+CFH2P
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-519bdd30d6fso1031163fac.1
        for <imx@lists.linux.dev>; Tue, 22 Dec 2026 22:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006654; x=1798611454; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
        b=nx+CFH2Pbh9xjVBmym3pNUm6txUCxm9SnUePuPNpvBIpW2pvrdmBs22DWQ/UoiEnpT
         /jzw49dmMq4t+5fGnrEutlDMcWwfnDzIgrTtzBk4Sw3alIzhu7XAkVqV0EMyNXP5ICEz
         NU1GX9M2kuYrmr/DchWs4Qeu/0OGAuhNO3ExwOXVHgvLeRhOKuaxb16FBSnUuW8591Qa
         FvxHvgfW/d6eS3sDFkk7SIH8gIqHSDr4YBjEWNte6/Du0aEvTP/0EdLRbhCIoVaszJKt
         d1rE1evtMmTm3FK9ZZjf2ptCknGV8QPIudC/I4yx3ZPLvN0pTFmzDRwai4rXgwIHtvRJ
         CxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006654; x=1798611454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
        b=dWS4gH3VhXUZND60AkNgcTavpLScAbb9ToqJz8OFVPhEDT/bku4m+wRuppN2WlNOT7
         28TrUB0rqaThUh+7y36ASXjHVP1PGuEmcjkB9zwXtx7lc3GE3UZgydKp96MykOhig/xU
         AmSZrdtaXNo3XP1MFdE82dd386aWkOhlfI/hXr4WOEvrPrB7+q3AgCAbjM4P54zusNs0
         EcH+7Hz8oV3pHc+37gETXhW7Py+wSMm38P6QFAUSGmjJYOk+ocEvgiKqXmqqVl5yHhi+
         tsUIl3BMgMqDLsd5dQrVmEabfUsVEkfUCgTAW4YWqz6oac05jZeMD+1UJKOYTXdQFOLU
         hGmQ==
X-Forwarded-Encrypted: i=1; AL+hErHBpZ5MlhNOTISbrfofQ+FCs7gM8Rg1OjZMvEJXQmCjd7fVWWoyBTwAzUC5ci5xiAqU5GU=@lists.linux.dev
X-Gm-Message-State: AB4q+uFxHEz8btgbB9QLs2Y5TBhfanxfwENXNf87J3kA13f3zMggiv5C
	+0UEZbuceAf/HiM99aqdlXfNqiiq2OvCkuOnZNGnBZ8dV0XKSOh0GF4n
X-Gm-Gg: AZFdTZfLRTRszorGiJWaQC9fDatYt343l7bvu4kGrd3hpwY5+3/574bF9/lxWy+u155
	yUiE3i44YhHcvIrzuxOhtH9z84mqrtYcGNiGF2NH+/gdZ/CjWiq0B+XQWk8SF05+bbQU7gf1d3k
	M7tYMZnFv1yOhvL3Xo8WLBdfZUhxKIkhBeCd67hvIA+7yUTrHMQA1psLPVYl+oVd9oIhH3iaw8u
	Kl4/2ST7z++XuYKe+HBc77iP7sH1p1eIpkFfSXFNoD8hhyjQMcKAT6lhgBb6bLrwvQ1M2Eq5l64
	g+RsY1KVh+ejkT9wzoV48hV8KZvDu0J1Y2akcSsD1fc8Rmf9+rImmtaM5UF8t5immkT7UfTAOh9
	roKF0J4SnGZfOYuP33Mqf0UigtPH1VNWt67vVygF9hr1MB6WY3ldRQnWXu0fk8UfStVHg+PCG05
	DpTN3Wi3x17e6aO2xGQBR/92Tx28MHbT3cm4GkN3gK+kvS//hZtjgzyZmrVFnhKa6wbWZOYXrj2
	IEsrSODmTgMk0UnWIp14/QlOcN0HjFY1M7UgAS/Ca8u0Y1zKy7xhNDLKvm+mY0ecOc92hx9Zx8p
	6CU0aVYuZPeJhU9t5NkPo/NKVED8zk5kfINorHuYoXE8tZ6i/QFyAm5QwluQTS3EOL+hJAjZytN
	D+QaYH82foNQAxNKnV+bX+ZXiM3GKr9txAFK/yZZ8wWwTzNgU00e139VL+Gz+ul1j5akSiwKpTu
	bkazLXFx2p8iu+
X-Received: by 2002:a05:6871:e7c9:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-51a778113d9mr4134489fac.24.1798006654536;
        Tue, 22 Dec 2026 22:17:34 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/2] pmdomain: imx: gpc: Unregister the domain devices on errors
Date: Wed, 23 Dec 2026 06:15:34 +0000
Message-ID: <20261223061723.2810326-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223061723.2810326-4-oss.patchbox@gmail.com>
References: <20261223061723.2810326-4-oss.patchbox@gmail.com>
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

imx_gpc_probe() adds a platform device for each child of the pgc node.
When a later child fails, or when the driver is unbound, the devices that
were already added stay registered. They use the regmap of the GPC
device, which devm has freed by then, for the next power transition.

Unregister them with a devm action, which runs before the regmap is
released.

Fixes: 721cabf6c660 ("soc: imx: move PGC handling to a new GPC driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/pmdomain/imx/gpc.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index 5e70997eb135..30c52b1fc31a 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -417,6 +417,11 @@ clk_err:
 	return ret;
 }
 
+static void imx_gpc_unregister_domain(void *pd_pdev)
+{
+	platform_device_unregister(pd_pdev);
+}
+
 static int imx_gpc_probe(struct platform_device *pdev)
 {
 	const struct imx_gpc_dt_data *of_id_data = device_get_match_data(&pdev->dev);
@@ -512,6 +517,12 @@ static int imx_gpc_probe(struct platform_device *pdev)
 				platform_device_put(pd_pdev);
 				return ret;
 			}
+
+			ret = devm_add_action_or_reset(&pdev->dev,
+						       imx_gpc_unregister_domain,
+						       pd_pdev);
+			if (ret)
+				return ret;
 		}
 	}
 
-- 
2.56.1

