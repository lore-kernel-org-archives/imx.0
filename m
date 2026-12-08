Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753444;
	b=vPwZeoEp+l5OrzAbbJs26WFdYoaaRTEUO9k/eUGf7zmxLrZgVdr7LG5V7BcBzcVjiAci
	 yDsK6DUAjPiGCODTBXfuBFpyn0szXknWTXokqo1L6IArrVoFQbR21UStN4EKZT/s6/MdY
	 KLWbZl1C/32tkI8QxdvhvY1gfYAkzq16R2rSdwcrEGVziieHmRWSl30+vrm7WFi8zBBc2
	 xwUCe046tky33NpgTjVy0hOgYuATuPpfhoQkklzv/chwIH33bzO3PBcoxRLMW/FW9CdO3
	 weltmQzAlLIiv7fs/Fjj16KjkCi7BOtoISUETeQVxv7RQLaKJwqxUOrHE8S7pHTBbxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
	b=gCNJeaiJW9amRJA49+n6wkcFt+8JyqZKhvXo0J/KJHAchGhmL/lstW0IErD35tR5VJXC
	 joLlkUVztWYqrY5YPqGoovIO6rqlHBhdoxAvPcighl87PTWknHIle0TqB12EE+1P9Ya3A
	 +KSb0AoN9eUyz9mmXlKYzgCHMJJShcVWBpSXzgpJplMijykQZkxMv1G3UpMq1aFG377kg
	 nVpRM4O4MwD04YdnUNtiQDcAONqc3d8r8kE0ReMCp0Zc5hdULbhsRNDKq0f0nnymPDVH6
	 zJkFp7ix9l4hNogS6eO1lhebMmBqNL3csWQ79w4E7mRe+BdIwn+23ZiSXfszQH3vOBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/a/gm6Q";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859F4606A684
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859F4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/a/gm6Q
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so68875e9.2
        for <imx@lists.linux.dev>; Tue, 08 Dec 2026 10:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753442; x=1797358242; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=v/a/gm6QUt2HUtovG7tSjaLuGdI5yK5X6CEFcAJmtzFWfn1tU0Mz19u3TYSyVInuGz
         xTeTgt3uu4lVpZeDYMwjPj2wKVUCqLddwwyCT8gqN9RdcdNOiSzJPFqK8Rw5hruF3PAg
         5+hd1mAr1nzxUnib4verZcm6xiS4wSRqBUMGVZEJ0pLEsi88FcBSytbG4pb2aI6X/v8h
         tbo2HDT+96uuGvpmoASma50efPBCxWE6pzQhpmFoo1ebjHnIjwiCR5u2mQZfPXvoTvLo
         +nqe7iH/XC4UwfFQiFQr9p9EnZGtgbuKzG2ltVRUa+lunuZxEaIKVPbyqPgyoCcl3ZJ4
         wO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753442; x=1797358242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=C7XDt5GnqgPgE9NI+EikaKdkExMm/crSOBt3TMTC2x1P42DcQhTIvk79T4ySt+O43Y
         Xz3RXGWO182rrR3WOzeLxHOynNR5nR7ZSHP1SsJNyrf3bkePDbK/0jjoPeCfrFY+im60
         tXgJUdAYz0MV98f8E9UUEKZPeaqEgJM/KZmW6GULE8BZ12PCNefLKWqqmvLTVqnzlfx7
         Q6RimXdaz4nmggS3ugGZgxtcNZubBcgkL2aDUR4At5EducKq47Luw61pb5hrHJyFoSVk
         DYehRiwKnBbcNjXduV47tRFmNO4k8DUUvqmI/Ug+5uXvJWR4dSZpLG9lS/sUSSOJ/6Fd
         tYbw==
X-Forwarded-Encrypted: i=1; AL+hErF7nwiunslgGvx/kj3Su0klfALiXOL8xM7OSfe+teq6q/Qn0mVtr3A5SizsQp2S25gAX60=@lists.linux.dev
X-Gm-Message-State: APuU4Z+xL7mTfSpUStwdfvTFicnPaZutOFxza27YOzshS6Nu8nseY5re
	VBxIEd3AIk2n2A5w6cDHCB/uuYDjkX6RxjCfza41+BRs+P05O32UdSv+
X-Gm-Gg: AZFdTZcSE7wUvkIhvRE2c09apWhITRhB6JdV77N+Jz9fJ7ZgZnjsAR28uDqAIkm75iM
	ZROJ2qe23fRtTktoIIiT23r/qV04P6pYhJag5S8bUBvw2O0MXBDMeSpqwQqqUUeSOkwxAukXYY7
	9sdcRM5vzZH1mdWXYVvnsTxfFl1uNfaknPR+P6ArskH7s31+zHmK/IGNbJLD6LjAn+scIjCiPyk
	xFPYHbftApwOA694vNbloH6SDCfn8Wi3BIZIL1bJi2zjgrBXF08y/KPNXDferc7NFntL6s+8vBJ
	+4q6hvHGngjbYGHbuVJ6o20q8DsIkPrMbpBsOWsIkBlp0AFFE/LBykidCAA1PtXed51nXQN3zXp
	ffluXLXtbRCfa2P/BY6dGb0llk+iVaopA3qxz1k3QwgEM3TcbiwGvd0/M527sCyQwRcSkgWF7oi
	2++0xgIMB2v6W2GbrwGvi9Jub06HiQZcS4dSXe5njPpJxqhmwh5QNodCTDxrrzx3/6ZXBWTIzxr
	wQh+P8edlBP2rVvr6GhT0b3uaGedPtO54CfEkiv4AxK7M26RU7R3rdEBIoJzMq8L7fquCI0Q67m
	ZnwpYbRrrNNY5IDhyH4Ro1n4co7jsh2VlKU+8SsxwvWwMpHvx0JlSSc9
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr3249465e9.24.1796753441633;
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Tue,  8 Dec 2026 19:10:34 +0100
Message-ID: <20261208181036.1795541-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f20727ffb5ce..d8b4b1df2fa8 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1192,7 +1207,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1217,13 +1231,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_imx_addr_byte(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1298,7 +1308,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1321,13 +1330,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.56.0

