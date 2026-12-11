Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010872;
	b=EAeVinzzdiF7FslRiDb7baQnUWu8n7bBaH3tMpyHRbqWZqBWkFUjQeBcQcSjasFRktkQ
	 Uzs8rBSKgxIDJMffAWTY7dvKmf3bqMNsmLPmdsYhlP4mNDdkDBT/ascs0lgJoJV/0Cqxm
	 kNI2eVxD7zOq9SwrXlBbZWXmFitddeTTUSbSOu6L+xB+RBQSonxV2aPGMAbex5+7q5Wqa
	 BJ3JMEddu1FFm+NwUPrAp2VMexSmya+cB9Gbo/lGLe348HPt0xl+mM3LdFRrxSsC+Humz
	 zCQQQljDJbmhE9cglgwO6x2fTX9FG4ozAS4KvtZ/LkMpPkShTtSVu00W0sWwgSfmREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010872;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=Z1AtjhrvnVxhJaQEks/8gXUmMxCKpnFV63KEOkSUFB4=;
	b=afpcVZZZQ7Yz3UyT+lT7/i1VvQduFe5Wx9TlxLcH8FxTcJS1zrp4OaPWA/v3oF2lFfK/
	 YawyIGmA5KAP64OcCQu5pW8BwdwwjpzeJj+eARFDIkQohuk1Wf48siwXgACtIxBAc/HMr
	 6wiWyGPABIguLxJAPNHRwAqIClsABUZXNUG5UGTashcLS8OKkGVGMmtF25bm9r8zOm/Qo
	 dy/T8WOGtA0Yl3EhUaDBKpYFe4BSCzsD9lXpRCnVD3OgWAJ/aM5uuLeNSu1n02gCEA6s3
	 Z/CdUQ3JJQMMcaKojIEIAYsVOtLyGITo8Ed2pW1xtGch4RsSdNgg/ZngcfVj5fwtPiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=XHSOcZDp;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DC4606A325
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 17:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DC4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=XHSOcZDp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1797010868;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Z1AtjhrvnVxhJaQEks/8gXUmMxCKpnFV63KEOkSUFB4=;
	b=XHSOcZDpcrCpSgOXMlg89MdmYBoL1J1eyQYG8ozP46Xj6Faf0CYJOB6B27o9GwfBW8aK0G
	M9YfqBdutcpSV5w3yhlEaugzKD5jgTK2/ag+DfLIh6vvY7kmviKuxOVuffgIClXLzaDiKN
	xXxnCH3FhG75/VAZfEw3oZclgulLUc4=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 2a26e482 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 17:41:08 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Fri, 11 Dec 2026 18:40:58 +0100
Subject: [PATCH v2] dmaengine: edma: update email address
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-master-v2-1-75a3a23e856d@kernel-space.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNyw6CMBBFf4XM2ppORaSu/A/DopQB6gPIDDYaw
 r8LuHR5knPPnUCIAwmckwmYYpDQdwuYXQK+dV1DKlQLg9EmQ4Oonk5GYlUZX9HB2izVJ1jkgak
 O7y10LX4sr/JGflzXq9EGGXv+bE8RV+8vGlGhKtPc1og50lFf7sQdPZQMztO+5waKeZ6/RZUt7
 LUAAAA=
X-Change-ID: 20261211-master-d2cde3996407
To: Frank Li <Frank.Li@nxp.com>, Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, imx@lists.linux.dev, 
 dmaengine@vger.kernel.org, Angelo Dureghello <angelo@kernel-space.org>
X-Mailer: b4 0.15.2

Company name changed from Sysam to kernelspace (all minor). Updating email
address too.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
Update company name and email in same lines.
---
Changes in v2:
- Copyright reverted, no relevant code changed.
- Link to v1: https://patch.msgid.link/20261211-master-v1-1-b489f1181e50@kernel-space.org
---
 drivers/dma/fsl-edma-common.c | 2 +-
 drivers/dma/fsl-edma-common.h | 2 +-
 drivers/dma/mcf-edma-main.c   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/fsl-edma-common.c b/drivers/dma/fsl-edma-common.c
index 513b0f4e5be2..a5565846b5dd 100644
--- a/drivers/dma/fsl-edma-common.c
+++ b/drivers/dma/fsl-edma-common.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 //
 // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
-// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
+// Copyright (c) 2017 kernelspace, Angelo Dureghello <angelo@kernel-space.org>
 
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
diff --git a/drivers/dma/fsl-edma-common.h b/drivers/dma/fsl-edma-common.h
index cbb077e98f55..64ee450bd7a3 100644
--- a/drivers/dma/fsl-edma-common.h
+++ b/drivers/dma/fsl-edma-common.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0+ */
 /*
  * Copyright 2013-2014 Freescale Semiconductor, Inc.
- * Copyright 2018 Angelo Dureghello <angelo@sysam.it>
+ * Copyright 2018 Angelo Dureghello <angelo@kernel-space.org>
  */
 #ifndef _FSL_EDMA_COMMON_H_
 #define _FSL_EDMA_COMMON_H_
diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 77a73cf679e1..3d961cd52132 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 //
 // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
-// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
+// Copyright (c) 2017 kernelspace, Angelo Dureghello  <angelo@kernel-space.org>
 
 #include <linux/module.h>
 #include <linux/interrupt.h>

---
base-commit: c283b6cbdd9cc1c8e658d629297abf7a8a309273
change-id: 20261211-master-d2cde3996407

Best regards,
--  
Angelo Dureghello <angelo@kernel-space.org>

