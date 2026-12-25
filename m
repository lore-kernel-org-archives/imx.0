Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203191;
	b=NBx7K+ANAY3E9s6Aa7qK3gPMgUjGrzuaNtc3Dl7LXP3RdzgGsLH/sUIt5HV8e+blhtB6
	 jf4w37ILNd+4mVpNJcGrSKROfFPU1H45R34wRl1zE4foT6KpDIkr/YJIYP/UVE7fc3zxv
	 0Gd7saC5QmlhcM+suzRYMWPq+mUHV4OGNIso6SVGQIsgpY+UCL/weZCNuWWoqZ0L9twKi
	 xaw+2V00JGyr3DsSo3mnC8wi1hzFIt8f4J3AJgkCj04OeSS4+yUoU/Uf4q1CcFqWOJKne
	 T4KeFJygxr3WGrK2cHMRTho5IELM92XolfscdKdBZ5GrcyIeMrnoJvC6b4MnHE/7z2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fr278bwnVnROQGyiaulHFgE5kTxW9fRdBgmWVzUxByE=;
	b=jrOnbCk0KXxixCyY7pC02OywafsWew1tIJo6NIjF87ZdAjX1LTOnAcxiRW6NN5UbCBMq
	 eRIR/5QKEky9AzRZfB0E2yH5NFhLkFbNJ3illnD7OZRyvrbj5jeR+cUnQzclS7/WzCMhf
	 9AOpG5yfTxLz08s4BuZc2KYbtjEPjfD5mFlh+f3aF+G69S+OOeP1zCB+stesNVaZ7tNot
	 wPHQvl1nJlan516/SU5AeBlnYfdGxMMK+B9nufoaPl7SIbSMhVxWy7yEqVUWm0yjLWGIc
	 YOSvE+H/Cim9WRCfzY7td3WYmbEKCzBAHIELMRRA/TFt6pDt0zj/0+GueekDHgBaPIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=SPIOvQ6A;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE99606A321
	for <imx@lists.linux.dev>; Fri, 25 Dec 2026 12:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE99606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=SPIOvQ6A
Received: from email.seznam.cz
	by smtpc-mxd-6bbcf5698-nhqn5
	(smtpc-mxd-6bbcf5698-nhqn5 [2a02:598:64:8a00::1000:a12])
	id 0a646726f490d58c0aeae93e;
	Fri, 25 Dec 2026 13:52:37 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203157; bh=fr278bwnVnROQGyiaulHFgE5kTxW9fRdBgmWVzUxByE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=SPIOvQ6AcHxbEuZGaxgRSDFspt0XerOweUqMHxjGmx+VkmU2l3KOz4wAeOvIxtCq3
	 cASgmTKNEH5ZyCvtiEMxg0rXGHaNpsbcNqEuer1g7TcD4+zbRcQ/iHC/IhY+IqTHiK
	 y/TGGq9Yc1qZStzZdJznVysua8TaB5rm8PY8Aeh4SUSzCkV9SBb5k5i92a+uEb565t
	 ZeaCioSEwHpr2X3g/fq1w3N9NuYFYVDXKmUryRLUdBzPdD3zdIIhEVnBbhSJn7a6u/
	 R6KFa+l1A2v/rgk1L/Vs2fTDuZKaSRbcT8oK6obUEVJZ6BdCRBlwRfKRBRlYpAUDWM
	 bNHRyf3FHurkg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id 540184c9-6ae6-4d07-8aa6-3c18aba700bd;
	Fri, 25 Dec 2026 13:51:40 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/6] crypto: mxs-dcp - Do not submit an empty bounce buffer
Date: Fri, 25 Dec 2026 13:48:33 +0100
Message-ID: <20261225124926.3025114-3-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225124926.3025114-1-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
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

The data of an AES request is copied to the bounce buffer, which is
submitted when it is full, at the last entry of the scatterlist or when
the length of the request has been reached. If the length of a request
is a multiple of the size of the bounce buffer and the data ends at the
end of a scatterlist entry that is not the last one, the full buffer is
submitted first and then the empty buffer once more for the next entry.

The transfer of zero length sets last_out_len to zero. The CBC
completion path then subtracts AES_BLOCK_SIZE from this unsigned value
when updating the IV, so the IV is copied from in front of the bounce
buffer and the request returns a wrong output IV.

Submit the bounce buffer only if it contains data.

Fixes: fadd7a6e616b ("crypto: mxs-dcp - Fix AES issues")
Cc: stable@vger.kernel.org
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/crypto/mxs-dcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index ac021eccf051..d1d32a83056a 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -339,8 +339,8 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
 			 * If we filled the buffer or this is the last SG,
 			 * submit the buffer.
 			 */
-			if (actx->fill == out_off || sg_is_last(src) ||
-			    limit_hit) {
+			if (actx->fill && (actx->fill == out_off ||
+					   sg_is_last(src) || limit_hit)) {
 				ret = mxs_dcp_run_aes(actx, req, init);
 				if (ret)
 					return ret;
-- 
2.43.0

