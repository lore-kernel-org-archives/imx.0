Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903822;
	b=kD9oPrxcIDKK7Wekua8pHidE/3e97k9Pfhqk6u9uXFzfgm01PbSarlxRqSkO99Rwdcix
	 VfHDhjF36gRoGR2aBldTAleO9QAHw5rmNJ50C2Sx3FfGV/OBepSN50HfpPZsxpAAntfrO
	 uj5Z5MFZdPqhW0I9arWVjwqvow4+je0kaboDjqEdFhTFbc3LeZzFATKxg38IkI7az3YL6
	 AD6sAdt/OC/a8lM4x/LdIBbUBCrzpQIutYKvG5BCjC0qEd+xwt6vu4B2e3Evt4Awt2FUu
	 POffjcYLRJd8yacOFEm+prI2YqxFeOCC6FN9YdWo2abwRxZNhz3bQOqs979nOjII0yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903822;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qyDkCQYsEoehWYqZA2LmeObgfSZqO6s5xHCIOOhMkvM=;
	b=VUteCuRUaWiECmeLN4VJxTOvLQRveeJQaQVXQUIA5glmrDUTvwbSKNNBjbo49jEcDTDU
	 RtoPGfbRinfEyQ5axRywWPH1FkMtvqiNPWnD0GaKCc0ZOl32Oj8RpWeLqQq9F8+pVhtXI
	 b9lXUe/LAP3qsVa7oAqFzMMLpZ+G1wZVqUATcR8rUyy+x2iY+gQc2szNkVS+drLClm1WL
	 VpWFN4aqgmRLWbAyFLFxORWsG4k2jI6zA4WrQJ0cl4cDBSaYKJPKmQnEH+9wQc7csA996
	 6a91hR585ER0ZOqjRNZLp6VOW/4CtFIlFeaNi8lMdtIgscVGSP1H+ybDUm2d8CTmlfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sa9WYYAB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0957606A6B5;
	Thu, 10 Dec 2026 11:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sa9WYYAB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903822;
	b=jCiuDrHgXCQ0RpY0dmYc/kvv03IOkqtmBkGpc+De3wYXDgvwVo1a1A9U1I4yXyHknVGP
	 5MXnDSpCqRZ9h05Ndq3HsntnziiAWy8MuSj4HOMbnWx5ZPLFlPUalfQhWi571uqYipk2m
	 XnkTuBntq1rn3dUcN2CZ2aS3SaxyB2h+5s1B+gMfdYkvHokjeb6R36fru3TT+U2WFDMPC
	 fmIXn5viUayswhONBxUFeLcQberzWDoFVLJMme6dFYWMqEd6K7lPgNnqhQnc3+FGZWXHJ
	 ET6pcSL1p61jcpU5p3Akd6egrM2G0VT1oSDqWbDTbVjURiWCSptGXQLprqR/y7NqcRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qyDkCQYsEoehWYqZA2LmeObgfSZqO6s5xHCIOOhMkvM=;
	b=W4oUE/aI4FzzwoIDA2yFR51613xShW+8D+GK977t15nPRvncTZk8MczoGZjXWxVvrLF0
	 NDIdNeSg7wsnEoFO9D6UJwaWezZZFWYL5632QLYP9qyTWYY1NDX3hJYbFi5qxPf1MmcL8
	 +6zP0RR7+KC+zjC7L/0VtlmLasGJ4w/MIpWhMENXJjUV6GSKBbff+jYuR1K6BF1EqZpGV
	 tYuNpyZKz6VkjgdVwmd1mLH3lEg/4/YKXHugldFTDAz6m3a43+UuflfcOAyytrb0vniwd
	 0hf6i0J+vOAU6HY9NP6SlcAEMCgocOE8RWWTbLTSze0kNNPyz9DThxhRjKXzDUQ6g3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5E6D1F00A12;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903822;
	bh=qyDkCQYsEoehWYqZA2LmeObgfSZqO6s5xHCIOOhMkvM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sa9WYYABxc16brjzF5HTnfN/rjyydTsfX7gy7OvXICIFRaLfQ1FQen9nq+OhY6BJ/
	 CgEsXrQ7Yvci6GyKiznqwUlHA/ToYjSVx5d8qxNtBMexr+m4IblahVOeO2Y/qlHsYR
	 d+9oLnwUVR0PZqI/y83Im5w6QrxGH3qWxmhwAKNqVh1U016TKU6Z55BXqQB+Qwy3Zc
	 aHV2kdLwnMxPvMRkghpaDl1zKITtBZEIh1Fv8eRLkvaB6gOknGzbH8LLiKrytyfpLy
	 FqqJWg/yBKeE6m4X36kvnEK7Rak9YuC4G1oDUg5VMKjgVNP54U0XAPXXvx6iqHL/oT
	 4yWVosgrvXwKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7459051FE5;
	Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Thu, 10 Dec 2026 13:56:50 +0200
Subject: [PATCH v2 6/7] arm64: dts: s32n79-rdb: enable the MRU MSI
 controller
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
Message-Id: <20261210-b4-s32n79-mru-msi-v2-6-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
To: Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: echanude@redhat.com, aruizrui@redhat.com, Radu Rendec <radu@rendec.net>, 
 ghennadi.procopciuc@oss.nxp.com, clizzi@redhat.com, 
 NXP S32 Linux Team <s32@nxp.com>, linux-kernel@vger.kernel.org, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
 eballetb@redhat.com, devicetree@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903817; l=1134;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=aid15O1kQsWvP+SfPCeq8NqwtRLiFg2xb7BfGSPOCxM=;
 b=RewYbLs7RJeMySWjT9j7iP1Y2j2wHV/6GduYPValcxA8c/0rg2BsI7DNd8GLPn5w+YyAYaqkQ
 eE74SNcZ8AYBv+00VDH2cvvszDPFpkaZXdCPMP621/7TMHWJbSnjwb5
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Content-Transfer-Encoding: 7bit

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

Enable the MRU MSI controller and its eight MRU instances on the
S32N79-RDB. The board uses them for the MSIs of its NETC endpoints.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79-rdb.dts | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
index 897ba24ac03a..1a679079c0ed 100644
--- a/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
+++ b/arch/arm64/boot/dts/freescale/s32n79-rdb.dts
@@ -47,6 +47,42 @@ &irqsteer_coss {
 	status = "okay";
 };
 
+&mru_msi {
+	status = "okay";
+
+	mailbox@0 {
+		status = "okay";
+	};
+
+	mailbox@40000 {
+		status = "okay";
+	};
+
+	mailbox@80000 {
+		status = "okay";
+	};
+
+	mailbox@c0000 {
+		status = "okay";
+	};
+
+	mailbox@1000000 {
+		status = "okay";
+	};
+
+	mailbox@1040000 {
+		status = "okay";
+	};
+
+	mailbox@1080000 {
+		status = "okay";
+	};
+
+	mailbox@10c0000 {
+		status = "okay";
+	};
+};
+
 &uart0 {
 	status = "okay";
 };

-- 
2.43.0


