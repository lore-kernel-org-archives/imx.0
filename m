Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194877;
	b=b9Xv0V74JLloWdIrygHhonU1Ru4i12epGxYXCDS1WUqEbsJWbk54HoOcl2FRqeLYiIue
	 tCx221Uur7FOaOA6QwbqFZ9j/3Idfxq63DWiu5Z8w6D4tT7knAWA+Xij8P8TlredHoWb3
	 Yc297d+XlbxqGDtT7C43SltWpFgMCpvC7EfkhBpiCHaWtx9pPyXTp67I/R+gqR2Z10qVk
	 cRmaeHaNiwt5hk9Zj3yvnrDi2M6O0O/K2URdWsW/DhvW795tfjhpKhExlOeB7qbw1s1OQ
	 rgLs6giPYdaYlIbS9uSTbO84t3fuf+gKr1HWngdSRjtNEjItNEpUIZ3ZLqDUlMFFP1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
	b=O97Enjk9gJOnqp36TYrobz+MWFA6E6JB/AiU1mme1Yqsv53oYBPAFq76bSqR8Mqg3PBo
	 yWhPWlQunBHoLFEcem/mQ8a6/9oGnVbWy4uKwDK0vSj51AUKPDs8ZM5pQQQBYkdCU5Zqm
	 L11wHOTL2ApRqrQWtvEPWFJJA2Xlt/bb0v1vLNIN7/e1/keHypN2PsWfXeRL3yhKH71zF
	 MnhTvRxz5zH+PJE7iOKDzG4bBWy7iiLm+vpGLePhMcg0xru3fjAr2PSuDoHZXcDHqDlr4
	 4HkqLPJrbv9an+7WDVOEjS/lONcjClyTTmzbhFnzsNttyRe/eAe+5Ptzw+y+NQrlcSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzQ0byjR;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1067D606A322
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 07:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1067D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzQ0byjR
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso5792374a12.3
        for <imx@lists.linux.dev>; Tue, 01 Dec 2026 23:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194875; x=1796799675; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=xzQ0byjRbRGiUdvZzfasr3XR++WaFrSVPEUcCTvnlC8X9HgCTbZnk2Y83KDnNL50ss
         wjiupjJMz+9aIk/vr6/EdKLKO8s05aAOXEQT8zJfN+rUsGrbm8F3X6QMhchjXyCVac7Y
         eephLx6s5SXxrj8KOi6e/TidlkvtjZYqIQvNOO4na1cm4mU0xBudZaQHCHghwXPsmhph
         JRtHY4YVMKZJIJbrllyUFqkZlxSuDky67ZrukjjA84+l2lxvkhdFdNhON1whZ9snTKvQ
         NPuByDwaDge6x2GuDShHEQ9f65+sC2VQlkWKDJl1b4rupE4aDHVzSI3DWVGeulqasixC
         CW2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194875; x=1796799675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=OaFPX9Eq1vCMRIQo7ZuiKPEcuTTlRoU6TwhTrDHf6wbPKC6jhiBmD5mBiWySJl1HUT
         lteaSn+7gxiy+1LYtyfwsalS4Q48DhUVmpsCcthJ4ERq/kKx1jjoQlLNwgTLTr/PGhsa
         xTbTrQpWJYdpPXcgAlKb2BIjOEsTUNvDIJiDgjr4w2y+on3kAS666IBn7JClZAUAN5ky
         y+yIwYVKkN7XOcWSsRpCPrTUYCg41Q+7z83nVZX7FgRLJIJs5bgZLy0YuoGCqXYxlOcc
         y4SUiGLBVyIseLXts+FditmmAhqk0z0TlteRZii6P+DevmwvgKgdyQRouYt1JlG608iy
         qAQw==
X-Forwarded-Encrypted: i=1; AL+hErGtkCCMfA+RoZZtcpdyNo0OWQgm5KCGZT3A2/eoVyTmkXdSXkC1KzPa2W+4gGYYlF3Sb6g=@lists.linux.dev
X-Gm-Message-State: APuU4Z8icrn7chtZpTuXnmb9T3Zw3zihade3IHWiG7GnEbl9dEL6cbLm
	AdRirQrg/S083YNkL0KS7xIwzO1txsFiKP1R/wqsmgpbZDdFnUQSxB8=
X-Gm-Gg: AZFdTZeYWC1v2b6c3DaobqHX2RFGQNQVKpKlFaX6h424wCIAdjXBrXdEZ9xMAZXffr+
	DjPGoJlE3sjNn9tPc/Z0nlzJOPkcB9IpgeVgUTfX0nbij4t7IFPsE2fcuH5LkTYZRsHe1tDWj9x
	mncU4iUXifXxTM6/njQ4QTXqWhm4fEVS4HhBvDwO5qVBcb4ljrLZL7QrBvrfg/8FTAgimEkJ7Az
	9yXOGf2hsB3eS0QX+SvkBIH6cYZNDqe7W0N9AoVvvCF+KD6x+8sEXTALMR9KcQt7Th3TOHjiSkl
	1F8JJkHJZjhLS30UsPW11ILNpvj98SedifqQGrKT1MeeCLvVLyYHLx9v/4sLC0Nfct6YMEW2ppA
	Fr4FRaj4+Gz47WbzbnxfbannQOl2fvZ8Bg9l9cyREAphYOO8kOuBZ3E0WZsArKuOVs2ejn5u5my
	XRTQeSv4ckvdjVWD0ulVi3L95HnCP4VHwXfau9MBYQnoZKHIPEqxXJ0Qwsg+AyN7YA6xZuWyf1x
	1J6eqWI5jO9mqc+BOZ8o5btIEPU4ihx7I1eldjGXYbEM9C4gIRD0PWMVcQw18I4/WuzfYM+2meq
	Kqg/ExIammVAKtx/z6dGeBJCFrUTd04HxiXI5H2EfojTDvwCUhg7jq8ipjPz7e9KqDKT
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39742435a91.24.1796194875008;
        Tue, 01 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm45824244a91.14.2026.12.01.23.01.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:01:14 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] interconnect: imx: Hold a device reference for main NoC QoS
Date: Wed,  2 Dec 2026 15:00:45 +0800
Message-ID: <179614499784.318.14935344223464085211.imx-icc-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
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

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Updated the commit message. No code changes.

v1: https://lore.kernel.org/r/20261201183829.474c6efd48b8.imx-icc@gmail.com/
Review: https://lore.kernel.org/r/aw71FFXhTWEVqUm0@SMW015318/

 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {
