Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602474;
	b=IlnEBPiTwXzTRb6H3AUMwlVd/bHEp2UyKjY3hVfyseYFeQVqzlWlUYsjCe+lQx+ZfGvk
	 fE2OA6iQp1EPVT24x+jbeqH/Ckqwnd7dSC4LvP9aEljzemM4aDeFc9MhB3MjLop/EDA9W
	 oiokaqVXWk+iRGbcCnHQ4HiP7LNHJfvwhWxNQAl9EstWE0Iw4UGxcnLP3t0g65eTq4hQs
	 3afd/VtPL3pkQjcyb5IuvZBVak3fUQrv5EyqC7DyN4AKQ9vutr6X+78qX72p3T5iZnqMk
	 QkQY+I8DhaQd/cFp3dsLU+CkKSVBcQEtG2dv8PXvy1j1CKjwjNWxjC1+XpR8tuUIv9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=;
	b=Pb3FQivUMnnRGrbC2HderZygGKs3eMMOMFT29x9N0dY0ek7W+htsZyX23bNhA7oSgq1b
	 4NLLc/W8QY3l3i+MCsBgExVM0e9zb6mlBAdpZ4URi2J4dH4bp0C5GWB84nA9wKKDDIHKo
	 s/ch25tFqPraM+ZDFlZMENo3AscZSISmXTXB9QRsFna1EJVzhunfewy3ksjTCze2Wyik1
	 RtaSw0T8CpniJaWPPRS2Ev6Xh/Yw3NdA3HU9jMHLaiE99p505q1lEtYJPgv7pIGduPb1e
	 wl4eMBqOXIYKs7tOq9kBFtxaIy7c3m9a0zEovSQ5UuFDhShUM8kvKeWN2RjelKmNBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgRpiVEb;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E912606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 14:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E912606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgRpiVEb
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3109516eec.0
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602473; x=1798207273; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=;
        b=MgRpiVEbGDJZ0oYWzVvIelXtIavP7megytlSeKCaBTvJ+JDU+KuDwYSSDy057ns0PY
         zawNUKqZiHwDtE4PqJHkWY9GEDBt61V7HFvegfAdmPN/QnKia1XOxgDSDvUIoI+MCLQZ
         dSHREkZK2n/vfmyY3ZVu3YqORG15mHFHbV9GIINqOvRqtLv7De9sxCJr1nIFcIH3BQn9
         iV6aMSPCeH2y/KVKP1DVWYQXy5qzuVMhiUcFizvZK6IThwkS1SRXY3DWXGEsbf9RQZPz
         nmPMfENylj4nbNGw6+y6NWMEJIFTw9gS6wDekbAH5OchXdggyCU+zmA4/ZBWOPe3X2FJ
         P9ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602473; x=1798207273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B+Y05hJwgHZ3OpC5vMxNPW0YwpA4I1RHa4+bbwVjA8Y=;
        b=M8kTFb+BE+M8xJdad8ZlbgXe0dQkddE9FiyfdtFXGKEPtoZcONm07+FORG+97JY/7w
         Hua8zjRf/NMUaNkpKKSYr4FAuwxw9jgV9CCT3YNp/Rd+fFMV2+MYV+qPOYownVUGxs47
         Ff3sKV61iNGJc+tVKNDIrIgyx/NIvv+1rGV8SeJUzQMV90r+tmkQ+gdoj4kSAEHuA/dM
         F7+Dn0aaHD2V8hzTp4ux3Ff+GZFIISECz/c2BjSYDEv4B5DyNQOPc42d4XfCOa4nBz4p
         KEa9t6yCQAbEDzSYI48y1XYsJcSRek02/QIbOcAb2pE9/9SWP5goi9h2APMW2zvJyrZ8
         zpfw==
X-Forwarded-Encrypted: i=1; AL+hErHCnuGEvdeiN9FlZ0zNhC+Amk4/K7X/YW0xdeKKCrUsf3FZPfe+FxKhqGgMiMR8o+B5YLg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGa5ODMVrWdkEbgc459LNlu/XnqjG+kB7HrVAq62tTpsj8Gmb/A
	c5HX8KsYJHfeJut0BA76tkKtMQR1oZFeQXbZ3dpRctFNQtvLtUWZxpLY
X-Gm-Gg: AZFdTZex3i65QC4dGCMAEK/LT1WwisxkWhpr9UdJ+aO+EK1FMZ6uQgo9jK4KzpK0QvX
	FpnRcEKLN9bHIY2hfq7yd4jZV2Bs/GqwX+mrESkByAZIup+dkNP9LUX9x0zTvNtUxjc8ZGhD3l+
	KPGasMP0hu0P5iCJlQK2QldHQIkW3j5CNRYcplA99cL9ZXspNqX0/koZgyi+a0sUT6U+nmzyUvc
	Wqz4fn6EMvKHDZrehJ6iqh2KmuNLcLi72D46L3C/Iwy6a5Z8dkgc1sScp8PULbiRHaq1tr/WByo
	+jPsbupscJUEVhbhhCIHwzqHFvcu/gTAZFs/VMUcV+gtPXQykPKqrQCGTM+IgnIHn0OWgemgHiB
	fFBTQQi5SEW5dxM628JmYWqu/W552TSsP/shJYkox/gcMVqR4AE88KjVP1LJHMwgZgzWQ4tOFhr
	DguP+LEadoyn7OYcyqqiG0ec7Lz0hLHOqlapV5KaDaPQQJygyo0Z1m3ijQokhG/W0xHBFHmp0Ln
	Jq3pRWwb7BVM+aeA1lCNdJhK/s0XXVhNFPLiluxdTKmja2iakgHBhRBy/FiPAj8KwkH9VuMVxOQ
	1ZQBuWXFkofgiuioM3eC1aF5jx5Uamcfax9j1mzAV4ND0wRL2aoPtwwUMymAqa4QkhvPK9MXG7F
	CDsTBBdtjxFrRUKkTeeBEEy+MuoYZ/Kjfdem8BmnBIxBMzV3sIJFCa7Co0/h4mNw+5aI=
X-Received: by 2002:a05:693c:2d97:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a7221518emr7104452eec.1.1797602473215;
        Fri, 18 Dec 2026 06:01:13 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:12 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	alexander.stein@ew.tq-group.com,
	maudspierings@gocontroll.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 3/4] arm64: dts: imx8q-mek: Complete CSI port definitions in OV5640 overlays
Date: Fri, 18 Dec 2026 11:00:53 -0300
Message-ID: <20261218140054.34765-3-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218140054.34765-1-festevam@gmail.com>
References: <20261218140054.34765-1-festevam@gmail.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The OV5640 overlays extend CSI port@0 and rely on the base tree for
its reg property and the parent cell counts. DTC checks the overlays
before applying them and reports unit_address_vs_reg with W=1:

Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@0: node
has a unit name, but no reg or ranges property

Supply the same port number and cell counts in the overlays so DTC
can validate them independently.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso | 5 +++++
 arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso | 5 +++++
 arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
index ceb63c28b21a..98df31d519d0 100644
--- a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi0.dtso
@@ -52,7 +52,12 @@ &mipi_csi_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi0_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_0_ep>;
diff --git a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
index 9e6d33c0315e..6daca30c5ac4 100644
--- a/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qm-mek-ov5640-csi1.dtso
@@ -52,7 +52,12 @@ &mipi_csi_1 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi1_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_1_ep>;
diff --git a/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso b/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
index dd65ed8bb37c..f7ec65a32b66 100644
--- a/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8qxp-mek-ov5640-csi.dtso
@@ -51,7 +51,12 @@ &mipi_csi_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@0 {
+			reg = <0>;
+
 			mipi_csi0_in: endpoint {
 				data-lanes = <1 2>;
 				remote-endpoint = <&ov5640_mipi_ep>;
-- 
2.43.0

