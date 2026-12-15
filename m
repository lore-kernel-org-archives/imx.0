Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335522;
	b=eQUfdzUW79IWfWixxBrvKtgJLTOV6tmlXRgYyewMGphrZX+OH7OAJJsWgg0SpRhobJJi
	 d+BbKs44VmL/VbcLAnh/sEbsk2LBf1fuX2kTBcYN5b5zMSplde3AN6qr8A/8EjsH5tbhb
	 i/2oCydR25NSW5fyAYo4SYgWJcWO3xoZAeZYPftD5FCFFmrYdl19eNfPyuGrJvCqk8DFK
	 348/A0lqBxCkLHx3H0fseIx8lfYCKR0jOr/n9crFEpy9Q9+w5YbBTb/3GmH/0lHtPvFnX
	 eTghSeR9ZvvMcMcO6k7+xfEtBf8v/Bw+HcHB0vF0ZGbN/0s+/sLgz9aTm/1RXCIM4ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335522;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EMxUaDf5UK+sIqH5aNfuQWR3/iOQutL13Sn388KGTbM=;
	b=NTunjqhTLvoJJRDBq46nCIPHsT6qwgcjMSg+9n92yGE5t2xEkshMq0yLf0uQkZlYZYgY
	 USRWUtFCLptNSQW1dF+bK7R2i5Ucy1G8bkhRgXNF8KFOkMM5PJXbnis6+Nujy+AWl208G
	 /n3qv1LuouNN6Tvbmrb8UOumPTlPDkfYMM6rAOBcmoa24gyBrbb4X1XsukBCN2AbNquP7
	 qibulzjFzZ89bfdI9vcQcRzhsUsj92RoIrHkC+v1Evd3u4dHSqdwLf753m2kYSi+p1iPo
	 NzPwUgA52q8CPG7Cn6duMaKx67AZ7zxIq6W/yEWKOgtXf2of8RU5WsLwASUoySafwsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUidLDJb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC843606A33A;
	Tue, 15 Dec 2026 11:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUidLDJb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797335521;
	b=ojGnuP0+DKCeeBo60MiekUra1Q0xTEmcqAOuKnSAHP9kRL8dwUfpNmAIXl+ppZyf8Ipo
	 ZIbJQeDz79sTjEA+JlJJjKu6Z4e1LqfbIeLfP9KG+4ievBarKGz7LzAud//KmlO5bpzcO
	 KUhkCYy6BfmOJAYhch4+t1goZOoTCdxZbOpx6jt3hG959fyxPDwnVg5tx347TO1yeJt92
	 dEnZ3pQvezB3FBLZr9FF23Pjhr5lFbdiV+AdBqSSdrUcLQLbkQn/3jLNhkso6K10En+sS
	 NG4PTtNdwMbXonjNbYKfdQ3t0wYP1lTVlFs4Hl5CeBx5X3e6ON99IJA491uFzhnQYKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797335521;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EMxUaDf5UK+sIqH5aNfuQWR3/iOQutL13Sn388KGTbM=;
	b=xbG6MN83V2bEtIqX7eGxS7WD9T3sXp078/Su7jlxK8DR4oeT5I+S/Yj4FJeC1JEgGPSt
	 TEhfJ+nwScIXpys6nxjlljnBYteTC9CeP78cb8df+sDpkxyyk3E/CWaMiuo7zqOyJYwgo
	 dgCRllPdD2ZzRvjAA8nIhozur1kBiaF7xZE71gDC8ArWWailclno4eyylPN7qR83iuxcC
	 AR6Z8nAGYjeXXxutbunPTH3cwAaeVYVXXH/M6VMS5uo9CHv2odlG3CxCZUIVvq7NBGUvz
	 vTX+vUrEQVX8Cr90Z41q7Se6wYTxX0A1om32qxBLqtSAguoNREqwhdoPxX/Opoq1z6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 102821F01564;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335521;
	bh=EMxUaDf5UK+sIqH5aNfuQWR3/iOQutL13Sn388KGTbM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LUidLDJb4fR4CGxgA08wS/jnikBdWWQJcEFg7om6+0w+QRnMS+sTMpKfuBNTqN4Bk
	 nsn5+ZRpazRZ3490fzhvVsy9nxijligoNYYE1IjJvjEsMPd1LGu+eqPXvXZvMXY+lz
	 hYa91wl7On8K7XxDxmXVLiNu7vm7514YbtUiispdL9ImFQNXjizvzFjVAyb/Vpr2MZ
	 iFfRyzh00bT5G1nfSSd9sha2gbukp/vGTwlEFtQIsRMgDCG07vzQfenojCfPl9suKS
	 0Hmuk56FZ/bSQYf8WoT4pAwOKe8O1ffIQWZHVJMA7Yjmhhj0rz+fNO6bg9VeQqLLC2
	 l0hpaKUkyUaxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96D46540D3;
	Tue, 15 Dec 2026 11:51:58 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Tue, 15 Dec 2026 13:51:40 +0200
Subject: [PATCH v3 1/7] dt-bindings: mailbox: Add NXP S32N79 MRU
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
Message-Id: <20261215-b4-s32n79-mru-msi-v3-1-6a6aa759cdff@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797335516; l=3204;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=F0g4DontNODzsKzAgqJLRd24zDj0pHI9kmnabB9sakQ=;
 b=7OUKrcPdAPKzVR6LdP+dGpH76p73PFdeuBwcZlY2f3xNzKNpruQlgyw6rqvdc/rrvxpanUTfE
 w0yMMLoyclcDmDqeQHvDIzemIC+Ev46dCWYjavY0KzCkrojbTCGeCqI
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add the binding for the Message Receive Unit (MRU) of the NXP S32N79 SoC.

An MRU instance has three channels with six mailboxes each. Other bus
masters write messages to the mailboxes, and a write to an enabled
mailbox raises the interrupt of the channel. The interrupt lines of an
instance are ORed into one interrupt.

An instance is used either as a mailbox controller, which needs the
property #mbox-cells, or as an MSI frame under the MRU MSI controller
node. The interrupt is optional, because an instance that is only written
to does not raise it. The register interface clock is required in every
node.

Co-developed-by: Georgiana Ortila <georgiana.ortila@nxp.com>
Signed-off-by: Georgiana Ortila <georgiana.ortila@nxp.com>
Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 .../bindings/mailbox/nxp,s32n79-mru.yaml           | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
new file mode 100644
index 000000000000..a095a8853be0
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/nxp,s32n79-mru.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP S32N79 Message Receive Unit (MRU)
+
+maintainers:
+  - Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
+
+description: |
+  The Message Receive Unit (MRU) receives messages that other bus masters
+  write to its mailboxes. An MRU instance has three channels with six
+  mailboxes each. A write to an enabled mailbox sets its status bit and
+  raises the interrupt of the channel. The interrupt lines of an instance
+  are ORed into one interrupt.
+
+  The register space starts with a 64 KiB page that holds the channel
+  controls, followed by one 64 KiB page per channel with the mailboxes of
+  that channel.
+
+  An MRU instance is used either as a mailbox controller or, as a child of
+  an nxp,s32n79-mru-msi node, as an MSI frame.
+
+properties:
+  compatible:
+    const: nxp,s32n79-mru
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-names:
+    const: ipg
+
+  interrupts:
+    maxItems: 1
+
+  "#mbox-cells":
+    const: 3
+    description: |
+      Present when the MRU is used as a mailbox controller.
+        - cell 0: channel (0-2)
+        - cell 1: mailbox within the channel (0-5)
+        - cell 2: direction, 0 to write to the mailbox, 1 to receive the
+          messages written to it
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mailbox@40b40000 {
+        compatible = "nxp,s32n79-mru";
+        reg = <0x40b40000 0x40000>;
+        clocks = <&clks 0x10a>;
+        clock-names = "ipg";
+        interrupts = <GIC_SPI 709 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <3>;
+    };

-- 
2.43.0


