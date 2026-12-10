Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903824;
	b=VFPqny2hEwukyDtWPEWhF3wHzlmr9cNMGUf5eQfbsbvADISg0fTjL3M7qT+vOecGxFQg
	 wniSGrGWY5IyQ+EbBbC/0xjzymlneVLJEKAi7FZSCizqa6A6SJ6TtWRF2iAriHTQN9bQa
	 oFTpYppkqbpdVQZcc4Y7DQvmR31w8ytu50RxdqUGSV6K53l2+MvU0Gbv80OCNFLcDqd9U
	 z1VIOdJmxm8k6KPko3atwOUXbtmPVnoEok7qJqpBADkTNVUwGZnDsv8pKjJ/7GcFKkrY8
	 HOkPT/W1fKZdbDhlQUeSf2hgmLJLnAhyya5+BaWnzuJ+eWxn6IE4nThbEwZLh0RdsTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903824;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R00K3Dhd+C2BoL6QWV4mNAFS0zEf51TNdDa8/hwpuu8=;
	b=JyfhXg5WyBbvaNFQXb42905RP/gJt/a24jDdPCy5iExhsI194mgnpUM4CQVlcoIm2pCD
	 zYGgSjS6uHmyjeZ/QZuX/+uGtc1m3LQOzNto8Ht/K93Qx43dYnVdFC/RDmz/OTs/krOpv
	 hjYlWeMIN1RI9+OR77RX9Rs/Bfqsm3Ru88G+P4ZKVbunCcqhQSVUHD3ZcxkJWefo4J39j
	 rccsTHCYLy0NUsKyDvwkqLNjmaN3LJ3o0kbvzHag2Y80kHi78TkmQvn3/6SCieY7AbWHX
	 9dw2NlND9BFbjS+ZKKk9GtynKaWjLTwC7yScJuJDh/LHzPxWU6hha2XQVdNvYgXRiGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZe1smxV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A564F60A262B;
	Thu, 10 Dec 2026 11:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZe1smxV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903824;
	b=gYtpn9dggOiGQyVu2fteAYjh7dzeBfjI1A3mnrqg7HZBLB/ri05XGpv3bLow24uwzLjK
	 uBgSleeOOSMHtdX4USS+gYfqWygFDoWBKjHAX1fEGwUsUTG0kd+Jfko3Y7kog/CignzBS
	 80YB40MH891jFagDUb2hVJiZwUaJKFaAInAaz7gFQTHRhs4fWM6QZMg8Fmmdi6UFOi7VT
	 7t1ZIIK5DLV/OAuOQrruHpnv6ZDEXLUxRFKJ+IXh9usbBZFheMiAiC/w/IXmRQEDpQqAf
	 9L2Fd5CrzNUFsuWnRYwpNW/OxotKB+xCFObOd8C5DlEZGxWaCUbX+DOPrll0pu90wmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903824;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R00K3Dhd+C2BoL6QWV4mNAFS0zEf51TNdDa8/hwpuu8=;
	b=PhSNe3gkw+L9M9LVcMzUmEyqTJWojoPdLG+c7f2lUSEfYmdj9lrgxo1E84HtOxLkfEeA
	 UBbJu73LM+/rqW96r+iV41EfQ0NuyELflDabTLJeUh2Djd9I9+1ihZw2LQVD8qzqO2gPm
	 O9O8A3eNgPPMUgcOtKh/1MkQJNXkmVaM+pkBCJOrqjeLcChTmhCwXjPSmNNoVZv9DiP0z
	 X8/igc9Tn/lEY47vn9tY/QbY7RrmHmayws2SMSSQ9dvbIIo/bf4vD8FnbGRhmAolULy9R
	 ELimBOIk0gfbwzAcVKGNfmQdaYes9FDRDAhJcKUVtulTac7pqrYGPS8Q5/u8VznFwZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3B321F00AC6;
	Thu, 10 Dec 2026 11:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903824;
	bh=R00K3Dhd+C2BoL6QWV4mNAFS0zEf51TNdDa8/hwpuu8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cZe1smxVyqHamzyvRWYN9Y1T5CvMmmg+l1V4SgR3kELZHMj1L8wKEL7/BUG6gswsc
	 ILOa9j7MZKkhaK9wkmJ5l5Fpktp0Mv7if0973+i7MMZZVKlSAWy9vEycIklUXSXR0M
	 ccY2memjCIpjXgmgQpEml1STsHWCBiiHt/tao5nNJRaW0PntBbx4b1cj5dxozIk5d8
	 5lK2gD/yA/aeXyhFY0eb6wiaIEmEIk84iYouaKZbp73ovxw2Oaz0s9z9TPkAkBVMbu
	 lcE31JTKXtkcIc5qtF9rkaEx8XvETV3A89L0ugBMpY/8BsnEPdRj8+dpzSGf19V5gK
	 j5BI1jmOccYVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1D1D51FE8;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Thu, 10 Dec 2026 13:56:51 +0200
Subject: [PATCH v2 7/7] arm64: dts: s32n79: route the NETC IEP18 MSIs to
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
Message-Id: <20261210-b4-s32n79-mru-msi-v2-7-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903817; l=1257;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=rdgaJLWY7C69R64dY8McfV+wLHNHdDHKHVmBRs3BrjY=;
 b=4cnjSiAfCSHjCa8HOQWM2g8aCPeW2xeeJAFVmG3oS5UVj23c1y+RmaD0JIenhpUvlQAyPnaXw
 mKWWEl3tqAmCoMq9p+77HVvBhBrJWAXCeG6ATwnK3mgcF87tPrQH3St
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
index 7d36c19d1f0e..d7f869d4cc17 100644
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


