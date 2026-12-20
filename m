Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782080;
	b=ebYLv5w/eOyLHnDHeJxq+2lkPTXhIMs5/bd9ELgaSeClz5w7Rvt2vjJxxvpJ/ZkseAu/
	 fdB5w79KvTbcFBQUYAemwJtWfrBAiaQqLJH/+wWoBOXcigmf+wjmxVvpNORBcIm8+Hvag
	 5qC5rTa47qIzw3z5JcWDUBJLrpvWgy0B6VmXLk0Tgk90FQkIkKrIgxS7yPZz5/wOoFeLl
	 p1JkyQ9RfomefrY67DY7kpeNGs1MSStWt1kodkcz7lfAxAEbx/zAPnAuKXHwXKXpXkVmk
	 MNc2jPB+KNaMVjC6DyqWNm4CBHY4xtlEGzL52q61o9qp1hlRZF3A0PtovcoHUp9HqKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=;
	b=uOBXYURUyQ24lR1YsGxoebRnOeoksazfc/GNaxdPlYWdudv9pLCISn0X0yo80uhCZ7Zf
	 ZC8J4wLH4//QZpoy1VxIRX8kbNHnJgLi8H4DkQ1CjgHyctA6eWGOvfVysyiL8ZTSYm89P
	 0MtgJyQXFrsbOgTFQvzG69emfawm0lG5j6CfL9VDxrsq8+T4DgEDKGna6/O8I0K9z3ZIF
	 hQ40imjQ0QzURkZ4l8RWGQLk2JVYNmpL743xoCZP0RudyWTY/X0rOcd4Xu5qRo+1u479v
	 V3kcIMl84nIdU9CAcoQTrqqtcoz6cbOsmQ85DKJoN3eFxBEuVdVCnTVQ6Rsc2yuVshw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jr1pFJvq;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FB7606A325
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 15:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FB7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jr1pFJvq
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso2123959e0c.0
        for <imx@lists.linux.dev>; Sun, 20 Dec 2026 07:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782079; x=1798386879; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=;
        b=Jr1pFJvqj2ViaZtIW+ynIAbRawglcVtobKSARKpLKkqnA6WN/zo3BZxRiORWqUrOTx
         OTsTBiQIoeI3T75wxJlHD5wPYAZLXWUlQq+hwH/WgLCkNsAFcD4EKCDN6xKtljngKs1s
         TOw/z482hhOw4ZT9KvJDp65pb5CdFug2UIZ5goypt+g0e0BiAVtvgzu24YPaKU/kmGbj
         WuHKMM6yefRRBP0mzHs6FnWRYuqcNkARMflrUJdNVsS62lIw34DX5hXlBDFNFVb83Dng
         f5a4DTGHaOzUmB3o06WLntfLQFxm2fLrroxs47CWXeTMJZOb7d5gWH52bsL621Y+UkGl
         1GtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782079; x=1798386879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=;
        b=UiGZYkgHbiaG56fgR/RrXstaU5wbzH7zwK02o+1FwkY7IGusM+nlPuskiYlXWzEdDa
         pdLj43OBDF+CrgadwisrZZqmU3g9MijPNbR8WSbh1/1mQYMvDtRoskezJ21Yp81y6MAr
         SxoKSIKYXH/Oq78C/4zToEMfmKMuxq2rbzoWdepbAhIX0iExdXDnY9MyTqaRZZz+bcjA
         lSuQ6RFc1++ao154CWnGT9CZ7sfE6OmJMzyoPju3JLOaqXVamTl2JMGVxn/yxlXjlCha
         ByG9LBflo7qjVh2V2n4Y9YMcMBQfZ33Dsjr1bfQCuAUW7z4j7q7zrT1EitLOY/zWGuL+
         VICQ==
X-Forwarded-Encrypted: i=1; AL+hErELruND+Q3PNACwuydNequdDxh3leWCVh4dAEmG/6CpkoCaXfuUcFc8OiLgIdReeGa5I9A=@lists.linux.dev
X-Gm-Message-State: AB4q+uFJ7IMZVwB6gZpt4zwReQGG3v2TjE3rSR9uGDLQqQsY6ouPT3ru
	36ZATHUsKIp5b0XDBU1y+u59bLCZGkLX/SP9pEQYo9QMb1AnT1ai0jir
X-Gm-Gg: AZFdTZcWn9UdJAoUOs895KailEkB3btbp82V/GZW7Gg9E4t6C+pSkLWtpcQY8A6F+Oy
	iYll5qiTpya11OX+D02XFKeZOU+rkgpzlDAugtamIcybeC0wt/5weA1CJYB0QUxzmPeHfzCDTgI
	6o3UjQJmsxJCXqxxcvSJA6CEBwWKQ7nCpCRiynnxhFEDq+rhQ/D04zWZSO9P5ljOa1LK7pTfVXV
	sJRJxXHhVB1UmAkC0EOfvI13Kw+ott1d0UdiLo8IkgAzL80GPDmFmYJKSHBsDrPxUVh/uKEk5dX
	LO2TP0vso/lCCyR+IS3LuiCly+ftazgJtL2/kxf3Fggi0bkvyIaPSM2j19szINPECxK7RKB086W
	MqYqsCOPT2lwC0aeIYO5XmfxUygHgJjMe7xXb6ovF/zoyCXdwoSdnL+DJl6md5VpRCme5vgJ/Qf
	gHr6Gw8QbQXt0aZT5QFzOJa2f48lLlSF1WB7gHuIccp+UR3Kd37JK3RsV/2yGa5z8W87hgW+kME
	2wIgtueCoWSrlWUX3ZhC0ZeC7QtwIZZHQir4ZkBlKpw9ml+RNV6sdwUn5oa2ialpKw4KVLAWzoJ
	webD26sItB5cOPwJq7au7Obl5cDiTtbGQ9UeLPa2SKzWdoWq44oJrH6xWgsChxeg6CYbcPG1ju0
	+oJTvo7x3qMKHrWRvNkhV+Itwwr1YISuiNKM8pS/BD339YhQMiLW5JjyEGWgVRzwlXkRuGg3PAY
	LTBu3climEHfeWhTts2BXdK3ToYGvM7M3nHGp9BO04W/0=
X-Received: by 2002:a05:6122:4895:b0:5f0:38eb:654d with SMTP id 71dfb90a1353d-5f1d8998df8mr1448176e0c.18.1797782078674;
        Sun, 20 Dec 2026 07:54:38 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029133sm1217240e0c.9.2026.12.20.07.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:54:38 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: linux@armlinux.org.uk,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] ARM: mxs: bail out if of_iomap() fails in mxs_get_soc_id()
Date: Sun, 20 Dec 2026 15:54:20 +0000
Message-ID: <20261220155420.26811-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220153842.26081-1-davemadmaxxx@gmail.com>
References: <20261220153842.26081-1-davemadmaxxx@gmail.com>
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

In mxs_get_soc_id(), if of_iomap() fails and returns NULL,
WARN_ON(!digctl_base) only logs a warning and execution continues
directly into readl(digctl_base + HW_DIGCTL_CHIPID), causing a NULL
pointer dereference.

Release the device node reference and return "Unknown" when of_iomap()
fails.

Fixes: 2046338dcbc6 ("ARM: mxs: Use soc bus infrastructure")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

 arch/arm/mach-mxs/mach-mxs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-mxs/mach-mxs.c b/arch/arm/mach-mxs/mach-mxs.c
index c8231a480..69373d78b 100644
--- a/arch/arm/mach-mxs/mach-mxs.c
+++ b/arch/arm/mach-mxs/mach-mxs.c
@@ -286,7 +286,10 @@ static const char __init *mxs_get_soc_id(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx23-digctl");
 	digctl_base = of_iomap(np, 0);
-	WARN_ON(!digctl_base);
+	if (WARN_ON(!digctl_base)) {
+		of_node_put(np);
+		return "Unknown";
+	}
 
 	chipid = readl(digctl_base + HW_DIGCTL_CHIPID);
 	socid = chipid & HW_DIGCTL_CHIPID_MASK;
-- 
2.43.0
