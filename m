Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667971;
	b=y8MZ+G36p+tff9iXIVlhDYOlmQFGEHOeod7b+2YW//k1WMkT4GOMvx3cVursMLyoDXaa
	 563eXA9T4Lmt0HWo7qBt8q2PNiP1jvx64Olii4EiGEKid8wOimkHRlAWZ0WFucqV75LRS
	 T1HSprqbyB+l7l4Az+C6ZUexD7f8qPoYDO5h+ZtSnrxf1hQ8Y7Dy1lsAlfCc0GvWvHxEK
	 v2Ln0QeFwsxi0UN6t3yL7yksXhH2VEPm3ymFa+L7bZC/ssbUnwDiREiQ086DVxolkmrQB
	 C8TC9VaWjzhlBTqoqay6vXr9r6NtWN2S+VGqIOka+Fi28hJ9LgPT+PA9KvLSZBYj3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
	b=ehMsOgpV81vJlq2ZEYI1sB0FCvVw/PMfBazlxELFIzLNUNqCIQrUe1a0AfhSGG7I49rZ
	 XafbWDUzfvG4d9F1t8AOn/bZJcAMtLQ+Oad5qk0Ex1PGT6NwUZsCJztBJ1Vhf5qO9uuoJ
	 QC65cvsVWbtgnWE3VGVx0eKQx/19JleMOob1YWUjKeDrHKhweAOsh4JgyA+amtbNZ/ASB
	 OAKG3WWKm79b45hUQ+iPBYRsxVmC4H/5Eq742TtjIHTQn3ZjbnBIuM5YCirfmxlibhAlJ
	 3Ef1VK3R+ZZGnPLThTiv1h5Yr3cUXzFoKbOsf+ztiKRjJcmyEcZr6xkV6zF79OoLL0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEJ2nl+z;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77915606A6A0
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 18:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77915606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEJ2nl+z
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so613985e9.1
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 10:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667966; x=1797272766; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
        b=rEJ2nl+zObU5ekbzvLVYL5WAzYXGuuIOrZIyJgoywnQLw8PxG6KVi6ZFwpLJKOROFK
         HFFyaqVB6XF1jjuipxlYexuB2UEBszBzCJdgFYapQTfF+nCcu/wSqc8Oa1X+MWsbLsRV
         JbXqMbjntdjuBdw5Gkv1Bn6XJconBhb/4nrivbcAgMi8mbZRIXcW4t4bvTOwGMEEFtF1
         Inhf6Uf6MyNdVOQam3SDrCIJcu5M8jtTgCmYCkAEO3M3CfYJQPLW+BqC2aDW7qVm44Au
         e/mZ0kMAUNtkDN01D0xJXVrrEiiUyVZSzFbwACfXkxT33Z6E/hMs4U2zcNRMSiqa0tLZ
         Bp+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667966; x=1797272766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
        b=w8oVhN7vhdtawUbTj2v96usmDB5FMpGGAvBHli12rDClU8ew1kN7h3PAYHxWv9I+F9
         o6QcCzBUxvr3U374gzcUF7JwyrPzmfnNQ23yqUqaM27yyxtPsgVu0w+JPSYGgzSqfSD6
         bJ4147lL+Dxh1kchkpDX3fQitkThNkBJOmhYsYyvdVxU6/Gtb9Fe0fzIfU3h4TGlAy34
         eIHi4zyKfCZUrgznOP1945P7+M+O0ml+84J7H1m8JU3ySscAgjyf2qeRXj70O4AyKYtj
         prdyZ5wKldV7uVyRXuaLHtttusea4M13YXU5Od2wOOF8c2+TyJtJK2PJAbqkS2cFrvKN
         3S5w==
X-Forwarded-Encrypted: i=1; AL+hErGEoy9uTBIgKDo/YQRXlOFgSJki1/vJHaLBt4LkWXrQhOCZJrqGNETrwithtBI9+tEh8Mc=@lists.linux.dev
X-Gm-Message-State: APuU4Z83gV0gqk0RtHeD7M9OtfeXTpqpf4QhlDw2JIOhuZOjagbBbdAv
	js7wwPl1iVyhxi3CsM+D7CE/5vKBU/ZtmXrMWs8aVp3Q2XVxdl+8MSiV
X-Gm-Gg: AZFdTZczH+myiih3wKjNjHBdpdGx3q1DDFW1prYuc5uVvtIYa4RQHC/kaPRJC1Gdsp+
	IudISKXKDBYGnHFso2ioLNEZWvhEN+pqSuOxxQ+yCuTReK0P4onGuSRxvKAJcGmhMGaEBn4a5kg
	wcYkcBf7No5LccmXQQwJS+7LjggKICe09K2fWQySi5AbDbqb3lN6AKY+TTwQSIie3KJreRO6sft
	rxC1Gnp4Ss71uXEJRm7oP+rYOa2O4eOSg+XjbBOZ0WB7rItDcifyvibfp0CfQEaqcZ55mDqm24w
	zlIWz0JGWNo6I3XbMJsJ8+WAsGCi+7pJr0A+V8bluNaBL4LTI5pdDivEgMc2t4AUXxCx9SfOWtR
	MvxI3l7LI6dM/w54fOqZ9nahnShwn+mJZ2z7AqEmK4yzQcATB1GKX1PyG1nNXGBXZ41pH0M5ziK
	T4U0FIaJEVproObU6FBEd+zLmLGsKZBbcMkm+TMLxESbNhUbaudxt2GBeKdk8aJkUiRfEft2dA4
	tn78PJikJQwI5ddiKpExlPPJWHwWUNZZGkQohxUcBJeEgO3wLWRly1yK9g7i1ddHm1t61Exw/ts
	xkaGk7ncisiczVReKoSKsFX68ZKaDFJUNmYFAzfdysTMI3JsUVsYvQOiOLvRsJ0xHLulIbfVO9F
	yzyZezbm7bgzzAbIdpm04iTJhXB65hEu8xQDs1Ju06rkqSyTSIa0wXNA=
X-Received: by 2002:a05:600c:a010:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc06ba0fbcmr7520975e9.4.1796667965796;
        Mon, 07 Dec 2026 10:26:05 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:05 -0800 (PST)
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
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 03/13] dt-bindings: arm: fsl: Add Variscite i.MX6ULZ board variants
Date: Mon,  7 Dec 2026 19:25:46 +0100
Message-ID: <63ce917fc3744ef3a7c60379d323ac241dea6acc.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

Document VAR-SOM-6UL configurations on the Concerto and Symphony
carriers and DART-6UL configurations on VAR-6ULCustomBoard with
i.MX6ULZ.

The compatibles identify the SoM storage, wireless and audio options
followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Collect Krzysztof Kozlowski's Reviewed-by.

v4->v5:
 - Put fsl,imx6ulz before the fsl,imx6ull fallback in the new Variscite
   entries. Leave the existing EVK and BSH compatible order unchanged.

v3->v4:
 - Split the board binding by SoC and add separate VAR-SOM-6UL and
   DART-6UL entries for i.MX6ULZ.
 - Drop the redundant -board suffix from new Concerto and Symphony
   compatibles and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 526e45ceaf5f..36ba1e71cd19 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -948,6 +948,50 @@ properties:
           - const: fsl,imx6ull # This seems odd. Should be last?
           - const: fsl,imx6ulz
 
+      - description: i.MX6ULZ Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
+      - description: i.MX6ULZ Variscite VAR-SOM-6UL board variants
+        items:
+          - enum:
+              - variscite,var-som-imx6ulz-emmc-sd-card-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-symphony
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-symphony
+          - const: variscite,var-som-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
       - description: i.MX7S based Boards
         items:
           - enum:
-- 
2.47.3

