Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089458;
	b=BgJePtYFEoGY+v3ehjHqyJ5C/3+ol9XCddAYBK/v4+0alWK9bd7XuvvKO37dk68PPTYv
	 /y/Cp2jrdQCBru7l62xm1FrgY8XhgauSI4D1ujog3gw5tOWcfoNydB/VDtr7ZvRMXWJGz
	 xLOn19EAsFxRsf2gAz35U7KptsEWq8ojr9K9Y+1T6cX4q+DE7vUrL0UgWIKuiLGA/G/R7
	 83DewZ5AnCiGozm7J0Z83ndCiBwupwET+vb5OqixPh4VrWKjVtIbZ/sHCcCI1SOkTc5qH
	 B8t9DtwMlZc/x9yqeTfQ+fxjbHTXjUQPg0l2rUln2cE6/xoJY42cwiwP3gkUP221O7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=;
	b=WovPz1Plx4yUageRzoj5+RIgTyx5I/9QcMOQosT0s/N1lI+HZe12bVv7qmNDTH8hVmfj
	 aadS7nV1pY01lCdPA26pP8OO4dZxAxkJTxyb1Kx9saGzOHERqs0nDUNGNZVe3/EW8MVT6
	 HBdLua/DGbf/5wrX//erI8LQ5Iw0bnlal5/7q6porMIn6VDaaHfTRVC94+1+QMljSN28z
	 R0TJ596CCIeiIObGkJ9zvIg/As4HEvCwRFZlPLhJCfKvqvuYnMHOma0162qVgXsDMbd3V
	 I6sV5/+NdQOl/boCtdoTHlX5cKEPR/w3ZH285zORfm5JWoIBAG6db4gD3oJZSxC+tTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=k-tech.co.jp;
	spf=pass smtp.mailfrom=k-tech.co.jp;
	dkim=pass header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=WTWS8yd2;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD49606A682
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 05:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD49606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=k-tech.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=k-tech.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=WTWS8yd2
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1c00498b961so164323c88.0
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 21:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=k-tech.co.jp; s=google; t=1798089457; x=1798694257; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=;
        b=WTWS8yd2wRr9Uv3AsezOfW15wDGssJkyYzPbZVZoWphroCkoT0KBGyq4MUL/kMPayw
         rhRC/ltg50aXxUaqR9CeysxtPPAXTdC0e1i5AM11/ymQMCBBYKQ3AABEtVxcbfVXxkfZ
         kHSAKtBRGvIBPxnaPURoK/gT12GddkpYIDpFXy+ldrjR/hWJiw3YLFnae684QATH0po+
         pg37i9JkIbK97uLR2YX085e1zRZayuXdruF1pQ4pj2M1OE1M9bHUw0mwjpklzNLwdXRi
         0Ren2HZXKSvhN5HVhj1rBKmtEtj/HH664JiOjul4cdo6DlTm0vtspnc5hfSVLNRH2iC3
         yGag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089457; x=1798694257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWZflkFnwrYDmKpvfkEazhNvmOkahdsc1GBKDY0y6fk=;
        b=ieEH+yOJSdihhHR8TtpcaOaXORaX7n71s/03AuVpvwu8S94as40jJ2LjjA4TrZcubl
         4xRV4J0Bv9oHShwUqTLExrYHAGxPRvoFZ08S+ex7Abh0W6xsVH8DDue2Me5vPWaCxvRR
         otX7TiIhWmiJllhiDMh0uJwqvLhpwgTiwQv2H4cI3t/ZDqRi+xAe+h3zJ5Dm9CmOv5kI
         fN708HN4CymeO8bjwIQv9+V0GLixCwdQ4SmfKY+qYsLrfKY5rGAPL3a0v/BNf5fNRYHt
         sOK2yr2eX94dUq4zJDFcIajRtu8DelSzLWlqywhtq6U9hhu2t2f4l3qpV2EcSn4nDi2c
         rNWg==
X-Forwarded-Encrypted: i=1; AL+hErHbcQBN/PEB40o9j+BpDsGzFKXu62R0pqUYHwMDqSS0ZRoFYVKVACQ5YZmc74h89XYfqG8=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5A9EsDLeee5HGoXSYBQCg7Q3+GFvgFQWWVLwHx1bFYgVsSjeO
	Z1tmq5YaFwv4HvVStYNT+aDgzVPBgnGSZGwWDsgd0p7vJIdfgZUumYiKCI4OOgHYVqY=
X-Gm-Gg: AZFdTZeUkTBr3baLRI5yxmbVFqrKJcMNNd2iG8xQZankrfLj1ne04k0iDDn8GA0I/FH
	AHVlKMMDq7XbQllzi8RjufElyy9WTUil2nLm+ZuVPnTqsZ72+GrafPiug7rhR8fh9xIc1TXeD98
	0fUHo322JgW75RI1we9kfdrhmxJ0NwMWPOkX3uhClih1kFHF9lqb0ZcZM8Xm3p7KiOBoVHfdwLF
	tCk0mnKxk/HqGvS+tfQGVC6cDz73HO3YqF4VCIvWFDkvOlNmSszONN1gqbFXdx1YBajzz75U87E
	orb2Y6S1Kg7ffNBseUUfF60Jp14zt2amem0FyIaSL6J3mw8k+KT5TsAwrgAbMRHv9WOalrdZ1FB
	sgFcxHll2eNZ+aSFFJZ/beN1+oumztjCIvDEeHJwO95KSREGeHUz2fCx4XnHW4kyDCQ/9YWB7qI
	wWW/p6Z8WxsyxmIFNpm848qSw/infElUv7Y2QB2FrVKBGxFjEMfn5sP0SAVIPeMrzwcRdWN22uS
	QntN+T3VIoUWCSKPbPBhJvlxQ90expIAA66GD/zqyMVo35tFPEry5E7larn1pPlYk/mIMYQQNU9
	t35xM/JrtiKYBmR55LL1AEiLobnECaPVLq9EFjW039gacZEymiL2OOl7/ISv0SLscbbHbW6Hi8J
	YZVLsy9CPQP2uytq/jDQe4mLKJ/THCgZoHW+OGKjze1rvyHClhApXWsJtpZ242SoO6gxwq4NN+x
	ax/13spC4x
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr7106341c88.27.1798089456536;
        Wed, 23 Dec 2026 21:17:36 -0800 (PST)
Received: from debian12.localdomain (g153.115-65-212.ppp.wakwak.ne.jp. [115.65.212.153])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm51551461c88.8.2026.12.23.21.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:17:35 -0800 (PST)
From: Yuichiro Goto <goto@k-tech.co.jp>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Yuichiro Goto <goto@k-tech.co.jp>
Subject: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
Date: Thu, 24 Dec 2026 14:17:18 +0900
Message-Id: <20261224051718.108597-1-goto@k-tech.co.jp>
X-Mailer: git-send-email 2.39.5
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

When a PIO transfer times out, spi_imx_pio_transfer() returns with the
controller interrupts still enabled and spi_imx->rx_buf still pointing
to the buffer of the failed transfer. If the transfer had no RX buffer,
this is the dummy_rx buffer, which the SPI core frees once the message
has completed.

If the pending data is shifted out later, e.g. while the next message is
being prepared, the interrupt handler writes the received data to the
freed buffer. This can be reproduced on i.MX6ULL with an SPI_READY
transfer while SPI_RDY is never asserted:

  spidev spi0.0: I/O Error in PIO
  ...
  BUG: KASAN: slab-use-after-free in spi_imx_buf_rx_swap+0x3b8/0x478
  Write of size 1 at addr c71bf100 by task adc-test/140
  Call trace:
   spi_imx_buf_rx_swap from spi_imx_isr+0xac/0x3b4
   spi_imx_isr from __handle_irq_event_percpu+0x154/0x4a4
   ...
   __spi_pump_transfer_message from __spi_sync+0x9f4/0x1090
   __spi_sync from spi_sync+0x114/0x1d0
   spi_sync from spidev_ioctl+0x129c/0x16e8

  Allocated by task 140:
   krealloc_node_align_noprof+0x250/0x33c
   __spi_pump_transfer_message+0xd44/0x1630

  Freed by task 140:
   kfree+0xdc/0x2f8
   __spi_sync+0xae8/0x1090

Disable the interrupts when the transfer times out.

Assisted-by: Claude:claude-opus-5-6
Fixes: ff1ba3dac08e ("spi: imx: wait_for_completion_timeout(..) for PIO transfers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuichiro Goto <goto@k-tech.co.jp>
---
The fix was written by me. Claude was used to analyze the KASAN report,
to review the fix and to write the changelog.

Tested on i.MX6ULL with v7.4 and KASAN enabled. Without this patch the
report shows up right after the first PIO timeout. With it, no report
after more than 400 PIO timeouts.

 drivers/spi/spi-imx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/spi-imx.c b/drivers/spi/spi-imx.c
index 90d5b635c382..0c2dc05f60bd 100644
--- a/drivers/spi/spi-imx.c
+++ b/drivers/spi/spi-imx.c
@@ -2012,6 +2012,7 @@ static int spi_imx_pio_transfer(struct spi_device *spi,
 						transfer_timeout);
 	if (!time_left) {
 		dev_err(&spi->dev, "I/O Error in PIO\n");
+		spi_imx->devtype_data->intctrl(spi_imx, 0);
 		spi_imx->devtype_data->reset(spi_imx);
 		return -ETIMEDOUT;
 	}
-- 
2.39.5

