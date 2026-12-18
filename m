Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602471;
	b=d13ssu24EsFChwKHmL9FJq/ZUc0mF6Nn4zXbl5ruL6dvqWc92ftE7kJCXPpz69EZmH6v
	 2xq653D3ESAARWQsg4qdhWTAXGGbDf10xJVy8biTEaOlIUidJ16uvYzVweLdsZiAezje/
	 5qggfWAtF/0HCwNM1jxsCHinwhwm4glqAnPE5uizbqEwSeVSD6ly2C7aT71/1VVrzOsbg
	 9SeHqNBD3BAubtTpE/cV06zXZKYWnAmup2kZQrjH+5nGoN4PP7L7NxOmayptKbrmT2BqT
	 awL4EVuWipOotk57vQznWpgCEJ7jb1HrEEN7OcN9BgCYvr+dWfl8V4kEMwg7jdNQBug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=;
	b=LfqCr3Rycg+gSMp7YowSWoxn4KaZSpUJtfMw8BVFtTNqn3cWNplBYZgeYuBjBDF3lF8D
	 z99fzFg1oBLswD7EV3mAiebUZRx1VZVqtteytuQ10Jkg0RF8Q/A278AMBv1lISdmHucBP
	 R30iJHIPZ4m/hCMv9GV6uXnO/JuLrkRoSwDWvbv9j2MJbL6TNhJFfx2uLe+mpnDaasP/S
	 2tZSm+Jh9Wek0ntOVgaF7tD5/cQa5WGmV2umUd2eEku+CsU1AaXrRMCCCtuiJgl7vaAAG
	 pDhv9OuI+T+ohvwcoByvOuhPTJFychACmw0A83XGB0HYjLKQky4RPi9n7z4VOOqVATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXlNXzpO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2871B606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 14:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2871B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXlNXzpO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3040163eec.1
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602470; x=1798207270; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=;
        b=wXlNXzpO4kB6ir6HbVFXBzt7XIqYzOk3CaZlhSybjMV+XS+dZNG+EpVfBLVUU63ays
         RflZQPeAmC2ZXyir0sJfPZ0PFi8a/tnm+2W0/7SurPWYaZjVd9neDIFC5VmTkRZPUp16
         I3KkWrhGL8f1PjkxQyfz9XOYtGnq2qc97d96pK5pfQW20lH4UH1+YkhqaZYQIuhvP2/p
         v0udAvpZnqaO8s0+1nocDr9/y7dHqS9WMIXO6v5NNwvrFCV6jlOdNVuNo/Y6ZQWA/vNn
         27ZfKHszZod/9qTf+WD+pnQcPHSckC/21p7EOyw0q6z/r2Po2J2i+5xmKLBu1f1WPf+2
         /gHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602470; x=1798207270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ymGa/DyCEKoDVqCy/6hWoD1fGjq9Jh+fGbsO44YnYM=;
        b=dI29nedAsFIf0qWEkJQdkG1lhG1K/SUM2P16S19R0xO84iXBV0XfHKJTV5nOu4WJ2I
         h1qJFgriTe8vvSSUPOZiinOJx8U9j9GU7ih4u8ndOKIuypAWLu9CcJGSY3PldAkrKaDl
         p02mcYmu9FbH/UZ6NHeNR0WkbF+YH7LsDFgtq81CRDL+z5QmVG2OVv+UcIt/xPE3pmHx
         +DhaY9vQiWE95Zw5ZJ5tL+Q/KtIWLfSF7CiO0CGzbKzj5u9aXKbyx7cJIdP/DDscnjh+
         b2zqXXw0yEcpX4zljqZixByFeb2QlgCV+hgrHhYSiUWrslQPucir6/uqLbFN9gwIEk13
         8ibA==
X-Forwarded-Encrypted: i=1; AL+hErF4o1QrOobzqy2dptqsHNjAYBq8cU2cUonPHZIWnzmjuFvmdZqFXK8DNraTxYRwbJcBYYk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGVG1HGnX5ApF9TWSJIl0uZLYJIRK9UW8AX9O6Ni9hyvrL/+i1w
	8jMKCffQrIjasvtX//XidBpNPG1E85V2eCKjEdEMqz3rj85XNibI5Z5r
X-Gm-Gg: AZFdTZcUXQxT8IwcXQ+622CockZXYqxfOP9HxLzjdJqTabX1sb9/mqukjmS/yIMeJnM
	K0OgVVCgveLJfpM4f8kZrb6Gqprk4UPAlFnPt2B48b9lDz3p2p6tu5k3JGiCv7jCHzbHmDFOK/c
	yHzP+NGk4Bi4i0EYbjs1mxbNrhBfPiOTvyxOsQwdGgcEnclEebpeeyeBFrPMvr4FwIYmiARY0wJ
	6wY82IaPIfcUSF//6rh1DHDctMbttALicQNiO+vm4I4WTOvsR+xtauXojhFmTp4/SzfQVTfkJDH
	WixNRSdY2LHOZxzk8GwRw9Tg5UV9eIa2buAk8HuDO80Ru8XtR6aBOfj3dzxmmXE3E0JN6BVOY8z
	UV0YKwEPhwShuwc7GsK7H5xP8Icqk48EId9KAQvluRY/Sp3wzt3l0u3BbjKvJ9PhpGDo1OJQOr1
	v2YZTBk9p4cIyOG0JDs4eXaeFum+b4+8FP1FYKoSZSno4/0g8O3q1F8ChkbhIx87AtYIHnkmbIv
	6g9BtHuYWVzVy9A7tMXyvlrqYWwI42jLgLYPL+5OBEsTf+ZzNzkMTXB6lKN6TIm4pepclanFfSm
	oTeoW558/nbglV4hA01NvrMJGceGpkzZ9XP9I1v/PMkOSgN0Xq5mS1FVfZGkK34m4UShbaRi+LL
	C8XIvy0jg33s3PX0rFMJCm+FwMe3/mYAcLlTvjViysLD7
X-Received: by 2002:a05:693c:2d97:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a84c6396cmr2757040eec.2.1797602470182;
        Fri, 18 Dec 2026 06:01:10 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:08 -0800 (PST)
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
Subject: [PATCH 2/4] arm64: dts: imx8mp-tqma8mpql-mba8mp-ras314-imx219: Complete port definitions
Date: Fri, 18 Dec 2026 11:00:52 -0300
Message-ID: <20261218140054.34765-2-festevam@gmail.com>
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

DTC checks the overlay without the base tree and reports missing port
reg properties and unused address and size cells with W=1:

Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@1: node
has a unit name, but no reg or ranges property
Warning (unit_address_vs_reg): /fragment@3/overlay/ports/port@2: node
has a unit name, but no reg or ranges property

Describe the ISP and CSI-2 port addresses in the overlay. Drop the ISI
port block, whose delete-node directive cannot remove the endpoint from
the base DTB. Keep the ISI disabled.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 .../imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso      | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
index 7b44ae0f19b2..728fb4c73123 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtso
@@ -65,19 +65,18 @@ sony_imx219: endpoint {
 
 &isi_0 {
 	status = "disabled";
-
-	ports {
-		port@0 {
-			/delete-node/ endpoint;
-		};
-	};
 };
 
 &isp_0 {
 	status = "okay";
 
 	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
 		port@1 {
+			reg = <1>;
+
 			isp0_in: endpoint {
 				bus-type = <MEDIA_BUS_TYPE_PARALLEL>;
 				remote-endpoint = <&mipi_csi_0_out>;
@@ -94,6 +93,8 @@ ports {
 		#size-cells = <0>;
 
 		port@0 {
+			reg = <0>;
+
 			imx8mp_mipi_csi_in: endpoint {
 				remote-endpoint = <&sony_imx219>;
 				clock-lanes = <0>;
-- 
2.43.0

