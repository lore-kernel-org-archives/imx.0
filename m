Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602477;
	b=ixWFguzU7JWlN10nKtoR6Ro+gvBOHV1urM3LwLvYfPg4cfN3b/EysBRnFKdouXgJ0paL
	 tyzhWBoBCMTYN9MpM425iussXz4tmrCGUd0lwEwUIw02Yh2TCepzxthNRWtHCHxm+cZpC
	 kSdBEJecw78+Wa5WONn0lcj53QoOiyMirr9TnkQkVUudqcwwA2P6Uk2YHtZDKY+RURl9S
	 qJygm4KdViO6CJ2D7d/1iZZulZzXo0jMpGzPxH7gX0JALFRf4DSwQDZQsSLZukXECn0j9
	 J8mTyIQff15X+cKJgtSVjdz2P44Qe+HCtsEGCV80b/M2Wjb7SUVA1tPEyWMq6bqa/pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=;
	b=wxGjsXIgs1oAwt+5BArU5NhSEpHXXo6rhSWM45KYhgXXybNcRReINfCX0pWOJ1D9MGFM
	 dKztu1W1zgEbzkj7u3fq5EZ+J2LWwz9VIN6my9dVGAwILmKQsZMMfKBGe2ipWf2zfBkxq
	 0WngCLiX6OnvU7hAX7fPeerFprprRiF3f51oPr0/ul4WeWMnOTcjQ+cXoIbGHMeKzqfER
	 7W9WxlB4xX8w2oOqm41V0aD4+QrlSxE8ANtKvwPMCHae7vfsIYWlGBb2YFTb/Gufjkddn
	 w1I6M6j4hhrVhNbaso1yAsUXTrr4eHE12L1584Q7BbyXmWnMPljb5aWmQNddnNBbG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lc+wg9EZ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC1E606A336
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 14:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC1E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lc+wg9EZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so4888365eec.0
        for <imx@lists.linux.dev>; Fri, 18 Dec 2026 06:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602476; x=1798207276; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=;
        b=Lc+wg9EZeL3gqL1+vGgS8SvtMHG1EcSmAUEZhrau2eP2/YJUaNLq7dS6cYP+sX1nWW
         XEvADYkytANZ818U3jzw8LiVBdiIbZcbdLWQYUanYG1brKGalsrv/l4SjSJZBe3fC82e
         Is+qWflWsKC16pYiJZywEerHqFIYVTWHTk43UgD4MUCo8W0t0P2WpL5XrN+nuU+SaPxv
         XzmnADg8RIF1dAEO8dZbEUA0zO2xyh5MyixWRku/R6F+uH0ceFhH3ZoWaFYTNBK8A0MY
         dQELWLPkesWCoPAQEepDjavIUfTTEbTUgf3D36uPln+2kN40p2qzdPKgii8MQqN8NkKF
         +r+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602476; x=1798207276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPE7KbInjUo1cJauyFH9j44D9EVgrUBKZZnH3O5cS5g=;
        b=KKp1hEskQY7CcdPqwMMliTY3x4LFVhrU0jZC9VxECAK7NSPB7jgmFRbivC202/nPjS
         mBaI+aic10KnnhzugU57E36eWFD3abfXasmjYSy7B4PNflvQ2vC7UiY95U4CLfM/Qakl
         OEyNyJUzguGM33WTbm5dvfyK6ucsuYd928BG83aMUMXgLefgwDEmB+eOcCj7Ju6yvtA/
         jg+wwJUDwTUDGNj9MfLq3ANqFuLTI7Tya1FltjCPzyXnOV8Q1mp6JmQsT1OprgFlLZ3Y
         XhsEdDE5xwza0UVyfgF6ymR0uAvAJ4mlK4ui6TEIWJlb6IMBcVVB2HlsFkNiYh8pd3uc
         boZw==
X-Forwarded-Encrypted: i=1; AL+hErHR2SKpV6xCpIQpZRlFVOwDbOGwY3OVEYrpD+10g74ybgcfDqdOrqN7wQbh8Mpz2q8Wh0k=@lists.linux.dev
X-Gm-Message-State: AB4q+uElA31vCV2j1RW/gUFeZuTAN9szbNdZKq4l03QPtzygJJJuTvWo
	Hg5LIJarjjt99V7o3Vrdti2h5/Pku+O02mB8rQZ58fsiZj5JcXLw2h6p
X-Gm-Gg: AZFdTZd4TmOt/Hvam7NaQHKR7qts/ystKTtVQb8FeTS9l2bI8AmrbPrKOsBcGBEL+27
	J2r6xcE1YvM7Fd5LxJ2sssWG1XGupXs7Xmg0bosaP90jTyOonXbygv8+2a7sAx3hZ/ncC1f/F5q
	QdfhrPVj45+avVuL167WD/VRUTlbuMzFehgu0U2QqU05HnMUpE1k9jC2yV0cvOGO11cPWXwr87B
	gJHMbh3CAxIa02wv/p2lSawcQ4+zSURKS+HK0GKjfm/LxpsSSYV7nN9X/Ow2dAeLdqmiQ3MRCk+
	yGbPs+dbtgrOXXV+hvR4W51Wtoy7iU2lv45gPfkEKbODfbekstIKVVV8sBJvlTfo8QRJrRrXp99
	Ci468lUPUEuHJp2WFZm41rQOPMNpPPN0spL1Bud3IXhkIkXVIrcWI6avIUtCcahidmLliYDgwSo
	AURwFPQKNwuxPJ7MH9eG4qhNskSp3Rn/ENTcvcokLiCH/kTuIc8I7HpCW8FMU6RTOi+DhIdFqwe
	/fxzbwUo19WKyux9neVdXM+dlDabZQrecZtdBodfFj47UcR6XenZnBaHKOcNpn6b29b2n78b4JL
	Uo5lUl+04g7w66MvZj8izN5EOk5nQxVUOkUF6OQfbapuHQUtscLUBlRvv5zM8LVxGJBqyJ4yk+W
	JnrIJAmvg+tj6p7yRNyiTtjU63Rbjy39z3/5x5Kpgsdpl
X-Received: by 2002:a05:7300:a2c5:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38a725f2b25mr6978600eec.19.1797602476373;
        Fri, 18 Dec 2026 06:01:16 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:15 -0800 (PST)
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
Subject: [PATCH 4/4] arm64: dts: imx8mp-tx8p: Target existing Moduline display endpoints
Date: Fri, 18 Dec 2026 11:00:54 -0300
Message-ID: <20261218140054.34765-4-festevam@gmail.com>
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

Both Moduline display overlays repeat port@1 without its reg
property. DTC reports unit_address_vs_reg when compiling the
overlays with W=1:

Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@1: node
has a unit name, but no reg or ranges property

Target the existing LDB and DSI endpoints directly and set the
panel-specific endpoint properties there.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 ...-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso | 10 +++-------
 ...-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso | 12 ++++--------
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
index 23e4bf64b28b..85d12f952b78 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtso
@@ -84,14 +84,10 @@ &lvds_bridge {
 	/* IMX8MP_VIDEO_PLL1 = IMX8MP_CLK_MEDIA_DISP2_PIX * 2 * 7 */
 	assigned-clock-rates = <0>, <1054620000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_lvds_in>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_lvds_in>;
 };
 
 &usb_dwc3_1 {
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
index 0b969c8c04db..ec3c2421c3ed 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtso
@@ -144,13 +144,9 @@ &mipi_dsi {
 	samsung,burst-clock-frequency = <535000000>;
 	samsung,esc-clock-frequency = <12000000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			mipi_dsi_out: endpoint {
-				data-lanes = <1 2 3 4>;
-				remote-endpoint = < &dsi_lvds_bridge_in>;
-			};
-		};
-	};
+&mipi_dsi_out {
+	data-lanes = <1 2 3 4>;
+	remote-endpoint = <&dsi_lvds_bridge_in>;
 };
-- 
2.43.0

