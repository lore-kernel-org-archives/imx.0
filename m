Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664231;
	b=2ufSYuFSdQSap/p9GOCOBEZEWKo14BiJAKr318GxS7Fd/ftJdqZbhqwFLOPRrsy7Oo0e
	 og217Mxi9tKNGNePcnp4tSxLAYOBOeydsgD9ekrKYX6rIfz+ckt/vPEEyijXmTUYhbLtS
	 B4BVhNO14zwdtV1fkeRlG2x4+mt+Fj7LdQNI0S8E1B1FqMxBaUAJcd0uD2HkfI2aps50D
	 rjtos6dtPJuRckkI+ecqu8Mxm7qHPkV3hGEMNadFWFkAXbojE01zE4ojQSCg5Ha0K7cOL
	 jDasv8c+aJO9YzJpC/JMF4StclXVqlDIz4PVKqqqMXtRez1bBAQkU5xOq0cADvxATNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
	b=cvi0I3wtTjam52m/qnyPAUa+FSMNey1IOsTjF0wqc9NSaedv7/rH+U4MbQ5MKpp/qMYz
	 Mcy6d4s07A/yMLAuDpQVeGHVXvBrsjP9dNnOwLztzHHFbSJw/i11qEEPMpZmUk/0v0l+r
	 jU9OMhlm5yD1T8y+VQo9aoZz0qrjVEOcsR32A0qwu1SM4TTCZMF14h9ZGEWjwV8yYXcXu
	 cBjtvtZOtdNKnr6iDj9/smruLJoTB+i4g7LJLnybEL8pF5WIxbroC4oISWDOO+fXh2Ylx
	 RLEFpqigU2GcAQIviD/T8KMF1iOuWFB5ig/+480tBhknumjOyul15MomHkN1usiueZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4lhHFTe;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C288A606A696
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C288A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4lhHFTe
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so18146135e9.3
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664229; x=1797269029; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=H4lhHFTeimyy8W1lSXBeiLiKdnLcXS0OalhgK6rfoQ5nhMQZ7bvJrx3Vsn4r5+SL9c
         Cqr9W0fPeN1yRqgp3zrQ0bfxFDIORLiDu/taHfkLJT5PD8r1WPBxe1p0eu2U1sarAMPy
         usF3s73bmZ+R/wlOlXtuP3XNssTMFJvXBnLuyJmOTU8OAJepMidQIsqlw2pTOBtcK1dK
         QRSpq5T0k6DObeYq2Z51XuKQ9ZVnP3szPCpCckef9pITv/Av7iWw5uCrxpnE9xM95CYm
         B/U0crAAx5RCPmOrunh227OV6Gxvol14nhfM+mWb6nSkHAUDPN/RLRgsbxom+yxDBi39
         7T7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664229; x=1797269029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DXGUQ9jJmhHuo/ivbTJPveIy3J/sfMtOwoTCDrBkwc=;
        b=YirF1kkbp8J7RJ+F4wXk+GMaYvRUQHCcbaQgzx8fJaidyGH8mBcETfZ3USOv7AZk+f
         jtUlidp+GTLOgeS0fpNf0APccoIVwoSyqQvXMErQZIXzO+HF+3nLmoLTA4g9+SMsDvcd
         pkQd7Nez8yngCFxa2Q0NqTztHVnXS34bByyFroHNLRnKOaLr6j4KvEugkLXH77NPAJxA
         A/mo4ocJxJUuLN9LZr2EnxSjm3es2jeuIDOUtK21P07DS2aB8F4F7wfSxtRDVg2AFxPB
         K0vZLOXlnF8XsSGdqFq62HWc1taUOr+0PuWqoAqUNNwp6DUbre16nJfMSGficvhFMH6Y
         NKfw==
X-Forwarded-Encrypted: i=1; AL+hErErtQ4d9aajEVhWYBj2DrXikkAbUiK1AvzJxE/N8J/V4H2rszQRCYp7SxhyoJ/9+eJh+eE=@lists.linux.dev
X-Gm-Message-State: APuU4Z8qSTH0uzh+Kgt4K9+RtMvGNt5d/B5VtmOVY38fwXhy5zaf1qKz
	jkNtkZT8+SGh2Zhd+iefjHxXamE05os3LpXfAe3RwgxZJvKIUuBcQg+e
X-Gm-Gg: AZFdTZf4zq1GLLOXbuIByrUCQ38HS5ToZfZPSxFVGEn+2ZndG+UUxFIwYhIz2YqFAem
	JlojbpROhGj6mTFHqUdf8NPIMGpcw7/L4uv+NF3uuv3gstbWKi831ZkNe/93JLs97rxVt8SAf5h
	P9hcoKJ4AcB7UnitCzYRtJngcVMbrwdIqc4+Jr1qC1ERJIu7j0A0LwETab73Bs2+L1/SMsk/dgF
	JZe6kiv11KMJx9YWy5He+5Fa2EuxBgeI57epsx3EVMncPxxpzehSl/Rm5pThIsG9SYLOnDh7CtD
	O/1g6SdjwxEEDpxawhfztYLkZhMJonMI7KLvoZUGWCVtrZmbYXD1upQwsplEIdAA4/RUTCOshD+
	hFArKhWOk4tZxVu2t0PNfoFN6QcU5uvmqpmM/BH4fRQzYFU0AX/Pp2bmgu3uAvRK5OQqBofiJPe
	OX7t3F81l7O86+bmglHXRaVnPxG7jXcwYdv1hP4u+eMAmFn0nOQnVKWlB2cJsn4iPET3KFJzjtM
	JGRR2tb7Ga8hMtLqmMuepm8obtBVJiwD3wv5Nm/oNrMLCV1WBrp3FOBuCT2/ZDSj0O4fy9y88WF
	zQal1r4LealFUp7FTzmCwnX9Tu4eWhPWB8I=
X-Received: by 2002:a05:600c:6994:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bbeb8d0a44mr212846745e9.26.1796664229126;
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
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
Subject: [PATCH v3 3/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:23:43 +0100
Message-ID: <20261207172344.3616028-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d8b4b1df2fa8..fbfabceb29ac 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.56.0

