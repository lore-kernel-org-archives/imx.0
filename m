Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203676;
	b=BiV4KozIsW3AAawjhZWOX5Ig8S9t5tOBwcQkkEhdWPHFVXnoeDSJ81IjAumaDHQSTdtI
	 Hh5jN3lP2Rg/bBi1edito/7LG0xKrX8nMUBuCswcqhEcbaY5xpUfvdwTgj4wXKKIZ8B8Z
	 yT07GBNSTw7kUsHfN90ssgIib6nAc7mWkRY8/NfM0CndqITzBRxbYJUyQ3busLZ3RITyE
	 lG7OQNWyGrRDhWsf/NaRR6tlhE8iQjwNGQ2Dn5SqTsmcATbFzdoKW1KY736eRyMJDhtGj
	 C2muadIck6FkYKxmtvxcTIiKuN75BX8oZ1VPl48TMJBMWE2GKj2thwGzp8vh0ZPFDYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gm2c2Zwo+rj5e8Dz+IFUA8fIwvBNUQHiTktrXxlfMdo=;
	b=qKPNCK4vnWI3Fl0BGQ3gPhZzkJE5g9nxaumeykdJ95oMQkC1Y+O2OsmkX6NoUgQaonKJ
	 AihLc571qlEG7OmbCBv6YVDFibvZr09URRgEcl9zG2EpOv5PuGcoe01CoTxrkoH/4KXWY
	 bFzJPdxVrBHSZ2URSvfZgowlh5FLJrkYa68NiHlb5mCxSNoiE74FpzPNTLQ24IzQL26sJ
	 jh5iV1zhQrLda0AsD/kJkJ1J4z+oVZOV7wPCmq7oL8sselXXwXudbp2Yfhm9vgwJdnVHW
	 jtV0ZQEFuZK37b0bbzFk2azK3YG9aN8knq83YhsfBM80bLb4gYMoUjuka8UcVYMLusA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b="T8y7Q/2N";
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263EA606A329
	for <imx@lists.linux.dev>; Sun, 13 Dec 2026 23:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263EA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=T8y7Q/2N
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 2a6cfaf1d498485b2ae274e9;
	Mon, 14 Dec 2026 00:14:25 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203665; bh=gm2c2Zwo+rj5e8Dz+IFUA8fIwvBNUQHiTktrXxlfMdo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=T8y7Q/2NrMvN7LKsEQRfPLBBa2YUfLZBQEsvTAq67EdmpNdHuyhzDpAeLdTTkrr2S
	 nM9KKecYabOCeFpDUu/BdHWRUXXInM5CIu4icGJyVuhomVh8qFBrkbfsNlV1tY1aWc
	 CtYcGzIPwXhm3ss8i0X4s9gnSfqU6AL8rn6mCJTGPoMO4vP67SWacwkp1H6wuALK/l
	 RNQeQj0qCGXqgvW4i3b5CzB8fNsh0KricgFWgc8RgCUtmZVireAcLebEQw/Zmi/y3Q
	 9ymjDGsUCIN3ntsOLM7OnZ0zazPSobaoPEjh6nEXhONWkhMl2FaJ0mb3AB4V4ag8GG
	 8olTbajn1HeDQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id be174ab8-ba25-41c3-b79b-248a2016f5f3;
	Mon, 14 Dec 2026 00:14:03 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] crypto: mxs-dcp - Register only the hashes with a software fallback
Date: Mon, 14 Dec 2026 00:11:28 +0100
Message-ID: <20261213231310.397182-3-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213231310.397182-1-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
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

The core allocates a synchronous fallback with the same algorithm name
for every hash that is asynchronous or does not support requests with
virtual addresses. Without CRYPTO_SHA1, the allocation of a sha1-dcp
transform therefore fails with -ENOENT, and the same applies to
sha256-dcp without CRYPTO_SHA256.

Register a hash only if its software implementation is available. The
driver does not select it, so that a kernel can be built without SHA-1.

Fixes: 04bfa4c7d511 ("crypto: hash - Add HASH_REQUEST_ON_STACK")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index eb6170b90deb..0034be2be359 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -1178,6 +1178,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	/* Register the various crypto algorithms. */
 	sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
 
+	/* The core needs a software fallback for each hash. */
+	if (!IS_REACHABLE(CONFIG_CRYPTO_SHA1))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA1;
+	if (!IS_REACHABLE(CONFIG_CRYPTO_SHA256))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA256;
+
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128) {
 		ret = crypto_register_skciphers(dcp_aes_algs,
 						ARRAY_SIZE(dcp_aes_algs));
-- 
2.43.0

