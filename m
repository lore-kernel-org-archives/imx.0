Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927709;
	b=jAyvt0xSlVw9Y/xtP7jNZpBUDwsNAp4Ykg5Ut/kilIoT4gWvsxUKHWJTp/0EQDde5Cc5
	 9pXMihTqtJDRJkhPT+79a0Oiu2z7tRSCk6CTmW3tW3xecTri58CIlG3wyeENq49tNnV1Y
	 atfgmDo216mvElUHLuRYcxQwlSPPxmQ0k4vMoju9PlySfIFYmprJ0PQ0skdU/BdAcMXZz
	 VlhKpHDhy2WZy1lKhCkJc8kVZl7sIiG5Kw2xOksCnvgdveRzK+HcCIWm+tyShVROck62/
	 w0FbAcOqiuhQ6mNMYyDG4gqNX6Azw1byFkNW4y/O7a0VH/iNAXcw4peaI7hVDMf1Fpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=;
	b=zedbBp+YmYl8X+l8KGRgh6ZFFKVjN3ZppXisg4R7RUg4dqShVkFcjAwMKlUXwN180TNA
	 /wQ0x+7P+iOeRNpS01S/kiub6wfhlBS+mCApnAwEXNFh87KQbNySHePBB0CIVZs4mNyqh
	 egQrpQU+s50VlAJRbhM2lmY1VwtHyemtbJlpHMStsdQ4EGHrOxpGmy2CangbYosrHk9am
	 sG6/qbHugzzmXzLMzGoeVpFTFl5E4mdftuldK62JuXT5cN2uPJg+xchtO0PYy+EU8myNX
	 VmFxog4JAvivWVMcJkRNpqtDNGUaAH3wzLcRaEDW02nmATguhzRFZiGOO7hkmQGpZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eA33UcmL;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF8A606A31A
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 08:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eA33UcmL
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so247235b3a.0
        for <imx@lists.linux.dev>; Tue, 22 Dec 2026 00:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797927708; x=1798532508; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=;
        b=eA33UcmLVc2H8V1GpccoMEYFJBYr5r8DUd+YKJhD84svvERRbMMIiaODW8H209U5M8
         LgspzrHEX6FiCYwJyym9mFHhwG3YUvxFMzgFpWR7FP1dUOjmYwoS9TEfhb5nJXJ5DEd8
         94lwXQVzL7mv7wMvTVbJqo4ng0cXz2X1MwYYiayZXverOlWEzmClbfnXjecwm9bB5p51
         lhCHZjXZz03NwmeYt6K+GvnxjTO8Am2umPmxY+RXU7PCg8yWkZYCouDNJYpX2ZuDiyyL
         V7Z+HsLC2oSXwr4t3B7xFYh5eEnTL/iVEDQsK+LNWb14X3n/4q/4ERFPMimPmroDAiYr
         1F2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927708; x=1798532508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BAYi+csWS2syox6288cZnByx2SzWKSuIe90uqZgLFGo=;
        b=xpYlZB23ray8Y3OqszUMFoxvvuS8tgnCh+tQARoD3FH1Z012sMmwz2yQsC4INzhpes
         gFsUHjnMq1odpH8qCAoq/sHjJgSGqetNjFj1r/SaonYDf66A/14IhJaBs5ozoxUqZP9+
         S5lrxGekUl7JrW0xX3Icfd98CDogV9vWygxoKz9duNyI9M3c7LSAdCD8lU+qJEFvWIVG
         LinKghQqU+XkL7jprILGepf0c/KM9ApGGrS1YV+3o9ZN3hRMKGLQEbd3D+1Ff8SYfvES
         bxoHBOtbIQwYHXmE9EcPpfX+AEhafsEHRBPqfsHYUpOc4fJa+kKR4nN84T4Fq7AqLaBZ
         khTA==
X-Forwarded-Encrypted: i=1; AL+hErHpwpy8ifgEakshbzxROq8xi9jekP0ByFwydyCSZEhwnsF/i/l76si5HkU9pA3jenvThQo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGITfrsOjH4+Ro+1FJg5PDzO7Ubk7W7N0wC7OZHWgTdqaNdCVCu
	vCRuB3hjZqQVDfZMRAGCK1Zg3BVvMcY0tzBwMVWz9bIJY7NY/VZLsaW2
X-Gm-Gg: AZFdTZecYDdIKkjVfsPR8DKbbpXBGssSQtOby5R4thSJ7JUtb9rRaOdmPjnUkPEK4oS
	ezu+lQ9b3Nr1wrhNw4iEHJvues0MR3pW/sNL5qp9vWaMksdzRGXM7zjnS2YitQQY3+MAXWVHnxa
	HQT+E4trlwt0UQ5DrYQShpAIXz565RMrt613O1tZwPhzySi5w9/ox3hGTyYzpoLY/qrDN8Z7dad
	AfFv7cv3m2JmwiscHFgw/yt70WvSUU01AJqR2IdboFphSlwVj9DBce57cpFl5LvBlKjlNtl2+gn
	BoELGbeNCAsT7tgNuWLqEvTQxafTsVdbgzmpx4EgC798zeYtAuIEEmwtovAEb5qjrDauNxknaGl
	BVwE7O/T78g28IMXioEqLT7os/MnI0vKAIDT+M4GsxTa7cfSdn4J9aui/wMorNrJNoRjhFlIMv8
	4a1qwGSbq8JBfnDj3umenymoO86rJJL4Vob+FjyVsxMl0PMySXu5+Eonfz03XrqpGnNNg0yLR8b
	xP6ccG4K7HJGF0UUF21YQ8U18UEviYBW4K1zXK1UHA+CNF/DitKq631YSUEHKh42afehmHhkSRD
	PZvC51utiS/F/uhoYHJAz2v4AHA7QrQGzF8x9xNDpTgHb725eL92Uo5ONmuFkby7EwQD5L6TJke
	m0Fv3aRZGHwhuUoHy3Lin3lV/J3825gUWzWv5
X-Received: by 2002:a05:6a00:181b:b0:8f2:50bc:d27c with SMTP id d2e1a72fcca58-8f274daf8e5mr1257183b3a.54.1797927708266;
        Tue, 22 Dec 2026 00:21:48 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm7584514b3a.41.2026.12.22.00.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:21:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Frank Li <Frank.li@nxp.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH] perf: imx9_perf: Check ida_alloc() result
Date: Tue, 22 Dec 2026 08:21:38 +0000
Message-ID: <20261222082138.2240-1-zhiqizhangg@gmail.com>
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

ida_alloc() returns a negative errno on failure. ddr_perf_probe()
stores the result directly in pmu->id and keeps initializing the PMU.

If the allocation fails, the driver can create a name such as
"imx9_ddr-12" and try to register a PMU without owning an ID. Check
the allocation result before assigning pmu->id and return the error
immediately, matching the pattern used by the i.MX8 DDR PMU driver.

Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance: I found this bug. Codex changed the code; I reviewed the patch.

 drivers/perf/fsl_imx9_ddr_perf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
index 739c6567cd..2fc4d35009 100644
--- a/drivers/perf/fsl_imx9_ddr_perf.c
+++ b/drivers/perf/fsl_imx9_ddr_perf.c
@@ -797,7 +797,11 @@ static int ddr_perf_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu);
 
-	pmu->id = ida_alloc(&ddr_ida, GFP_KERNEL);
+	ret = ida_alloc(&ddr_ida, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	pmu->id = ret;
 	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, DDR_PERF_DEV_NAME "%d", pmu->id);
 	if (!name) {
 		ret = -ENOMEM;
