Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072139;
	b=uggqiquGB/aJgPmgIOTSpkNO5c0E5OxAIijCGiaV9xQoDrmETO50vINPXTTO5320bclw
	 ZhC4PUsPVObHnAUWwWkm3t1NqeNsowPEJubLLqb9z9Ff5zETuRwQOiZYf2VpNdrqcmpnF
	 2brUYclPPlCirpuDxONuN8CTLqqU8AO7Safzw2IGX+z1GWJc2eaBiB0gsf2Rm/ErSzpNK
	 AO8L8wWzn0JSQf0Y7MdwDFfEYd4ES6d36ynVCx45oNnwX52ENZsXCsfBLmTi/X96ZJVBb
	 PavgK1Zuwx0Mqvh+NJFlXJAt8pISVuF2slJ/bF7IYKNn1Oe5KaQAJq73xdIM5MDObdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072139;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9uWS3rku3bRQgoCORX5fjF+rKG3HZiDraxH2BCYP1b4=;
	b=alZjvf5HovUzghcpi0hb5MdTu0uHHOPPZMcO5JZCVIt2cd+liDcDfiQ2o3HgWoZoD/u2
	 MeosLeNTqim/g696nFaCOOIWAyax2fQloKj/kX4B5Td/EQUNYAv3ao+I+lJmytXHcRi5T
	 ML8V0v2VdcZ88G9IBbWTZ3PvRDG6kbWtBWd7UfpG40wy32dNdp6pz2BAhVaPcz63glw8x
	 V02+695VHGskkvDojcPGL76of72xq9g14YF5LPiQ4q14b/5gXLVRiXFBPEyWn2vV5sB3p
	 Tza97vmNmAtXESN8IFRuJ8Y+qat2dLL8TjZr0IpdBHLkmby2W7mAWOUmu5IaOdtc4lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lB6AjuGO;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E0E606A31D
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 10:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lB6AjuGO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9u
	WS3rku3bRQgoCORX5fjF+rKG3HZiDraxH2BCYP1b4=; b=lB6AjuGO7oWuwUYn6t
	5abKItsq7MBoAeqn+5tbACnpjuP2EjU0vwaJj/e9cgw3g0aX3JzahUkePiBD30fV
	/jEeta4sJU/2IH0EI4R/4mM8eeaPhuLTqg2/h0vtFWk0h5fVu5/QbcZcmUFy/5yv
	vtdqCzynOv0+ILfng1yrStWdU=
Received: from Precision-7960.. (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHZJjbJB1rccmsLQ--.2060S2;
	Sat, 12 Dec 2026 18:41:33 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	minghuan.Lian@nxp.com,
	mingkai.hu@nxp.com,
	roy.zang@nxp.com
Cc: robh@kernel.org,
	linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	imx@lists.linux.dev,
	Hans Zhang <18255117159@163.com>,
	Liwen Gan <1006811761@qq.com>
Subject: [PATCH] PCI: layerscape-ep: Use threaded IRQ for PME event handler
Date: Sat, 12 Dec 2026 18:41:30 +0800
Message-ID: <20261212104130.2574701-1-18255117159@163.com>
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
X-CM-TRANSID:PygvCgDHZJjbJB1rccmsLQ--.2060S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1UGr13XF47Cry7CF1kGrg_yoW8XFW7pa
	yrJF4Yyr10vr4Svr4Yv3WDuF1akFsxC3yUt3yqgw1avr9rZ3y5t34rJry3tFySgrWkAr1j
	yFWYqa17uF4akF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRFzuJUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6x1iBmsdJN0c8gAA3z

ls_pcie_ep_event_handler() is registered with devm_request_irq() as a
hard IRQ handler and calls dw_pcie_ep_linkup()/dw_pcie_ep_linkdown() on
Link Up/Down events. Those call pci_epc_linkup()/pci_epc_linkdown(), which
take the epc->list_lock mutex, so they must not run in atomic context.

Register the handler with devm_request_threaded_irq() so it runs in
process context.

Fixes: 061cbfab09fb35 ("PCI: layerscape: Add the endpoint linkup notifier support")
Co-developed-by: Liwen Gan <1006811761@qq.com>
Signed-off-by: Liwen Gan <1006811761@qq.com>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/pci/controller/dwc/pci-layerscape-ep.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape-ep.c b/drivers/pci/controller/dwc/pci-layerscape-ep.c
index b69621a6513e..74613cee7dae 100644
--- a/drivers/pci/controller/dwc/pci-layerscape-ep.c
+++ b/drivers/pci/controller/dwc/pci-layerscape-ep.c
@@ -122,8 +122,10 @@ static int ls_pcie_ep_interrupt_init(struct ls_pcie_ep *pcie,
 	if (pcie->irq < 0)
 		return pcie->irq;
 
-	ret = devm_request_irq(&pdev->dev, pcie->irq, ls_pcie_ep_event_handler,
-			       IRQF_SHARED, pdev->name, pcie);
+	ret = devm_request_threaded_irq(&pdev->dev, pcie->irq, NULL,
+					ls_pcie_ep_event_handler,
+					IRQF_SHARED | IRQF_ONESHOT,
+					pdev->name, pcie);
 	if (ret) {
 		dev_err(&pdev->dev, "Can't register PCIe IRQ\n");
 		return ret;
-- 
2.43.0

