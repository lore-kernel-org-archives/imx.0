Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918413;
	b=mEdIZPh2bT+FAKFZz5tbj6ixSRVCuDs4YKnS6IBryGeAwT8RPGUzUahaNmtmmRKKaOB+
	 Zs4fGqNQgZC8msvhHuVbU/1eLE+MHw0LpUQrZbfhxgW4Yczi0wnt/0qt9VeftMIYeI32O
	 mOVF1o4s5uwDZSgRVHShVPe+5Z53poT3qSTJ0P48/wmFeEVwOvl9IICnsPV1Brgwg9tzT
	 MEfbSaNkjgX3mtZVg+hlpDF7C7FTZder/C1CHLbncw6oi5i6NligsI6EIRFAPqoHY9JoK
	 jWHHJnoTodtoIAFyAzGjTp/uWuL9mgfyLWzpiBj5qjcmNnADENG9ZQ/koDqkAQBkA2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
	b=2NT7hhCB/OUud17UG+Bc0kArwiL6UMOz/gykytTknKrRcTXuLuKpFj8nWjQBj7XsCk5y
	 hpJe7aXN8r4Mo5VqID/KNeKGb/0krXFY7sPY2G2gr/a52mMP3c0yjoXAeegLGzuB+wp5I
	 4lFpTm4lRYBpJiw8YjEv0/b4sIXu6db+wyWeTY1BBfURLow/INKKYZ4VKGMZDljI0ykZE
	 No2hry1h2kKPVcF2C+pSu2ehf54C9liMuAygUqzZWDaMGyOKKuW0KPFtStYD4gcnyM+c+
	 xVhmpY97axAAmLJ67pCbYBOfHJAL88OdHQPS7/N6ebZZEnWgU+e73Olc+o5CLRb8hnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYSAkaYj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A076606A68C
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 16:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A076606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYSAkaYj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so7256815e9.1
        for <imx@lists.linux.dev>; Thu, 10 Dec 2026 08:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918412; x=1797523212; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
        b=iYSAkaYjOe+1FATwiJclvTjuRENBLQduspzQXBSNHoXLbJDvjuttydm8AtL3C99Heu
         NQF+Xw/r0jYz7Qv+Q3ovy/JMFmymgXrMSsPZXd7x8mT9v6QGd96prlshsybBRlRxUObK
         /HYsjCbEodL0xC45oMwkC6DFDIG1wnIRekV8FJOsiZCu7qA01SjIWFqo5sFrK1/1Aoed
         kcZSh13l95OY/QirzUakSyH4kTerS/k8U+t9l2gK4vi7MzoZAI0U7y5LQa7EQM2gBV/e
         wDEQdfKWgrmtCZdCkqOxp+UtHc5Iwjibuz7uFXRiN5s1aTH3upo8LI9QGkZSltddfzlt
         HS2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918412; x=1797523212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
        b=T4MwubZHlXm2HwTiBiOOFjoUP2lWMFcLrVG8IuMTCjviXE4yQHZg0evIIIqbtE9gKj
         gg+MP9u6GjgfKE2ALkiKG5CEgOZaYj6x0AhkvkOG0x/8AZZ6qC/RI1MOm2CaI9v206Wp
         hjI+P+ehM1ij/Spvkdf+hrPylQrBkRoDkn+6+3xj/SPXkteSYaBEB1hqSBQEoGkub7sB
         g/3BmepCNoanJnhntPDyzOT5tvLE39YG/q6ZYn3Mesc2orestmbP97D0hlaw+4UvemjX
         CMAFhinA+MU7f5keEWMcZ0Cjxff6ILoCeYnffumF9O/O99808QMZu1RaH4to1+MgXpdJ
         YSjw==
X-Forwarded-Encrypted: i=1; AL+hErHZd5x1nocLz9PGQeoKVcg+gf6DoXSXensunUeIOrS4Ttmp1djn3BksTOOvgESAjXkzlUo=@lists.linux.dev
X-Gm-Message-State: APuU4Z9DgMJ1xTmRv/joxSCFyI4VCVh337iPkTnpfE5d+7eIw/WPj/l2
	vpm62/AqNpF/97GeRjMZOQ9CVJlSWid9RQ080wC5sO812SQ8jnvOBjk3
X-Gm-Gg: AZFdTZcd14Z1wQO2SaeCl0qyvoKWWpKiVooW5JiGSK2zw92hRnCOeGmT0tZ9FSRUuXL
	kMf8+E7PinNj8QWZLX6+0vGEA27ZDWBZJULI0TugD9PFZ9frN5QWOeDwDb7HwAE0WfWsyQeJDBx
	0HR21hy+Mtl/J++iu07J8QdV0rHjeqH4DIevcRl0Aqr4V0covxQDeUsMneV8mDb5XSdZW7tNQnb
	2JiioSdCwq+e4/MWiVD5ZZG3Lvgyx+BCl0IWCiOV3gqrg9B+Pg26bo668QsS2vIE78Kv0aYV8fu
	GkGVID8gA8BYd5Y+bumYV72hGG9Iy0Z2/UKffhhGrigTVZMBXnMEIxyRXchuqaGNBg20u5Iq5ln
	+HdAbaXLqFId/25Gtwo5vlRW7j4Gy8GxO7zZQXxWcPCbhkZrz82twj+TYv+Q4g+EM5Btbja3BAJ
	/S5hSxWRNtSlFdJpZ/jhQ2HOeJjzH/bwjZkZiKctzQ9cIVtLEnmtty//P9WDuZe0Mcdfpd+gKCt
	hiBAyJxX2C5MVLahM1A72BRVfma4AVPYjySColrqxQLkMf07t4xo9aDL3nF6rhCSEpIuF/oRhhN
	HhLhUOFcp3Imwv1Wx+wezHzGtAQhpg5zgA0dd9qO1i6JUoLzyixpZo++NXnbnGgyy32uHSyCuaJ
	nreVCOUgc9hb/rav9v2q8JPu73Z+zKYLuoOP+T5ZxQLuLOoMokv4=
X-Received: by 2002:a05:600c:37c9:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bc0ed447eamr113807525e9.28.1796918411503;
        Thu, 10 Dec 2026 08:00:11 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:11 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Thu, 10 Dec 2026 17:00:00 +0100
Subject: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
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
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Toradex boards route the sideband signals of their 24-pin camera
connectors to different GPIO controllers. Camera overlays which name
those controllers directly must therefore be duplicated for each host
board.

Describe reset, power-down, detection and power-control as
connector-local GPIO functions. This lets an accessory overlay remain
independent of the host wiring. MIPI CSI-2, I2C, clocks and supplies
remain described separately because the GPIO nexus does not abstract
them.

Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 .../connector/toradex,camera-connector.yaml        | 81 ++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
new file mode 100644
index 000000000000..27fee3defde7
--- /dev/null
+++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
@@ -0,0 +1,81 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
+$schema: http://devicetree.org/meta-schemas/base.yaml#
+
+title: Toradex camera connector GPIO nexus
+
+maintainers:
+  - Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
+  - Toradex Linux BSP Team <linux-bsp@toradex.com>
+
+description: |
+  Toradex carrier boards share a common 24-pin, 0.5 mm pitch FFC/FPC camera
+  connector carrying MIPI CSI-2, I2C, clock, power, and sideband GPIO signals.
+  This binding describes the sideband signals as a GPIO nexus. The other
+  connector resources remain described by the surrounding board device tree.
+
+  The nexus exposes connector-local GPIO function numbers to camera overlays
+  and maps the functions wired by a carrier board to their GPIO controllers.
+  GPIO specifiers contain a function number followed by standard GPIO flags.
+  A board may omit functions which it does not wire.
+
+  The function numbers are:
+    - 0: Camera reset, connector pin 11
+    - 1: Camera power-down, connector pin 22
+    - 2: Camera identification, connector pin 23
+    - 3: Camera power control, connector pin 24
+
+properties:
+  compatible:
+    const: toradex,camera-connector
+
+  "#gpio-cells":
+    const: 2
+
+  gpio-map:
+    minItems: 1
+    maxItems: 4
+
+  gpio-map-mask:
+    items:
+      - const: 0xffffffff
+      - const: 0
+
+  gpio-map-pass-thru:
+    items:
+      - const: 0
+      - const: 0xffffffff
+
+required:
+  - compatible
+  - "#gpio-cells"
+  - gpio-map
+  - gpio-map-mask
+  - gpio-map-pass-thru
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    camera-connector {
+        compatible = "toradex,camera-connector";
+        #gpio-cells = <2>;
+        /*
+         * 0: Camera reset, connector pin 11
+         * 1: Camera power-down, connector pin 22
+         * 2: Camera identification, connector pin 23
+         * 3: Camera power control, connector pin 24
+         */
+        gpio-map = <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
+                   <1 0 &gpio1 1 GPIO_ACTIVE_HIGH>,
+                   <2 0 &gpio1 2 GPIO_ACTIVE_HIGH>,
+                   <3 0 &gpio1 3 GPIO_ACTIVE_HIGH>;
+        gpio-map-mask = <0xffffffff 0x0>;
+        gpio-map-pass-thru = <0x0 0xffffffff>;
+    };
+
+...

-- 
2.43.0

