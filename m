Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796389060;
	b=jxhmszsp3NGFUSYNPVkyOOk2nuHocnHuvEcQwopBHuvHNrW38T0572xQwZhHbKupwnl+
	 S8JA6mqF31H21o+CF4uUodRwczIbwNQ3mvm/TJs11Qegz41RNEDswNzyNs9CdNGpxgAcJ
	 R9CpJschSiyh7bjTMTMJLhRvk2rBvFKrfL/umbVXjC89nFJT3a+R43DGcZl+V8R7ppR56
	 EH7z42AzO0uTFa3lJKf1hpi8moy1Km8aJAeo9MC6PXgiYcR7Mcz5DIsmnQlTm9aDEz7J0
	 tcxVm2ZTSOV2BlSU5bwMidlzh2Voi2Ad45g/ujvenO9+tA6BoyvNHohdef2bvzflhWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389060;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/RgFbJqtCMzGcOSACcbHUw43npNHPV+DY5M+HEndPZA=;
	b=CaJL1QNgg34m8J49KB19iiWAFTfTEfxToe+t0ZVn8BaemQmN6mjKrlSL6OSI/UVrmPjw
	 IWqLJfl+n9xj6bIOWHnT/uO6hk7/iI9c2TcUv2lvRcbsvoGnlkKKIFm0OimiUhvs6Li0t
	 J9JxMos0NWkIICwv3c3wMIINYtEcyfacbd/CYRP1reOAAS8r99PBUT8Hk9z3kRKwaYQsu
	 319vv6ZpNzW7BwTS8DaE3kodpr+EtMTNCc4kg5381/o35RDNUkpMtaIOBfdAr/M/q9Z8o
	 TdpwfHe5PmPT77KhW3PGEkoGEw2CLfD/LW6cYHsU+UgCAgRjyiQCakXKNhzP3Z+I8eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdsnaMZd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B449A606A32F;
	Fri,  4 Dec 2026 12:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdsnaMZd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796389060;
	b=b0u4GSpZyeYFLBoe62fYnHlv99DinqlbdI/uegD73DRytKZBv6DgKPp4JAUd/8RUOpdX
	 J3utZs4LWSo0iJnm3v76EzOX10ZfHERcSHcnKjQcBMy4xzQJvC6Uk0kOaULe7o4m3N8U2
	 yXvPSTKxd4EL11E6KkdoIxDexwaGsFvqhi5tOeWEeDhUrsg0f6Y1IzXu/zlHTFcXKnZx6
	 xuiUI1p3pbTnpa7MMYJS3RJmBqBDy5ARl0XYMzZyj+A2IHrhrbjDMlnVvBSxvYGgIjIP1
	 EfTl6gjygoGkbPkdJIn5g7yzY6R0QKLJMG/GqgOEVWicsGtGy/taJvba08RTgOSGiAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389060;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/RgFbJqtCMzGcOSACcbHUw43npNHPV+DY5M+HEndPZA=;
	b=D1PoGmlJ15vMTdAlZ2dEh4hdmIBSXxDT6tfCtZUZr1eIDJ8isXCnyQGdAN2ASPKEgBrj
	 2q8ntkS1XhPa+GUD/olEwVWWuiNpqBbXnK1ld9/ATflPXK0hxBMZTSmYk5aCb7OJ5rMkJ
	 kFwnHFUbNSmxIvORwp3Y5aOrOU374TQkCdiRnqGw8JXdpGQS91Chb7upmvXeEQ93fvD+q
	 1uhSXwTOkL51YhsV0WRZJqmaLUDmm/A+A3+ynNjut3T+BRIdtsWmksj7CsdlGVLJc8Tx8
	 fvnzGN5HjkEiewSYZR45ETNj4v+R22Xt87t+IWDzQ+AoxK+TY4ummSZVP+V+KHu3WlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 921CD1F000CE;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389060;
	bh=/RgFbJqtCMzGcOSACcbHUw43npNHPV+DY5M+HEndPZA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kdsnaMZdrhwZe+0SH0Nfm2eMgLQefgiNT05dC3C/Un6UXxAOKjQmyTvAmiPuQYGdp
	 oVnKYz3YbbBXiiV3wVanj5Bt91cwwq7GN9sa46C8BbnckZasVQawBh8s+8zKVGXh8X
	 QYJILp9ViyolYu4yejfQrp3w6WxoRB7PeNuEbT3+su1JZ1raw8OwOOFr8mu/36g4KV
	 qyP0xYG3+275WL0TpdEH4aCtllRCy5DiPgf1fP6/bTzAcRcpBXYDkmWw4yPLvpFFHd
	 Kl0+XnrRAb7zXlZ4xHRmyAY2Y2cNrNW+tF6W3jC10St9tT35mn3HIhlKdl1STwint9
	 Ay7u60ik8cDeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 21D5C4DAD7;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Fri, 04 Dec 2026 14:56:48 +0200
Subject: [PATCH 3/6] MAINTAINERS: Add entry for NXP S32N79 MRU MSI
 controller driver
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
Message-Id: <20261204-b4-s32n79-mru-msi-v1-3-e66f9b0dfa79@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796389049; l=988;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=ysf/E5Rewp3q+zPJ5qlmvr+yMHQG5WnF2t70LhIMH4k=;
 b=Cs3TCIBzs8eO+EwrDl+m5cixyFTDAT34jUwjTY+oJ3tDF2RWxJ9kPsPpn8Vmd6f9S03Wdzd+z
 CuljHLVygGtA33g1olCZLYvdk4BlvnC3VqKro6KtkHZS70SkOib8AIA
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add a MAINTAINERS entry for the NXP S32N79 MRU MSI controller driver and
its devicetree binding.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36b6d..460891cd8e4e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20397,6 +20397,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
 F:	drivers/extcon/extcon-ptn5150.c
 
+NXP S32N79 MRU MSI CONTROLLER DRIVER
+M:	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
+R:	NXP S32 Linux Team <s32@nxp.com>
+L:	imx@lists.linux.dev
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
+F:	drivers/irqchip/irq-mru-msi.c
+
 NXP SGTL5000 DRIVER
 M:	Fabio Estevam <festevam@gmail.com>
 L:	linux-sound@vger.kernel.org

-- 
2.43.0


