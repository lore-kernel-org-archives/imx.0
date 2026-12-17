Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513970;
	b=PtQM43Qt1TjZgoR7n+ucaNAPDJWyiXhmVd6sL3FPSkgb3XeXrhqP/TB2YWScuWCLQXVb
	 Kqf/ihZJRKux0XGSdOimNbcBZ0dy+03A4gBapgHJv6iYiOsWWLvk0k5m/Yt6/CLhtaxz6
	 1NRnvpKyJLPVTJ6t0J8qJG7szOqNpLh6hsYw1S0OeXKrvPbsS5/EboAIfHb7ubchlpmkS
	 gKqeTPRkEei6E5uOuInlzwezv5JQ2eiaIpog02xDerlqil/EQXEKRlUiIsca3xsCvwvXs
	 aWdlZx1v2zwaA1RYRrUKAtxe6a2X1H2gVkBi3QPCMNIT3DDjlM3HmTJpBWtiMki/i5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513970;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cn+PZrJ6SLv/mYsvTh/L+64XHyisvTugSWLnoMUjS1s=;
	b=gbn4tfrSvWDSMgQkSEky6BEEkxgdY1uc0zRZOHSSn9m7mpuAispkG+wS7l/DimujaIFu
	 u/qrvDwNVsU+SxU9APunvWBopfWtP1brwV49DTqQHCgx5awCRX32VNWRgCIeW7xBfbV26
	 fty7p4WGMJMhGG8fqpwtk0Nckk+VnozwBuE7XaN5MKOJOySZDN5ES/x6PSq8VjjZXluZY
	 7TEV1igXQ17Nn4+dtk9WCzRdtR+zcxRmsiRePjQfVfLRgQ6d8ujC9v/xVehX5jEr9xt+Z
	 gji8rNteCQWFw1jDhTwWpAsbyVsBYtk0o4irWC92bo3Xx/ZuBg6T2UWcxzWEGZNyNNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b="AAT/+9HR";
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3567D606A323
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 13:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3567D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=AAT/+9HR
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id EBAD560000B8;
	Thu, 17 Dec 2026 14:26:01 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c2MMKAlx4Yjk; Thu, 17 Dec 2026 14:26:00 +0100 (CET)
Received: from inva024.eu-rdc02.nxp.com (inva024.eu-rdc02.nxp.com [134.27.226.22])
	by inva129.nxp.com (Postfix) with ESMTP id 4E8BC600008F;
	Thu, 17 Dec 2026 14:26:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 4E8BC600008F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797513960;
	bh=cn+PZrJ6SLv/mYsvTh/L+64XHyisvTugSWLnoMUjS1s=;
	h=From:To:Cc:Subject:Date:From;
	b=AAT/+9HRqSI8LBkRE9Ttqvc1eqjh2FGzz3LKp1UpPiitawWlPJljzeSb5atjz/QiU
	 rI+xmf7999GoYVMmpGWw0ZBJgusGeF20E1OsuyEGAWBMLA+cwMV6xdtw3TGzBV9yme
	 FEqw5j4bX2CZrQI911o9/MSW5Oc3oRBZHmNlashZPmwCBXPM9RlJ6+ZUFCErcp1nFX
	 lSjFFB10Or3Q01OGqrXOCoMG8lJ5HIEy39/eUBfwbiCo7dNXPEln1RFVtOncSkdT3T
	 c3my+Ebvzh/yT7QTqX2fypLa+uAaiK9uuLW0h/xi+5CG0XiNJ2MVjLJCbym/x6etny
	 s+aGxYc6bvsPw==
Received: from lsv15141.swis.ro-buh01.nxp.com (lsv15141.swis.ro-buh01.nxp.com [10.162.246.138])
	by inva024.eu-rdc02.nxp.com (Postfix) with ESMTP id 58D4C20316;
	Thu, 17 Dec 2026 14:25:59 +0100 (CET)
From: Claudiu Manoil <claudiu.manoil@nxp.com>
To: linux-pci@vger.kernel.org,
	netdev@vger.kernel.org
Cc: bhelgaas@google.com,
	vladimir.oltean@nxp.com,
	wei.fang@nxp.com,
	xiaoning.wang@nxp.com,
	imx@lists.linux.dev,
	s32@nxp.com
Subject: [PATCH net-next v2 0/2] Fix ENETC v4 VF reset for erratum ERR053454
Date: Thu, 17 Dec 2026 15:25:56 +0200
Message-Id: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
X-Mailer: git-send-email 2.34.1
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

On ENETC v4 devices with a hardware coherent interconnect (currently only
S32N7), a VSI FLR loads SIBCAR and SICCAR with the register map reset
values instead of the values programmed in the IERB. The DMA accesses of
the VF then do not match the coherency setup of the interconnect and the
VF does not work (erratum ERR053454). The workaround is to save both
registers before the FLR and restore them afterwards.

v1 implemented the workaround in the enetc driver, in enetc_pci_probe().
That missed the cases where the VF is reset outside of the ENETC driver,
such as VFIO device assignment (vfio-pci) or the sysfs "reset" attribute,
where the host has no ENETC driver bound to the VF.

v2 therefore moves the workaround to the PCI core, as a device-specific
reset method (patch 1), so that every VF reset that goes through the PCI
core applies it, including the vfio-pci case. Patch 2 makes
enetc_pci_probe() reset ENETC v4 VFs through the PCI core as well, so the
driver uses the quirk too.

Patch 2 depends on patch 1. Bjorn, an Acked-by on patch 1 would let the
whole series go through net-next, if you agree.

Note for reviewers: patch 2 is sent via net-next because the erratum
currently affects only the S32N7 chip, whose support (ENETC v4.4) was
added in this development cycle and is, for now, available in net-next
only.

Changes in v2:
- Move the workaround from the enetc driver to a PCI reset quirk, so
  that the vfio-pci and sysfs reset cases, missed in v1, are covered.
- Split the change into a PCI patch and an enetc patch.

v1: https://patchwork.kernel.org/project/netdevbpf/patch/20261208153150.2635334-1-claudiu.manoil@nxp.com/

Claudiu Manoil (2):
  PCI: Add reset quirk for NXP ENETC v4 VFs (erratum ERR053454)
  net: enetc: Reset ENETC v4 VFs through the PCI core at probe

 drivers/net/ethernet/freescale/enetc/enetc.c | 14 ++++++-
 drivers/pci/quirks.c                         | 43 ++++++++++++++++++++
 2 files changed, 56 insertions(+), 1 deletion(-)

-- 
2.34.1

