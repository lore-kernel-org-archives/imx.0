Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036288;
	b=3lyMvHWY9iB0eW8igSY7uWFWK7y2nSWIYKHLxG/ZdPgae6wf6s1A/HUtRgT1cBp/3s0I
	 w8cG7SoMP88yviQlsuCV76zxPpvVM35NEYI97izDcJMSvPaXwWqNHb0H6FPBJIVkI19xc
	 aWH1i9ti7viUv4qGSk8cHKwsqHvv71tJqEVAxD0X3dtiR5cX0cl6M1aFkyxlCipZLehFC
	 SXGXqOsjcyuDiyfM/8MnLw+GBHg3kgce8iOcsEoZW3YTWombkwVA8HeEsMSLbralVx2le
	 lmaZCmDXbgtPUEpseJ+45MPs34ZsZqS0VwMszOTW8HV2GVy0IRhyXTruo2VCsnu4hGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
	b=IimCtXx9+2Tk1HDXzo+yyre8XYtn0iS3yhnBBTi4TGWi/2R5bkp05wfNQITht3X9Qxp5
	 Pz8zuUpUAGEabDmMuenB/FvLtllnLaZ81m2TC4O5cb2k95GEVtSQ5Su9RICQWvrbwwi5c
	 GgFU5ATa+C7ATS/JjF9luazEDEqwk5ATSRwPYJ2H+jGT5BKAzBkLxCRUETAlwWmmAIrZS
	 ktGm7aBMvkQYegmf7cHR2mx5W3lEakTuFsFlPRryHIlf8wGpC7X9vvnNoxpI/C3HFjIEX
	 9+uI4f58vz6TFOCE6I7m9qJdJYqDdg5sfOnR7sue8WhWWWP18h7D+EZhVaMwMHgZGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6eFfKtG;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FED606A33B
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 00:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04FED606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6eFfKtG
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo893470f8f.0
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 16:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036286; x=1797641086; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
        b=e6eFfKtG42jGNu9jNUFFQahq2fdoasaW23915cdLx5dBeQpmesMwUt4dpfwULuXhAE
         mdU3A08x8StChTZnixZoQeZHHSwVEykmuyXuFBt/etaHoD8V0kWBQqSU44gf4IYLYZP+
         OwlFe4v8NFUddNA+X32db/wDW1lXTmZJyR9CyxBIAMHZkVqn6XPsBE+Pzil6t6ZX+DcO
         /sUGDihgq5FIMkWeC+M0JpGiHhfJ49tJmQi6QOUctdBwe1nzI027azpcf8AT2zRB2RdY
         HHf9aTlpLj2Jwb2MIbyFwpuTId/t+vUxa91XGlyjmyehPYOAbwR8bpCTsHz5r7IaO0Gg
         T3mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036286; x=1797641086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AmYuV2yYOVCcVTDubmuIUEFwQZ1CsI8BCMqEbfy6B/Y=;
        b=xi8r8he6RgVzDd0oY8gPF2q18KIUGrakMXnDVJbYRuVJEHj9C6NMx6l0SYVQk8c1xR
         4GGxvqC0x6T6hP2RtWpWMjIhZsbdhgHzrNI7w1YNdh7VLrOs59m5JFgfIob7EeJ+H+bj
         xnX9r0fgf17OIwJcU6wmkuOogocE6/KFI9w3iy7kgVmrPtq04eBC2L6Tg1huFQuc/t3M
         pZKgtxJyEm/2G9DQXwda+BNjeoArxCzf0GKxUepPlQyqpeO7c9r8iDz9d+8Ja3Ywmj03
         AE7FSpAWIaAqYycbfmLajG2rrlAsbRVjxKAHDXjBDjnED0lJYd7PazIa42jKkPE3UOxS
         Xlxw==
X-Forwarded-Encrypted: i=1; AL+hErEd0dsHoJD4niFRtRueM4pvy6alsLF8UrUQr5g1i45S6WMgrVprzEN+5v5dPMMI51E3EFU=@lists.linux.dev
X-Gm-Message-State: AB4q+uH2xfO4Y8AN+tdZfp/9kbVM9QRMo0sXf3m0jSnRLQFYGCWxsxWl
	i1y1Z3GqWii+t+bJKE/+ADrH4bZZVkrsK7aopGiFE5NpQ4ziDs8o49I=
X-Gm-Gg: AZFdTZeQF/vxtJ4BGOluqmhEnIT2jb99/s9dBeMmF/G+kFdnhzbcliS2WV61jtcR8Iz
	16PVk5cGFajf12ZVs/f4euElDFZKgmnx6lZct0CPsn3q5kh6mmKkS3bjkkGqoimJ4Xlckgk42xc
	AWvcSFSr3oPb/31J2MBHSDMsoqoGosxC8fGjwC5AtU4d70jV8q/b76T2HajFTfV6SbKCqr2yyFY
	GtWUUtR/GKdHGNyUp134GpiSlW7keba5IoJGpjTBjAe0YBHnKIgr5N7Wnx0CevzPfm2s4JATZhP
	6kH5bVOIv93zLdz0umq6YwDPQQfozISp70csl394FckIxlK3Nxz+o0ZMP+8GfPOOMhTGqzm+FK1
	DuEBk7BV/rSh9itzmtiIEApFzukdyvRVe2dODWU8eLdVHOciIVjhuxxDmSIM4IdAqH1ERcX1MT/
	E2VBNEOcDNDKLgtKFlFtOZNA5+J2hcd3Emcwqjx0fNI5fptRvEo5vwBYrDO2bMBywcQQ1G3dhVA
	my3t/VdZgUoygjyU2U0x1JW/Qu4/Rr1Pjg9RUQuFkW1gFcmPr/aQ/cp0Nocme6jymCM8xGYYdeq
	EOCd0rglbhD3UUcBYB/lcRIihSRB+wStQrte0W2Osrb8U7Uhmds3UR5hTbheQ8LM14gHMks=
X-Received: by 2002:a05:6000:200e:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e4b74d8bcdmr1513503f8f.25.1797036286455;
        Fri, 11 Dec 2026 16:44:46 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:46 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 4/4] i2c: imx: unmap DMA buffer on transfer timeout
Date: Sat, 12 Dec 2026 01:44:16 +0100
Message-ID: <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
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

When wait_for_completion_timeout() times out in i2c_imx_dma_write() or
i2c_imx_dma_read(), dmaengine_terminate_sync() cancels the pending
descriptor without invoking i2c_imx_dma_callback(), leaking the
dma_map_single() mapping (and any SWIOTLB bounce slot).

Move dma_unmap_single() out of i2c_imx_dma_callback() into
i2c_imx_dma_write() and i2c_imx_dma_read() after
wait_for_completion_timeout() (and after dmaengine_terminate_sync() on
timeout) so the mapping is always released exactly once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-imx.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc49..45c6b200ceba4 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -1220,10 +1218,14 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	time_left = wait_for_completion_timeout(
 				&i2c_imx->dma->cmd_complete,
 				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
+	if (time_left == 0)
 		dmaengine_terminate_sync(dma->chan_using);
+
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	if (time_left == 0)
 		return -ETIMEDOUT;
-	}
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1324,10 +1326,14 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	time_left = wait_for_completion_timeout(
 				&i2c_imx->dma->cmd_complete,
 				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
+	if (time_left == 0)
 		dmaengine_terminate_sync(dma->chan_using);
+
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	if (time_left == 0)
 		return -ETIMEDOUT;
-	}
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.25.1

