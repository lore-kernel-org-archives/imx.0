Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124170;
	b=S+LiXF3nt2rlbKqbzS0mEqHGEosBEL151Fdl3u/q8UA3FbFu2lCrEx7gfYucp4KtU4zo
	 4uPXdAhILNau/xUVDdYFWP4xmOFg9yuSibuumnbbBm3xLMRHnE5MLJk8yCLgS8n0ITnHL
	 yQkV2aCQ3gnUNX51jW/+TqRBVK2pPtX6+SVs+pvqqd3PgtYgU6+D5anqDAu+UfA9vw0Fl
	 89cJCRk+4cXA0Yv35q23Coc3/E5DNQfxO8CFdMrgSQwonyPeYUQG3i6YNrNHnpu8qtghI
	 5qYZFLPefruzGSX7APDz7NtamlaK9baE8VbBrogAyHo3MZuIN/1THdT4z8aGs/MqxGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
	b=qQDMA4VO9fwRzj8Y7HDqrG+R58jts3CiFDlBzO62gAY/xaGOtgzo6v28VpO+vGmAT3wa
	 agefIJyckgJPltWOHS0KlKbkvQIA+Eq9H+XBK1UWeFa2FMxkOvyJD6Jh1JFfmJLfXym1A
	 117lKSciXFdHSp9GH+J0uZl7ETlZphtr8ckmY7ByY/Yj9zKyXaCFrRvTGe3zNXS287p60
	 Wm2ZF09zjl5hnJJWAWYe9QCFKN2i/KBkUTZxuPf1TIVpNRBeNwjgykrrs0vpUxADDkAua
	 0SeAgoAZYiVK8PDOmQjQFq820bl+Y9cXJQbuWD+NYxf2NiJOhM7AvamiM8Tvh2Se+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRdC2ORv;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C581606A338
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 11:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C581606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRdC2ORv
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so8461635b3a.2
        for <imx@lists.linux.dev>; Tue, 01 Dec 2026 03:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124169; x=1796728969; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=gRdC2ORvVhZAyq5iU4NbNo8m5G7Gp99RLfPqLRnkAURGnTqixZ4Q3HZUNgjXZw+uf/
         Golvoau33OplXCI5qk3CRmRe4RPyUPuBVWx/qqj6DBzR+ogoLWnb5tWw1cQJBbwhh9LU
         0MM8wmeJ8u5ZdLUcSA8J9y+cAn0T1BmXor++/+6U0KrlSlgIdSpoO6YPeQHOFiS/FPWu
         LxgQU3aWZNySFk3VHY1EGsUidYudRTRZ0sYNrCuVyafFSYgnGZOh4LM50CstDXqUvKHk
         Gln7uB1xQo67lGz9/4rDQaOIRHon+Fn8XRx9B2t894lCh9j/4w83K/b2NJmHQLaiuddp
         63fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124169; x=1796728969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=E9RzcLrYYKyApC+AuYT4xwserYmkgFj6O56hQcm9tX3t/5tJXUW1ICmzOSeOYHcmLa
         ArVmyt5RPCIwbMH/rTqYusOX+g3vzUTwEjfF3PUj1bsq6rxIIfIjmoK8v5N9RfrHSQ/k
         4n9cZWqRzrF3bZJsQGgKb49+nHj+HnxdNAKNdmCOIwGT0wSqrkK5tl2tndJh+5i+BmxL
         Cq2iMgvBG3u3B1xwIAMBl3dnbBMyk4ti/ZPw23WpZfo15hAhPng2Uu2zS/OqJkHv/vVE
         TLn5cG02oe/phq5cyBTtJoB+VodU0hgHjPIpxu/y64/Zdl8ktMjeFqJslU0wE0BpDoJ2
         ghTw==
X-Forwarded-Encrypted: i=1; AL+hErHfPYbWm/z7Qej8f0Echyr48mjpW5LsDM2fRGtVlW0DyvtpmCiNKpUT2PhTz6KL6FR7npA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+RGzvtMxw5az0f0UqHhf2T+lFUxoUb21aOuBj0CONZkh/GLtYj
	V5qwoSNWjOUoI4aQiUmzD+Vsw8BaLYSQs1HTAMXTyN7DmvsArtyfjs8=
X-Gm-Gg: AZFdTZeEPBcdK7J0U56AA3xPRxP8CHjCSBtdr9YH/fuf7puQoo6v78C8Wl2V/nA9qDd
	DdY1xusDepUZozxmNshojo+sO7X3z4TLrV+MSt8QKJkSfewBaAFR2Pi/1k9s1Dx6wOqw/dFMzYm
	rpGDvPMTIeV/57EP9ttXYFXlYSfjuS3GNJoKHkb3sXONETjqlNBdeHwfa38Kvv0Rtr+xZShsG/Q
	bjACyclPkZivTC/2CL4EqD15lIIT1CxdOYyIoP77ZnkmuleebdW7vHPLcyQGfsdbMrACD5i0R78
	8njsLBpzw7iFyCImLOZoGYgWX90xy6Uh9BJi7jp2NTDfLR0mn/Kl4QutJfmvHeiZ643vlxbl88X
	QC7Tz/+gbEwrYn3QhiBkFoMMjcKkY8xXmYhBQZ/COoodcCVpSqzDgWK6T5Y+rbxoi5FAfDJeB5Y
	hVD9dyNA3zlB+qfCj4oJTspzjm9Wg9vcKY19Vgm+xy8YoSAQNkJe6AR/4f6uMNbRb6YydZRQ4hV
	8ucNCjsX5wqI1gjVyamBRibO3SyPRE02phM3ZEJecmUzf6hdMTNUsHI3hhFlSKVD1MekX0uV3ip
	XIGZhK0/cVB8Z4c6S6Pwf9pTWnyo8rZHgBXZ29aoUorAvHCjK9hPKJ6r3OnqlH24Ps6A
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr38855169b3a.51.1796124169415;
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285b60csm19739721b3a.9.2026.12.01.03.22.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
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
Subject: [PATCH] interconnect: imx: Hold a device reference for main NoC QoS
Date: Tue,  1 Dec 2026 19:22:42 +0800
Message-ID: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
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

Tool use: Codex helped prepare the commit message and check the diff
against the interconnect tree.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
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
