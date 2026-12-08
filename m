Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719286;
	b=rnhePZYpOYh5GIQhEhUGzMN9ubN7JuajJV3OlKwb7APPTjEbC4m3RbcydHz3SeiMm/gH
	 8UyPro4KwzwuPNW5lC53Ejv7CEXvEt3SntVrjRSk9ZiJJ6iarn984+6BULP6wx94GzBBP
	 w6bVa9JIAFg277Iyw9x7tS311jK3/8RRUsV/z+mwNI0YH2iO6HvVk9hLXSN7dyHQ77zgq
	 j1GQTKiDj3Qn7A4cZWWplXiHcE0q7b2ieYrs3EcS4hw5cccacmY+j93dYmKzKY7ijBIL4
	 QZNSE+1/TykK/F3qnXsfG8YwrpwFeZsjQN0xghK63M0TUW84IXyxBjqUhAbDANQqOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719286;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=opYZOxOYwotpZTdaWTCCBAuwEMF1bwZdZkvLp33TOkQ=;
	b=fqFcuituV93/oSgMzyKUcxa1YVSS7ShTL2JjshbsiNpP3cEHtg6Bf5wEzsF7OPU8Pflb
	 N2v7RPjdSXT2oNk2RIyXEBQzhm/0b4JAp/mz2ufd3Cb42qi7hC8qXBGwo0Skb4tyL8xjG
	 SNQijDrMysRMlRqqiNDwr17iuVETfRHrUqYIpUCr3XLUyRdSk9+JWvf524KvncEnvT2iA
	 gssIR4GwnRrcQUe6V49wM0d9+RWh7D+/WbJ7O5n97yuvfioxCqauUlSlnHNVtC6bnnzxW
	 DNu3fAlG75fNAJVb+/tzfxh6PNkpX3AvE1QmPLIywMZM43iw5AdX7JNn4CSgovjWWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=KONuUldV;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E97606A687
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 08:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E97606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=KONuUldV
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7022d3b6d;
	Tue, 8 Dec 2026 16:41:19 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: stable@vger.kernel.org
Cc: abelvesa@kernel.org,
	peng.fan@nxp.com,
	shengjiu.wang@nxp.com,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH 6.12.y 6.18.y] clk: imx: audiomix: Prevent a double free on reset device add failure
Date: Tue,  8 Dec 2026 16:41:18 +0800
Message-ID: <20261208084118.2613916-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa254d07b9103a1kunm668dbd3b155b47
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSUgaVklCH01PThodGB8fGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KONuUldVHM2WvJ04q5X3qemtMuVYYsdAaPG6n7vU7++U0+FmyRYRA2O3+rskYZ7odQ/aiRSX9gg7Fudhd2uDizGRYCCe1I4n/G4nKahvgBmhgzYHgxKtxHeNPAsQztyJf+toe2mP/kD2Fhf3geaRg4AQ745oxSNepr6PAl5GRYY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=opYZOxOYwotpZTdaWTCCBAuwEMF1bwZdZkvLp33TOkQ=;
	h=date:mime-version:subject:message-id:from;

[ Upstream commit 9d97a2fe48ae77976baff441edd5b30ea4e179c0 ]

If auxiliary_device_add() fails, auxiliary_device_uninit() drops the
device reference and the release callback frees the reset device. The
scope cleanup also frees the same allocation on return.

Upstream uses devm_auxiliary_device_create(), which is unavailable in
6.12.y. Both 6.12.y and 6.18.y still use the original registration
sequence. Pass no_free_ptr(adev) to auxiliary_device_uninit() so only
the release callback frees the device.

Fixes: 6f0e817175c5 ("clk: imx: clk-audiomix: Add reset controller")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/imx/clk-imx8mp-audiomix.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/imx/clk-imx8mp-audiomix.c b/drivers/clk/imx/clk-imx8mp-audiomix.c
index 775f62d..e8eab3c 100644
--- a/drivers/clk/imx/clk-imx8mp-audiomix.c
+++ b/drivers/clk/imx/clk-imx8mp-audiomix.c
@@ -268,7 +268,7 @@ static int clk_imx8mp_audiomix_reset_controller_register(struct device *dev,
 
 	ret = auxiliary_device_add(adev);
 	if (ret) {
-		auxiliary_device_uninit(adev);
+		auxiliary_device_uninit(no_free_ptr(adev));
 		return ret;
 	}
 
