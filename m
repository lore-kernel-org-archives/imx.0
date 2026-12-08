Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743916;
	b=2r72NBljjutXx1lATKFSJlR4wHhk+ox4+C6L4zCzFvG9vQD2yvZ7fXdJMf8reV2yd/9s
	 0zFQVCvql+bi4wMMiCfCLhUfYpBsfAdH4WAcX9APVXA7CTttPAg4S1KrabQnSW+HVp6Mh
	 M02XAKTwNVdfVaeWcIT39mBAbuOpWMufWGk9b3OKXRWy0X1y/TjPc3BHZsZmC/anFxbsT
	 yW9KVl0LiuhKJ0Ya+8c4rmybxYz7QwnqI1L3rLM5I7yA/ilL26MRBpXWObKa19rH+jyCw
	 NZEv+cZlPGwePOzKROd9IuL2x23GBYtlX6t5APDIkNiBToHFt6ronEdL95UAFVuaOrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743916;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bcgp+tX0AJ2TbIZpZsFaLNObzqv7ZaPfATtVQnQGjXY=;
	b=I/qbb4MtyZKBHHkE+/UF3bYL5XBiDELYpnMfcWQAz1bb6SDdENW4I9RUvaJMwt6whirI
	 9r/zEbe2iel9Nz8YOCUv2Ge0mNRI9VanNkfmfeKRlhI5MNt88xN+W+02qgHLMkx6uxbwh
	 FIF4zZPJpnEWOcCrvEK0FEYYzNT9oebt2tWXi/x486bP3VzOKUrExaN0OyQNXge9XQ4cj
	 5zG0M+MO1dHLVY0ZmUVGugs1wMrbnSVU902TiY7ZEPZinHfqCFYHrunOVGwTZyDUJjr8+
	 oPjToJej0Z/SGQcO1Y1ULx4OrVSEuvSN7CWXSwGiOR22FF9xvBaBcxdg0Wubger1Sjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=LaopFikb;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B060606A682
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 15:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B060606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=LaopFikb
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 000DE60000B5;
	Tue,  8 Dec 2026 16:31:53 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tMiku03psRZz; Tue,  8 Dec 2026 16:31:53 +0100 (CET)
Received: from inva024.eu-rdc02.nxp.com (inva024.eu-rdc02.nxp.com [134.27.226.22])
	by inva129.nxp.com (Postfix) with ESMTP id 494DD60000B4;
	Tue,  8 Dec 2026 16:31:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 494DD60000B4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1796743913;
	bh=bcgp+tX0AJ2TbIZpZsFaLNObzqv7ZaPfATtVQnQGjXY=;
	h=From:To:Cc:Subject:Date:From;
	b=LaopFikbrrEj/cxtgefunkh06m2XagXS4Mxwm9Y6v9awCJO3wcU4O2fpTU5AKo5XW
	 LTuqyXSW0H78L4Qn40S8JnCaf4mRzefJqu/ru864Mgt/xGMnEG0LcdO5XCzd+nArbs
	 Kwrxd2gkTXmN+vwoyKJb26hu1Usnutobp2vvWmgNj6AsWXfQsXSUasuw4Lq5r0Usrh
	 PcLFUxbeL1H881NrsLArx3MBzfp+xcrrHvHxFGsi3iQfNxeKKz80mjrhiVFx6yV6Cf
	 08vfnfbuWWKtH6Xe2LNFTZnESc2PQVJV1I80qCQ+aa9oh1I/CO4yxw3MVzhfR/viSg
	 Yv2ASdt2Tu7Tw==
Received: from lsv15141.swis.ro-buh01.nxp.com (lsv15141.swis.ro-buh01.nxp.com [10.162.246.138])
	by inva024.eu-rdc02.nxp.com (Postfix) with ESMTP id 86249202A8;
	Tue,  8 Dec 2026 16:31:51 +0100 (CET)
From: Claudiu Manoil <claudiu.manoil@nxp.com>
To: netdev@vger.kernel.org
Cc: s32@nxp.com,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Wei Fang <wei.fang@nxp.com>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	imx@lists.linux.dev
Subject: [PATCH net-next] net: enetc: Add VF workaround for erratum ERR053454
Date: Tue,  8 Dec 2026 17:31:49 +0200
Message-Id: <20261208153150.2635334-1-claudiu.manoil@nxp.com>
X-Mailer: git-send-email 2.34.1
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

On ENETC v4 devices with a hardware coherent interconnect (currently
only S32N7), a VSI FLR loads the Station Interface Buffer Cache
Attribute Register (SIBCAR) and the Station Interface Command Cache
Attribute Register (SICCAR) with the reset values from the register
map. It should load them from the corresponding IERB registers (EaBCAR
and EaCAR). These registers define the cache attributes of the DMA
accesses that a VSI issues to data buffers and to the command BD ring
(CBDR). With the wrong attributes the VF does not work, because its DMA
accesses do not match the coherency setup of the interconnect.

This is erratum ERR053454. It does not apply to devices with a
non-coherent interconnect, where these registers are not applicable.
PFs are not affected, because a PSI FLR does load the IERB values, and
the Linux PF driver always resets the PF together with its VFs.

Implement the workaround from the erratum: read SIBCAR/SICCAR before
the VSI FLR and write the values back after it. For ENETC v4 VFs,
enetc_pci_probe() skips the initial FLR and reads SIBCAR, which still
holds the IERB-programmed value at that point. It then issues the FLR,
saving and restoring the PCI config space around it, as the PCI core
does for its own resets. enetc_configure_si() writes the saved value to
both SIBCAR and SICCAR, since the driver uses the same attributes for
buffers and for the CBDR.

The workaround is harmless on chips with a non-hardware-coherent
interconnect: there the registers are not applicable, so restoring
their value has no effect. There is also no practical way to limit it
to the hardware coherent chips, because the VF cannot tell the two
interconnect types apart at probe time. The workaround therefore runs
for all ENETC v4 VFs.

Signed-off-by: Claudiu Manoil <claudiu.manoil@nxp.com>
---
Note for reviewers: this patch is sent via net-next because the erratum
currently affects only the S32N7 chip, whose support (ENETC v4.4) was
added in this development cycle and is, for now, available in net-next
only.

 drivers/net/ethernet/freescale/enetc/enetc.c | 30 +++++++++++++++++++-
 drivers/net/ethernet/freescale/enetc/enetc.h |  2 ++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
index e3aa117d323d..7006bc0e33df 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc.c
@@ -2548,6 +2548,10 @@ int enetc_configure_si(struct enetc_ndev_priv *priv)
 		enetc_wr(hw, ENETC_SICAR0,
 			 ENETC_SICAR_RD_COHERENT | ENETC_SICAR_WR_COHERENT);
 		enetc_wr(hw, ENETC_SICAR1, ENETC_SICAR_MSI);
+	} else if (si->errata & ENETC_ERR_VF_CACHE_ATTR) {
+		/* ERR053454: restore SIBCAR and SICCAR after VSI FLR */
+		enetc_wr(hw, ENETC_SICAR0, si->cache_attr);
+		enetc_wr(hw, ENETC_SICAR2, si->cache_attr);
 	}
 
 	/* enable SI */
@@ -3717,12 +3721,18 @@ static void enetc_detect_errata(struct enetc_si *si)
 
 int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof_priv)
 {
+	bool is_enetc4_vf = false;
 	struct enetc_si *si, *p;
 	struct enetc_hw *hw;
 	size_t alloc_size;
 	int err, len;
 
-	pcie_flr(pdev);
+	if (pdev->revision == ENETC_REV4 && pdev->device == NXP_ENETC_VF_DEV_ID)
+		is_enetc4_vf = true;
+
+	if (!is_enetc4_vf)
+		pcie_flr(pdev);
+
 	err = pci_enable_device_mem(pdev);
 	if (err)
 		return dev_err_probe(&pdev->dev, err, "device enable failed\n");
@@ -3779,8 +3789,26 @@ int enetc_pci_probe(struct pci_dev *pdev, const char *name, int sizeof_priv)
 
 	enetc_detect_errata(si);
 
+	if (is_enetc4_vf) {
+		si->cache_attr = enetc_rd(hw, ENETC_SICAR0);
+		si->errata |= ENETC_ERR_VF_CACHE_ATTR;
+
+		/* The FLR clears the PCI config space, so save and restore
+		 * it around the reset, as the PCI core does.
+		 */
+		pci_save_state(pdev);
+		err = pcie_flr(pdev);
+		pci_restore_state(pdev);
+		if (err) {
+			dev_err(&pdev->dev, "VF FLR failed: %d\n", err);
+			goto err_flr;
+		}
+	}
+
 	return 0;
 
+err_flr:
+	iounmap(hw->reg);
 err_ioremap:
 	enetc_kfree_si(si);
 err_alloc_si:
diff --git a/drivers/net/ethernet/freescale/enetc/enetc.h b/drivers/net/ethernet/freescale/enetc/enetc.h
index 689ad82b2949..c2e702646bb0 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc.h
+++ b/drivers/net/ethernet/freescale/enetc/enetc.h
@@ -265,6 +265,7 @@ static inline union enetc_rx_bd *enetc_rxbd_ext(union enetc_rx_bd *rxbd)
 enum enetc_errata {
 	ENETC_ERR_VLAN_ISOL	= BIT(0),
 	ENETC_ERR_UCMCSWP	= BIT(1),
+	ENETC_ERR_VF_CACHE_ATTR	= BIT(2),
 };
 
 #define ENETC_SI_F_PSFP BIT(0)
@@ -343,6 +344,7 @@ struct enetc_si {
 	char msg_int_name[ENETC_INT_NAME_MAX];
 
 	struct enetc_mac_filter mac_filter[MADDR_TYPE];
+	u32 cache_attr;
 };
 
 #define ENETC_SI_ALIGN	32
-- 
2.34.1

