Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065803;
	b=bTxPW6rsB5MFil/Aj0Vs0u66w6GP2nzNYzPv7hMGFmltGvP7fINnLLJBeV8Q2mnaZEG6
	 /TKRoqfNFQYY3eJNoi6BGseuMH+fKywtpMTJnNWXJ17fN2q00lD557whx2sOyTd5EiYuA
	 21Uz/41Lmc67CA4k+t2rGYSIWsuYOzODgzA2QFwKdA1GUEWg7UBcBLrNwGL5ztXFa/cYn
	 emIP+i2Ka57ypqKikT/DkRzQYVxlmbhKJaprO/MFddf5ETAsRtWCMm4uFL3vIyf25iVnw
	 iXJ1bgDvDgrBSN5rOMnnvIPEiSrPUzhYJzSwqVWm4avvVh+BVmacjZY7ciiXmVpIhtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065803;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=;
	b=aQ7Xy51Ly/OzKEqN6qtTdEsMVcM23tuQvBKNUVYrAQwwimxft7T/bnSHIjgu0NucqDXf
	 RJTowhyxcLAz6WAxxT3eRxH927aDmJOUk4s5mGcTRmhMUVMUp3Oc3VziRyQbAjYNMNvPH
	 7e024/1Nym5oazW5YIqQErt7PZB3FLfYaS+IxhxNlQ1AgxCKXYsnhaEKDVjFCOxzSYrz2
	 EPnIwnGo5mrzXZ8YPvIjb2+X0ErVOaOr8n2Y9AQh+ocsBKhEjtF/+YK4r7ZuFN0Ui0r8Q
	 p9cGE3tnP6uS5ORqn+H8sRR2hCoREfy1qicNbY9EQT/eP6ue7N3TGbSaHq0/ypq354g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FCKt7QfN;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECFE606A320
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 19:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECFE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FCKt7QfN
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xY6l9-00000004407-2DNR
	for imx@lists.linux.dev;
	Mon, 30 Nov 2026 20:09:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796065795; x=1797275395; 
	b=FCKt7QfNLwkO0equmbfjqqGHKC+8BNkP1q1I+SRsFHkqIcatlNLvF+gYu+wCn0ZkVaGDVFe8Okc
	Ny2/BhMQRZWsic25hMRSLXJ8RfcoWOa4BtLmsVjP3YwJbqlcm5SGVNsZxnTR6X3p9s0NO9qyID1Hc
	QHLurXPiJApCRCb200wJXtp6pcni46XjiTdP/XEFMvum8ImB5iQjlfH5lztQJail/IKtCcSoonKlF
	o9Q1c++n8iNxYfYkm9a2fkt/BEC/xmLpb+a1LivSL1ke9KtqmouHZzTUskS6u4xLZFm4pITyQNvQy
	uxdGbnDLBEHF4vLfYlWn1hL0CQPfGAlYlQBA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 30 Nov 2026 20:08:10 +0100
Subject: [PATCH 4/4] arm: mach-imx: enable shared gpios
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
Message-Id: <20261130-bl-aw99703-upstr-v1-4-986a15505ad7@kemnade.info>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
In-Reply-To: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=576; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=SZDDq+kT9+NwzxJD5Yfr3A1GtjR6B3ouiNUf4z6+W1o=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcm32vWl55BiblM/uvKPi/p4Vhw4jeSUenJoo
 qLaHn2ZFL6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JtwAKCRCEYUX6QCjc
 8arYD/9fManRCbqjv5v8jAH+Rm0oOtUqhbf4jql6y+82nZuZ6dG9OzfTAECSYrr1xSdnRhmIZHt
 GrSf4lfx9BQXO6Wuj0OOXqy+B3mwSm621X3ceX+oEwvzCGAHXSP2Su7YMP5IKcNxkkk93MxyC62
 YUAliOB1IzM8ao4t0T9Xyqy47zZ6TBa2NcKYflKmuW0EPXNQMRnr5Vhjn9v5I1AL2syT2k6znOj
 ESRj3SDTLY8LyfS05h8Mb6g4O5brNRxsZanjk3qTDaZkxsu/l6ybJlnrdcR+rEZC0j+Yv4dcQle
 qYYjRDUFwEPnL3nH7+HlXLfQiXrSS+b5RjdOK4uLPQohF3cuQ/RJ6H3tW7lH7VtABGdF3ctqABl
 gysP6br3vIsIK3lW3YJOHJfs9OQCbq9YGrRE56PNyyM8H8DJ5rIwyLR7mTBGdoWxxVnhmlgyB54
 PMfUjJsGAD2urPbfH/mt6bVv9welFWTCeEZYyDKhV5OuOxe+/cuxGu3NsJY4ThrFR2AIS12dsQa
 0J7fL4OzyyOJGfuj+0sXMLldUHfSLBdLKtrzsCKZ5+gdKhXPNU/RgeVs5gjhvfbgOAvO2j/KMfq
 4K6Tdf6AUG/MRIrTBpgN1Cs6TmKXjLAdiuSPG7dKws9c3TbAROAn4Ukou+6aPypXqqPpUldLsFA
 Y/l9R6UW0o7sRdA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Backlights of Kobo Clara 2e use a shared enable.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-imx/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-imx/Kconfig b/arch/arm/mach-imx/Kconfig
index 3f0521c652cb0..67b1e9e4dd743 100644
--- a/arch/arm/mach-imx/Kconfig
+++ b/arch/arm/mach-imx/Kconfig
@@ -10,6 +10,7 @@ menuconfig ARCH_MXC
 	select PM_OPP if PM
 	select SOC_BUS
 	select SRAM
+        select HAVE_SHARED_GPIOS
 	help
 	  Support for Freescale MXC/iMX-based family of processors
 

-- 
2.47.3

