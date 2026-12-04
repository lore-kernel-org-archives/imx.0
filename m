Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420858;
	b=VNG5ZikfqaEA1S3t26raA3r7jA6N6PltIjbt1g+zLdD3ONKyh5SXCDod5XGTizoOaAwm
	 KOT4AySAtyjmOqRNGx9Ke3T4xLCZJ8eUSrLfHsMFkD29eidsgshXCYzWt70ob5sSuFbot
	 ksJVvJzx/UUT9SATstq3rvQYb9i7yvFPbFL5zz20GJxq3CgCM6up7KnknBG4O9n4nrMxu
	 ejF/GpUMGSXjs03N+MZh135MKkiuCOQPvZcaRDgsd4XcVJmAdotvP90/EFq9YKOlJDD78
	 VMEDKsojJOvu6JhuJ1IXFfOEjcFJ6yQvURJ90kOsoKYL/yPDOc8EaSFKC3iuVBaPa1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420858;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=;
	b=rKoaaz+TYEFEdPZuEuXKx37/GCZ3LnXaeeIhimN0W7Wwm3K3hqE0c/aYeMyJWkv+Pc6p
	 qXenKmRhxasVY4jbrvFV+kKNtYT9HN+pwYWPxV8bk5TSv2015YLwVZTUCWIIyECluObJa
	 D82sWW1vd2WEYyoA70B5PdzklWrDX88RDMgJDpBK+mb0UfvM5O8ID+ewjLoJWYhBvBXys
	 KPM6xwI33ShlXoOMym+QyEr3r+yta0r1JvbBZSJo2kunJfTckSVsJEwYVEg5I1qBXQs/N
	 ybTyc+ESzEamKiimOPxzrwWjyoJ3/yrcKME6z8FWg1NYtnsf1Omz/C9vTr8X8+VtMSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=v8+pHucf;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E8A606A32D
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 21:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=v8+pHucf
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xZb7o-00000004Dk2-20ki
	for imx@lists.linux.dev;
	Fri, 04 Dec 2026 22:47:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=; t=1796420848; x=1797630448; 
	b=v8+pHucfrfe5ZU1CCq+x7rKX7g2DXJ6FAe3CWz80qI5hfMgRWEPCxPXbarFrV9wQ3mLeu8Eq9jq
	IntURq4vCiFY+0d8VC80kDeuEkc1ZZsODL7z09d3Vp7v2U8ER/I3hUNZk3nGdLFgtDN27Rvg0TeT9
	nhnfiI5TjljFWvTkdYokBveXmFm/gmfGwvZLAWiVuwVe2fJGR4CRZN+Js4evDYVWUKbCBb9pLmxOG
	ptVybV6Xnvme846cIJqsCDZjhmCClHTUJ7AJIkcOU2Yiy+3RbjKOru+s80lBj3kqd3vxiC2Wv2kum
	44mL9j3xjkP7oqK4ZMtCFFreMwKz66pihjHw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 04 Dec 2026 22:44:08 +0100
Subject: [PATCH v3 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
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
Message-Id: <20261204-bl-aw99703-upstr-v3-3-b98b78720ac2@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1979; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=J2eTPek+XZSVt5xH6C0Fpkf2b7GTYSl6MLt4R1eLb4U=;
 b=kA0DAAoBhGFF+kAo3PEByyZiAGsTNJOjIL6Mo1zD2ouNXOUMvztxrMdQOUVeUfrKT1gcbsp5l
 okCMwQAAQoAHRYhBNjrEJkvRMQTVcd8WIRhRfpAKNzxBQJrEzSTAAoJEIRhRfpAKNzxrocP/12l
 7oFf9Izktrk6goo5A12BkVhz5qpWVCLz02hcyQztc0FOJ0qigoGEipolawDj7F5bF/XWqYANzlV
 Czld3/rkyDnILL97vN/Zm9DiJ366kdYNRO2vPlfQkr1bzyZhQZDoH/HRjr+Biz7h4uZuEN/eU3z
 SEIG422teUX92ArUiLU8JtwsyviMLyFPP9C3JRhSSaxM1w7dz4v7OziiGieOvLzhkxhk1IjfD94
 L/YxmHGdg33QQcRHL6886SV0FEv64iuS245TRhUV8f1w+VSz4Q1yoxBSeMnrQGSKn6V/GR6FVUf
 hs+SOqTAV1LMf+WX+pv20+X/+UrJIJkA5zaJfv1xtBJQN6Dpk83O/lh00EqmvnjtTjLZ4miJw1L
 lxW8sqat4EbVE6/YDd2u3+9Nezfj/2WGBl85Z6L0Hm9iNJQSOMt0tMlOnVBUQCi8lix6HgRAdsT
 xZG0z/QLhtzVNRcsv6Nkr/IuzKyDkswxRiRcl0pwO0LUBQgLqSACh5P5MsGgOAvWlpvetnhfW1N
 RYQ4jXFwvijP+k8LLyoA2sQQBpk5FU/Qx+Te/bR+t6Ga6jJj9HRujGhCcAA+3Qd5jjOb1ytqNiM
 e8zu4kMkZL/ia+kreQknX7MsW8MAr4kTlE0ClUav9iqasCN3O8M4YnwVWsee8CyxVpcIs9XnH8P
 DZo5g
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Describe the backlights for Kobo Clara 2e. The device has two backlights
with different color temperature.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   | 34 ++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
index 6f2deb366e029..6b60c94e21579 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
@@ -53,6 +53,14 @@ memory@80000000 {
 		reg = <0x80000000 0x20000000>;
 	};
 
+	reg_bl: regulator-backlight {
+		compatible = "regulator-fixed";
+		regulator-name = "bl_power";
+		gpio = <&gpio5 13 GPIO_ACTIVE_HIGH>;
+		startup-delay-us = <20000>;
+		enable-active-high;
+	};
+
 	reg_wifi: regulator-wifi {
 		compatible = "regulator-fixed";
 		regulator-name = "SD3_SPWR";
@@ -80,7 +88,18 @@ &i2c1 {
 	clock-frequency = <100000>;
 	status = "okay";
 
-	/* backlight aw99703 at 0x36 */
+	backlight@36 {
+		compatible = "awinic,aw99703";
+		reg = <0x36>;
+		vin-supply = <&reg_bl>;
+		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
+		label = "cold";
+
+		awinic,ovp-microvolt = <24000000>;
+		awinic,ocp-microamp = <900000>;
+		awinic,channel-mask = <1>;
+		awinic,inductor-nanohenry = <10000>;
+	};
 };
 
 &i2c2 {
@@ -90,7 +109,18 @@ &i2c2 {
 	clock-frequency = <100000>;
 	status = "okay";
 
-	/* backlight aw99703 at 0x36 */
+	backlight@36 {
+		compatible = "awinic,aw99703";
+		reg = <0x36>;
+		vin-supply = <&reg_bl>;
+		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
+		label = "warm";
+
+		awinic,ovp-microvolt = <24000000>;
+		awinic,ocp-microamp = <900000>;
+		awinic,channel-mask = <1>;
+		awinic,inductor-nanohenry = <10000>;
+	};
 
 	touchscreen@38 {
 		compatible = "focaltech,ft5426";

-- 
2.47.3

