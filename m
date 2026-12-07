Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635426;
	b=ZT3mUVUqbeJLFcwxkSfhnk3/R6UzCCYQf6NkEYOtsvfvFcoqf50DgDM3s50fo7mrVJ8z
	 jNcJgluJxeuiHO1fWuttzMDjOTEyKU0OtDtnctHVt61SB61okEgHHvA21TV6fL3B44ylF
	 JWwcbeWBwo6UiwC69SZ65qDr92nYnVzsCJn+h4xrrVMcpOKmdzPxvKsh44itMFKIaGiC9
	 krcheNS14iLqOvjHR3yJ4CGQ+epTYfUlx95fZSJdwIBrVU9ISCtF6zsdBBCY1GsylqNxF
	 STWQvBruT+8XCv6Ajcxv3P9rsYja/q5Dd6hbG59Keiy7iC8gRjv0d+MXgfq9N37nimg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635426;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DWV9vIsi+5CFC+mw0WwMGwwKEoYTWVUeu72iR8VwftQ=;
	b=Lev67qkkoAIdC0baRCxS+mppf118QCt5sfTeUR1cJbsCi7Jvu2hgikK37gvcZd+h/y+2
	 /ULc/4adFOvlYhHi3fd2oGjbwS9P4R8sxRv/pyAYY5kvDc45EKBPApQsbxzjF4EejXWvH
	 sY7EMFmxPUCrhuq09lrEQ7C7gJjbCICkfS/uqLmmj04wOqL7EFXdqtUiwX6S6xKsvH/8c
	 2+y6Rvicqs4k60nE3xcffd/B51x33v+/8KANtJq4PBvNr+hBzbT6SJZ8rjQ5iOEi/361h
	 HlYyZUwXfGOxp9LGeSfBjDG+D+dmDPfa06otr/XKtBqfjatAtGKUGW4aVI619DxWnPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ST604nPv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B13E606A31D;
	Mon,  7 Dec 2026 09:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ST604nPv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635426;
	b=Vjih4OSP/dCYbLBVKna/+4jA33T2V+MYWwOhUOVhP+aRNV/MuS0exUGWE0cpNNmuF+jZ
	 PWB+zFj3yeTrYHcHsoQVteF5l4+vPelleegLaqWzDYP3x6CFvBiFcfICjTUWkElLOKoyT
	 acZZgjV0YIX71ZyYNHb03fbqYKtCYZ9b767SDdrxAloXb6ugwrs9FgNUA/LsHg8qql8dg
	 3JqQdTJ8VCu9zsduVb4f+nxq0AbcyTER0Wj+9QiKdI7/X2xjQMFxZ06skkGMUX7/883B4
	 wtAF/8K7TZVpbNg5tjag1m8MBJXkB+d712F95roAvNtiYvlJ0dRbhlacRtPi/USLibg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635426;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DWV9vIsi+5CFC+mw0WwMGwwKEoYTWVUeu72iR8VwftQ=;
	b=IyMhEPDj55fG/KqekB6JhpLe+Nu3Tr1lTju/yXbHxJBGlV3kQY1JH2w+LoIBC7E9EfXa
	 qVhCwmfOQTtx8jHO5iuIi4pID+LJHlHAUtBEOgqN/ebb3DZazokP7ECj9Gn3kslwywhgU
	 ghudVAVdK0uXVRjywvtl5GTI0BiNB2T1oo7B2ejKXH6WyQ1JrTKDV0kCM8YUVrtgdJqgk
	 wX4hdm3UyAZnDwhP81darpbktE1kIEcbbd4ClnsZbxNtSKjkMtJWJGFcBbjWVYMHKnWuB
	 3ngDNJbfO6JZSB+K8qDLYmzm51r6dzXqK15Fdp6/SC0l+7HdtXagABRRQWuBzkqBggQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FAC91F00936;
	Mon,  7 Dec 2026 09:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635426;
	bh=DWV9vIsi+5CFC+mw0WwMGwwKEoYTWVUeu72iR8VwftQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ST604nPv0JOpZCdUE8I1MrCUE2fiDB8GREfDgNERsdnHUedBcVhr2RP0kpsVpRy7m
	 lZbxGTtMN0kdDhX8XD4tGK/pvP7+5dvTi9N9qX+ATFNmqllmNVGedP07M2p85aseWy
	 BHPn/8FwLsAKNMEwAtjX2buQNwP6LZcw0EIvO1EcWrTLAEsiyOEybCcmq0xVHwUGAS
	 YBAuzFIubSAFoYMHA0HghkODXJXvP0c4/yaZybTUcig14hS+fmE5ovN6STWR7OHJoI
	 OrMTUdmysYWFVUX7tJqP0RRV+lTL5li4WQa2gfJFQSi8flqfzjb1EQlmRn9cQp7PyQ
	 iXJKcEzOYXI+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2060050BDA;
	Mon,  7 Dec 2026 09:23:45 +0000 (UTC)
From: Junyi Zhao via B4 Relay <devnull+junyi.zhao.amlogic.com@kernel.org>
Date: Mon, 07 Dec 2026 17:23:44 +0800
Subject: [PATCH] i3c: master: svc: fix clock balance when runtime PM is
 enabled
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
Message-Id: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
X-B4-Tracking: v=1; b=H4sIAB97FmsC/yXMyw5AMBCF4VeRWZuEatxeRSx0TBkLpEUk4t0Vy
 +8k57/AsxP2UEcXOD7EyzIHpHEENHbzwCh9MKhE5alKCpSM0OwDWjmxIk2q16azJUF4rI7D/NW
 a9rffzcS0vQm47wfugqy1bwAAAA==
X-Change-ID: 20261207-i3c-bug-fix-9c4c2d4baf8c
To: Miquel Raynal <miquel.raynal@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Clark Wang <xiaoning.wang@nxp.com>, Jun Li <jun.li@nxp.com>
Cc: linux-i3c@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Junyi Zhao <junyi.zhao@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635424; l=1605;
 i=junyi.zhao@amlogic.com; s=20260924; h=from:subject:message-id;
 bh=8KdUPN/kDHrCyQAEtqrs7AtoZ3cY9msJDRKqntTlam8=;
 b=kWda/v8OnBMOLLLvV/UOH+TiBFvAm3dtBXCIugwn+mSGo/Er5BpYrp+HMYz8YlRSvzXKFw2ef
 YirZYsmU9sUBCE1yAgqwkjuAS+Gy+NTdMXv0ovJhQZoytGPxxQ9c6lq
X-Developer-Key: i=junyi.zhao@amlogic.com; a=ed25519;
 pk=hiL5PjGIksGFiWvEx9J3MhQqU/ro6vNbj72NIw4bbvA=
X-Endpoint-Received: by B4 Relay for junyi.zhao@amlogic.com/20260924 with
 auth_id=1054
X-Original-From: Junyi Zhao <junyi.zhao@amlogic.com>
Reply-To: junyi.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Junyi Zhao <junyi.zhao@amlogic.com>

The clocks are enabled by clk_bulk_prepare_enable() in probe() and are
only released by the runtime PM suspend callback. However, the runtime
PM callbacks may never have run before the driver is removed, e.g. when
CONFIG_PM is disabled or runtime PM is forbidden via sysfs, leaving the
clocks prepared and enabled after the driver is gone.

Check the runtime PM status in the remove path: if the device is still
active, disable and unprepare the clocks.

Fixes: 05be23ef78f7 ("i3c: master: svc: add runtime pm support")
Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
---
 drivers/i3c/master/svc-i3c-master.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc-i3c-master.c
index 365969fbbd92..5994e5a43015 100644
--- a/drivers/i3c/master/svc-i3c-master.c
+++ b/drivers/i3c/master/svc-i3c-master.c
@@ -2167,6 +2167,13 @@ static void svc_i3c_master_remove(struct platform_device *pdev)
 	i3c_master_unregister(&master->base);
 
 	pm_runtime_disable(&pdev->dev);
+	/*
+	 * Runtime suspend may never have run before remove (e.g. CONFIG_PM
+	 * disabled or runtime PM forbidden via sysfs), so balance the
+	 * clk_bulk_prepare_enable() from probe here.
+	 */
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		clk_bulk_disable_unprepare(master->num_clks, master->clks);
 }
 
 static void svc_i3c_save_regs(struct svc_i3c_master *master)

---
base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
change-id: 20261207-i3c-bug-fix-9c4c2d4baf8c

Best regards,
--  
Junyi Zhao <junyi.zhao@amlogic.com>


