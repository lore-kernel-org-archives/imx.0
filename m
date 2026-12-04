Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389070;
	b=udAaNZbdRTk1uieIwH3ooiHcGiX8VFSw2XXxV0+5u+hcFl2VO1YZ7SzlMaH4JUUk3oRr
	 kSUp54KiSR2QMgGYQUTO2ezmT/E3Mm/1YbggWkqy/5qwYRM/s1Cl19Y1iqQcY0RRszbPe
	 D+YnOtFJHix/D+PMdr1jxs/0ylLWlERVFO1fRGaSj5Kllul4lMkqELl2IwGrKi6NIMxtp
	 CPu5JHBwIjZXZvunl7xvfNi6BZUVoSCkGO10Ie8/ac+xSQU5jPBa28g/tnObWLS4vkhIq
	 fcQ3AzCTY6gjvtwqNvUldLqTtdHkzd4mulIXRy1RVqIWZb37zPERw56gMSdnrRdWyZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389070;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q06UPVb8Jxpe3GTv5PV4XxoEVUKUwANu9/bQuRA8WVs=;
	b=V8qHD5K4fLVcJEdMnQygeFJ59PS5pZY7/b1y8h+buwu3zJKPeGv2q1MNe3P2g9/iELe7
	 UKLlbPI9LVpnB3fqb1+NRnD8cUfeibaxYWVkUdzmRfNL9K5tlUWCKyk9GAHborcKubt3U
	 /+M+0NhZeMw3I4D1iLHcY3E619OryIV38nBg8bDaWJlcp5HFwAfJjEFRo0kAN+Y9EqVQ3
	 WnMcB7OsY7ydowk4XjGRzOsfqJeH0p9GXBpqZ3BX7d4lxvbK9+vDZxtRslt7xfu429WNA
	 8zTMggQ+ZVlN8bQMIOecyZjcYvNGcB2kJey2z08SlXaAc+G3YFmErreRNZlYifbkd0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGva2MYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6C6606A684;
	Fri,  4 Dec 2026 12:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGva2MYp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796389070;
	b=r9Y0FguZlEzrdH5F3AK6aVNB5UCvkVm/JVGE9bU8/SknunocC1q4cxIbwj/N9MI+Nbqk
	 NhpcBc0AYdi07mL/xE/bVxWdVXtAdIuHHIFkyE1IPxshBC1uHel1zwtGiAIomcXf2Uj6D
	 Ix14J5f89GTZWBNuxOnG/UFRXklJZ/bbdoC+eZ8h2XUNtEfbrsebjlkGkqTAwWit9xWd2
	 z6vKtb/1bNQ/dj1LF5QvKkJonk7vXCCANYly2NTG59IwusXbqmTqrKSe0lD+BEu1O/tAY
	 IJBKNg7CsrFdsijm0ZtBuBYieKBkC3EJbEv2ZbG+VTcNJQXi5U/HTISDoTt4ea9cFMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389070;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q06UPVb8Jxpe3GTv5PV4XxoEVUKUwANu9/bQuRA8WVs=;
	b=1HMBLbORTlASBGkGbFGwBHAg4/sRx/OwbZgkbMHK9MFxzvbMk7GU8o+S+hvld8103EXK
	 yHh5veiKDT5YAKRIB9Tc0X4eY8koGsPx2D1/aQBZPXGwRm6s5+/XPfYsvENqdM4DmH82d
	 rbL8KIWdN48g2gKg6f3kWIJa/nTf9G3K0YuG06LZ1P94ITXr09EiPCGyXXzHSdx709AB3
	 nfNejZIjr5M6fHx4KMrzyHGTM9Y5txWqJijuoPOQHZJa1h0DhuyCNpgfwKG6u9+ucYvCn
	 Y3DzmAAnDBDSgOCbz0k6gp4YP4TAwai18uwiwoTkTAgYwTKOLJN/CcBjAcIIkd2H5dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D81B71F00934;
	Fri,  4 Dec 2026 12:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389070;
	bh=q06UPVb8Jxpe3GTv5PV4XxoEVUKUwANu9/bQuRA8WVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oGva2MYpe3sC/FViNvtiDM7U8qLtvBn8SqnO2XZB/yCnszHUp5EwFEdDjlLLwiaaj
	 JnM1XhBLRXRLLAp0gvSGdRGG2AQ7aEEs3+snex2ryNWNXFvuU6XmxKBtYOio5NsFIV
	 CBz9toE6ezvpD6nH/B93NE5MULoAeERnQppxr8Wvg+YGhyRkBxzVaJz4bWaGxVLJo6
	 8Rt1NJBmcETgso+fYLeqA/z0kkA8ueyDwD7ZpAfnqz2ZEHzzl6VIKnDgVfOW3VMFap
	 Dscb83XduDB1Kb1pyTaH66xr/Xhjr0M3qQuNr95IQYGhiIivQ3pAx823ldnnZl9oCu
	 mHVwrbwFjMnIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B1454DAE3;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Fri, 04 Dec 2026 14:56:51 +0200
Subject: [PATCH 6/6] arm64: dts: s32n79: route the NETC IEP18 MSIs to the
 MRU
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
Message-Id: <20261204-b4-s32n79-mru-msi-v1-6-e66f9b0dfa79@oss.nxp.com>
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
In-Reply-To: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796389049; l=1268;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=HMqhsDKiS60iUPP0jbpl0xeDd6OG9/exQkfY5acN//g=;
 b=Ov3OwTOF/Z9PjvTl7IrkRMdNTtC9YTNLXXFD/J1lSurTkp0WhWqCLuLdpO/LaTN/t4kKLVVxM
 lSAf8daPOIKDVqNlsjuLVNW38wYY7RCbZ3NGWWoHkG9CKg8h+stQ+eC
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

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/dts/freescale/s32n79.dtsi
index 7a26688d3538..15c0591919fa 100644
--- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
+++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
@@ -167,7 +167,7 @@ netc_iep18: pcie@241200000 {
 			device_type = "pci";
 			bus-range = <0x0 0x0>;
 			iommu-map = <0x0 &smmu 0xc0000 0x100>;
-			msi-map = <0x0 &its 0xc0000 0x100>;
+			msi-parent = <&mru_msi_controller>;
 			dma-coherent;
 			status = "disabled";
 

-- 
2.43.0


