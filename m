Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663988;
	b=lfp+tKyFXk0I0oA2CeyJZcdxXRt257mm/kJ/dLBrORY8bJ0FDySdaZW2SAUvnD4YNVBQ
	 mqwjWr0p0zBpc7QUfqjRZg9YpPCLWSa+yKlyi50mRp58vG1zgFv02ykeux/te55rQNTJJ
	 vg15tlPTApJTPrb6KoDlTXXeJFu/A0AZY5uCreEGRP5HDboMbNNtbB6z3Sv0KhespESaz
	 LdL8wZasGYM6QU7IsvJEdnRoXe5RqeViSon2q+CdvjF4XpNlCZTSkbfTcaQrGhh2n8kyK
	 5TfHpI0Nn+mvR9qf98HEtOUmVNiyqIHUXDB0QKdJQgbzngsId7nRBhIsFgKWKEckawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=;
	b=XRteIRSFzwEDXJL2XIx+jLk/Zb/LBlYJP4+7RiXTbinW44ubwkusGs5+dkZlnz76gQF+
	 jkHFDG5zCRy2hLZz1wuHw9vDS3Ow9iZwbatpyjH1XB8G9mnenUkdr5PGnHMo5+YfnXUFV
	 oRxniozh0LV5fbh0HB0FJ7JhdgtJPd6FLnMGAdCLeyqYzqA5cwDVgV1vBPgXNGpLaIuOJ
	 jmIuZgXs0SCYqSPYGfi4V8OaQDAOFx5ER+EXvnXGF7uttoe+xnhafWsgbSP8OYlA2MysW
	 i2EsbUHkxlbD7Ya7I1gfcEQ4Wef4ngNriWPTY+f9KYxfTaN6IVe/CoYCwZphqLn1gwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAJBiXCA;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F166606A33E
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F166606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAJBiXCA
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1067209b3a.1
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663982; x=1797268782; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=;
        b=FAJBiXCATPrVqmxSHJgEn2hiJGTrrV8Pg4QkW3fdbtifUb3QItpTUtNXXuKHiJGtcX
         NO5TqgU6MUdvvGKvDpDqt7xkuZxLSgiGRs6ZgHeOF2peLhRFDVBCMnXqtJ4XEvd6wm/C
         BXZOt+mn4KmP2X0xkiK1V1iY3EQ+EkOjjGHFnB9ip5wIw4kjOyBgitBh+dFjRCatPDKn
         moMG/PVMBx67quS3cVGQ6TWyPPmg3eXBvZ9IcrEctv0CqdfQIjnnXw2V3301Jalidwc3
         rRc9SGEDJbc1mOJ4QQLfPH7NmAEWN4cg5q/Y0oFScDICgGLbKocorSgPZSeXwc9FTxcR
         QEbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663982; x=1797268782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UiafnInKvs4nUbjd/65zi+pMwe49vRDaV/o/PWEbMQ=;
        b=eL6ry+coRcr/Hu4x5u3OZ2Ov9qhjnFOIpLaSJ2oHuibCPAtgqYcLWraJSs4I2813Zq
         CmBKKCs30fpcN7AO0AfAg2v1Tht8zqkLcqXGqLdo5r8YZg4suujCotIRZzeUs0EKehnE
         CM0LBLGY0d/9Hf/nwsRuN0TrQj4WFhdPknj5R9R+KZpf8D72Wtks9QTFw2q7YKO+iqgJ
         Fi4uaCs2FF9sISgHyW+qQEcUZpUOwomBiwZqGWSNRxKqFjWdN8o+7L114QObmaMEZRAh
         li+NWefPr02PSSOBpV2KuiD7e5NpQdXHBu0wDj/bw6PTP9rQOtiODiPK5rBB2GdrL2Qb
         3tzw==
X-Forwarded-Encrypted: i=1; AL+hErGzeoQKhXzt642vwjYAlQs+WrU+E9D+o1v1VxcZsqR0MBqEYpUjadSyrq+apelTF6DX1SM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFe5Pdbc6PaXC/LqG6PyOt3bUiADfj15VVgBGyddbtnX/sGNtHW
	dSPt7n2RLv41FXTXCj0thmNAblULApW8+lucApz7WGCgrly1ttIsMosf
X-Gm-Gg: AZFdTZc+m4u2fYO6GloJDoCaB98zH3WDY0+hkTzYkNWTZ/iCIrGqoGsDF8ij4zNvkU9
	HXkvj1PcWMf0i4l6Lku6DyUqKPYPPeD3oEr/EUoygP0TKejo1GyCDUOtA3MpflSdZ/6SWoPzG4K
	ml7xuvUvQNdKpKg6zpJf6Q2hbLTDHM766yvpL3Lk19o3mbDRS7pPad+cD6uRDLI06xnDpdgw/H7
	eRyPGNnIQGNIPv6UI11pPhTyLiH099dSWm8iz9vrx52wrBe2umjAVyjSgBN+um8A1moDBUj51or
	kxPnNyVA1YBKQqRLplB+ljxq/4mpesOqmDf+j7kSMZ1MbW3mFoSL56MIIFNx7t8TtNU5qhl9747
	dutxFwxbfByuP3gqOccwsgyN+S/LB2kXrQ2I/ZiL6YFBR1NJGc0sDCyb7IY3Sz21kimJThbDs04
	su8rad4gTkDt46lV7tjihRBbbh9JrOc78QkwNkf5jyMUIWElsmS7ryONQJp//WEWb9j8P8+Rg5C
	c48g9wIImO9nMIP6g4yqrm7rysoygV6TUoigu8WTHQ6tI3mWE77MeQwqV8Sd3mRk8TNigPdLsCw
	8vcFX5CEtAmSJd1SV7UpOqG6dU3/jqOJ9XCVhjKwOZfxIT8kS8ONVJjK2H/hmS53Z+sL90jDK/4
	xgNDl6ys7NBTr+yDH7kITbRg8WKd4ESgUAIYNcWVa5ao2a1b0O3qT/D+ZmHN1pzuy
X-Received: by 2002:a17:90b:4c81:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b5e0567a58mr10005736a91.3.1796663982358;
        Mon, 07 Dec 2026 09:19:42 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm141872a91.12.2026.12.07.09.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:19:41 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:19:26 +0800
Message-Id: <20261207171927.59379-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 9df933a7a2380..1d93bd6a62a01 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -132,7 +132,7 @@ static int imx8m_blk_ctrl_power_on(struct generic_pm_domain *genpd)
 		regmap_set_bits(bc->regmap, BLK_CLK_EN, data->clk_mask);
 
 	/* power up upstream GPC domain */
-	ret = pm_runtime_get_sync(domain->power_dev);
+	ret = pm_runtime_resume_and_get(domain->power_dev);
 	if (ret < 0) {
 		dev_err(bc->dev, "failed to power up peripheral domain\n");
 		goto clk_disable;
-- 
2.34.1

