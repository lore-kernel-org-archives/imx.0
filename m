Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420857;
	b=DBslxI1e4De9PwOQZm3SzfPWIehnm658kKKejokTy73GF6bMNOYBdd3LeAW9NdLqXjhw
	 0i4O73y3530q5tkV0YC4sZJpn0AQ1JhxsyRvPJo0+xORH+Tj+CKYVESuPrxpOU37jAsJ+
	 hB9IgihgzwD29cXgYWmDdOLq6c8XEgjr3KnLWMU3ysbsiB8/KfOg+JOA2IlXR2VygUQFN
	 4nUg9KGI4ajr9PNOSIHfANqnxyC5buHNBOC0OQMlmoZVclo8wFThDH2AIwc6OfUSP8L5N
	 r62vPC1AFww+xer5c5tEsmtuQjDhDWnKNVStsW6Bw/92afjdGbmoqgEGtPpQrPTmQ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420857;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Zz/a9Sjg46t4bwC71T5AUscWepW5rrNL+E8PeLUekUk=;
	b=2+X7FxCKYJgw8/ty3mJY3Bd0k5I4e5kBfZh66UAzayuJfSe4U8LX5T0zrPfdreV51nGI
	 v7bVjqyuQVN6tRViosHXHpVp/KHZAjwhST11L9POve3H1p0lPSmP/2InsWNuOMRANZqNG
	 kfa8Pl6RQVfXLsxayTn5CxFhjc+2goI7f26oJaXtDERqFZ6xiMclqXMa3GIssd4bNEaMB
	 3I9NcGE/qkB9c2KlFEm82LkH2DGBiHkITDIUGWUoXHW5ctjoe6TCWDGy9Ps4gYU8vR+U9
	 qvhnueGUBddeeiEvIlb1gZkmW2rRUiIscUXMtS7iBF36j0TG9jjGj9aEufJ6DAzNNpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=V3SRX73Q;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E9A606A330
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 21:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E9A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=V3SRX73Q
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xZb7o-00000004Dk1-1q9z
	for imx@lists.linux.dev;
	Fri, 04 Dec 2026 22:47:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Zz/a9Sjg46t4bwC71T5AUscWepW5rrNL+E8PeLUekUk=; t=1796420848; x=1797630448; 
	b=V3SRX73Qp8q7YKxPLsoW9775RdN/EmLe5UkNZB8basKx4WwG7e+5SLyyPqLBhukcOJ8PADRJtZP
	9N5f7OsTPcgvZh/NBukoZyDpwTbGpRTodLRD/vnCdTpH9vlDG/hJJpExMJv+vXqDHIBVIDaVyjTk4
	jCSiqYMuN/iTsn3IFA/0peycg4v4By2BeFj1pTOZZHJYfOiUA+7gaI0Mb5g+Ewdhws0Da4l+OgGxP
	hFKnEhjv46AOcUEc5uoxF1TNdQtxrIGmAfIbZTbwyRs0d2CLAyBaqxF/0ne55sELhfhOCQcRk1QeB
	Qw2ZIa4m8XkNN8+rGZD0r5Gbj1Ep3F0phaZw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 04 Dec 2026 22:44:06 +0100
Subject: [PATCH v3 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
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
Message-Id: <20261204-bl-aw99703-upstr-v3-1-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
In-Reply-To: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2872; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=QveGzfjvIOxl2gg3Kb+HilqU1Q7iDkHJ+vwRR4PDvog=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEzSNfF6p92M/Zx6Mq9xTr+9vE/xm93RpLCEee
 WvhiOtl2yaJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxM0jQAKCRCEYUX6QCjc
 8UWVD/9FGQw/JpnarPI9kJzhWwJTu+6tZ8/+UIyUHSXiK6wInn4uY1x438tsdw9n3628FffpHsy
 P7Y7rTAH8ZB+UpcmMuFRXo4Fy9Pb00dvqJfWsIZLVRX3XKbfAcFAB4BHGkMOGUE+JtO6MfJ+FMB
 2DDzxu/WbbvgC/K6ufITuvjrcBmyIMrASTgvGy6Yf+asLBtXN+h67s+EdGctD1hAUdemwSJ4q8J
 Eb82P/9CNF1O3u+d7FcrZBxbEVsHmmEJFMrFNGC9nJmJOvmc+vl7g5PMXR8CHNuKI7J+5vNhD6/
 2f+OKGY8asZz5BUJ31uofsXLxhih5eSj/teUDaTgMluyK3ZNMNZwZVjG4OQsay97cXEh2JDf8Kx
 sWMRNdFTkbPSvF74ELXifwI73zkdodgIcPEJ8CMY9YCDVZbAl+1nyWquaIqroPvzwRE7gsCpLHi
 667q/O932pkG/6oIaQ4NOoyp4g2YBxRDMMxeQFO+wxy6VTTIURciYF5RSNdmh9YJKWSuD6Cw+0u
 0cVLHzVueQ4xCbd4phRrFhM+8bwVaZAXvrrHpskAV7sXu3avXpTWlbLn2kJhuQglBkQLQllEQyY
 rOpwE10OAGa4LtjLsHHWPdCgH+TNxgDbxY/0aYWzXwP8yKYq2EPcTWKZfMFJgpoQUPZNBdBjHKU
 KWfnq1EOvA6OuUg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Add Awinic AW99703 backlight binding documentation.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/leds/backlight/awinic,aw99703.yaml    | 94 ++++++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 0000000000000..ae2820f7c6040
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,94 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Awinic AW99703 3-channel WLED Backlight Driver
+
+maintainers:
+  - Andreas Kemnade <andreas@kemnade.info>
+
+properties:
+  compatible:
+    const: awinic,aw99703
+
+  reg:
+    maxItems: 1
+
+  label:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO to use to enable/disable the backlight (HWEN pin).
+    maxItems: 1
+
+  vin-supply: true
+
+  awinic,ovp-microvolt:
+    description: Overvoltage protection
+    enum: [ 17500000, 24000000, 31000000, 38000000, 41500000 ]
+    default: 38000000
+
+  awinic,ocp-microamp:
+    description: Overcurrent protection
+    enum: [ 900000, 1800000, 2700000, 3400000 ]
+    default: 2700000
+
+  awinic,inductor-nanohenry:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Inductor used in nH
+    enum: [ 4700, 10000 ]
+    default: 4700
+
+  awinic,iled-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 4800
+    maximum: 29600
+    multipleOf: 800
+    default: 20000
+
+  awinic,channel-mask:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Mask of channels to use
+    minimum: 0
+    maximum: 7
+    default: 7
+
+  awinic,map-type:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Map type 0 = exponential, 1 = linear
+    enum: [ 0, 1 ]
+    default: 0
+
+required:
+  - compatible
+  - reg
+  - vin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        backlight@36 {
+            compatible = "awinic,aw99703";
+            reg = <0x36>;
+            enable-gpios = <&gpio1 15 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vin>;
+            label = "backlight_cold";
+            awinic,map-type = <1>;
+            awinic,ocp-microamp = <1800000>;
+            awinic,ovp-microvolt = <31000000>;
+
+            awinic,iled-max-microamp = <20000>;
+            awinic,channel-mask = <5>;
+        };
+    };
+
+...

-- 
2.47.3

