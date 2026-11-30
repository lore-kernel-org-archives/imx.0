Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019545;
	b=3gfc/5LCOXc3FS81wki5/dDEus/5NMHLsTbFXwsZn/AhlHHKR026cIKh2LYniZJMxT91
	 rXxIDZ2kouHhCSp+ftAcEGU7jLIn7Vt9kyaLjnItKzbRka+fLh1pFoON97V1O6s89FMuN
	 1fKrVALGkeHkTVx7rth+YIekgsuhOu6K8LURLsSnnvif3QCS2iI5fjirZaH4k/0NXCeUX
	 TWv7ALuWgrraNHTG26ryOi5/YM69cKb5EpHZvrp/bjn0MU4RamaxWvd5G80Jlyi5OdJeR
	 Yg00+vPrKrhmDnSqyyB8Q551iJBVEwBZqwaViOGO5Up7bgL9KFLLERUJ5pzMM3yNTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=;
	b=k+sB4MNjhm9HfmF8jqeHhs63447szHDt4C0wlcacrG1E77Cb/qqh6yWm35BoHBv3CLkK
	 hNBwj1DIMYDwJTyto1Vxjuup3V34wnJsAlNrvlo8LFyCG1neL9iupDv5o7Oz4ZQiwgM+6
	 gFBT8CWQqViOXQsYbygfnsKgxAmWk88KTtU7Et1sDx/OLnHROr9P0BUqZ5cFUK1smzPvW
	 SduXdtQnZsO16YMiw/q498EpVGmi/hkzuw8RLVIw1deC0Igfee1GeZwIAm6XjdZFHwAcs
	 a5gvid0oWQ4SaRHUlmC5RgggdLqK3sz8rYST+6b52BjNrJ85HZbTn6eM+p5fJLoXIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyIPufJl;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459F6606A31C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 06:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459F6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyIPufJl
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b563e5cbc3so1201876c88.0
        for <imx@lists.linux.dev>; Sun, 29 Nov 2026 22:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019544; x=1796624344; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=;
        b=YyIPufJluFBnJpl73rpNfV3l4dnsvxlaFJq26qi8ISmsZOUdr0NS0zQQ+qSkP2z0nx
         HaV18i9wq7PqcyyPLZlG0ZS31/lV7h8gQdVWW6XpkBeVHbLUmda6bo1k6XWN/SIJENbs
         06loEdlxI0ziaaLm96FwSm4itzeyG2fC8wOxXJm71wz88lFY6VtBC8+LeduKmK8/pWDd
         TXuhzA+8LwkeS26FvgGVISACTwlRlHF3TgGV6ghFmRMWuf00qT1aRBtpAIAx+nrNfcEm
         zH5LWUCuXVKLz70hA3Z6T2CICLJUcfmsx/nIvQXQVRBiTdsVvM0V/p4sLuZdjBaKyTKf
         ly3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019544; x=1796624344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=;
        b=V4Q9MPPWixXw3oveT6gnEVfaZlAF2+aK6DQpoKdIQAKnkiW40ESSgKejmD2pL7tD7f
         fm8Qf35jZRhH+RJXDuupDfJlEl/17e2CS8bG+0dpauDdx6weSg1i0P3bLvV6IxoteZkU
         nB7lboIsdEIRTsb7c6MVnWqNUtfMDaSrn6elt7UWPZTSUGk41Z4ZTpdPBNiq1M4TDJMO
         X9gE2Oq7NfjtcCjt5Gwy3JTTGp0/bTnzidauwpCQzhPlQ68P3la9+/LewBL/MUmNpFBZ
         TKSckQs84BqZyU7s5MTFfZ91FiejNVFnH6lFDXR7B4tS5aIQu1/C1trXZzTVcZLGcRbJ
         xMpg==
X-Forwarded-Encrypted: i=1; AL+hErHKAXlhKAfA61Ro4HfFYB+XFTW2upHM8sL0QK8+aK2moX3FkRINcpXyXoyp/deqEIAehno=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Mx3kR7d0M6bKdP3QYDCBaQ0cNsGEY7DFIRp3XoraWxBi5rwGK
	TDJiK+JqXTxuXds7ZZxBHqtuiNy8oa3DN56nbcb36L8ki9NrlQO4UQPV
X-Gm-Gg: AZFdTZdEl6XuU2O+z7K2ZY0hcaL2OJguc7YnsyaVmVid3oiGoG28wYsARdOqFmHfGXm
	BvH/6I4aQ/VItU/NBTdZ7wRzGT4WVngi5MvK0tX/Owo7SYGhMvno5Bg/WNwF5Lvp21yOCGSpDgE
	WlAoygzD5m2cGs1xHNdCAyloiTgAjsn1r1n0xHjmRdF3e0NMkwzuxPYkLhdS9OiReJOPo0oGTE5
	jn0b86/mZtHhHk3mc10/4LmiXI4iWq9G+EQ5ILi+7YIsg3FgnIdGoiHMMSCuckgs8EtXWyQUfq9
	5x1lKT96jQw6AWJO7bJspPeUer4xM43qf5d7hYmQAo/38CiuQsF/QxCnxyzVv5phbhJH9kB32xu
	VrKvYZgy/T2A9JwxpbU0xVzGPYW0amlURwstXpuVQWA92JpTGsPzFe1xFeqDpjHsKFqvWgKd6MR
	r9pX49idxrWoNLHC3t0Dx75mXXYr0psgroL2huNXvHqlXnA9CTiNfZQH/k0E31X47QcuVo2vJIE
	0WG+DCoSgZ80rmXB22U3Nt6ZkLe9Kq8Gz/4e6os2dDm+K01nxzl94o73pQYRrZjfrrGyDe1XWd6
	WCC/SDLgBayvm/NH02bPiA/kUH4V8alwRQP8H+HEF9Er
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr29659547c88.4.1796019544186;
        Sun, 29 Nov 2026 22:19:04 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:19:03 -0800 (PST)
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
	Dinesh kumar v <dineshkumarv85@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: Add ADLINK
Date: Mon, 30 Nov 2026 11:48:18 +0530
Message-Id: <20261130061820.66437-2-dineshkumarv85@gmail.com>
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

Add the ADLINK Technology vendor prefix for device tree compatible strings.

Signed-off-by: Dinesh kumar v <dineshkumarv85@gmail.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index e467da45cd7a..162a4a9d8c18 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -68,6 +68,8 @@ patternProperties:
     description: Analog Devices, Inc.
   "^adieng,.*":
     description: ADI Engineering, Inc.
+  "^adlink,.*":
+    description: ADLINK Technology Inc.
   "^admatec,.*":
     description: admatec GmbH
   "^advantech,.*":
-- 
2.25.1

