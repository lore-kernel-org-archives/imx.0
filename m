Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019552;
	b=DURVEf3l2nG8yNteXDjVf2h13/VrDF7GQzfoBiF7PSBZBxk8naNcrQ8E875mZnvtsn+V
	 yQSXrhIZRKvhYAgkk/e1lygaF3MZ5rjKs6NAMy/tBI4N6T2jPkKRFN8/wMTKnrLuPvwSc
	 o0IgpL9C1focY95iR4Lslt1TlQKeKLJmA/D/DpP68j8EB0E/G9snbJq6kTfVT6W9KSMVv
	 o6+DR5HKbgF3apnkAQGVQT0ZXigjXTTf35FIu1J7e7HKSSwXlQR+RCT7l+Z5CfByzp37M
	 uQNnBFslzbUBje/VWehSfcFVjKlWGp+nDlKlTt9JUA2wHbmfe6HC0FcT18lpy1jOfgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=;
	b=dTu2apKhvuP9nmK3RaQXEiVICmfNhLYz/YHd9WYpIDNQNcgiBbP9K89rXEeEw8gSwXhO
	 hlFwr8mGyWKI7Sas2R3m8086Y6bgIP3GguiixoQH6r4rbWuWfa5g9D8yuCom715r5CyU0
	 Vu6Q7T7+CJl1tzCOEShtN+O2pm4mUxFsLYrH7xy9nNTTM8H7R9osKRcYReFeuerv1CsVj
	 3hNIf3R1k/vdLlSM6c9TsCO29zHOY9bCI6XET/gHCyfj0Lo5iEC86jHlNkjLde1NGual2
	 o5uYsqYTzjpd4FA2+2jMGzQomExJbCzCgfc2XCRJ1VuanfgnDHI49DpgUs0foC654LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtI4ks1r;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CA9606A325
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CA9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtI4ks1r
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-14394530ec6so4770238c88.1
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 22:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019551; x=1796624351; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=;
        b=dtI4ks1rcr3w/ltiYsCSCqFWO83HTBM0iPWNNc0dEnlf6/v2pk8FWGz1yzRf6GnXsD
         s0ttoM+0ISI7XFPVWMr6x6reQc/UYpLvjBkkd0FR/vu2c5KWSEAvIK1ozVOl6C/RDspy
         Z6aG1Mpl1Ne8XOUCXCFbgP6uyEt95kvck81mZ4lZFm2qPcM909lNNbbuWuGCGPKC0BRY
         Kj/eXtUlU/jMe2v5/ENylRtF2QxkdiFkMdp6ZSAPHBB50nnKhVTpun7hH7nd1Tp5SeXo
         Y9j32CypV3x7t9wPAMeL55ewBXakLyDVcgWCdA5ZgHfCWraUJgoY4BgzYdEOGdKX0aX1
         8Vqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019551; x=1796624351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L58DRToP1KR5YOZq6KCs/JPIDfkwMp9rr+0aYMp3MlY=;
        b=xYWpk4+zoNjayajE/DaPHSLCj93KWGSmAXoAYD1ECMgrBq6B7FAkVPGELJx9Wohj9j
         02v97VCWPIvXICJkMriQNZLpbHCUm7nCwhpJCA0XLHQsPgaIFIdaKyCxYI0daVjVTs2u
         7NrlzUk2kjSxmqjgZXx9j6nyPGRejuEKo/zwX4XK2ei/M5wEYgYD6UgrglwfO8HGpUc6
         2FySL9fwAxWazDaKVrm7z9xhs5N3oWuBBxZ/0kQcSN509fg3jmutSrlyOp7Y9ZARDVoq
         766vNYUHWVomUknbFV14TS1+2gI9fmsDIwqLi+FIEnsed8GMUzAZMEVdfAVQFU/TsK77
         Bv+g==
X-Forwarded-Encrypted: i=1; AL+hErHapaEKLpZqPAWJea/CXq6FBeMlEXIaMxhNwMUjqOSdKMReDjryyH4/WoDSaisiAn5zUXI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+H7Y8g7CPX9Tc0hqSo+37i+UUYA46a9LmyVw6dbpbG84nxkxWv
	p/7ro5BJrBfvD5seJ/VU+3vkU9q3/5aU1VhvoIIyuifod6qivWgc3cdu
X-Gm-Gg: AZFdTZfJiogU5kctjLYnedm92363c5O/GiqRXMZ3H7RZdK6tZvJyfXGcCr57Krw3EFf
	75H2tTfmK2XqCIGz2NjMxCO+dIvp+4FVyNBkmqZOW41KHX3OTgNSRNWxlirT1RxNgFSpU0/i6JE
	YSrSXw1gngA5CcU3z+Hb1JT53G9kmv7TW98bXmPuF0npzb8vc4b3YdAvcw9cq9gqAFSQ/zmD4H8
	7muNgQ+1+3IgQRU2gJo4khnHTrvsCemIJDgX+5NKOanf0g7QHOsA7s7QXUDbO7Twwe7LFxko7wn
	FIQazJvv3ZSMPRwBeqe6OgUW/W7s0dStoVmFcAQs/sUxyNLisL/2fve0RTV7c9kSEJkdTYiE+yh
	nWmKls1ArPCFP+Ib7kclaC7zr1OzF4qsMXlQiWklGNQ4cWHJoaBnyyOJ0hLyzR019gnlOlmIwnb
	4zu3oVo5iwbP2q69DwwA9OMd1IiEVdUcNhGeYhpJQsrzPPS6NaJESzvM8nUFnG2O1H78HRjFAUI
	yUxrt3J5E+8IaI3VwmQERFVE7h6ekgJDXxMpX+5FhrOX04Gph4A0cNJ+YDfwKNYyi6P2JEZSW3c
	nw0G4EsXyAfsyPCjVPhUWyZIcHIcgh97v63Xl5TRgls3
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr45651161c88.20.1796019551049;
        Sun, 29 Nov 2026 22:19:11 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:19:10 -0800 (PST)
From: dineshkumarv85@gmail.com
To: Frank.Li@nxp.com,
	robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de
Cc: daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Dinesh kumar v <dineshkumarv85@gmail.com>
Subject: [PATCH v6 2/3] dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
Date: Mon, 30 Nov 2026 11:48:19 +0530
Message-Id: <20261130061820.66437-3-dineshkumarv85@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130061820.66437-1-dineshkumarv85@gmail.com>
References: <20261130061820.66437-1-dineshkumarv85@gmail.com>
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

From: Dinesh kumar v <dineshkumarv85@gmail.com>

Document the ADLINK LEC-iMX95 SMARC 2.1 computer-on-module
based on the NXP i.MX95 application processor.

The LEC-iMX95 module is mounted on the ADLINK I-Pi SMARC Plus
carrier board. The compatible string "adlink,lec-imx95-ipi-smarc"
identifies this module and carrier board combination, while
"adlink,lec-imx95" identifies the module itself.

Signed-off-by: Dinesh kumar v <dineshkumarv85@gmail.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index cb99fb74805b..9d3464da4dd3 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1577,6 +1577,12 @@ properties:
               - fsl,imx952-frdm           # i.MX952 FRDM Board
           - const: fsl,imx952
 
+      - description: ADLINK LEC-iMX95 SMARC module on I-Pi SMARC Plus carrier board
+        items:
+          - const: adlink,lec-imx95-ipi-smarc # LEC-iMX95 module on I-Pi SMARC Plus
+          - const: adlink,lec-imx95           # LEC-iMX95 SMARC module
+          - const: fsl,imx95
+
       - description: PHYTEC i.MX 95 FPSC based Boards
         items:
           - enum:
-- 
2.25.1

