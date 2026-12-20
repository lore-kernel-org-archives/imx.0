Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777590;
	b=aVRCYRBnKBbnXLkOZk3EGL21XsA2C/kzjlDXllRNcfCQaX4TLQ49Gjcb24W2YHjDbPbN
	 fhEfMJCDDcRPCD5XvgVZsHfQd7ap6P83YDffZlQS39WtfO7Kzp7+gsLdb/GBBhkGxMACj
	 BTO9mOsKUEG+DtPr9uA4zG6JnEUtpx4kgaPA5Vjv0UAdgJV6oTFSXW24TAhP4FExS0Nhc
	 rJ3M8MpV6RyU53qrj4Pt3wFswVfeshBMaqZiIbRPIMuGoQoiHLZ/8buid0CvNtDUQ8O7i
	 X6PY/6X/NsYI2nYw2jZm6A2fnh2JEq/grptvfSRzthHir82ScwEL7XTyjXuPo3YTKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=;
	b=y7Dg1HByhYdugT+1QRZ8r8jKCztaJ6BbuPTqxmhauzcRW97KcGDayrBNLcRHEetHwHF+
	 XenunCSaFTcyVOvQL0qkWQzpZD4JJ5MIjfijfrZtaSMEturt3tbatkgX7vjRjoyryvC2T
	 oic7/1glciA47VBzy7rVN2kpr9nLqkHJolu2vZEvd8Pc5DwEJfoJLrZHTSBh4Z7jFMn1W
	 MqIBa4neqvwT+rH8xAqkSIoXy7XA3B1UZluA1/ap2mKGqTO7jtg/01Fz9ZAyAo2hIZige
	 0xmV2cj9Q7mCXnna06yKqbQXYnAg8ZfS9z0o2jnFir3qUW0Zs1HEzc6It/HnYoyYh+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynJbzuEk;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E940606A336
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E940606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynJbzuEk
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so622172e0c.0
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 06:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777589; x=1798382389; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=;
        b=ynJbzuEkkbmYUNapyrOfqh+lpPIkG9MZXlyyAhgv116Ue+hAluitX4olEj5QgDEBaC
         cnGbapHaxutZM1Kbxls3ip8uUDKfUpC2XY/SB70HdHg6KQAZxenZBopvyMjys+8uoqDZ
         FTgEQvygr6WVL1ytMl3So7IpT+ybHTGGbb/E0TvPkOT+qEMM0DH/pQGqjOGuq+vIvcnb
         F7nHqgkqHtMZQwhbQFdnvCcI29E/D5k6KkWoYjCyT+bxZIzfqe72eWYr8s8mG5JjzzpB
         q03mO8AF88RuA3rk/sekB4aOQcPwWxjOEgRpK8duKZGkOdL9JiC8yCoMDUTdqa68ggoH
         y7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777589; x=1798382389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=;
        b=l02nZyVEHZq4ajqx9grRMf+Gdcgqvikuyfp4H9FyESzFo32KsnbYb42PJkEqTWvlii
         kOhAjpvOp2y/HSNF+Lh82nNLd1uJdycWQNR6SjDiPkv56gi9+ns2OKWlyikdiNWWEod+
         aVOfWH66phftwMtoDv/QHRbTse5M+KrL0mqnv0vE3XHqCNGA8mB1vcU2bXZZYOtAbdlt
         6Pywak4V7RZBrlfyWFRTc+ErIYqogvDadpaAjb50yG6o/++LilFko8pUmsVcKH1Y5SJm
         gQ8EKMcft0PYhtv+RlXDbi+3/MNEIYaR2yPlRSW1YqUTcgiNpNl6v181FCT+ckOE8iBT
         vaJg==
X-Forwarded-Encrypted: i=1; AL+hErEyT7q9eWIXM1CsNIDrU7bJx00RW//qGqV+67OzLLwg5eNLQY9kUJKsLfanE+kNHqcwf78=@lists.linux.dev
X-Gm-Message-State: AB4q+uE76yNwJ+ueFXfk/L+q5qEtX/x1nqEvvUBiYNFbMCiaaqEYZwVd
	p/lws5HJrovFA7OggoNrWzNouQs9gPjzwcHojoaimBb8HHxmSbX76eRYVO8IjfMAIJc=
X-Gm-Gg: AZFdTZdxJMp8bp2gcyYjbnDvQriXw+Xm0tdGWloCqwiBq0+g6/MJL6HQwvHfpq8Rapd
	QCc6bZKPfzEti5+3++OSkYPjaQ57CTcacOQ8D8ghl+AHCIoj2N1axXcfEh8LN9ALVB/O68E2ECA
	Xsf8y1hFsX6qzflYXiyetnKOpsLNTGjOjSsHXpk1RmEp5IDbyXi2l0I300oi0mjaQo9H2BUAa/V
	DFCGPT494g/E57vVE+Z3Etp6TM/PbfAQhqNrXPojuYSW2J4rddIOy3rhL2HZ/16wXaLXcycSQq8
	B69HceHL7erPwpQ9ZLErdaUpoWqTX371c5/sMaZoeGA+IoE7LBHd5TcQm9Z9yThcXt8rAO06f1b
	pDoM2Xhxjo/N/ViunBsff8L0I4MlV1Ym0/InCXGTY2uBs5dDkgMMXezSWfqEQw1uUrfnuL2LU6F
	A1v8GYHv78bI0WumV4cv+qpWTSTBb0WTXiKxAa2mV6P0zWtOnEfCDSy2EEG/d/zuqPr7WJ4Q5uI
	45FoOm62vvT3t3OjrpfhSzrrblEu/+qYlzkqqBtdYJ06/fJGX88xLZIKsSRHjbgRy6NxM5Qx9CL
	Gau5BX6P4A2YWRdB26Y8RgSwjaHCzkvP4NBpkbzN4I2mq7hb8bpLgedi01QZJXByHe5p3EvbBxj
	rDyc0tQEAv2UbKkH49snuMqxD+TyFCackyk33t8/OfHABYBMoHrJ9Vimx+Y4DTjpLCM5dzR+BkW
	mqO9QKmMq7F95Z9dTaFor0lA==
X-Received: by 2002:a05:6122:614a:b0:5f1:c7c3:2081 with SMTP id 71dfb90a1353d-5f1d879920emr1171121e0c.0.1797777588849;
        Sun, 20 Dec 2026 06:39:48 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:48 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 1/6] ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
Date: Sun, 20 Dec 2026 14:39:21 +0000
Message-ID: <20261220143926.15706-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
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

