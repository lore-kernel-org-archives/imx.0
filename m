Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394503;
	b=r2ONp0hlajqZoaMUN+CrQ9Cf4u7mVssu35+msL4kylGttY6ipxEOqmSU8nhjBW1rNdAH
	 iZNHc2vgqLBmyt0xgNvQNDls2dwBH2djsDO6GtbqnmwskMiLzohGxJQGuo5BfxQC9Epg9
	 iaQtupPMO86xnZB5k8lM4Yz0wGiJV5Y7qHhKqLXIxH6PBt1Pxxe802qFyrnkcmaIm+fac
	 f3sMA5Mi5m8vGOXp/9vLahKLGPUbB7A0d/CPCcPOBXWqIWeEuoOQqTadyYfscXA/MLym7
	 nitT8V4dhTpitB2BNtc2R69dK+U+Q2RmCRQkK4h5dujO8aBgEyLLuhEMTrOKXxVn65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
	b=wRLyy/DqSA1fGZ0n8L5KdLgMd19lBGx96IYfyuVI+dSKnoDpVcCo66TlCBSYMe4/xXup
	 DLE+4qZ9uaYJ/v5j0CCxZNvZpD7og6RQB4p24aV3Wihds8sB3UL2zzDS5lHdK75NcB6o7
	 mm7ZYwap54T3yzsa22G0h9A/XX0Dpvsi3b6KbQqjpDz5Zm3HK6jDn5GX5gnnht4Ls5M9V
	 6H9Iq3D07eOxPuxcngmIzDSAH3DUGkvkGTkkiXFdyv29LY0veYNOLGN80ehPKQp9Ju8LU
	 MctlTa6BdK8kKzYYYA0YdJVWfDPQrDo0ZAxX9ErRa81BQQuFML58gSEu7+Ug9gGu6HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQc1OgxC;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6544606A31F
	for <imx@lists.linux.dev>; Sun, 27 Dec 2026 18:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6544606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQc1OgxC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f16819c856so368070f8f.1
        for <imx@lists.linux.dev>; Sun, 27 Dec 2026 10:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394501; x=1798999301; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=aQc1OgxCeEsJpND7hYZyK0HlrF/eQyBpjAnhzCdOK7Gd1QQTj996ZN3LDtiDZYJ2Ne
         mFWbCxIEsd33RDp7DdJiu38o3Ow5+A25BjJDdgMrp59QlXSRx8W8bvWBzHfZFEbMVney
         MULOj6RCcFqnhw1ULwpCAR4F8XfzqavbUfzAWKkJBuDx2UXQgU9HrkHtDRTtniAobvHk
         pwTNtziSXLZQ12QVCpMlrW1gPb5NhxEbCbkprkR5pElwcWnisSTvqCj3d6TeGrLwBdfg
         DPoXGDz0BjIqMRdxidG/aHSZ5w9tfugb3a5mpN15iUaHRXcgHm1vZZAHNEKMCVM+/4bJ
         E10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394501; x=1798999301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=Z0COMeQQo7rslA5zerA5l0m7amKQOX3EJKsn9QtRGQlCGsGNbJkzR4ReZEvpCDfJGr
         XMCSsaN5cawXMG5EY9ngm5uzoSDWRkzLZKoYrHqnO8y7CIulm0gnNdXTioJ2Y5iWrt8y
         UYNsN2jCrq5t9OGT8fImjmBefgWFJEswGM3bBYP29tA3e4s803eHjvffcGFOU3Le3zpW
         l8FGqF3r3k9251Hakt1Z4ba+1o3NmxG8Hp2rZ0q5GtQZc7x3JV316Zm/hKZsITN+XN5F
         Kx++xT0cdFuv6t9+5DavnZOzH1PJw7CXJ0p1jB4N9ki+6JPCnbI8FEpolgGuUt3VndXe
         6Miw==
X-Forwarded-Encrypted: i=1; AL+hErHHz0KqDo5MBIHWtAgnXETgwGav7pOtf7uSBK6r8ib9GvHxT9S3RY8TsBhOwOdHg66sbW0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHfsg5aOz9Zb0k0p+1nNCIiTQml6vvs9GwMCjER/eNPtHZFgH70
	k7npwRCeWJACYWssxSBG3Es7+CMSz2GQfez0EhLerSZnHT2soqWYr7WB
X-Gm-Gg: AZFdTZdzoDy4uosDKMSEulVjDQpGVIOsAJGJdLaQjQpe3EFUdirt5eH37JrTRRy0myl
	ztk5OfJz9H/v4zZs5/bm5tHWMPewhWDY66DETWVEW3FhSIx0X7uJ+iZTsvX6NPlO+43kNnKUqc/
	WNjojkUbvvSn+Yo1PSOUrqsshLP/QYEN0jmVBMWJ0ysfoIhM/sQf1yRdCxfynPdNYSQspVcUsGh
	ZVWas19hvsX68G/jK/iQs9c8AF+mDG90BzTankQ4BxJ1Isjsx2NxhY3PXk6tkLJE5X/bIAIhUpA
	E4blcQtBIsB1sYDaroqiYO67af2H0R5aJCrwYKLuA3JmzjS/XJxmLlhE1LrtiR20CEZ8xjRNl8r
	dVZ1MGZuoigM+/R4Deiek8Z/BbJO0weunBsMAz7Gt8GhuSeRB552IB0oVcIrB9AXqoEnwHLuQQK
	Tnp2qwowW/7AUrsXp2lMYSYXFDo6sG3QnzxGZBugstK+9u9Iq7A3bsLi+a4QtJK2QBY2jeqdxQ0
	R9MGddlHhOq+SEhv/ue5yFQOBOaKumWZapsSlcrztRLEPKrbcomqhRe80JwJvkwtQql8JjLqt0e
	BfHUi/AgjYHd8xgXJhjySh8JF19cNY3JD8/YDJkJbbaMcV0LKEFAQNSpvXrSrXcPmidZ5ymlblm
	9qA==
X-Received: by 2002:a05:6000:29da:b0:4ef:5ee8:7581 with SMTP id ffacd0b85a97d-4eff7c29bdfmr22724875f8f.23.1798394501159;
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v9 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sun, 27 Dec 2026 19:01:37 +0100
Message-ID: <20261227180139.1786983-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v9:
- 2/2: test I2CR_MTX instead of the DMA direction in the interrupt
  handler (Sashiko)

Changes in v8:
- 1/2: disable the interrupt in i2c_imx_end_xfer(), Fixes tag (Sashiko)

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v8: https://lore.kernel.org/linux-i2c/20261226162231.1483233-1-mehmet.fide@gmail.com/
v7: https://lore.kernel.org/linux-i2c/20261225104133.1249134-1-mehmet.fide@gmail.com/
v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 80 +++++++++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 20 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

