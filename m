Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513965;
	b=sWuww4I6BpWOiMEFJjidxCXal1PBBpojVy5wPdm32TmB03IC8F4yQuAKfZlfjQ077tS4
	 4Co0BrybRVashktbNNQVaQPE4RZERE5iZWnXzhpttpgPg21wFxrR0MNWmlZlHzQ4UtvgJ
	 d4thvA5gGmuVx3lqDjfnDjxubAPcaliDGt9X5z1YiQd83lDT3TRPzF/77DbT9CaxtDtvH
	 80p5LeNwpkNPYQBTfKtBlOWFF1Ns5pVKEwtqh2ZzpjmJVb64nBkAJ7h38Qy81Ez5Rkzvt
	 E5onx4Byd6W4sBoPFMXdsnzdSkB0On48vvu32RxpjJoloScpVNkLhxF98SJ1ao4y19A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513965;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DcU7E8VBZ+yZE+c/dAcJHf4lHzamNyqSmm8yQ5hwIEo=;
	b=ZGWO44lBmwAnXtwbCipt2obpPlywEfvrp3mOtoBmxAjlwcXos66ZO3jrHN0GXdLQ6+Ty
	 /ds4RXGf/sBGIfC8RR3UQdGm5bcZEczwMaLa8810N1Ipy9UfoWlEfZy6qD4h2JsPayBWx
	 L3KfadufkkvimgZ+YIezh/ce5FNUUzdesLgJyHVdl0Y1f86pnnNvBQNbU7cbytLKHNFK7
	 IEGTb3Yimq4qwoH6siYGbzpyzHWn8U3Hz7mlcgTnlpU8b9RCDE/CFOG+gERTxCaIxDe4k
	 gvjf3KmCTEYPgTFI3vnOZdEkOD2wiKBsouFsLIBHIU3CKIPrkoBntZ7yDH302u7yYTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Bc9ilhG2;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E5B606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 13:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4E5B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=Bc9ilhG2
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 49AAE6000F1F;
	Thu, 17 Dec 2026 14:26:03 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V7yonvI-r8AE; Thu, 17 Dec 2026 14:26:02 +0100 (CET)
Received: from inva024.eu-rdc02.nxp.com (inva024.eu-rdc02.nxp.com [134.27.226.22])
	by inva130.nxp.com (Postfix) with ESMTP id 032896000F1B;
	Thu, 17 Dec 2026 14:26:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 032896000F1B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797513962;
	bh=DcU7E8VBZ+yZE+c/dAcJHf4lHzamNyqSmm8yQ5hwIEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Bc9ilhG2h79Mh3GbFQH2z3Vc0FvIlFxF+etcaX3Hi9RZ1Yhd1vp/ZVPTBmqahFkRc
	 PhguONtELhlfyB6MWreY5NUVParJ3h509XfHo80qKtdVy4V0X61yoCLv/4cBYm73fq
	 7fRrt5p8Nxd8JWFjFvmleOvvQednh4zweemCMY6lpZWyFVF78pkKYUUcckXXWIyiL0
	 c5fwxsBz9d7ZQfWj+QCS/1sIamhrlBEuAMW7lvkZo48qyQ8Obo8jazpOEo3JdXlVvx
	 eDsCGVOFqvLui0BWF+L3X95xwHgY6RV8ujcTB4Dh6K5+poEZuSB0gum9TSFoUHRyEN
	 KgtLXRalhxH0w==
Received: from lsv15141.swis.ro-buh01.nxp.com (lsv15141.swis.ro-buh01.nxp.com [10.162.246.138])
	by inva024.eu-rdc02.nxp.com (Postfix) with ESMTP id C54BB20316;
	Thu, 17 Dec 2026 14:26:00 +0100 (CET)
From: Claudiu Manoil <claudiu.manoil@nxp.com>
To: linux-pci@vger.kernel.org,
	netdev@vger.kernel.org
Cc: bhelgaas@google.com,
	vladimir.oltean@nxp.com,
	wei.fang@nxp.com,
	xiaoning.wang@nxp.com,
	imx@lists.linux.dev,
	s32@nxp.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v2 2/2] net: enetc: Reset ENETC v4 VFs through the PCI core at probe
Date: Thu, 17 Dec 2026 15:25:58 +0200
Message-Id: <20261217132558.2526772-3-claudiu.manoil@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
References: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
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

enetc_pci_probe() issues a function level reset with pcie_flr() before
enabling the device. pcie_flr() bypasses the device specific reset
methods, so the work around for erratum ERR053454 is not applied: on
ENETC v4 devices with a hardware coherent interconnect, a VSI FLR loads
SIBCAR and SICCAR with the register map reset values instead of the
IERB values, and the VF does not work.

Reset ENETC v4 VFs with pci_reset_function_locked() instead, so that the
PCI core uses the reset quirk for these devices, which saves SIBCAR and
SICCAR before the FLR and restores them afterwards. The device lock is
already held during probe, as required by this helper, and the helper
also saves and restores the PCI state around the reset.

Fail the probe if the reset fails, so that a VF is never used with the
wrong cache attributes. All other ENETC devices keep using pcie_flr().

Depends on "PCI: Add reset quirk for NXP ENETC v4 VFs (erratum
ERR053454)".

Fixes: 24579bb24660 ("net: enetc: Enable probing of version 4.4 devices")
Signed-off-by: Claudiu Manoil <claudiu.manoil@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/enetc.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index d72e7dcbe606..a8a946254857 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -3784,7 +3784,19 @@ int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof_priv)
 	size_t alloc_size;
 	int err, len;
 
-	pcie_flr(pdev);
+	if (pdev->revision == ENETC_REV4 &&
+	    pdev->device == NXP_ENETC_VF_DEV_ID) {
+		/* Reset through the PCI core, so that the device specific
+		 * reset method applies the ERR053454 workaround.
+		 */
+		err = pci_reset_function_locked(pdev);
+		if (err)
+			return dev_err_probe(&pdev->dev, err,
+					     "VF reset failed\n");
+	} else {
+		pcie_flr(pdev);
+	}
+
 	err = pci_enable_device_mem(pdev);
 	if (err)
 		return dev_err_probe(&pdev->dev, err, "device enable failed\n");
-- 
2.34.1

