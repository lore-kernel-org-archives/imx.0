Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256434;
	b=SmgxL4vLJRAiHSGJUxtXS2Zyg6TnJIITxP094nG9MOV6SiVuP+ZZ4IDGGSH3WPQKHYsu
	 p5AnuHGZq9EAkitj/VFBEzwn5y7QvAAWMGebgl5AVkHyl1QowN+quaGkkjgtQb8S8u4h+
	 MsnB8QujfhkZFjp4OXAaJ8sdGbeth0lEOZH0h+YhrKyouNwcV6/EYe6uhOMpzVL8fheqN
	 iTwB7pe5gfz5+KJftMHHM/xujKcFfnfMkmld6apNYmkPnUvxcYkNiTEkQU/uypwXSnDHF
	 s2tlB6T4rvpkVZS0eWQ6C7oionkiqf9WeSwobJwXwt8OT8Aw+rBYeINCUE9bRjxwYHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256434;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=KSaFZ1nFA49wnri4n3zh0+pysX6mmj+8OwYLVM5XmE8=;
	b=mUtWAvFso8lyy43za45JxDCH8sOcAtHudknlZmau/843sLF0XtOEFFpVV72Acw4tZfmM
	 2PjuTPEpLJP7ObTAggEZY5bLTcLipx3+svm+dBKwm6nBGY/lvR9V2VNjpsEfQUYjrSdk8
	 4WJgTogxG8sr6FIMQB+t+hvEJ0RUobzU4C1jySkNVoNDI6WsBV2zhasskxuul5SJiOHzQ
	 yTLyJeouDb5WOWIS2EOuxuls1VgiBflybbmUKO8nobzCGIJLfdaCpms6oVPJWdXBnk6Qs
	 LKQAqqxmwirERq2jf6MqEo9GO5GHsXAAa3oSTo1lLgEMklyF6iAND3JBaZqhKWEP7JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AE+YAb+e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.44
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011044.outbound.protection.outlook.com [40.107.130.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C071606A329
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 13:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C071606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AE+YAb+e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3aJqvoOZ3K4LwAejSucd89rY6H5blXrJcoKIGJydREDniXDvCpEfRpBw5JI3apcN1YKGNxyq+zi26e3X+ccoXJo5kPtNDIlgNhiHyWD8jxJEXNWwUUcr8XYcL+2PTnmi1G6qdgcTwMEfqsyM3MjFuUYwLzxnI+LJN46Z6GQ8ZFZLBmPVNRV2rAZPtBJwm4qZOd8oQF7Ac/mBuacoH+EGexK1UGoSBg8tyArlrshbqeifEM1VkhDC8lGzKVFvI/LDQna6mlAKafwzbF2cbQdCr5grVsm+NoGz2+fTxzngej9ejSbNbXucj+Tc6KuRiUyz1VkbuhiU6M3iauOQSulhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KSaFZ1nFA49wnri4n3zh0+pysX6mmj+8OwYLVM5XmE8=;
 b=tgyOhi7Mgn4Uub9imonU4Q51dpzOhrFhMF9WRC06dp2a3PKj8eXfIBKSfA8JORfxMJpihPcjShlySHovKZntNK9ZSf1AIhSe1oHNAKkGHzL1gzwsOx9TE/Voi46fONYsRsDUd6PtKooE8+UneruyBO0X9jD76Nsc46iiiIbqNW46UuXacpRw2fd1iPUIMDdyxbDYiiv+71wNlhmZAxqGrnxpacDeMEOESW9wIaW3mLRw7K2E9RthVNoIG0u9qYTPOS3VKff3InELnKiG0qwuU5kGNREuJvCFfK+OGiXRrHVUCGxxsXMHjCGmI0BB3zhaGmwNSfbso7k9ZqdyItq9Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KSaFZ1nFA49wnri4n3zh0+pysX6mmj+8OwYLVM5XmE8=;
 b=AE+YAb+eMN9s0F02cEV/POyOx2Lz1+StncliqxbUJznyPR7ui1LrQTtYU4JTZ6ITYX6SPoEG9bk9D8tmwmi6hRWWj2UoP5jhBCnCMHf4n1q8pqC7XhBDn5s4skHPGcpWdgRgLc4Bzsi1kF7KzlCXORBbqZxi5Hjttsu3mUTkHwoXwymjFGG39N6GGdwly+5MhA6OxGJxxs0nlTbapcwff/PUy3xgv+XIOGomsEgIgbSp7B2a7pJJ9mKc4vWYpode7mblBipYidEHOPSNe8K8xULUVJSkIBImDNnfx0fU0S775KXIPQkBuYe4W+NZEb5zBHqkL4sKTy8BiCutCSGY1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com (2603:10a6:5:3c::17) by
 GVQPR04MB658120.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec 2026
 13:53:49 +0000
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e]) by DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 13:53:48 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	"Jiwei . Fu" <jiwei.fu@nxp.com>,
	LnxRevLi@nxp.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] arm64: dts: imx93: extend NPU SRAM to 384 KiB
Date: Mon, 14 Dec 2026 15:53:37 +0200
Message-ID: <20261214135337.2117379-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0024.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::15) To DB7PR04MB4474.eurprd04.prod.outlook.com
 (2603:10a6:5:3c::17)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4474:EE_|GVQPR04MB658120:EE_
X-MS-PublicTrafficType: Email
client-request-id: 50b8a2bf-b2aa-4649-b139-dbd8e0ad7314
request-id: 50cc4702-ce71-48f6-649a-08df59e9ad65
X-MS-Office365-Filtering-Correlation-Id: 50cc4702-ce71-48f6-649a-08df59e9ad65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|18002099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DMgKKKCzcRl3+SjVMd5X0Xh+MxbxNgOO2S+rOk+hpUBLx9CTpF/ROi0uMYutrm6E0wvnaodoPYy+ebcgz9x++guMLzMg1H+Tzr+PuuvcJqo7jVy0pbrw1wKp7SOdiSWZ31BH4cnQkKQTdT5oZQ0vWI9FDQFfHW3kACc4p1xWlfZ0CUlwx4HFY7rG4QBerfraQlKqIY6IqtczY6wrn9XFeaUPitoLJeWHOb0AehdvP9sY7VCXZC2w50K7ST8gNIlfuIEUQl1uqrU0xy5fYNKLwrvjmVb+FQdr0pN9ivG/T21MvX3Tb7bLJcvlHIoWQWJoVEgRGt2qQrb4hIrjuYDpB1XT+13G6SqFwCNgVU/XwPlg+n70NvpbnrA26TM0rYmsnFnDEAyqixvTsgy+kOoMrqU6IRefbXX8Q+mGr7WhnkhGafvrYqWarBvgZBsGIG+LMxlsMWcCQrdu+exKRdQBfuquIB9XTDmoPrdHIJ5j3EPS1TevpVh522cbZcESTpNI8lDcNTkpKjk06eykaGd8SqjjKlqCQAox1ktsHCVKyj3wyl3gPfGr8lCpWu5GZxro1uLZnX6VSEzsQkV8XsgbiBWE2S5aYReE2xgwQ8wpVmMIebMaV4c05t5gv5a2Bu6/BOTITS6ztDxBc95jiffgBvlxygrRSHncwP8MhOn30u8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?p44ribK0IFA+x9f/VNkOZ/x1T8g0T+O3HmiwIWBJL0/VcxLxwAQiiWIeLvkU?=
 =?us-ascii?Q?EhAotAtDutoBSCDngAwVQT7FoDI62l7aban6lfPnP9lnkDY7O8O4IIc+7PqY?=
 =?us-ascii?Q?iUi9oU9D52TsaJrlu//bNwqEvZUrNjMig4gNARODpcJ/Gk68egAUNiKq/tJ2?=
 =?us-ascii?Q?UD35J3R56D9XlwduJYwdYSnIRFfQbpQMCAIq1HZfdv7LgJq4yL62Ee0sY9dJ?=
 =?us-ascii?Q?VIS+7iCgwk/0N4ILBnxLWwv+mM+O9c7LTnaJ11U/Sp+31T059wm7NA2dOX9N?=
 =?us-ascii?Q?CxcJqZ0efzadw5f/BJ1U+IGvj2CYCju0I2Re8rlRcKanqmLW50+YNirOpPG+?=
 =?us-ascii?Q?apFuOcwkDDoKLbPG3GNho99zRM15sHc+O7SZ5+mrQz02099LXw6GTiljOQ8M?=
 =?us-ascii?Q?eH4NZ3+ed9MMP2YLi2DnTNX5cb0qub2NsZCz9UBBYKcEG15uvNyGimSS5qjo?=
 =?us-ascii?Q?E/X2zpjtwpfr6mMiXCUrgAOt3R7ELXQrNWF/5Gc3EQDFvEfNFMdgZ4lU7Exx?=
 =?us-ascii?Q?rpwZ1eRky/68R8yPlncYiOQFA7VFQaYL4s8C7+Ul1Nsnp/3tMTcOpY1NFc51?=
 =?us-ascii?Q?Z5LizqhpDOXnqJMJzA7jRj4wUHDfill+4gwZPTppaP2xp3RNGos6moce0Ox3?=
 =?us-ascii?Q?9OOaBjmsi3oer7oXR/+UycZ8pmu5PnW9QbcCL3NT9FjanWYVStkDeXfob1lG?=
 =?us-ascii?Q?+CfFoOo/MTI/ZvgWoguLmz2DmmMnaoXe1pomOyJNjuz1jNMYEkLdbdRnNCCZ?=
 =?us-ascii?Q?oSC27p6NaKsfeh8TTUYID6lCmhpTuHxXk5v/50oL+fVlBe5ZGUwRgFCcqZQj?=
 =?us-ascii?Q?0xdGdGedUV0wBUasxMEKg9JwybVvBzK5C4IjanUtrfciJZsYM39zoWstt4Il?=
 =?us-ascii?Q?9I/GXXhLFzKGigEMct4murN/Gk2Q/7NIvSTq1qcuVMHNbMUd1Qm4GoExrvaE?=
 =?us-ascii?Q?DX0fdckQBluXG4y2zocqFoWUFeJblC7afRuJ8sO7H/3joeu5H4UK0+vLYpe8?=
 =?us-ascii?Q?YV6WyDRt5ILK54zgW8wmzKabL9lP6ZP6WQBEc7lSNbthTtlmHMZg+I//ZxnW?=
 =?us-ascii?Q?RzYHtr5Z0Sgbm1HnZ65eQHXeLJTdV4hqxPTIeTHiHKpTqcPkbRIy7BeW22tE?=
 =?us-ascii?Q?3TfKJWztx7Fbm8gBYcrdqVHdQdXEaD9IegGXs+lno32vldWRyZCWVs7HtREs?=
 =?us-ascii?Q?IQQwOMbMonEJYQG+PPbXE1VBkLrPd/t97FCKYOf4RPh/xKw+QynQpdD6ELJ8?=
 =?us-ascii?Q?jh+2vs17xRRcfgINkaw+Z27nwHyQlrjXkplon+b2/HHL5xdh3xsCMSI4o5ml?=
 =?us-ascii?Q?nIBcigkDjLAF1/Sp7bG5EmL96fAOEQtemleL6rzx896QYthf6arFwlaPyZ38?=
 =?us-ascii?Q?GFJGDX9gVj8/QFQsVwpv9tKyOr3PQz+mSDofMFesM69UD5uxbGvLWidr0rkv?=
 =?us-ascii?Q?VAwCVb3Eo2NiIU4Jio69bOfJcXSh8hK20zPcytrQIhakGAmBEc5YTSQZXhn6?=
 =?us-ascii?Q?X51LJsS+LcjgQUTK7tr5LMsofBesq7icLjrqM/BinKXgPYVh1+fhuzWOibvI?=
 =?us-ascii?Q?4B8JHU8KzwheF1AtZd1YoNPqHoT0kntUBBIc2s8gGcbHn3nVYI3kRQeQG2V0?=
 =?us-ascii?Q?UQPwo+AyKMUU8ht0NYIQ+JC+dkFH5HPRSFbCnCLTaS9c7OyIDoOuOgskj3WQ?=
 =?us-ascii?Q?OWCEb9NTOI2hYjaAgm7PysCbzuhdACQpsev3oNvF9llNJjsQNJhVjGGXWOu2?=
 =?us-ascii?Q?a9nVOUoA5g=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50cc4702-ce71-48f6-649a-08df59e9ad65
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4474.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:53:48.3063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sQPGz0YqMLn4591I8dRLq9QJHkh1N9CVSjaFAOMQbSeV2sIagBbV5d6lqCWhFLh6mZfvverfSfj2Ep61QASCvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVQPR04MB658120

From: "Jiwei.Fu" <jiwei.fu@nxp.com>

The i.MX93 has 640 KiB of OCRAM at 0x20480000. The sram node used by
the Ethos-U65 NPU only describes the first 96 KiB, which is the boot ROM
reserved area shown in the reference manual. The ROM data there can be
reused once boot has completed.

TF-A places BL31 at 0x204e0000 and its TRDC configuration grants the
non-secure world access to the first 24 OCRAM blocks of 16 KiB, i.e.
0x20480000 - 0x204dffff. That is 384 KiB that Linux can use without
overlapping the secure firmware.

Extend the sram node to 0x60000 so the NPU can use the whole region.

Signed-off-by: Jiwei.Fu <jiwei.fu@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx93.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx93.dtsi b/arch/arm64/boot/dts/freescale/imx93.dtsi
index e926b6360a9d1..a6d4c391e6e57 100644
--- a/arch/arm64/boot/dts/freescale/imx93.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx93.dtsi
@@ -62,10 +62,10 @@ npu@4a900000 {
 
 	sram: sram@20480000 {
 		compatible = "mmio-sram";
-		reg = <0x0 0x20480000 0x0 0x18000>;
+		reg = <0x0 0x20480000 0x0 0x60000>;
 		#address-cells = <1>;
 		#size-cells = <1>;
-		ranges = <0x0 0x0 0x20480000 0x18000>;
+		ranges = <0x0 0x0 0x20480000 0x60000>;
 	};
 };
 
-- 
2.53.0

