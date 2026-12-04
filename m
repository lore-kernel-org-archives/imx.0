Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389056;
	b=UF2gkla/sayhKRFY7w4DzU0ATi2alR9o9TYNQ2DUK1SngVLTjszI8jXsjW8AuZICMf8K
	 Tb8C3bCrk/eWyPJsadtTbTQUuD9BQozUWDNN9xMy0/YN5ivuDgIjTUpaAM7JBa9rnM+Zj
	 eBs7Kmo0Yo7/Ov7j0rTIpzXsizXPSArRbB5DcbvNK7iehHe7Xm3CIfNaMZ4qV+UCSafIY
	 djuHcVY+bKLFXHilVEmpG/N8EoNNjPW6VP470IYqcxoKLs8x98qrPACOrgHqmB2B/OyjU
	 qpAb9yd1F/+jvoRfMixQqN7YOhB8mV53lDK+efMXKE47U2/YnJbJmI2AafKNxN5v9oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389056;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=qurGiIgDIjniFxWuiJHvhbEjbRN4toKfmpl6URnsPa8=;
	b=gfk7WVBQ6Jkuc25kZtNvhq9BtXtm9PXA49k4QwWnlE4DVom4av5fGyRhHri3wSAlHcH2
	 rGB/MMHQhhQvkWQxAhFfBdwSnltGnY7cpF1AHXDX0GyEdLEDTwynxzh9j+vrmrRK0p0Ej
	 jpjjetO4oe1HjTXs1HHhzGZAcv0K8CF1RGd2i+lR9BfC0uzl9K2HckY0HFcrW/+Nrw6o8
	 XbAjUZRNN5BNDgn5FN0LkNed69S8zMAbT1jhcikgh5i0wk1q34Ppjx1NPd5akueJhZxoD
	 /JC2MyoC3kC2O2jPu6L5JOAPDOdsjFGCNt7cio555sKdN7svAquYSvDCeVv84R8vGyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJT1g7o9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7FD606A339;
	Fri,  4 Dec 2026 12:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJT1g7o9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796389056;
	b=lX3erhkK01YbltMlGEk5QiMaqlxO0dweMMNB7SokSB9LGpB3P4TbFYBeVgz6j/p3vE3y
	 irYqL4LpfyBTZkF3jx5bBllk1rqRbIG+sF8lsaeiWKbLY52euXuEdqFuJhkQx9XSgn3o5
	 +SAMzVHXX4OR5b7LO9HI/uhEqUknnGgpTJ3lc1lAOwcVld3NfiP8LGiqEQ7hPko1wck+v
	 TIx+gZsEOi5Jgld45C5fX7gOgnE6rlYtQHN01mABuopSXBbwWf3sZnybjIs9AD/u0Fp42
	 1cUwWoUDLlcTMPIKUfjTg/AVPYWeiZlW6Ji+waRngxoP2Hr1gMNdHiMGVSyNhr+ml6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389056;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qurGiIgDIjniFxWuiJHvhbEjbRN4toKfmpl6URnsPa8=;
	b=sxr7peJBRwzjA4bP6eZHuZZ9l4ilFvkvOYez9aSRHkJUDylgGXn9N+f7rMU9SfGN4Yry
	 dZFvVPrsQgh212PmB06m8lUGAuVy/Df3tziJrUQ15Gtn+tQ9C7Eyq4qkEOeiutfQUUpx3
	 hx/35SriWxMEGmbdAj6LyQDj1L2csQhlEHimyO9Y+c6sP+UO9cKYPJPVHBkA5VmkalC7e
	 K9x0vZarJBxWyZsVS5BLh3MowzKxs8lW7SKx3oR2jh8W2JIFY77DeNMrw4PUs4xu6KR7b
	 4C7SjSpSMG6AIjZxxhsAt/+0vRT7XcgXBn8PMm5fT9zoAWgPFgZYbnwrxZkOgZwMmZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D5BC1F00939;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389056;
	bh=qurGiIgDIjniFxWuiJHvhbEjbRN4toKfmpl6URnsPa8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eJT1g7o9yV7SSBZaYI6KLCII80lMaytHNvh1Hrp7QiJUeTtBzRJtaBYlIszHRmzni
	 a7PL8K/FFRnjhKwxxnseeyuovdaBb6cfJX01meY/m+oFA3NZ1JN9nDzTcb+f0rs9cE
	 9I5VXwhXeImoobfSpMtsEe7HqkSD+S7iNuKNMHOf+coxUkrURRfO2fdEUfOP/db9kj
	 gUYfuHaoh4cHtzshhdmcfdIuvqFG8yLjBnzSxoI5s+Nl/UAJp31T/Raw/iktMQSrHc
	 SNXBS3qzd8W/Yvy92mB/pRWiXccoo8lCx7JqRlhPTYmGHvM6rPkROt75OT+ZbBt+DN
	 p+Lk6kF/eQllw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 915E14DACF;
	Fri,  4 Dec 2026 12:57:30 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Subject: [PATCH 0/6] irqchip: Add NXP S32N79 MRU MSI controller
Date: Fri, 04 Dec 2026 14:56:45 +0200
Message-Id: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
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
X-B4-Tracking: v=1; b=H4sIAI24EmsC/yXMQQqDMBBA0avIrDtgUo3aq0gXJk50BNOSqUUQ7
 27U5Vv8v4FQZBJ4ZRtE+rPwJySoRwZu7MJAyH0y6FwbpbRBW6A8daganOOCszAWZEqbe1f5pob
 UfSN5Xq9n+74ti53I/c4R7PsBUa36h3UAAAA=
X-Change-ID: 20261126-b4-s32n79-mru-msi-4e65b0fc7f98
To: Thomas Gleixner <tglx@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, 
 devicetree@vger.kernel.org, NXP S32 Linux Team <s32@nxp.com>, 
 linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
 Radu Rendec <radu@rendec.net>, linux-arm-kernel@lists.infradead.org, 
 echanude@redhat.com, clizzi@redhat.com, aruizrui@redhat.com, 
 ghennadi.procopciuc@oss.nxp.com, eballetb@redhat.com
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796389048; l=2713;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=bqKo+fTMv5BkHHXCWDSNTvxmTCcN0rfpRNuWV5Z0RxE=;
 b=EnhM0+1ftNUwR4vyAmydNIutgS6tC8mxiF37m1QxFeYn5W8cZ0x46Z4DbIy29xXkNblpNibQ5
 B9TaudlrQIFA09Si4ipdPI+QRwkNbr5vxWN7XxEhCfRQ3OHaXoIYtV6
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

The driver groups several MRU instances into one MSI parent domain:

 - Each vector gets a channel of its own, so PCI functions that are
   isolated by the IOMMU cannot write to each other's mailboxes.
 - The channels of all the instances are handed out channel index first,
   so consecutive vectors land on different MRUs and different SPIs.
 - When the endpoint sits behind an IOMMU, the mailbox page is mapped
   with iommu_dma_prepare_msi(). That helper is not exported, so the
   driver can only be built in.

Patches 1-3 are meant for the irqchip tree and patches 4-6 for the
i.MX/S32 DT tree. Patches 1-5 apply on mainline as they are.

Patch 6 depends on commit 821b90b0e9cb ("arm64: dts: s32n79: add NETC
IEP18 ECAM node for ENETC PPM ports"), which is only in net-next for now.
The series is based on net-next/main for that reason. Patch 6 can only be
applied to the i.MX/S32 DT tree once that commit has reached mainline.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
Ghennadi Procopciuc (6):
      dt-bindings: interrupt-controller: Add NXP S32N79 MRU MSI controller
      irqchip: Add NXP S32N79 MRU MSI controller driver
      MAINTAINERS: Add entry for NXP S32N79 MRU MSI controller driver
      arm64: dts: s32n79: add MRU MSI controller node
      arm64: dts: s32n79-rdb: enable the MRU MSI controller
      arm64: dts: s32n79: route the NETC IEP18 MSIs to the MRU

 .../interrupt-controller/nxp,s32n79-mru-msi.yaml   |  86 +++++
 MAINTAINERS                                        |   9 +
 arch/arm64/boot/dts/freescale/s32n79-rdb.dts       |   4 +
 arch/arm64/boot/dts/freescale/s32n79.dtsi          |  32 +-
 drivers/irqchip/Kconfig                            |  21 ++
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-mru-msi.c                      | 402 +++++++++++++++++++++
 7 files changed, 554 insertions(+), 1 deletion(-)
---
base-commit: 5f049e811762d6784392d9984ce910257224824b
change-id: 20261126-b4-s32n79-mru-msi-4e65b0fc7f98

Best regards,
--  
Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>


