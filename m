Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778995;
	b=IdniqQYlS5yW3bi29CxNRg9yQ7H25pO58WHsLoBVn4DFwwsCZYcOYYPQi2IgoGILimhq
	 W6LanPxG903AKsyyKVOqVoNOWuTr7MPETT3ADFQPjaMnuWTQ8m4dhDMSxjg58L8C20/cu
	 U7/MMbE9Z01pA8u0GbxkcdLQFu7HLBPUFnyix4N6ZBP3MOq6waUflkKAC2+nqrpPz0WFm
	 9Yt8kkb/QJH+VsEIZ4u85n0UcAtN90j1enz1kmuxE0XV9xfg7c+TEW6l7hlUqfphhkMLm
	 73+NDz7BCSzlvIt8x5mA8Qw2Sz7OOc72Ksr/t/Q/4fRc2MXWHQ116t1bla3M/DVoIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=;
	b=uKD6gKvFLx+0fkcw5LEkxDjJdyLAN8ngP2e0tU5ZIOBLxgmy42aiL6Hqm/lRMVJOjnsU
	 AMbSr81Qwucm89MiLAezxG3RWa5mjBEH6fKgSLiJ638Ih4SeEKt9MmJMuuuxalVhBBtF+
	 r9Dbz8nAZdDruCLRJHZ0WpAGCN7D8zlf3l4AYABpZbg0azcKJeyL9pJZ7CF3U7RzrDaKM
	 74zEeeT1LS5mZKthFJBd/LGPDCX7vUkOdMgrEInvAnS/hMYtVt0552KW+TFNQGS60FHV7
	 wHS1Op/tvwBthpf0nyQ/tNcmpqgfOOnel+V8HhW1+LMxUkROiFHibrUouha3XhAAzUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fs20D4kY;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B45606A336
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B45606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fs20D4kY
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9528b562a48so97230985a.1
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778993; x=1798383793; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=;
        b=fs20D4kY2Gtbrkx61topIvAceS6t/QsE17r91fLZBasuD3z0Y+4RRrmYPbzDstqvTA
         GTeakohWMILfjxNmKZp+tuWGmgfTZfiVEqQL3xRgP2qGik+Z0/aK+P6oP7/+ZbZ/IKCj
         j8oYCVcu57rqA2h3WU1b+XBA60qOg1Dscjyd0eXGvhzO6vdcwBFq2aqRAZQKfaMH/O+s
         EwKPJxSdboBJG9u0SMt9I15KsagQhtltGE7Tq/E/6VatQY1a42oi/dJnjcsOYdGHlcgy
         bTlVRpGCmqJ2a+n+b7q8b3id3KvKsgK/FO/4vSJqdZm874VVSyMrT1QrvWJALdC7mb5i
         Og3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778993; x=1798383793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=;
        b=pUiDJ/cLRqhgpcugalDO+obrgOHsZJsswatL5tYwJ6og3K1SjJ8T8giFZpovtf3ry+
         +m0nuCqDl43lx3wMKbfYBrsrvhUyES9gsq8jF77Xk8CoWhNEIZMbBPkFw0wMcsaSzZvA
         p/uiV5QQ2b7FATQovqJ4h/qVAyd/6KwnsMasN4sKeIFv53QT2OeymtOTnzytljPSR1g+
         AXP8lUluPRNj1qxMTpK4j0XdnaukMP/8SDAJxIlbSiHZB76/8uKyMPqTPTCO4J1Txo8Z
         Fa+g4pGF5HGPbK1Q+BTQPhX28oCeR/J/OrpWg+XbhiMugtWvPHtFjt4unat+u2PBD1JO
         N61w==
X-Forwarded-Encrypted: i=1; AL+hErHNFl6tr5SAKpYETPy1JjGUrgPl4Ru8MKr3Hu+78fvyKXN/H1AARU+VfXOJS/ybefsQ59I=@lists.linux.dev
X-Gm-Message-State: AB4q+uFlfa3qP+onZ1YTL95rYtxKAD2lQhxZ8ifO7ulm5KQmIJgcX5UP
	TV7/XM+s+8xKPfmD4URsKxup9Uoqvu2HHVe/WFbM2htTryTQQPQsLoUxiZfXzIRtmgk=
X-Gm-Gg: AZFdTZfTYWaaY9s7fNasZtnzvva8sv7i9KxfBv6qiBGoLV67OzibW5+g9zdh32fa1kt
	lhIgO+NBIYTyJf0ybkdnwFbVJ7nS5Y0K7v5MB5QQlRvSzmbaMP31daYLT1nAOHGX5v74XntRCSy
	i1yIDpXqAJp9ZKgbr21bPHjQJDwU2tl+Gp+6SEQES04g9bf5wwTTeA+Di7tpyGObBSyAEpfn1lr
	oiFq3Y4AiSZhTJK/1SYSAG5GFdip3Zv2Vh0tfJr/k7LWPXsM+1EC65PCi9qKa5hjgT17U57uBmC
	Re3OqRPkPgeaUvRtecStv1+KN4hQqIsfImrJZClYjWgjg2NHuds0Plk/w9FFfVlk0D8jgNc7lA0
	jsoUk/IsCuACkkFhZ5qMxIoE7koXhROoXXp841KgXTirIcyVAKwxgmVRKY3BKZvj1Cwcr7KWMRK
	DJwPHehd2M2b0R0sH22Tyey8Ee3sSR4wwHIJmW8ke/YsfizPs6CFLmU5U4frjWjZXLoMKH1Zr+q
	6I4EQt88dVnBpWQJoECqPKHD5AObun+87MzD1qTdCxWC3XXsAaSzgKzM1lq3dexbnloZGBps+Nk
	DiZBo+XbJbOC+44E0nl5z/TzbUCi0RUtsckeZMaFXADRIEi0VtJ2M/Tqmilk+Bhixr8RepSEpdu
	c6lvtL1OQgyC2bNTJo8/WsdhuH/2wSkfxXhmdCRjmQ0B7Rbd5uTFuLKgA+DbWxoYtkn5I6MToMg
	oAQZdnBokQDTdtaeK2VvetVfYhShMJbXLWuE7oHFeX7WI=
X-Received: by 2002:a05:6122:e46e:b0:5f0:4edf:9e9a with SMTP id 71dfb90a1353d-5f1d896c9d9mr1248882e0c.16.1797778959974;
        Sun, 20 Dec 2026 07:02:39 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:02:39 -0800 (PST)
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
Subject: [PATCH v2 1/6] ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
Date: Sun, 20 Dec 2026 15:01:05 +0000
Message-ID: <20261220150110.17055-2-davemadmaxxx@gmail.com>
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

In imx6q_suspend_init(), __arm_ioremap_exec() can fail and return NULL,
but its return value is not checked before memset(suspend_ocram_base, ...)
is called, leading to a NULL pointer dereference.

Check for a NULL return value, free the allocated OCRAM pool buffer,
set ret to -ENOMEM, and jump to put_device to release the device and
device-tree node references.

Fixes: df595746fa69 ("ARM: imx: add suspend in ocram support for i.mx6q")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

 arch/arm/mach-imx/pm-imx6.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/mach-imx/pm-imx6.c b/arch/arm/mach-imx/pm-imx6.c
index 3c73e2cdb..affb8469a 100644
--- a/arch/arm/mach-imx/pm-imx6.c
+++ b/arch/arm/mach-imx/pm-imx6.c
@@ -523,6 +523,12 @@ static int __init imx6q_suspend_init(const struct imx6_pm_socdata *socdata)
 
 	suspend_ocram_base = __arm_ioremap_exec(ocram_pbase,
 		MX6Q_SUSPEND_OCRAM_SIZE, false);
+	if (!suspend_ocram_base) {
+		pr_warn("%s: __arm_ioremap_exec failed!\n", __func__);
+		gen_pool_free(ocram_pool, ocram_base, MX6Q_SUSPEND_OCRAM_SIZE);
+		ret = -ENOMEM;
+		goto put_device;
+	}
 
 	memset(suspend_ocram_base, 0, sizeof(*pm_info));
 	pm_info = suspend_ocram_base;
-- 
2.43.0
