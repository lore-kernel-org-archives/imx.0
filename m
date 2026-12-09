Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849777;
	b=n3pJJVD2L3maAtvj2s9LJrG8/cJgXh7eik6syvWHbxKjAmUaZvQUFoQz6mhW9XaSGp9T
	 aSmoBlj9EhosGm4XdUXlNwkHEzQJlcunDBNO7KYuBycYuk0ALbegp86E26vj57ADiiiGX
	 yQoz4t6f+/8JIdWTOn58nF1ngjXL9yFBQmOTtTM/9oDqV+Sd2MA9wj/u2MDIJLfsUOWGH
	 qy1rtUve9Ld5Kmy5/Ag4VTQ/8EX9it43GSbtp3z4ndQapoLiEWFoXyjEZa6sjrJbKCbgG
	 ZT2Q19ReW6jOiQopisKzXI/ihzHPYFVxi0ECM9JDgtlifvaIlhMnXYHmEDoOmOTvzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849777;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BWsmmcxtMeQa3VI1aQoih0UCAvCM2kYQW/p4BzaYks4=;
	b=xbwQK9R6R/GViWbIyR9kpICwHQeWM5o1x0Qj+VpzLfJTv8au1OickBY2sM8iDYIV21qa
	 j7a9qygK9CzldzAUCmSh83jY0+U+xUQn2tebsO+4qHac6wKTpPMeDNkZtZxUIAdEUrj5p
	 Z1kl9vbcpjLpUTwqrez8dWtTEacWH2xYZYl4kxd1hRJcZ4KZ+bqwwPyS50KzflwiWPGVO
	 eJqA2XDyY44qwcVgl2UrYuBY6H1CyxcnamiT9yCUT8LPoov3THH6F+DxtEiwrokLvHjkL
	 LTOUWEuKBhCYjtEevlFrEABK+jYKw/kj0vUvP9xiZ3VMTVMs0EFx1ztiDh/RqjkIEJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=NSdz+euw;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1C9606A32A
	for <imx@lists.linux.dev>; Wed,  9 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE1C9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=NSdz+euw
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xbOht-00000004Vop-1h8E
	for imx@lists.linux.dev;
	Wed, 09 Dec 2026 21:56:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=BWsmmcxtMeQa3VI1aQoih0UCAvCM2kYQW/p4BzaYks4=; t=1796849769; x=1798059369; 
	b=NSdz+euwZvVuw69p7KE3lr+077hnoYGbu6sAyEXxqAXjpccfhSFEZ24TXL2dMcwResQlQ58cNb3
	6xz240KKvrt5uA0EDfLkh9v0xrQqCl8z+clLAH1968K2c2p25uZHqiCVXJRoBQrc3uHF7tQ+fO7XF
	r0k7jhh/FnKZpp6EaSkfKQ63vu7SwrITnJaZvWvRjrVlMQN8dA/BVUNZ2/B86kQAf0iKqZPHjEJBC
	ExU/ORKXRYBLVqaRn2gNNbHs/+aGOIpvy6Y4jELCLdB+VVejF4mcg/UFTFPUsyCkkERZurEu9tWKT
	bMcX1KIfjuoFHThovVktRrmZVNTaoZN5hfIg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:49 +0100
Subject: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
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
Message-Id: <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=6eOpv2hsNxOslA2qvansLJA6yeNRBMJmJI+2VAtRs9Q=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcAxKLwtDixrX+nFQ4/zNMLv3n5bdrcbs8pxE
 PCfhGHRq/aJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnAMQAKCRCEYUX6QCjc
 8WKpD/9+PWTJSYlp9eMrjM8zZKRXUZJ40/6znh9NOJE1rxKjsWmhqW1T+EPl3qlwY+C5e34mmQ/
 sDJ4pYHShNrKdqPhrKCtEB31in+V40f1cLC80aY1H/MrXom2DA2khCtW4U9LofQrlUz4q/EhWSR
 Ks9qTa1ZO7cFqimA+//jkTulzR0XBsDN3eQnnRK3+txwCmuETOfL1yAlRH8+EO5VKzy+7F4LguU
 J63/Y6wrvk6FvAlw7typbFkd0XEClNItvYpY6XECMrKt5mThIZt+xnFjXOxlS4L8n+cUf/vIJA3
 kNkVI2onsCouEHrCaEM9yf5MhQpyFr7YvTOCIc0uq+zkte+/6A2iOukXjV6WfvtUXrWIma5WLPf
 bERG7F2rr4ledEFsDrPOABVI3tbEIWdXqQyLYb3LJYtNN7ZP7W/9j9oEst1V1h5igbSDWlquh+K
 FASzTeyYklHSaokESeb0srUHp6o4e3HURUJaeGD1tOrPux9EObsNf+7EOwUwrrrD5vgcpMRt4+L
 +IlNfc4/iAj1A7QYkoY09XqRTKp2McheUbe+ODN753MPH2nVJ3uOkhrq/nAcJOqMy9Sc6VQkbrw
 33KJp8FtXSoeU36tLBPTBcZgNL0wt8J07fTHCVFkNsURBwjY6ia50/k5xpT7DQyflVlEbWkv/9y
 eObxgalFXvl7Ccw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

The clock of the timer can be selected, to allow that to happen, add
a clock with the name "32k" to give the possibility to alternatively
wire up a 32K clock.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
index 6d41fb1203793..df4e28c27f531 100644
--- a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
+++ b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
@@ -53,14 +53,16 @@ properties:
     minItems: 2
     items:
       - description: SoC GPT ipg clock
-      - description: SoC GPT per clock
+      - description: SoC GPT per or 32k clock
       - description: SoC GPT osc per clock
 
   clock-names:
     minItems: 2
     items:
       - const: ipg
-      - const: per
+      - enum:
+          - per
+          - 32k
       - const: osc_per
 
 required:

-- 
2.47.3

