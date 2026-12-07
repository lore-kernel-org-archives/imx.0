Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671826;
	b=E41I4yPbAIW8U0p/y38gKnWPaVGQxtHdgwvFCZ30MJAY3I0w/JCm6xHrTj6Q9pDL1GVf
	 tKLTTnzkN1ZEItqOqjjfoZwzVSOzoRODcqorY6+Bm5mZ6+AjLzBLR2VB0BoFVk5YiXO38
	 99zrREP2oZMQ3w6EOfLkDmnX83n1wffQnt2rEpWVGg4Y4MpqzZnw2kvSnunQuFiaLaD4E
	 ZAv4ka3OKxynUog/sZryVJdkE5Q7TJH2IPp3M5RTqsnkl4ar6xJF7Hs35vEJFMSS0TVM2
	 ju+1QdqKThQtJGtfNdCuq/DGf9sV1g8TY5m7x5bI1eqd/YFSNpjuxb9AWQyaAukE0uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=;
	b=DlcsKtyU2adTgmU9ife0Gmg1I+bcgv+qqSO1NuW/xFeORrBIV4qP2p+5AgYbf/YqOekE
	 OcFiCnpp59SsIj1Zd8V1H713eCF2Ftmedm+sdAnXqiQ9+9RLIy6zJEVivgHHkCMamRt2A
	 9dXqM87662GHrE2/AnnYMpj3t7RQ7poZ/nQwA4oTHcTtfvxw3sPUtn1PO0xUkhu7Wnlk5
	 MUPyJB7qk7d2/4E4SDpJBdki/uRK1DXcBafUpuGArtbrlDdhDPNyrgwchWWDi3fYTTqzJ
	 9/8vtuLGogFs82HY5pWcuiYhO2IzTlbeRNBzPKzfLcvkcxkTFz6PvZ8oZLCZjldy1gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYu+ybeQ;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8BC606A333
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 19:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8BC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYu+ybeQ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so4414426c88.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 11:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671825; x=1797276625; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=;
        b=TYu+ybeQy1or7ohIwjfQX74Gk2rIhIktWdVhAmeTLfZ6b8B7oZCSMKHOz8Q5n7USYX
         ZcB+QBhpTYH2rhj0DblrjSVeFvKsVv2lHSHQcUh2QVAyujL8l/v1rminU/IZ9BpnNPZ+
         kqAaJM/+WXbQ5wBTS7nMWx3JhQYr8jsv8NVkNbIFEHehfP8ChDuDTyk9ex30+VhPVOVP
         Wj5yVyHIIB6ou1s9MmUeTPU4nqDC41m1mr9biZLuekhxBT6DV2zRoF2apaqH9jBp0bvS
         z0ZPh8Xt5K7GsnfsEMfpF0e4iYIuHVIFwhndZ/Da4AESpKezWHkWPyrqt98ZPwH+44VL
         LG5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671825; x=1797276625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RuKEMQc07mOTDMZxfJRc4cbQLynx58ZGrdazPpgndws=;
        b=DFo2vi4siRQsWQ2Ol+X6wWsGy4xAvMRgeWZVTMQwJs6Lzsq4RNTurBFEYs47TswtiS
         vxn0ArS+iDCwztUYa1Hqi8p9JdgiiWi+ofMS5kqfZaWd8bsohCjvRxY5wdFVVO/Qv376
         OVj9HbvBWkjUtR+MpIIorYYZqKCQBA0nrueF9RX3ng5C2ni15/W6f1dl5H6Iq+VfzDQ3
         Vam4PuvWfAVqeM4SO5SKIJIhaFOjWdyhfce6JmoQBytoqa9RcAffQNHNAHpOOYPEpPr+
         xUhO3J6S5dI5BK5aDs50+WEJ3s9cFpuGTowr+H7rUi7jp5Cn4+oIU/ZtjsClBEAUAYcr
         pMGA==
X-Forwarded-Encrypted: i=1; AL+hErF11eLFE+JKOGnm5BLlkYQoFkCKQ8he2X0hR65dTvfLmogNMzkmzNlzjfkzn1XAENpNsFw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHi9/h5o2O7pqtTRQnT84k9q/6RnHj3XZ+TvqpdQBI37F+HBgMS
	6KewphjOoH8L4IT+zNbs5jiByYdYWFCRPiaHbLHd/rlSws0yzGoWnwtu59is9A==
X-Gm-Gg: AZFdTZfkDQfFogvJTgjCeFswqvA6ruWjpiNqPm0XUZzZodiM4GIfFXwbiGiHvN6Nk8x
	56cZ04zAy2wztjeBQ8qIYPFScN6yxJnYP29pHUuv5qKosxdAMEPWYvQpipm86hG+ZspcTJHp7VH
	1D/Ruk4RnQhmnJ/KF3CrZVXRh9+ZtyDsA1eYNLT0P5nPcl2tFh8ZPe1AGnk4qSUyY5FHVUcNsrp
	DT8/Xr3kivsy4QAyu58T1aSc8n4M2waKnDusLtwaN66LfM0wRpZHi7Ic0Gd+zEbyzG57uL1OTZm
	uN+OGkKMdQCNB9CWUEhU211wFUvqj8NtaXp69SqsaUmujVbMoeIzTRaNOnx+D770ZpBCKrZZq5Q
	8mk9+hjH6d4kpgzZWJ0cd97EoG9DjYaalb3LupuYXgdrO5Fs37xSq+ofym+f4+vqt4hHnYRDELS
	FahWpsX78GbvdkMMiX5PJAsZ6XFbPzhK3uvwchkxzaX46TxanSPPLwYIrlO0EFJxZRGfw0FAlgd
	LuUiZ8a6Hml8cC+Em4+7NKmJ10B4QUeVCmfLAKcNGob5edIADYuDDx8x2Y2uHjS+sAcouImu3Q9
	djEXLFmvcqeTc7cN8KSqRVsQu86XU2Nug2JTnFz8g6Na683CK0Y5fBKZuFbgXYuVnz04Tn5+emM
	Zp55AyChnk41o1jX2IDttVQ6mrMhqt+F4OMM/46luDT1D
X-Received: by 2002:a05:693c:41c1:20b0:387:717a:9086 with SMTP id 5a478bee46e88-387717a95a2mr6878245eec.21.1796671824528;
        Mon, 07 Dec 2026 11:30:24 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:6177:86f8:ca5a:e0b8:817c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm48974087eec.14.2026.12.07.11.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:30:23 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented 'gp-gpios'
Date: Mon,  7 Dec 2026 16:30:10 -0300
Message-ID: <20261207193010.158276-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The 'gp-gpios' property is not document in ovti,ov5642.yaml.

Remove it to avoid the following dt-schema warning:

'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
index 308db8af7371..a94428e3c25f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
@@ -366,7 +366,6 @@ ov5642: camera@42 {
 		reg = <0x42>;
 		reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
 		powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
-		gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
 		status = "disabled";
 
 		port {
-- 
2.43.0

