Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350406;
	b=HgNjNhuAKT+ixDJVL/TNAQ4drQnNsmSwRDmMcGQ15uvfJSnqkjyVlTRc74l1ZSyKV7uc
	 o3H/1IdZyXJD3x9zGnFdb/t82QKcm3m4WrajuYJV2Z2Gqvf19sTnEIQUfT5T77Fkhvuwy
	 ugob0szSWhT0PQWSHcC5Upm3r3+4wbO5W1zNnd4IY4sBtD/yqWqXRzKJGwKBjxee/vaBW
	 FZ9/4W52Jf7B7f/iRT9o6BqgTJ3LSnTPr9/Nsa2OHUABHqp5ltp0cyXYS9u7qpcao606n
	 eWf2OyjrwJcqN28jcoLPxR03M/Z0woKRfrQ9KFgwFgc/uIEMyati0cBwGVokESb4GqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350406;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=8TQxvWgUdr7tcoSgzkPaPgzGmFDNIZ/3u4VSQRLj2Fk=;
	b=HDvJxkK9ls+Xl7gtsbnwZAOgBZja1j3ZkQJc3o6N5UXcrP7OFXtrpWNdeDgpWR9oeGT3
	 9voDRl0TNrTeLbD+KehjeVs4L0WZbARQ4O79Jg0hCKSkz2lMJdGqWasvKjn5lUISdLrF2
	 ApJVjCekwS4zoCidwAr5K/QyhXS5Jo2i8InjHsJridf9sR1ijkMZ5qaLUYryoST1tNzwm
	 u2jMnuZYzk0oC9LAMUQA1QWHiWPHLwm9QzBHHxgxyV+TrAyYZ6fY+TY5N/SGnOZwNtUwP
	 sksthCiHMeLdCLsIzS3pru7V+mNd3d/HMll7/XBOTg0Xot15Y/kgBHB1IIxKNTGzEiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=jeWBW9GI;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB62606A698
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 16:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB62606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=jeWBW9GI
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076708b;
	Tue, 15 Dec 2026 23:59:56 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] firmware: imx: scu: validate hdr->size in imx_scu_rx_callback()
Date: Tue, 15 Dec 2026 23:59:56 +0800
Message-ID: <20261215155956.95861-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa27a6e922e03a1kunm52e3f9ff1f28f5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZThpMVklDH0NMSkIdSBgYQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCTU
	hKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=jeWBW9GI1dzm2wQKDayTc9NLNuL/ZnOiS8Src/u1rqrvbxAiFzHEu9QDC7nFWI3ZiYFSvVYTt1s7hIkBZLLZyVifxML/CM3GIh0QfHnpFxIKJL7BH6LiOO46jQUFsi5EFyFzTAlsu+hIip42wYjdW5IEWvMWCo8Lpu+K2W+ZUk4=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=8TQxvWgUdr7tcoSgzkPaPgzGmFDNIZ/3u4VSQRLj2Fk=;
	h=date:mime-version:subject:message-id:from;

While imx_scu_ipc_write() validates that outbound hdr.size does not
exceed IMX_SC_RPC_MAX_MSG (8 words), imx_scu_rx_callback() trusts the
8-bit hdr->size returned by the SCU firmware in fast_ipc mode and copies
hdr->size 32-bit words into sc_ipc->msg[] without bounds checking. A
malformed SCU response with hdr->size > IMX_SC_RPC_MAX_MSG triggers a
slab or stack out-of-bounds write of up to 255 words.

Similarly, in non-fast_ipc mode, rx_size > 4 only emits a warning and
continues processing.

Reject invalid fast_ipc rx_size values (0 or > IMX_SC_RPC_MAX_MSG) and
abort early on oversized non-fast_ipc rx_size values.

Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/firmware/imx/imx-scu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-scu.c
index b9cc6da4d..4bd64983e 100644
--- a/drivers/firmware/imx/imx-scu.c
+++ b/drivers/firmware/imx/imx-scu.c
@@ -138,6 +138,11 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
 	if (sc_ipc->fast_ipc) {
 		hdr = msg;
 		sc_ipc->rx_size = hdr->size;
+		if (!sc_ipc->rx_size || sc_ipc->rx_size > IMX_SC_RPC_MAX_MSG) {
+			dev_warn(sc_ipc->dev, "Invalid rx size %u\n",
+				 sc_ipc->rx_size);
+			return;
+		}
 		sc_ipc->msg[0] = *data++;
 
 		for (i = 1; i < sc_ipc->rx_size; i++)
@@ -152,9 +157,12 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
 		hdr = msg;
 		sc_ipc->rx_size = hdr->size;
 		dev_dbg(sc_ipc->dev, "msg rx size %u\n", sc_ipc->rx_size);
-		if (sc_ipc->rx_size > 4)
+		if (sc_ipc->rx_size > 4) {
 			dev_warn(sc_ipc->dev, "RPC does not support receiving over 4 words: %u\n",
 				 sc_ipc->rx_size);
+			sc_ipc->rx_size = 0;
+			return;
+		}
 	}
 
 	sc_ipc->msg[sc_chan->idx] = *data;
-- 
2.34.1

