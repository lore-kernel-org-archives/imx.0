Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823791;
	b=vCZy8ZT2r0RYONTmOyG1LOmnehEEeBjux/tAhD11uCTwjyLkGWaEGKL+3DhKsH+CeCog
	 qU2wYP2SpeLTU1OvG1vHFBOd0rP+4cHJUrAfFR2O6SdOW2fR5o10cntZwmEuWS30DRsSV
	 aHTjUkS3damLsgmUTcNFtz3lSHfQSDexkeQIEgm9BKnnnKjz36D+BGIp6JTHC+outF+l3
	 iF6HJ56YHQ6euYvPAEZDVLSkDUwx0NFehNaCyAgMFGx58qWeefAWlw7vIA0qMMqUYKrox
	 vz1k6lBaiWCPN5ifpjs1RtnRUcaoiAHgXx5v3nQQ7WB0YdE9Ixv0yd6SMkbWfWn4SJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
	b=ybagGBTaRsCuFs2tsgb+WZ7T5rLnMzON3SLSKODaYnoPyubu7Tm5f718Uygi/pcpYPsm
	 F9j1+XMmkI2uXuqAqbgDVDNyQ4G7vWbTSRldRNC/lRDv2fWHF8moMfF3+D9OSFPT7DsBG
	 ojeLfOxyZe7H+rDMWopkszw0WKdkoLAnTdTqqe4nLPisrTPJZYVTDiM89EV0BueTOnNY7
	 o77K5+o5b4WRe4C0qHrDVTf4VyzG+hNNvyUKoUiWJghLkody7tCSlYNMs3yIkyplWYP99
	 wS8sxcVHEEI+vPysWIalEjmEmKTcrLwojQmUGJYavJAv2Afo97WZttICXqAFVPMk9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4sPrjsW;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B971C606A686
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 13:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B971C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4sPrjsW
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso432722a91.3
        for <imx@lists.linux.dev>; Wed, 09 Dec 2026 05:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823790; x=1797428590; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
        b=Q4sPrjsWnbN8bIQNwO+1hg9A8ZcX7ktNcZRpfLVGj5r9KUD0g/SEo8Lc+ZRcZhl4oj
         fepCI7ffUO3KBOLKHBm0UzZpbGnoBYTtVS4Jhon6ouwx1rXunW44of0GAYqcG6OGTbc0
         6IOmHXT0cNhI7mCn4qsPlcTauG0p1IVhT+4yHfGc+C5CHw1O7tsjn/TswwRGr5++lJSI
         TtctnMcjzOnvKX5BGHqRNJkHYK+pkh9QwG88AtcbvZabMArl277iB1/r6fY2jFmWcbjZ
         OqdZmG4UK4WuP5n4UQZnwSownS5vYYNK0e92uYNXmyRhmvXqgiczdNPfsjjq9Wb0pT9/
         wivw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823790; x=1797428590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
        b=18gNQ2y7zFaffwZXlz/K2XrY9fVKMtM5G2Q8dqLQGDU73wsqF82TkDPCxcgAAmnOfP
         PxC5oRAmtuKUNioT/Rd7j0lOW81HhDhwMzPkb6OAdZ3NYnCF2eNcJ1TKqIP7TIFOiCmA
         Nr2WSyuYYArRo6+95yGlX/wn69F9k2uAi1sOqxqo2BFIw2dSLh5IP+sHR2NmxNhNvx00
         QQY5C0kZfHOCBD5oC09KYny+l1XMLjSKQLr7xjYquVFBVkfRYyzHESMdY7A35G/+ruwM
         iCG+/KyP1Gx9CC6RPXWxIPEMK+IgWfFLpSj3a8XvhlZOl5yBAGcIwik9o3rJXm1KBg/0
         ko1A==
X-Forwarded-Encrypted: i=1; AL+hErHF1egHrddSTwkpkKGNRQVaHBbQvmoTv+y3ERqYdpYwZHUWy+UMG8gZe416V0NPywRJJVQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uG6OTbn3bKfspdePDSQ/kj/dt6wan803a8uZc4IqGlg16c95JgP
	ZucLmzr7hB4q/cDycjaEQosLrILH6bWj1wL3TeGGjVrlIdn8YJnNVoWI
X-Gm-Gg: AZFdTZeSTTUQM5KWJJpGfjoQ2Y+ulzD9O5UAWBtRTcFugeDugy2rJtB8ZMckCHs2i7u
	tNiMjt9KtOugOrshFhvjZ9X7JMxaxlcFtLYZjBoCdzVZBOiC5IzTpNUsn37xwUFkp6XOCSbJFp2
	4LfG7U1KSb0HH7ZQxlTyGY33Hg9Pt6Zbzn72OI8oigaEWmrDKJCes9wKtp/aVTsv+Etd4AEbUKw
	XCz+F0NWXxMe62w1oQV4MF+62tgsCsWe9VMPxPGrzDGf5wCwOUNZbYHT5vYLiOxT0/9QiAcg6jg
	OFS9OJW51qWb7+QSxy1PFxQHiErWDME+3IS7a14uqKm2SpZLCHVA/4e9t+e9KcBwl6xdLR/GqKr
	0QVljSYNaZn6qamyZb7srsI2iMnlRDveu82+KeKA6KXQhGbMLlMndG5/TpxKT+EeGxhRKeKNxnX
	iCQVDl16lBxqX387GS5wm3yN5R/FreIv9K3O4GQ5uI/kQnP8sjLWe1W7/FboQBGMfezj+fLjuvi
	KXvsnxtx25sNxZyhX/I/GGMmrV2kunspiti6LO8kRSYdn6v8QT18z8rcNMi//cDVxMMn85giaXq
	yK1VMjEq70zJ3RXwvSokkhA0DAneaNvjp+5GtXpkzI1a7M748opbMRB7OoW8YEQfdvMaGs+6aIh
	R9KXg3e56mHuu5UbJWhEvoOCnqNI7zSNrR978ggw1PsI=
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr3218460a91.31.1796823789858;
        Wed, 09 Dec 2026 05:43:09 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:09 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	imx@lists.linux.dev
Subject: [PATCH 1/3] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Wed,  9 Dec 2026 21:42:47 +0800
Message-Id: <20261209134249.28957-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209134249.28957-1-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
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
error paths.

 drivers/spi/spi-nxp-fspi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
index 66cb58f95fdb1..814b4feefc8e6 100644
--- a/drivers/spi/spi-nxp-fspi.c
+++ b/drivers/spi/spi-nxp-fspi.c
@@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
 
 	guard(mutex)(&f->lock);
 
-	err = pm_runtime_get_sync(f->dev);
+	err = pm_runtime_resume_and_get(f->dev);
 	if (err < 0) {
 		dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
 		return err;
-- 
2.34.1

