Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511877;
	b=QOH1CZ8sZQQb2tTX7k9GXy4GStpJ9CrP573CnhCOqcKqpF1MwSzO+YB7UwAph97uahER
	 l6KLYzvDyQrLU/gVTQ3cjHpM8f4Im/YiKCxEQaVXeoTGDx0YEnY9rq7c7CKtRSKWPLbZw
	 PLMYoams6XlGRyVuYVSYLQKtvgyLh/lIxpkgH6q5VfBZqB3aCfLwBREpuHAW5WlgaGIqc
	 ksUqxIZfhEr//HyBm8Ngkp8uppNdsSzImVylX25nGHM4vDHdqzC2WE95JrOS8lIHH7WCQ
	 zvRdEd2nji8JE59CfVKjVPhqhjkO0bWH9Dra4ggIdyijP2pRZwzaWuwwUfAzfhiS4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
	b=wlZLIbuk5G0Mz5MW3wqQEix5R8BcvE6Oty4ErrosLzJnLreNwB+Sqwr5ZyNl84ZDwYxg
	 fC86fk3p3Z2wQqzkAupvnF/jsWEHPlrcqUFg2Rbc1S1WH+XKc+IlbBN4wFV+0wqYWUpeu
	 9Od93FsUNDba5SavgAcTetP6U+SUGW1iixXc1EQZgzNIA4Cd2tFaQfxVen12OA8zj8ufC
	 FZhSHSBOX83qKlb5ufbCnHQonffM1C+InwplQYlK80PvhBE/ihaTve1eYq7uIjtzTrlMO
	 Hohxk4zXKELzP0s6NkzV8Pm0g1C7oEBSCzk6erWKfiDav+BvI7FA4dbutAzLWa13Vsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QM9AxmGd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26151606A33C
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 12:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26151606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QM9AxmGd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec72108a00so315922f8f.2
        for <imx@lists.linux.dev>; Thu, 17 Dec 2026 04:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511875; x=1798116675; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
        b=QM9AxmGdEGgdy1q8UpcF/FBKRAULWI79Qdn1q7MDgS1lmbYVSMR06xnJieEau05Ovp
         +9IwNslkCqZnlITWKFoSJPLIZvU68JR8hs8dNzKsCpN0VzMtNSILLMcYPZCa8fu3JQUp
         y8Uw9vDQH+1LJTIVxEQPG/w0aBdpLVKFYMYIkSs2HnSupoHnP1tihcEDzv3dSlvvnGMe
         sqje228btgRROdK+SzqlGQnWD/uFPWuxgGlV+Q6ZU4zkaBgUCQp1AQb3tdglKM1YVXv+
         cW3LBbjDmdJceI0AfuKJwKIxaX9NPmSmRRGptMm3YIucsUpAwYUpxZFy3IEjSrl2QyFY
         yQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511875; x=1798116675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdGsJoBTpL8x70vwwMTA7epJi1hHRsNyltuyPqWKDJY=;
        b=BIvvCzN1sqFaQ4fiOjIBpjvlD3gJffrZDMza0lkbQyxU+i5Qa/u4PTwcNWVJnbsirC
         XtIDndO70fMO9P76cPqOUYBRMd6WP+3b65zWSX0F4IxkwDqKg+vcHToHS60jwIqY1v2e
         3Dua5mNagA7ySSV+QT5LJdqaYC7yR6qRhiH6BkMfMvstyxn6FRCks/fCChH0EeoDuygm
         gQHhWKlBscUif4c1lwlfRha7cw4z4D5wl+PHjDN011SHr/1zKOv8p9Nj549nfnuJVGtA
         utdsJ2Ns4bQdoGNbgMwYB4BqnE2lyim1qkoxRLa7iqtlcMNVL1nsnnJOHdrc7rC0AyV1
         GN0g==
X-Forwarded-Encrypted: i=1; AL+hErFbH5QQFstSMOnm9nEb3bQUWyNMw/rJ99qOD5J/luGrCE6U436EdeszyhfS3L9VWGSFHB0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGFUQxCxD+xY0tNW68bxaymARky7iXB1Pj6eYK73hZAQ0ARJI23
	gdCLxpBgG/NiEHkgVsoaKXk5MaPPF9JTCuPlT8x/DHl/dDTuuLcWfn8K
X-Gm-Gg: AZFdTZfIDURqzR3IIbKmY2cd5DqtUPsBUpvmbNuF+PopUkrjLZpZio/8iu0KiELs9MT
	XTwctDU2svkmaNhO9VgIw7511IwdigVbmsWSR6TZojyY7tDKUdtyUHeH3Kplgm/KY6VI29SzEbE
	2zfvJyOOMN0D8Iv1pz11J4CQ6YL5r6iB6XJF24pmwW6jE8DguTUf4cLJTTkTbJw4lQ/b3XDFPKI
	8KrCg3aUWasNIxrOeuMRoxU6jV3ORh9Ip+wul/GYu5G5H/5r9T/vAiza0XGzsNEiM27pIAPAIm0
	E6VA7SaXE+m3/3YA7eWWBkp5w/DVIeW6pjkY//iCAUqrT+QsBIRUh3nrMZQYDEIj1Xunlt+krWa
	Jt+YZ64P7Vs4nY9NZ4ryrZprx6oC11TCfQZ9AXYBrGk6X7pQZZznOLm5DL3mzJ1oLrvTa0KN64Y
	XTMMyoPveUVf14h4eQWqzJm6JRhVxxU2FCDFBaukwx9gwki2EExzteGGNmTlSj24ANUEmwI2VBv
	EBXCzGouswU2F15LpWXRsBY7wzQVL+IXWMfFAK1eJ+7aMNerchBwz5iIKJicdNIjG98ZdI+ydg3
	eHwMIeN5FE8v7W3NBPw+oxYznqJnmkodNq7+84WUbCMvA/PzOAM1q4DszmUi3yiQ0p3PoQYPJME
	E6s4SLTjQMfE1ECm5tMcUawIZUC+IgTiRLKY+e2d+KamcxqNYyT28W2QQOFF+ICb8+Z4T58qNwV
	XxfcTFjRj8x/PSpAhT2Cb+lxP/kw6xYsHA
X-Received: by 2002:a05:6000:29c2:b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4ec1dc6a044mr2561089f8f.47.1797511875382;
        Thu, 17 Dec 2026 04:51:15 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:14 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 14/19] ARM: dts: imx6ul: Identify the VAR-SOM-6UL Broadcom Wi-Fi option
Date: Thu, 17 Dec 2026 13:50:10 +0100
Message-ID: <edae9e1f792166f031ace2959d513bac5d689aea.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Give the Broadcom include a distinct name so boards can select
their SDIO module. Allow the host to maintain power to the
Broadcom module during suspend.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split the Broadcom Wi-Fi changes out of the storage patch and update
   both existing users alongside the rename.

v4->v5:
 - Rename the existing Broadcom file, update both users and add
   keep-power-in-suspend.

v2->v3:
 - Share the Broadcom Wi-Fi description between both modules.

 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts      | 2 +-
 .../{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} | 1 +
 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts     | 2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)
 rename arch/arm/boot/dts/nxp/imx/{imx6ul-var-som-wifi.dtsi => imx6ul-var-som-wifi-brcm.dtsi} (98%)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index 7288122c26da..caac6c58e2ad 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -11,7 +11,7 @@
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ul-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-wifi.dtsi"
+#include "imx6ul-var-som-wifi-brcm.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
similarity index 98%
rename from arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
rename to arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
index 6d16ff7909da..36db8b87e806 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-wifi-brcm.dtsi
@@ -64,6 +64,7 @@ &usdhc1 {
 	pinctrl-2 = <&pinctrl_usdhc1_200mhz>, <&pinctrl_32k_clk>;
 	no-1-8-v;
 	non-removable;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	vmmc-supply = <&reg_sd1_vmmc>;
 	status = "okay";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 62ff3a50951f..22a3232074ef 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -11,7 +11,7 @@
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ull-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-wifi.dtsi"
+#include "imx6ul-var-som-wifi-brcm.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
-- 
2.47.3

