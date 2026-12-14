Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255701;
	b=ULHeBvc0Es0soTJPIYEAZiQ72fnXtM1yQm+FUfS4ZsW/CmH6PW7XTvTpC0DRrjNg8YIf
	 c+fdaxwVrqn0QtTUGuir4q03a1K35ARA5ZFBmdZ2zeWYNxdGd6V0t82dZmi4Ly9T7BewX
	 iGVDJJ/HhI78a1NScyvCjMTI7C8NFzXZODRk4pndpontR56Tbos0LpY4uf+EZd9yv9U95
	 23VkvLvDrQp/J/XJZ2p3fGst9vpc/3jSna8FyFLJpRUg4vKzF/kijjrEmnUQAgOfJIQ8v
	 +x3XDguU7FZY2BXrOOh+gEAd3EN5QTia3M/kN5L6aVwIDh/PlvLS11piNqJv6+TErFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255701;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=VIKGIdFW0avSQMNJ3KQSRzmHuMB0eoaIfM7ttLX2qNc=;
	b=Wl8NQCmrgPeyiAuN2kLt/CVjFuQYiUWZh950mPnXtf+AMv8Z3MRPXgvNuUMP1bwBmKrT
	 oSUTMAOtMd1zZXsHjIGJgSDteOPCqes3lpOXiRtj4jJEURIVEVfIuuqY8wke3aoKkEzBx
	 lR94KnNPVdHJJUif8PhHQhKGzHfqFKU6LJ+BZKmINvWxT5IN1jCNQVPF5HiWwdThfiXLe
	 YdT+fcHg2fdl25YU2v0LoKZrxYR2OlR1+VyxNa9IEnkpKuA9v/dxyrD0L3lyxNOG3SVqB
	 PM2e2AqFVR9MGL2bhYm7rzZp8/kc08Voz+6121Hsgwb1Q/ikkbjoS7VP8FD5URClwzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RyJlrP96;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D43606A327
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 13:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D43606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RyJlrP96
X-Envelope-To: imx@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7AAR7Pgil8fiLuTkmU6ZRMkFw9CdTtcpLY6GA3gcOAQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797255698; v=1; x=1797860498;
 b=RyJlrP96dS92cdnBzrCBf/jczeeBx32pfd1g/40KdrWFupEuFEyNJ+RUURSVscRiatf7sHkn
 LLwCN4yRxfdkxfbesZKtM60uQpijaeecYMulPZ3Vtn1DVU/gSaE/zrZnZv63I61V0Odg68iq1OB
 NkJVlFO4C/AkYXjCnTB0/JY8=
X-Envelope-To: imx@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id fb12559c2ed73905;
	Mon, 14 Dec 2026 13:41:37 +0000
X-Mizu-Trace-ID: fb12559c2ed73905
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Subject: [PATCH 00/10] clk: imx: deduplicate identical clock parent tables
Date: Mon, 14 Dec 2026 21:41:18 +0800
Message-Id: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3czcCt3knGwgXVCUX5aqm2acZplsbplonGRkqATUVVCUmpZZATY
 xOra2FgAV/A8lYQAAAA==
X-Change-ID: 20261214-imx-clk-improve-f3f9c79a3b21
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

Several i.MX clock drivers contain the same mux parent name lists
repeated verbatim. Replace the duplicated lists with shared static
tables for i.MX5, i.MX6Q, i.MX6SX, i.MX6UL, i.MX7D, i.MX8MM, i.MX8MN,
i.MX8MP and i.MX8MQ, removing 396 net lines.

The clock topology is unchanged: every registration site resolves to the
same parent list as before. The per-driver table and byte counts in the
individual commit messages are net changes.

The i.MX7D driver also drops the SPDIF clock registrations at offset
0xa680, which is reserved in the reference manual and has no users. The
corresponding DT binding IDs are kept to preserve the DT ABI.

There are checkpatch warnings 100 columns, that is expected.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Peng Fan (10):
      clk: imx: imx8mm: Share identical clock parent tables
      clk: imx: imx8mq: Share identical clock parent tables
      clk: imx: imx8mn: Share identical clock parent tables
      clk: imx: imx8mp: Share identical clock parent tables
      clk: imx: imx5: Share identical clock parent tables
      clk: imx: imx6q: Share identical clock parent tables
      clk: imx: imx6sx: Share identical clock parent tables
      clk: imx: imx6ul: Share identical clock parent tables
      clk: imx: imx7d: Share identical clock parent tables
      clk: imx: imx7d: Remove SPDIF clk

 drivers/clk/imx/clk-imx5.c   |  35 ++--
 drivers/clk/imx/clk-imx6q.c  |  27 ++-
 drivers/clk/imx/clk-imx6sx.c |  10 +-
 drivers/clk/imx/clk-imx6ul.c |  34 ++--
 drivers/clk/imx/clk-imx7d.c  | 268 +++++++++----------------
 drivers/clk/imx/clk-imx8mm.c | 326 ++++++++++++++-----------------
 drivers/clk/imx/clk-imx8mn.c | 291 ++++++++++------------------
 drivers/clk/imx/clk-imx8mp.c | 452 +++++++++++++++----------------------------
 drivers/clk/imx/clk-imx8mq.c | 303 +++++++++++++----------------
 9 files changed, 675 insertions(+), 1071 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-imx-clk-improve-f3f9c79a3b21

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>

