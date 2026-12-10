Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903820;
	b=EQFKX9DPjqI32evbQ3I4skA4heVzr3axepZjMy+ohRvp+5OCjXMsvIssRRlGjobQlSHJ
	 dIMg07x5Bzn0wDUgAQ/HwxIkMrsG21uqYHC0nv/dhxZz7H+HeXSAaeu1f36AK9OGBkeit
	 Yjk4ZmkAxKRUkCzi3qBCCrjt78OHg6zPV7WRGwobbT28noBjzWm/PfsarLGibM+HFLPlH
	 u5H+S3+TspOS60pJPP5r+PyxRigCH/xXUgwanUYLtfkwYojN5CwVXC5fyKjDQQTP0Z5U4
	 Mt92wynR4uSIQKxdFP2TEeIm3LrtdwN3wpKFyoIKJQniYYa0x9R52CEkr0UrwqJ6Q9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903820;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=67uJ/ZAQdunvWc9OqipGFGklWqu3y+4nTgEl79Q+3S8=;
	b=yLwINaYUXTj4L40GDygUmDW1Jm5FZLC9VmgujCOouZcxGL5IJ3XUfCEX2zgALlg1o8yc
	 me5CRj85pMwlF1JLnIx0zQvqTbRgJofZroUH7Uhso3CH66WVmmVOH3B3Sa85QRsgg7xDA
	 C09leB48s6kZFR45TnQycDkAeeMlRX/GAkmX1sWDKSSt2rAl1CmHo3wlSPn1PDVRKcwlb
	 6TM2IwUXbXTxgl1JFIM7aa0ChgT7QcZma7QlwdzsHh3SkLTQHpgXMzt/uyzruYyIotJI3
	 Gd43jFt+oA/PmHUCDa9vKzZaBr5vjcbqtoZOOXUIrnbW575+ydlXUfW7cch4vy+21yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0GnMuBH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2F6606A689;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0GnMuBH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903820;
	b=2woHNXbv6XMvM5cdbeUfC93GAdJ4e3LUrXq3CAWKOpyCfguRC/PinvDbGSaCW+221SmE
	 nmUqGQI74KfN61XrNkjFkLT6n9ZK4fcfdUC9Bjj8/2cK3mZTGSvfLhvPbdUcVLkMm793a
	 ENyUf8oif/RIWSKnvfOPgrSB+LfSJnwkwOzrcMts3sdnEa/ERocpQNiuvFxtYNOlb5ndp
	 hNKYCF9VlcieNHoA1NwYVvfWxiuLeAF6NXGRTMpFdKjv/miAqCpg84yGjIyFfCQ++u/eM
	 XTfTBQ7/KBwvecg7LXe6+PIiGeJq0nTHCzugxDOZs0R/x5KMxFqrSCRJ7yA5ITI/uIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903820;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=67uJ/ZAQdunvWc9OqipGFGklWqu3y+4nTgEl79Q+3S8=;
	b=bkiFFSlkmOu7iZ0XQosi2sL/Qz+dpdOg3ZbzKUqD3zMnmz022gVOxUkK/ECg+LdgDXn5
	 hskMdfS62CWFwltvlhV4cRY9artnai6AsJCeHLv6zC616H2uY10h4dNuxqc4HQBK8Wxvb
	 m3cXyIeWlvCj7qlke++lnnp7PRhhjMcm+EFnzPNncKJ+aTmOoDcU7o1aeA03d22MxuouM
	 NhfQYvKif4DpR43A1ZcyC4E1mAtoonAO6MgNl+0+saRMWBzNwJSrU2D/dN0yJzzZw6HKZ
	 P/BCcSjWKgQPaAZ7hwDRsBrVQyzrXRuSGnV3oBBFQ+ExvkKUtUVbqSs2HwPfa7/x75Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E6191F00A15;
	Thu, 10 Dec 2026 11:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903820;
	bh=67uJ/ZAQdunvWc9OqipGFGklWqu3y+4nTgEl79Q+3S8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=c0GnMuBHij2iuHw8iSH8z3d8483X7PRAOMrYBPeaWA/G5dwi2SfXDIOqbUjGCcOXF
	 wb5n1N+DR/1JYNcMvXRYExjKlCWk6ompLBs1io53i5tF51Y7pxLWLGWc0YrI0wNTiJ
	 ATuZixEfpmSjipqMXoCb3g5CFVAd1eYPwwljwg5xa05ZY5StNXXeLID4OdvcmC86ZO
	 JQDZAJBPYYvyFbrVmACWLm1XOR5RPb5XDJLwLk3b9bbHhbLXAKzU0z4TbBn4TElHto
	 6pqERDH5/V53wlIRrlCGnckhF9DUWtnAozDiy+5cbvGIS0uYkoXnQcZpqXC9chNvTf
	 yCKeeCGIWd2eQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C197451FCA;
	Thu, 10 Dec 2026 11:56:58 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Subject: [PATCH v2 0/7] irqchip: Add NXP S32N79 MRU MSI controller
Date: Thu, 10 Dec 2026 13:56:44 +0200
Message-Id: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHyTGmsC/22Nyw6DIBBFf8Ww7higFktX/Y/GheBQaSIYRo2N8
 d/rY9vlSc49d2GEySOxR7awhJMnH8MG8pIx29bhjeCbjZnkUgkhFZgC6CpDqaFLI3TkoUB1M9z
 Z0uk723Z9Qufno/mqTqbRfNAOe2g3Wk9DTN/jdBK7d/YlL/70JwEcUCmnDW9cXepnJMrD3Oc2d
 qxa1/UHA/Ya8sYAAAA=
X-Change-ID: 20261126-b4-s32n79-mru-msi-4e65b0fc7f98
To: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>, 
 ghennadi.procopciuc@oss.nxp.com, clizzi@redhat.com, 
 NXP S32 Linux Team <s32@nxp.com>, linux-kernel@vger.kernel.org, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
 eballetb@redhat.com, devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903817; l=6283;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=5Lom7QjknomEAQelyZ6oH31P+v9HxIzGAAmNDbrLQXw=;
 b=ne0v4SvImpJ5B1s3BpyAtX0QW1OpEVBCBmgd3N1Vv/ZMkF1sPfYwvUnxu6+8gC/vI2dMXe3dM
 nVmqT4tgsD2DQV6wj//2CdkiAwmwHdprckxFCnKh3wSEs28VNUFjFeE
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com

On S32N79, a hardware erratum prevents the MSI and MSI-X writes of the
integrated NETC endpoints from being translated by the GIC ITS, so their
interrupts never fire. The PCIe controllers of the SoC are not affected
and keep using the ITS.

This series uses the Message Receive Unit (MRU) blocks as the MSI
controller for the NETC endpoints instead. An MRU instance has three
channels, each with its own 64 KiB mailbox page. A write to the first
mailbox of a channel raises the channel interrupt, and the channel
interrupts of an instance are ORed into one GIC SPI.

The MRU instances used for this are the children of one MSI controller
node, and they use the compatible of the MRU binding. The compatible
describes the MRU hardware, and the parent node defines its use as an
MSI frame. The instances have to sit under one MSI domain, so that the
vectors of a PCI function are spread over several SPIs.

The driver creates one MSI parent domain over all the instances:

 - Each vector gets a channel of its own, so PCI functions that are
   isolated by the IOMMU cannot write to each other's mailboxes.
 - The channels of all the instances are handed out channel index first,
   so consecutive vectors land on different MRUs and different SPIs.
 - When the endpoint sits behind an IOMMU, the mailbox page is mapped
   with iommu_dma_prepare_msi(). That helper is not exported, so the
   driver can only be built in.

Patch 1 is meant for the mailbox tree, patches 2-4 for the irqchip tree
and patches 5-7 for the i.MX/S32 DT tree. Patch 2 references the schema
of patch 1. Patches 1-6 apply on mainline as they are.

Patch 7 depends on commit 821b90b0e9cb ("arm64: dts: s32n79: add NETC
IEP18 ECAM node for ENETC PPM ports"), which is only in net-next for now.
The series is based on net-next/main for that reason. Patch 7 can only be
applied to the i.MX/S32 DT tree once that commit has reached mainline.

To: NXP S32 Linux Team <s32@nxp.com>
To: Thomas Gleixner <tglx@kernel.org>
To: Radu Rendec <radu@rendec.net>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Frank Li <Frank.Li@nxp.com>
To: Sascha Hauer <s.hauer@pengutronix.de>
To: Pengutronix Kernel Team <kernel@pengutronix.de>
To: Fabio Estevam <festevam@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
Changes in v2:
- dt-bindings: add the binding of the MRU itself, nxp,s32n79-mru, as
  patch 1. The MSI binding refers to it for its child nodes.
- dt-bindings: describe one MRU instance per child node of the MSI
  controller node, with its own reg, interrupt and clock, instead of the
  reg and interrupts arrays. (Sashiko)
- dt-bindings: put the example properties in the usual order. (Sashiko)
- irqchip: parse the MRU child nodes and enable their clocks. All the
  instances still form one MSI parent domain, with one vector per
  channel, handed out channel index first.
- irqchip: mask a vector by clearing the interrupt enable of its channel,
  with MSI_FLAG_PCI_MSI_MASK_PARENT. A message that comes in while the
  vector is masked stays pending. The mailbox is enabled when the vector
  is allocated and disabled when it is freed. This replaces the empty ack
  and the enable of the channel at allocation. (Thomas, Sashiko)
- irqchip: reset the channels at probe.
- irqchip: ack a vector by clearing its mailbox status, from
  irq_pre_redirect() on SMP and from irq_ack() otherwise. (Thomas)
- irqchip: clear the mailbox status when a vector is freed, so the next
  user does not see a stale message. (Sashiko)
- irqchip: a channel without a vector has its mailbox and its interrupt
  disabled, so it cannot store a message or raise the SPI. The handler
  only dispatches channels with an unmasked vector, and the message for
  a channel without a vector is gone. (Thomas, Sashiko)
- irqchip: read back the status once after the dispatch, so the clears
  reach the MRU before the SPI is deactivated. (Sashiko)
- irqchip: set IRQCHIP_AFFINITY_PRE_STARTUP, so the redirection target
  is known before a vector is unmasked. (Sashiko)
- irqchip: spread the SPI affinity only on SMP. (Sashiko)
- irqchip: tip style for the structs. (Thomas)
- irqchip: use devm_kzalloc_flex() and add the blank line after the
  header comment. (Frank)
- irqchip: guard_chained_irq() is not in the base of this series, so the
  handler still uses chained_irq_enter() and chained_irq_exit(). It can
  be converted once the guard is merged. (Thomas)
- MAINTAINERS: add the MRU binding.
- dts: rename aps-bus to bus@40a00000. (Sashiko)
- dts: describe the eight MRU instances as children of the MSI
  controller node, each with its clock.
- Link to v1: https://patch.msgid.link/20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com

---
Ghennadi Procopciuc (7):
      dt-bindings: mailbox: Add NXP S32N79 MRU
      dt-bindings: interrupt-controller: Add NXP S32N79 MRU MSI controller
      irqchip: Add NXP S32N79 MRU MSI controller driver
      MAINTAINERS: Add entry for NXP S32N79 MRU MSI controller driver
      arm64: dts: s32n79: add the MRU MSI controller
      arm64: dts: s32n79-rdb: enable the MRU MSI controller
      arm64: dts: s32n79: route the NETC IEP18 MSIs to the MRU

 .../interrupt-controller/nxp,s32n79-mru-msi.yaml   | 103 +++++
 .../bindings/mailbox/nxp,s32n79-mru.yaml           |  70 +++
 MAINTAINERS                                        |  10 +
 arch/arm64/boot/dts/freescale/s32n79-rdb.dts       |  36 ++
 arch/arm64/boot/dts/freescale/s32n79.dtsi          |  99 ++++-
 drivers/irqchip/Kconfig                            |  21 +
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-mru-msi.c                      | 484 +++++++++++++++++++++
 8 files changed, 823 insertions(+), 1 deletion(-)
---
base-commit: 5f049e811762d6784392d9984ce910257224824b
change-id: 20261126-b4-s32n79-mru-msi-4e65b0fc7f98

Best regards,
--  
Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>


