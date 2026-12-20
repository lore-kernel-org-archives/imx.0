Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778993;
	b=HwaxX8kqdjy0ZxBeUMM2KCjXLhekl47xRbpMxSYFsYidWnkoVwIGnv2ySoJ6xvltj4F1
	 c0gLHBYpoK4OKI/QClMfPVDrhkXxShgaIaZjzkLG3EC8c+PDWae2Ko4bScXsBk8xqIKfp
	 ol0fVCWMm0tbw3qfZiGBKeJhPkEpCkLcqu6SqQmMVi3Sm+3H41Xf3iXntk4+yIf/omWTY
	 ScSgHJLn0TQkA4F7FYyrjQJgY+CDDmZm36cBjYFgosk9k79P2YlQsEXiFkKSXBvg25efJ
	 Z9M3I5xygxSNZ5XfBxB8mYrWXuyaGFcdjvk3ZZT+soKKDK0DU/Na0JFBJ2e8ARZD7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=;
	b=l7BSc9fp0+cY2MTQPcD/H5WEY4ifnD1Tc6A7EUuLYwKK01pPoXlBMeITYUbrteTfOspt
	 borNUFsMjKVWiG3OPCse5//Aa4lRYcyYm66wSwygY9nRkEp39o9KDHTRyLZuc1zyoMtQK
	 Z8NPhF1OOpdS/2vkHHdpYdmRyR3g/7anfE08dDh3xuD1RAxd3vt+CCM7tvSRyz6sn0Pw8
	 0GiK/0wkF7LBZmTOHPun88ML6Tw9xWchszq2tsJQxGQlbnXocy/zVm5N6LcZ8oLb+umsA
	 T8oRy+6IdEBjHqAPc3ucw/R6Ff03wC6Fz61Amyan8uWG+gXOBUi7QDM2oxNik/k1lYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg40Fy9b;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88C1606A335
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zg40Fy9b
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so2272111e0c.1
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778992; x=1798383792; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=;
        b=Zg40Fy9bYS7xVGwhlYtgB73UhbrjhangSXqjMOA+VKDTxlmUdeEnGbABUor4a2TkK+
         U1p5eriowU+M1RsFRL2itu8gnn/vTLn+Dy8lWickv8eNzSKCVklbo3lPODYq8qZbtlCn
         S4LuXO/QS8+4/ITXOPI9qMZMb2tRDyLaO+opGHCA7Q6RE3wPxrr0QtKDmydwKWPSZUHk
         8Ix/Sj1ILKwj8vfZll4oGYo5TAlMbkD1bVViJ98rynD9lc46W2WM7NZAEErqduC0OXB/
         S0SgUc5K6UFXnOxoDyW5cOI4O7NyBYmZzRW6ln7Yc763ReujnC28pa9AAZAXwI607muF
         Go9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778992; x=1798383792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j9FDw6L9onqRgVoAGwAYkPrWknYEw5n34E4h3jhT08c=;
        b=QKy8HLDlD8mco+W44TrmwmMG/FHEul1I22zgTA0fxgOvWA32hP435bGtenrh7lnWf0
         r6p5bpIcwssCacI5Sy1qPXgZeBKKGZaOMQEUFfXTQ7lkhwEWAfsLNtqf3N11XHNLjCaM
         9egalveUyh0ruExYMSNWntHKr7WKDgq1PAW/1PkpyzdT2zAmJXbiapW/v1PQztjYk1Jt
         /JUL1pO73QNb+qLVcc1K6z9skaIYIuHvgqHXq2KI+K4YkidIB9JB0VIJOuxQApzuSfIj
         1UzgpbUmpt/k/2iBK4jFyPKmfVdRVjBlMglWE4iKp7UgQq2OfX+dxCc96iiM7hjo73r7
         a1kA==
X-Forwarded-Encrypted: i=1; AL+hErG+iszrMA+qpenohoDMuXLWQ7gve/33d92QKbeSm6wQkw4tYXl0ryd8z+zHBOCb0omin/o=@lists.linux.dev
X-Gm-Message-State: AB4q+uGgW3iu5KU8e8qKnzyWfamkzY5e8mHlX0xAKgiuxbMvqxbBarqT
	Pnwmu0BYls0CDM106TTgfVKzspffvH15KthoVgzIM9a+F1Asr6a62PXT
X-Gm-Gg: AZFdTZetkiYAIl5WiuOaiHoNAFptJXplSHTR0bKgV0zXQcxq+3W1ynHK1N5flY4upra
	2lEshulG2hT1taUo/DOQylB6zSYW9DBUZ1+P7W31nDg8IGfQnVRE84JiFYqdMRyErW+UNy/FDuQ
	Erb0zfr6yo751eJVK8SecVPEqYVB0baU69Lc3z2UqzhIl8cK0Icbg/KZsUpOVL6yyrUZu1oPQ2L
	O9rJVqvkCP473ghSaZ0a4DOTAOCexztRFg3H0MJNOEdVUVZkAmq3ApzbCfRVoTCRMdglGYm1wYL
	lzpUaSIW3VV5h/u4kiHXG9KUg+os4Qdn7QXWQeeGV6ya+9NsauSODSq3+5YXvpx7VAYlXlBchwr
	TvvZ9SEGyiExqaj7ewpLX006tOsRt2ZK/KEDM5bMZDYGXetkQgfNKolCUqOLCmCpcUqjCfxYZYh
	VcDLeWD4l1wkTEBE7EG9c0DAKCzFottNVge8AbKeduOBhyVv1CETV5V9ih7xQmt/U6NDzcAefpD
	JsotszTO2QJQVI/X9gt9ngpqetwHTpA7mYaZyLt14KnUMmp6sRo/zFZClnEsq10kMwEC4xa+1BF
	kOMFbJc9FhxifAFQnhUfvRfGhu+mCLWOBmgVdJEN2zrDGuwtP6NqK5+2KAsJ8lCqBEyLWId5xHP
	NcbpsF/d4cTTanWqGngFLS5C0HhML1JuGx9l+dkCf8xfObpQZHYdGNf+ZCcoJe2cSjGNLoyaNAX
	NxCE4gNBasvXNmCHm9eLdNKA==
X-Received: by 2002:a05:6122:e250:b0:5f0:4697:f503 with SMTP id 71dfb90a1353d-5f1d8991160mr1444757e0c.19.1797778991872;
        Sun, 20 Dec 2026 07:03:11 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:11 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 3/6] ARM: imx: anatop: bail out if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:07 +0000
Message-ID: <20261220150110.17055-4-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

In imx_init_revision_from_anatop(), if either of_iomap() call for
anatop_base or src_base fails and returns NULL, WARN_ON() only logs a
warning and execution continues directly into readl_relaxed(), causing
a NULL pointer dereference.

Release the device node reference and return early if anatop_base fails
to map, and skip reading SRC_SBMR2 if src_base fails to map.

Fixes: 7006ba24c263 ("ARM: imx: do not use regmap_read for ANADIG_DIGPROG")
Fixes: c90dec00cc84 ("ARM: imx: add i.mx6ulz msl support")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tags.

 arch/arm/mach-imx/anatop.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/arch/arm/mach-imx/anatop.c b/arch/arm/mach-imx/anatop.c
index 7bb47eb3f..dc162f7e6 100644
--- a/arch/arm/mach-imx/anatop.c
+++ b/arch/arm/mach-imx/anatop.c
@@ -102,7 +102,10 @@ void __init imx_init_revision_from_anatop(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx6q-anatop");
 	anatop_base = of_iomap(np, 0);
-	WARN_ON(!anatop_base);
+	if (WARN_ON(!anatop_base)) {
+		of_node_put(np);
+		return;
+	}
 	if (of_device_is_compatible(np, "fsl,imx6sl-anatop"))
 		offset = ANADIG_DIGPROG_IMX6SL;
 	if (of_device_is_compatible(np, "fsl,imx7d-anatop"))
@@ -138,14 +141,15 @@ void __init imx_init_revision_from_anatop(void)
 						 "fsl,imx6ul-src");
 			src_base = of_iomap(src_np, 0);
 			of_node_put(src_np);
-			WARN_ON(!src_base);
-			sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
-			iounmap(src_base);
-
-			/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
-			if (sbmr2 & (1 << 6)) {
-				digprog &= ~(0xff << 16);
-				digprog |= (MXC_CPU_IMX6ULZ << 16);
+			if (!WARN_ON(!src_base)) {
+				sbmr2 = readl_relaxed(src_base + SRC_SBMR2);
+				iounmap(src_base);
+
+				/* src_sbmr2 bit 6 is to identify if it is i.MX6ULZ */
+				if (sbmr2 & (1 << 6)) {
+					digprog &= ~(0xff << 16);
+					digprog |= (MXC_CPU_IMX6ULZ << 16);
+				}
 			}
 		}
 	}
-- 
2.43.0
