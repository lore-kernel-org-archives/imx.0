Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797335521;
	b=VzTzsS/hDgoWkBmgZR2XavXvLDY5buQzJKlgBa37pyZrQHfwKxpYgfjZHk8gfKzRyPpW
	 rGohfpRBV2uKEwk88re4ijfC3pz8Vdgf+/af9bGuPdDnrriNuYQ63XeSQPMw7m4iNzmbu
	 uE/Fbg51OT9q6uGwosik/TLfUjnFpaKsqSy94t4nJ27mEWmeUB29XG6tji5YbN78dclbQ
	 rf3Em5goN+6EvDxlSRh1Q1EQ14rRQnVWp4ILuIs7GPIDZL5LrTNdKuqXYpsdQm5fKSQ+u
	 5XzSO5VzjURBsO8DiB7oDHSO++2EvwXjr+II6c6c0EH6paZXODfTIX5Z+BQ9X9bxU4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335521;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qd9mr/Esjpf8686k46H2Mg1NGsloLbIoResjRu2yWSo=;
	b=WarZr35QvWbldWzM7KsiL1ZzZPQlEYnix5W7uxE2FkrFBPnvL8YVBXGc2MWQ4RGavVHr
	 dXbsyvLfd7GRiWYMJ9S+1gGstu88ljVswWLSqpIBi/6RsPcsS8zKjaUDUCeLo6aZyZ+pb
	 6Xybnhc+TonLRO/A969l8Tli6G5by28lz+xpf/MknOaok7pky8h5u/X+npoRBrwqS1DfV
	 2qTsFp/DzjpPgcsJ40Wa+qpruLLjohJ+Pzveva+lIGh+O38ZNh1sn+GagknygNRW/x7p9
	 fpZ9wA7ioWTqE4YMsDTkmHnLGkQEMB6lOaeVifMPw/33EN/4r1gtoJKqO1ZGN3ZNziA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFsD3i0q;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D870E606A329;
	Tue, 15 Dec 2026 11:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFsD3i0q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797335521;
	b=BtVbXGgiUQh3BzyrL6o3HjqNmJOIUs+oRPuqT+Z5Nzqo/J3fuaWcMHJYxmhR9ASfRVV2
	 eFC34i7SoEDILqJFQymePvSxY0on0RZ6S7Xs77/40OUz4sM3V2YV15b2cx5vATCkSoB2p
	 Fnfqj7n4wGqnZXvDhkc9Xso52I2s2pD4RT2SG9i0y62evSduBWZLOQ4YnEy05mwDS0Mnm
	 775WthuIGiHBMNBaEHEgwJSjSPxJbvy47VcNbAubCLh/0QA9cnLmlVNQgxYf7fWlt1Fxc
	 kbK6H8gGS0nEdsechb6mmCZUlUKZ/69h8jbb27QELG/vN8NBE88cdT0HLmT5CnUzITA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797335521;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qd9mr/Esjpf8686k46H2Mg1NGsloLbIoResjRu2yWSo=;
	b=KDH/quqxT0t4jcqCGVf2d07mWj2rbKqizot5wCFX759bsmOn9tr9ZMqmT6IacqiwjHte
	 QM9lyJmNbIPqTw/70U8tVUWjwa5GWqSExQzPU/Sn8vsIYdbqRZIWsNYREf1u8MMtihVUI
	 +WZg38xEXMHkQy7jMjH6cJIIg8bopYb42IdrkQ3H38hfkGJqkbPWbvBzLhHOFeN7gn+Xj
	 exqD/DmUrWVJP1uUMJCbe4px1l6V2NzDyHaY66zJA7WYpowOcwieYFBW3J9mzB4pndmSA
	 4qMhXnv/sO7DxqnlQ+9nKDGmaWGh6j37iglBtH9OtpnZtrDAH3G3jEUKE41P6kDp+4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E4D51F01565;
	Tue, 15 Dec 2026 11:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335521;
	bh=qd9mr/Esjpf8686k46H2Mg1NGsloLbIoResjRu2yWSo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aFsD3i0qaWYvQQ5aZM4ggU3qZQaVLAxo6BwLE26lQtjVIwN+/kDBcLlxVl9Xgofr2
	 ycPeXEHHltMd+sFngMmkKg7K7nqKFBHwSwxt9pTytBho+uYP8ugCu6m4jnhqmc/S4S
	 EcfGQAkZ2znYYHq+VXUeGLNhSbz4ATtkPgmElXgNN//Ff6a/6b6THVfbaBNiiNdc/7
	 1xaHLmQJVLqd2aj84zQ5H2UtXT11OJdJHd2IBCb2khMxHHhri5QGcWCUqcjBwiVZTr
	 4lx9RUpueet21yZsynQ/lKezFALYVfyyIYRSfaEcHCMQl3NjB8gaDwj9oK1aZweAfp
	 M9pzsBTNNyE2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D2F7D54103;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Tue, 15 Dec 2026 13:51:46 +0200
Subject: [PATCH v3 7/7] arm64: dts: s32n79: route the NETC IEP18 MSIs to
 the MRU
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
Message-Id: <20261215-b4-s32n79-mru-msi-v3-7-6a6aa759cdff@oss.nxp.com>
References: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
In-Reply-To: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Thomas Gleixner <tglx@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: echanude@redhat.com, imx@lists.linux.dev, devicetree@vger.kernel.org, 
 NXP S32 Linux Team <s32@nxp.com>, eballetb@redhat.com, 
 Fabio Estevam <festevam@gmail.com>, clizzi@redhat.com, 
 linux-arm-kernel@lists.infradead.org, ghennadi.procopciuc@oss.nxp.com, 
 Radu Rendec <radu@rendec.net>, linux-kernel@vger.kernel.org, 
 aruizrui@redhat.com, Pengutronix Kernel Team <kernel@pengutronix.de>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797335516; l=1314;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=zf0/suDaIY7ooWX5VDlJpTd53kNm/m9vCy3OYc+c+rg=;
 b=72lTynylYyCeAPCrlMj5IpbbvcQqnzhVz2rpexWA9Itksapl1H+MZ5M02KMqjk+k5olEzS+T0
 db6riGVpojxBd0AlhWmanHMWmPp6LOTYeaFoeG1XI5HrkWKObkHm+Xo
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

On S32N79, a hardware erratum prevents the MSI writes of the NETC
endpoints from being translated by the GIC ITS, so their interrupts never
fire.

Replace the msi-map of the NETC IEP18 bus, which points to the ITS, with
an msi-parent that points to the MRU MSI controller. The MRU does not use
the requester ID, so no RID translation is needed. msi-parent also lets
fw_devlink order the probe of the host bridge after the MRU, which it
does not do for msi-map. The iommu-map is kept, because the MRU driver
maps the mailbox pages through the SMMU.

Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/dts/freescale/s32n79.dtsi
index c9800ce571aa..ec9bf351232b 100644
--- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
+++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
@@ -234,7 +234,7 @@ netc_iep18: pcie@241200000 {
 			device_type = "pci";
 			bus-range = <0x0 0x0>;
 			iommu-map = <0x0 &smmu 0xc0000 0x100>;
-			msi-map = <0x0 &its 0xc0000 0x100>;
+			msi-parent = <&mru_msi>;
 			dma-coherent;
 			status = "disabled";
 

-- 
2.43.0


