Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335520;
	b=WbjuhD1bchpQ6jhkIB1aPEVrKYmEPrgFM2jsOMROFFuj0D63H68MAclcPVxbPG6bJlC+
	 7vkRdojO5zhFdpuV7ydoQKUlqH1xaaB8nZXlHc8Iubrn7x6v9Sa2t7KD6y4IpnECYm+Ws
	 xTDommDDhGebGgF6a7CYLGeS4/VrQfbJTvFnGVKt1pcbr+p9C3UKACXcZaVfVdtXXvSpJ
	 F4T+vBvFiw6iW1QivnJUnN92t2ch03nC03EFFxJcrVWCXrWUbDOA1rGzs3S+dMBunYNyC
	 a/1RzRURdj7f3ztNAgD3DZs3gbo5Rboa4zRwe6CMpQ1srSfkk8Q2UbMsu94JF/TDyiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335520;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZMvOaQ1hVPYek8uCKP+dTxL4Y6Ekbr01cKJwWo4e0s0=;
	b=Lh4az78IyFjs2eD+72wezNe6sOHz5vCvx6xRo3ghBC7mun0GL8SivC4/wdssVrFaGINm
	 jIjoajxQiRxpeoBRr3tPr66jhReEgyBxtYHw1w3MDrKvyhoN72d82XJyiYYnAqU+z5Not
	 i92x4l6paWSzCgsdYoh58PVYZqJWmCr2J5BNmNeSe7ZbWsNqPfYzKBqsZYIc6QFqwpEkD
	 dvaN/aafvPiP2yquz7NVQXebYY94xVhFGOyqTiuxjS0kPv104lF4cZ1kklioP80aOOB9X
	 jFwqLA34vTEWsIYsnOksf7ud1OJlzKF++abOijzjR2IAJnFGa49g7L+K0OzdT47xRVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIVe0SoF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB25606A322;
	Tue, 15 Dec 2026 11:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIVe0SoF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797335520;
	b=jq+KhJcGWlbhOgOQ4NTnZgJ0N7Ilz+eZ0eaFIKO8xUZSA5MGzQ5U5Mi6ImfFBAJLU88Y
	 D0IBODSTGbFUV/g75UyM3trlb3KmnSABJsExVJTTngVubgO/hhGVIMt1AaS26tpdVSfWO
	 ffiQUP/qM4p/MffiadsrOV3z119mas76+bFumNc/RbxApH+XmsJ6kgMAAjssPWEsntAgF
	 vEyxIezbuK+FNI0J6hu0DAv+vuueBb6WEzZYNnc0ICaCvA8QfkpXvf3eWXTcaV0vQbGIY
	 jucXySoSHdMF12+p6Y+uTTOnG4hdsLKhETg6egCULOmqkhaXt7MvNgsdCiH+Hv5plMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797335520;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZMvOaQ1hVPYek8uCKP+dTxL4Y6Ekbr01cKJwWo4e0s0=;
	b=mAad+W8/o0fIprYLw23PVGWkcK/41kaMGP0f0CGxKzcJRAob0E/PgCkNl+LTlyb/KJB+
	 v8IaKmjyKsQxjtybV+j17TInxW3X5OBl1BRxsGgNR9shTumwo9uX36eJD0X6sDonIsXXW
	 YyAkTJnqvWTG8Q1Iwv/buzCJGwAQuF0W7SWR81hFYmPCQ6irJdbDQHCxdlm67MNo6tg5p
	 zZFHGqs5yEH+D2523wtWrAk2qFyalw1OKMLUi4D94eRTBA5dO+w1QHvbGi3GlRaDQYOco
	 KdaaY8fm+8bI3w1N2alosFkK0EpL2kztNkjGkouAW+rpW0gwKebHsSckUk8IxXaB0pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 423021F0156E;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335519;
	bh=ZMvOaQ1hVPYek8uCKP+dTxL4Y6Ekbr01cKJwWo4e0s0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XIVe0SoFAqCbBg4qGfcS4kB7fKMXGp5Sx9stjQDknLCbzHcftqHgxZH050e+Slzpn
	 i+wzBQ9/kt0GKZ3dNSg6Qi8/v3BMlYKQDG6dFNbWimmtTb7I0NCKOnB6eR9x+h87lI
	 Vc7jm9A7Zl8VzzlLh2CtZtMtfAkVfv5HAftyf41vmLZaeqTKjhRswaLVdgAYsAAppG
	 PfB9vF6aUgDMkt82pC8Odvi/5YI4lMBvAFWp1eXtqOqj5TFAqIfzQlZWsn7XyeE5cp
	 6sG7Zhv+qAe8GkGpRZcJB+9E/1sLIdAz3Wa0nqwJm6PSlsuL4aS+4Rl3EREYMqhHOn
	 euqsgSII1nVlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6EFA540F0;
	Tue, 15 Dec 2026 11:51:58 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Tue, 15 Dec 2026 13:51:41 +0200
Subject: [PATCH v3 2/7] dt-bindings: interrupt-controller: Add NXP S32N79
 MRU MSI controller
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
Message-Id: <20261215-b4-s32n79-mru-msi-v3-2-6a6aa759cdff@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797335516; l=4452;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=i50mt73L3krUE8o+3x0gTbxg+OzImqcnX/4Yb5M0jJg=;
 b=MhdOl5LhhmL18cj3eUReY22DSlYhs9P/8DdySEzSbEIwJFYWmmOAcO/5PY2rPtH22azaMJ8uY
 lFzwAWJ7nTMDBqM6GpONnLEWymswZtSm8G8qaYB+kjzkIAu343Vcwtf
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Add the binding for the Message Receive Unit (MRU) MSI controller found on
the NXP S32N79 SoC.

On S32N79, a hardware erratum prevents the MSI writes of the integrated
NETC endpoints from being translated by the GIC ITS. The MSIs of these
endpoints are therefore targeted at the mailboxes of MRU instances, and
the MRUs raise GIC SPIs on their behalf.

The node holds the MRU instances used for this, one child node per
instance. A child uses the nxp,s32n79-mru compatible with its own
register space, interrupt and clock, and the parent node defines its use
as an MSI frame. The children are not mailbox controllers, so they
must not have the #mbox-cells property.

All the frames form one MSI controller. The vectors of a PCI function
come from a single MSI parent domain, and that domain has to span all the
instances so that consecutive vectors land on different SPIs.

The MSI specifier is empty, because the MRU does not use the requester ID
of the device, so #msi-cells is required and must be 0.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 .../interrupt-controller/nxp,s32n79-mru-msi.yaml   | 103 +++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
new file mode 100644
index 000000000000..7c0c8c4c3388
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
@@ -0,0 +1,103 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/nxp,s32n79-mru-msi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP S32N79 Message Receive Unit (MRU) MSI controller
+
+maintainers:
+  - Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
+
+description: |
+  A set of Message Receive Unit (MRU) instances used as one MSI controller.
+  PCIe endpoints target the mailboxes of the instances with their MSI and
+  MSI-X writes. The S32N79 integrated NETC endpoints need it, because a
+  hardware erratum keeps their MSI writes from being translated by the GIC
+  ITS.
+
+  Each child node is an MRU instance used as an MSI frame. All the frames
+  form one MSI controller, so that the vectors of one PCI function can be
+  spread over the instances and therefore over different interrupts.
+
+allOf:
+  - $ref: /schemas/interrupt-controller/msi-controller.yaml#
+
+properties:
+  compatible:
+    const: nxp,s32n79-mru-msi
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  msi-controller: true
+
+  "#msi-cells":
+    const: 0
+
+patternProperties:
+  "^mailbox@[0-9a-f]+$":
+    type: object
+    description:
+      An MRU instance used as an MSI frame. The first mailbox of each
+      channel is an MSI vector.
+    $ref: /schemas/mailbox/nxp,s32n79-mru.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      "#mbox-cells": false
+
+    required:
+      - interrupts
+
+required:
+  - compatible
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+  - msi-controller
+  - "#msi-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    msi-controller@40a40000 {
+        compatible = "nxp,s32n79-mru-msi";
+        ranges = <0x0 0x40a40000 0x1100000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        msi-controller;
+        #msi-cells = <0>;
+
+        mailbox@0 {
+            compatible = "nxp,s32n79-mru";
+            reg = <0x0 0x40000>;
+            clocks = <&clks 0x10a>;
+            clock-names = "ipg";
+            interrupts = <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>;
+        };
+
+        mailbox@40000 {
+            compatible = "nxp,s32n79-mru";
+            reg = <0x40000 0x40000>;
+            clocks = <&clks 0x10a>;
+            clock-names = "ipg";
+            interrupts = <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>;
+        };
+
+        mailbox@1000000 {
+            compatible = "nxp,s32n79-mru";
+            reg = <0x1000000 0x40000>;
+            clocks = <&clks 0x12e>;
+            clock-names = "ipg";
+            interrupts = <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>;
+        };
+    };

-- 
2.43.0


