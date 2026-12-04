Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796415394;
	b=yT44gbWdzZ8tn4viPa0dPt6rN3wScd63BSE1GQmtW/aN19GSriATR5fZNnh/J/32sSm1
	 tHdhKVYcfsKQWgKtfqFJj03MOpeMZ1kRcAP0Uvr7jhDO2EhNHf4ysi5WMxhuvq+XiVxWF
	 seCpuu/kQIbhbr1FJ+EkGfBqR/5BdLXXNC+efl8Esd6fwc/iSmMctaCxj5jyCttj3O6Ul
	 dzUJotV8WDKCfADPZulCnBAV+NZGR1e7T+Fg6wId9sgd5wmck5dLcLkYjRvO08MgwCSnV
	 8fhs/8KT2K6IMkWbhgNN0At8G1DWjiPCDmsD6CpS5H1pV1DhEegNDC0J2/wfCy4JDJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415394;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=ByHogEHtmLSEklAnVXRceFovgyNMDuUm+JLJxw3dnXw=;
	b=tpxMsS84/D71YRDROo7JPLcOLfthu++f/pb7Ly0CfE6WlvFFYuGgMEk/1BGWpo6pTqMn
	 b3wKbKB1gcRUAso3EeYFfgKKCckczP2IvvuhfXwRFGGWBJdhJlOA3punufUXSafw94Tkk
	 hxO1X3AeP7YynEI1GLWfy38mgHYQD5IS+5TxlmlX4BubZewK4C2IENo/6bkVxKt5iXvw6
	 2JEQUruzQErIDSK1L42ruLFdyXjLTuAYYS3FEAxcfYjV9o6qgNx1+yP5TWfHlmmEdCij0
	 KTlm9NcHWCnqz0rS/ymN4i0guCvniePZkc4OffIH0OtsjvWeKuEtKqW1ZadDOu/XNEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JXciSe50;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.58
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012058.outbound.protection.outlook.com [52.101.66.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE38606A32F
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 20:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE38606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JXciSe50
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QM5b8KP6s9tHrD+asaGJx26IBjYNA7N8F2sikWB29ya5fwNRH2bK5Mh5/hFOt0WppMoat4mGQjDNIXRthyF0/fT0SMNqvjJpGK4wiwwK1U9Hxz0rKPItA62mFKyYWCM0hUWQZ5Xv5quVFOPl2vtMA5NlikAnI8SgNGXmLuR03mCLjzRigsuLHsaA46gid1nq77+vi0aC8yHj/cJdWEU58M6nWgdvYAEJVj3ZedjrejFh2ct3voyjEqLmD7tJQPS/1rPiemEvCgi/34dg1/KfFmk8ZJ/i+y+yQKqiwRF86wdwlpgKkc4wKP1PqWWDhoEZ51H/ZENoAFZ4pd89GZbTHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ByHogEHtmLSEklAnVXRceFovgyNMDuUm+JLJxw3dnXw=;
 b=jCWRkpTZsU/0ZNP/EUoNsMyFKTQP+4TpRwQ7hUnM0pD7yBGL+tCuUw6beTvXAsjOyZ1OAtzYlDG3KQxGAtYq0Dcc5/x1Kv/jKgzQrnZ0+3nBncQ16VlRAcnKlWkHV0d7BbXrgNZgdbYDuvQ6J3C1pG5TtW/Up5iSgyR4WIzTNTHwdrFBzcaidMiXIIDO1IQR0Oj6+TuktSzimvGsN1KbTIarROt61TXECrVPD9xVRPJv/DbsbGUu/mIwH3wxWot6R/pC1TluSa2+hT+vy14pH0gr+au/r0AfOIzb8Me4wGYSH2k5BoyPeUAR4JOwTH5paCrDs0tZp2y0NeBWcqKoLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ByHogEHtmLSEklAnVXRceFovgyNMDuUm+JLJxw3dnXw=;
 b=JXciSe50bP0+Kp92pqRuhZLgoKkDXmAU56if3b33EytfH1FbecO44pt4uxbdnDokx8u6bM0aVtLstiuBy087MVLatiL97+RTF5UYvWPRKoqOq0WBE4v4Kq7CvkiiXx0z0wNOSXv8m3H7ILz3L9q8U8KyMkcEGNpPNQZ3J33VRI0rBZry5FRRWDt8bVl5bYZ0ElQ7Bfk8AunTDjaBZKcobKrjfPgx/AhAGKAvEXAX5fhmCfrAhsexsUCiCE5eWTPKw0jlmUUEgHr0DLOrxPmwGDGNFqejQ/irgY0PoNmko3I9/Evc3w8leGUWqxHSCE6hF8npqF7koCe0BvGpWHmXGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB7589.eurprd04.prod.outlook.com (2603:10a6:20b:291::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:16:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 20:16:24 +0000
From: Frank.Li@oss.nxp.com
To: soc@kernel.org
Cc: Frank.Li@nxp.com,
	kernel@pengutronix.de,
	imx@lists.linux.dev,
	andrej.picej@norik.com,
	B.Hahn@phytec.de,
	dario.binacchi@amarulasolutions.com,
	dineshkumarv85@gmail.com,
	florian.ager@bshg.com,
	francesco.dolcini@toradex.com,
	frank.obergfell@bytesatwork.ch,
	fugang.duan@nxp.com,
	gustavo.arambula@nxp.com,
	ioana.ciornei@nxp.com,
	joy.zou@oss.nxp.com,
	krzysztof.kozlowski@oss.qualcomm.com,
	laurentiu.palcu@oss.nxp.com,
	leonardo.costa@toradex.com,
	lukma@nabladev.com,
	michael@amarulasolutions.com,
	peng.fan@nxp.com,
	qijian.guo@nxp.com,
	shengjiu.wang@nxp.com,
	sherry.sun@nxp.com,
	stefano.r@variscite.com,
	steven.yang@nxp.com,
	vitor.soares@toradex.com,
	vladimir.oltean@nxp.com
Subject: [GIT PULL] arm64: dts: imx: updates for v7.5 (part 2)
Date: Fri,  4 Dec 2026 15:16:16 -0500
Message-ID: <20261204201617.2057112-1-Frank.Li@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR21CA0003.namprd21.prod.outlook.com
 (2603:10b6:510:2ce::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB7589:EE_
X-MS-Office365-Filtering-Correlation-Id: 0de0542c-f625-4563-f4c6-08df524377ff
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|19092799006|18002099003|56012099006|261102123227099003|261026140227099003|10067099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261009221227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	emT0TImqMDTzL7NDhhliT1RSVIq1+GmrUFyCbGlQqGc1xyE6X+Dg/zY9MNLf6w4jTS/liQXlZOaK233Q9RTwb9CjJP2t6aoBwnAsc1rGRUq4lOKSTU1Xy4HadbOx1Phuw++UW9mkmi+4znDYkbRd1LBJRA59MQfGWbsf0wQQX/4ttqtxBhhvemo28QoiR2CqxPR8oWVepQjKAh71aQolhaY8a0QaeMFd0f/lxiLHdDLYD3iNvP9Ws+iXqFRTXj0D/OYhTBIugfGOTb98tiqfGxB/2/YCQbMeJhSI4wxv4ZNoUrzaGnMDAovcw78CHMYKpCcHC/Xob3mOQmkpYyBIhD4AMSN3rGOcvc644jKAdgeYaFGdfkr3gUsAZutohRFYq0UMmX21oDxq3jKzC9VlW/7Tsi5GZVoYlshPVTI8RJ8m7dak1/P1bZyscJZazCfFEeGQnzM2VyPubYQz+KE+jjTg9EpQYOe8BFN3EwP0WcEMgetw/GGHQ90uB50FScfM2IBMgdnakECPynn354Tc+l03emRZVkGx76AhBbFf8fOlMpg2kaS+I49DKN6YM0ETHmJ88FEHDvxgu3390kLBJeDRorv1iVE1RCkx684jJmHq+bILjE55wLc37nEjk+Ql
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(19092799006)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(10067099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261009221227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?S+GkNxkS2elDL0yyEDbEPSXMa/79yLYLec0txUBrdk5v1Rv2kyvmekuLEWFW?=
 =?us-ascii?Q?UBd2hlGzh1uu3UTXftEUjgkPO8BAjSDqK6oCO6SXnwSYY2nTe0QrYM/www0+?=
 =?us-ascii?Q?lRz6LuNjnox0Yqwsfs6CHYMsPK5AJ22UcRFMTbCw4nCbf2NR27TN595IeXiB?=
 =?us-ascii?Q?9R+Byp9zgQouplgWr5SJBkQ9I1A0Mho0RLOqsXRzSLoH2SkKBHkklg2MEVYS?=
 =?us-ascii?Q?dA0YKoqKaNNzuKNqVXhjE8jaxfLEzEMZpuSSydjifYainCFnNn5N9ZOotX2y?=
 =?us-ascii?Q?GvDoRSyOeLAAaRDBxWDAzHIdf3t3f0ksUiUyVCjVpYbCrnmCDACIAtEbx1P2?=
 =?us-ascii?Q?gdTL7FF4slsLYKivG7JmMVNztCoBvYVXNdO80DEthhQvXjhigUqqe8rtI+3Z?=
 =?us-ascii?Q?0rczIcFD/h8SYtyJQteFac/Fb1Y+tVykw2N11NVBxCPRbn6MDRtZ2c+uz0HI?=
 =?us-ascii?Q?cnix1AgZ+Y4DFys6pXl7q/OQGBx63vyIF08pwrp90tos6EyB1G/HuHn5qrf/?=
 =?us-ascii?Q?aqDC8l8Q81VY9dgGIolw4775xorHbKp8e8/y9MeUt2iWeNj1z2bOjsNGfLcA?=
 =?us-ascii?Q?ZX+zipu8A4lFCVZSQp/BT74bScKzBhIVqjqHAsEmoQ0j9OXEALzEOjobSty7?=
 =?us-ascii?Q?JHKErjigIn1aVgI8rDCXTzmOpj+8fVybAdkM/YVcfVI5Zl1Hg6NOpn+BZyvN?=
 =?us-ascii?Q?YL9KmhU+d6t1kMXmae1jeexxny9Atieqw053wAXpBuoMs2DkYUoyrUWLFiWW?=
 =?us-ascii?Q?VPvnCZMHx63iCzYHTPhIIMHOVE7mGlmGm/xwZN6KY9rwp/hrihSesE5jqjyo?=
 =?us-ascii?Q?CJCes1mulpBwgiYW9/WIp3dcscFuwphIV1ema41iti/yzpkhsFG/GxFPU5MS?=
 =?us-ascii?Q?B8EEzuh+q8SY0deYf5MBo6zoRnDS/IrP5Un75Euoi/BlN9ljZguol1aqLuzi?=
 =?us-ascii?Q?dL6m31YbonGWN1x66qckpYuUN+nLKO4RUcH/5r0fVvPJnKRE/sdmtMuE9Eox?=
 =?us-ascii?Q?Y2KFM6QgVa4Ygeva6w9I8kEtu13zKi1QgphcbmCuJJ96rqZkwedJyoKH+KuE?=
 =?us-ascii?Q?fWmDlaAobopS5c3wKYLW/UZAUW4QtuY3JWVv7cLPy0Rbn7QRo6obD2WjcW7x?=
 =?us-ascii?Q?Md+5zUxDqg9jYphH2XEQ64rqC3vHXUY52GQOb3eZp4Ozm1k2+jsRWQ/TMzbo?=
 =?us-ascii?Q?ByHt/88E8MTzUwIqzhN5JudDAZ0K8zSpb9H8cuoVJ3MqwqgJA0K5TBFaAb1c?=
 =?us-ascii?Q?/K2aEBYHpBp+CasxvHFWEsounF0meiJSmBbV2Ypoe/QxVh50X3EdXi7twRtr?=
 =?us-ascii?Q?iOL7Ss9K8vW621MoQloOr97/Bcya7/7ySzVMwDo6UR0lhrzXAclsOHRrQQnQ?=
 =?us-ascii?Q?ymJyA0EmzW0YCw1fO1zW+6SJeeLAvFgRjrhSoiaFqdDLIHKEOSHhVMfj0y1/?=
 =?us-ascii?Q?kMxw99t8dLoM4BAcplSw0XXauUDD61aarYzGteGLw5tOmo+1K4pQuZ56tGk4?=
 =?us-ascii?Q?eaOKmmxni71BlUmg8mhSOll9zO42Nd66TZk1U9ULPqTyF8vjsCnJCrNJ3CKn?=
 =?us-ascii?Q?NhG5Szm8WhMPqg5bfXI0dj0NIj6Xlr4nke5AtebENrtwvJ9idCoTsuTQ1Ck0?=
 =?us-ascii?Q?pJ4WgPF0GqPXUdFmrnS5I5jB66xoIZzPNtwGAQC9vgCN/JbNqR7OOvF32KGt?=
 =?us-ascii?Q?7PtPjUB4czoF/pgY22lLy2YywDV93BC6Tao9zGc0G2lIRnV84FCHhMHBH3f2?=
 =?us-ascii?Q?eQ3zlUiP5cBBl/Skzw80KAhUClC7vTF+F9i2ltxQda6dW1XIpsCI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0de0542c-f625-4563-f4c6-08df524377ff
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:16:24.0635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wwz0a/Fnma46OnC7i93EBPaG4Y2eAZY5XJLSoXiP5IgjGvLwKKWMkWiumSjKpwSRp5tpIgblZBMqZMDTQiZLrwTdaijP3TPpw6oMz+xJlqAqHMZevzAuyaaK+8wjaZL9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7589

From: Frank.Li@nxp.com

The following changes since commit 703836f46e57f515e81fd6da4dfa1f1cb0563d76:

  arm64: dts: imx8mp-icore: add Engicam C.TOUCH 2.0 LVDS display overlay (2026-11-25 10:23:01 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/frank.li/linux.git tags/imx-dt64-7.5-part2

for you to fetch changes up to ee632742ae09863a6c0f2d6b12c3d20fd93fa255:

  dt-bindings: arm: fsl: remove outdated PHYTEC i.MX95 FPSC (2026-12-03 14:47:58 -0500)

----------------------------------------------------------------
arm64: dts: imx: updates for v7.5 (part 2)

New board support:
- Add i.MX937 FRDM board, ADLINK LEC-iMX95 board, Cloos CBASE board on
  i.MX8MM,phyFLEX-i.MX 95 Libra RDK, with M.2 Key-E 88w8987-bt overlay and
  phyFLEX i.MX95 FPSC G SoM temperature sensor overlay
- Remove outdated PHYTEC i.MX95 Libra FPSC devicetree and binding

New SoC features:
- Add HiFi4 DSP node on i.MX8ULP and enable it on i.MX8ULP EVK
- Add display pipeline nodes on i.MX94 and display support using IT6263 on
  i.MX943 EVK
- Add MIPI DSI controller node on i.MX93
- Describe the DCFG_DCSR space in the guts node on LS1043A, LS1046A, LS1088A
  and LS208xA

Variscite:
- Add Cortex-M4 support on i.MX8MM, Cortex-M7 support on i.MX8MP and i.MX95,
  and Cortex-M33 configurations on i.MX93, with the common Cortex-M33
  configuration extracted
- Fix resource table address on i.MX93 VAR-SOM

Toradex:
- Add Toradex Capacitive Touch Display 10.1" LVDS (V1 and V2), the DSI to
  LVDS adapter and Mezzanine overlays on i.MX8MP Verdin
- Add PCIe WAKE# GPIO on i.MX8MP Toradex SMARC
- Add internal voltage monitoring on i.MX95 Aquila Lotus
- Fix SDIO_B definition on i.MX93/i.MX91 and i.MX95 Toradex OSM dev boards

BSH SMM-S2:
- Enable USB OTG mode and use minimum NAND ECC strength
- Add boot phase properties on i.MX8MN BSH SMM-S2/Pro and i.MX8MP iCore

Layerscape:
- Describe the on-board SFP cage, SerDes lanes and TI retimer on LS1088A RDB
- Describe the on-board SFP+ cages and add an overlay on LS208xA QDS

Fixes:
- Correct PMIC interrupt type on i.MX8MP (Debix, Skov, TX8P-ML81), i.MX91
  and i.MX93 EVK/FRDM/QSB boards
- Fix ethernet PHY reset GPIOs on i.MX93 11x11 FRDM
- Configure ENET0 pad compensation for fec1 on i.MX8QM MEK
- Add missing dma interrupt for pcie0 on i.MX8DXL EVK
- Fix SAI3_RXD_PDM_BIT_STREAM1 input select value on i.MX8MN
- Fix display glitches on i.MX8MM phyBOARD Polis ETML1010G3DRA
- Add CMA reserved memory region on i.MX8MM phyCORE SoM
- Remove undocumented, unapproved aliases on Freescale boards
- Model CAN/GPIO selector as gpio-mux on i.MX952 FRDM
- Remove unused realtek properties on i.MX8MP FRDM
- Add pll8k and pll11k clocks for SPDIF1 on i.MX8MN EVK and update SPDIF
  compatible string to fsl,imx8mm-spdif

----------------------------------------------------------------
Andrej Picej (2):
      arm64: dts: imx8mm-phyboard-polis-peb-av-10-etml1010g3dra: Fix display glitches
      arm64: dts: imx8mm-phycore-som: Add CMA reserved memory region

Benjamin Hahn (6):
      dt-bindings: arm: fsl: Add phyFLEX-i.MX 95 Libra RDK
      arm64: dts: imx95-phyflex-libra-rdk: Add phyFLEX-i.MX 95 Libra RDK
      arm64: dts: imx95-phyflex-fpsc-g-som: Add temp sensor overlay
      arm64: dts: imx95-phyflex-libra-rdk: Add M.2 Key-E 88w8987-bt overlay
      arm64: dts: imx95-libra-rdk-fpsc: remove devicetree for old Libra
      dt-bindings: arm: fsl: remove outdated PHYTEC i.MX95 FPSC

Dario Binacchi (2):
      arm64: dts: imx8mn-bsh-smm-s2/pro: add boot phase properties
      arm64: dts: imx8mp-icore-mx8mp: add boot phase properties

Dinesh kumar v (3):
      dt-bindings: vendor-prefixes: Add ADLINK
      dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
      arm64: dts: imx95: Add ADLINK LEC-iMX95 board support

Florian Ager (1):
      arm64: dts: imx8mn-bsh-smm-s2: Enable USB OTG mode on BSH SMM-M2 and SMM-S2

Francesco Dolcini (2):
      arm64: dts: imx93-imx91-toradex-osm-dev: Fix SDIO_B definition
      arm64: dts: imx95-toradex-osm-dev: Fix SDIO_B definition

Frank Obergfell (1):
      arm64: dts: freescale: imx93: Add MIPI DSI controller node

Fugang Duan (1):
      arm64: dts: imx8qm-mek: configure ENET0 pad compensation for fec1

Gustavo Arambula (1):
      arm64: dts: imx8mn: Fix SAI3_RXD_PDM_BIT_STREAM1 input select value

Ioana Ciornei (8):
      arm64: dts: ls1046a: describe the DCFG_DCSR space in the guts DT node
      arm64: dts: ls1088a: describe the DCFG_DCSR space in the guts DT node
      arm64: dts: ls208xa: describe the DCFG_DCSR space in the guts DT node
      arm64: dts: ls1088ardb: describe the on-board SFP cage
      arm64: dts: ls1088ardb: add the SerDes lane to all ethernet ports
      arm64: dts: ls1088ardb: describe the on-board TI retimer
      arm64: dts: ls208xa-qds: describe the on-board SFP+ cages
      arm64: dts: ls208xa-qds: add overlay for on-board SFP+ cages

Joseph Guo (1):
      arm64: dts: imx8mp-frdm: Remove unused realtek properties

Joy Zou (3):
      dt-bindings: arm: fsl: add i.MX937 FRDM board
      arm64: dts: imx952-frdm: model CAN/GPIO selector as gpio-mux
      arm64: dts: freescale: add i.MX937 FRDM board support

Krzysztof Kozlowski (1):
      arm64: dts: freescale: fsl: Remove undocumented, unapproved aliases

Laurentiu Palcu (3):
      dt-bindings: clock: nxp,imx95-blk-ctl: Add LDB bridge child node
      arm64: dts: imx94: Add display pipeline nodes
      arm64: dts: imx943-evk: Add display support using IT6263

Leonardo Costa (7):
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" LVDS
      arm64: dts: imx8mp-verdin: Add Toradex DSI to LVDS adapter with 10.1" display
      arm64: dts: imx8mp-verdin: Add Mezzanine with Toradex Display 10.1" LVDS
      arm64: dts: imx8mp-verdin: Add Toradex Capacitive Touch Display 10.1" LVDS V2
      arm64: dts: imx8mp-verdin: Add Toradex DSI to LVDS adapter with the 10.1" V2 display
      arm64: dts: imx8mp-verdin: Add Mezzanine with Toradex Display 10.1" LVDS V2
      arm64: dts: imx95-aquila-lotus: Add internal voltage monitoring

Lukasz Majewski (3):
      dt-bindings: arm: fsl: Add an entry for Cloos CBASE board
      dt-bindings: hwmon: Add National/TI LM77 temperature sensor
      arm64: dts: imx8mm: Add Cloos CBASE support

Michael Trimarchi (1):
      arm64: dts: imx8mn-bsh-smm-s2: Use minimum NAND ECC strength on BSH boards

Peng Fan (9):
      arm64: dts: imx8mp-debix-model-a: Correct PMIC interrupt type
      arm64: dts: imx8mp-skov: Correct PMIC interrupt type
      arm64: dts: imx8mp-tx8p-ml81: Correct PMIC interrupt type
      arm64: dts: imx91-11x11-evk: Correct PMIC interrupt type
      arm64: dts: imx91-11x11-frdm: Correct PMIC interrupt type
      arm64: dts: imx93-9x9-qsb: Correct PMIC interrupt type
      arm64: dts: imx93-11x11-evk: Correct PMIC interrupt type
      arm64: dts: imx93-11x11-frdm: Correct PMIC interrupt type
      arm64: dts: imx93-14x14-evk: Correct PMIC interrupt type

Shengjiu Wang (4):
      arm64: dts: imx8mn: Update SPDIF compatible string to fsl,imx8mm-spdif
      arm64: dts: imx8mn-evk: Add pll8k and pll11k clocks for SPDIF1
      arm64: dts: imx8ulp: add HiFi4 DSP node
      arm64: dts: imx8ulp-evk: Enable HiFi4 DSP

Sherry Sun (1):
      arm64: dts: imx8dxl-evk: add missing dma interrupt for pcie0

Stefano Radaelli (6):
      arm64: dts: imx93-var-som: Fix resource table address
      arm64: dts: imx93-var: Extract common Cortex-M33 configuration
      arm64: dts: imx93-var: Add Cortex-M33 configurations
      arm64: dts: freescale: imx95-var: Add Cortex-M7 support
      arm64: dts: freescale: imx8mp-var: Add Cortex-M7 support
      arm64: dts: imx8mm-var: Add Cortex-M4 support

Steven Yang (1):
      arm64: dts: imx93-11x11-frdm: fix ethernet PHY reset GPIOs

Vitor Soares (1):
      arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO

Vladimir Oltean (1):
      arm64: dts: ls1043a: describe the DCFG_DCSR space in the guts DT node

 Documentation/devicetree/bindings/arm/fsl.yaml     |  20 +-
 .../bindings/clock/nxp,imx95-blk-ctl.yaml          |  24 +-
 .../devicetree/bindings/hwmon/national,lm77.yaml   |  66 +++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/freescale/Makefile             |  85 ++-
 arch/arm64/boot/dts/freescale/fsl-ls1012a.dtsi     |   4 -
 arch/arm64/boot/dts/freescale/fsl-ls1043a-qds.dts  |  16 -
 .../freescale/fsl-ls1043a-tqmls1043a-mbls10xxa.dts |   8 -
 arch/arm64/boot/dts/freescale/fsl-ls1043a.dtsi     |   4 +-
 arch/arm64/boot/dts/freescale/fsl-ls1046a-qds.dts  |   4 -
 .../freescale/fsl-ls1046a-tqmls1046a-mbls10xxa.dts |   8 -
 arch/arm64/boot/dts/freescale/fsl-ls1046a.dtsi     |   4 +-
 arch/arm64/boot/dts/freescale/fsl-ls1088a-rdb.dts  |  55 ++
 .../freescale/fsl-ls1088a-tqmls1088a-mbls10xxa.dts |  20 -
 arch/arm64/boot/dts/freescale/fsl-ls1088a.dtsi     |   4 +-
 .../dts/freescale/fsl-ls208xa-qds-sd1-2a-sfp+.dtso |  91 +++
 arch/arm64/boot/dts/freescale/fsl-ls208xa-qds.dtsi | 111 ++++
 arch/arm64/boot/dts/freescale/fsl-ls208xa.dtsi     |   4 +-
 arch/arm64/boot/dts/freescale/imx8dxl-ss-hsio.dtsi |   5 +-
 arch/arm64/boot/dts/freescale/imx8mm-cbase.dts     | 593 ++++++++++++++++++++
 ...8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtso |  38 ++
 .../boot/dts/freescale/imx8mm-phycore-som.dtsi     |  14 +
 .../boot/dts/freescale/imx8mm-var-common-m4.dtsi   |  62 +++
 .../dts/freescale/imx8mm-var-dart-sonata-m4.dtso   |  49 ++
 .../dts/freescale/imx8mm-var-som-symphony-m4.dtso  |  31 ++
 .../dts/freescale/imx8mn-bsh-smm-s2-common.dtsi    |  24 +-
 .../arm64/boot/dts/freescale/imx8mn-bsh-smm-s2.dts |   3 +
 .../boot/dts/freescale/imx8mn-bsh-smm-s2pro.dts    |   2 +
 arch/arm64/boot/dts/freescale/imx8mn-evk.dtsi      |   8 +
 arch/arm64/boot/dts/freescale/imx8mn-pinfunc.h     |   2 +-
 arch/arm64/boot/dts/freescale/imx8mn.dtsi          |   2 +-
 .../boot/dts/freescale/imx8mp-debix-model-a.dts    |   2 +-
 arch/arm64/boot/dts/freescale/imx8mp-frdm.dts      |   2 -
 .../dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi  |  11 +
 .../boot/dts/freescale/imx8mp-icore-mx8mp.dtsi     |  10 +
 .../arm64/boot/dts/freescale/imx8mp-skov-reva.dtsi |   2 +-
 .../boot/dts/freescale/imx8mp-toradex-smarc.dtsi   |   4 +
 .../arm64/boot/dts/freescale/imx8mp-tx8p-ml81.dtsi |   2 +-
 .../boot/dts/freescale/imx8mp-var-common-m7.dtsi   |  68 +++
 .../dts/freescale/imx8mp-var-dart-sonata-m7.dtso   |  31 ++
 .../dts/freescale/imx8mp-var-smarc-echo-m7.dtso    |  36 ++
 .../dts/freescale/imx8mp-var-som-symphony-m7.dtso  |  36 ++
 ...zzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtso |  71 +++
 ...zzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtso | 107 ++++
 ...-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtso |  94 ++++
 ...-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtso | 129 +++++
 ...-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtso |  95 ++++
 ...-verdin-tdx-panel-cap-touch-10inch-lvds-v2.dtso | 118 ++++
 arch/arm64/boot/dts/freescale/imx8qm-mek.dts       |   1 +
 arch/arm64/boot/dts/freescale/imx8ulp-evk.dts      |  34 ++
 arch/arm64/boot/dts/freescale/imx8ulp.dtsi         |  23 +
 arch/arm64/boot/dts/freescale/imx91-11x11-evk.dts  |   2 +-
 arch/arm64/boot/dts/freescale/imx91-11x11-frdm.dts |   2 +-
 .../boot/dts/freescale/imx93-11x11-evk-common.dtsi |   2 +-
 .../dts/freescale/imx93-11x11-frdm-common.dtsi     |   6 +-
 arch/arm64/boot/dts/freescale/imx93-14x14-evk.dts  |   2 +-
 arch/arm64/boot/dts/freescale/imx93-9x9-qsb.dts    |   2 +-
 .../freescale/imx93-imx91-toradex-osm-common.dtsi  |   1 +
 .../imx93-imx91-toradex-osm-dev-common.dtsi        |   3 +
 .../boot/dts/freescale/imx93-var-common-m33.dtsi   |  65 +++
 .../dts/freescale/imx93-var-dart-sonata-m33.dtso   |  55 ++
 .../boot/dts/freescale/imx93-var-dart-sonata.dts   |  33 +-
 arch/arm64/boot/dts/freescale/imx93-var-dart.dtsi  |  14 -
 .../dts/freescale/imx93-var-som-symphony-m33.dtso  |  50 ++
 .../boot/dts/freescale/imx93-var-som-symphony.dts  |  31 --
 arch/arm64/boot/dts/freescale/imx93.dtsi           |  34 ++
 arch/arm64/boot/dts/freescale/imx937-frdm.dts      |  87 +++
 arch/arm64/boot/dts/freescale/imx937.dtsi          |  12 +
 arch/arm64/boot/dts/freescale/imx94.dtsi           |  82 +++
 arch/arm64/boot/dts/freescale/imx943-evk.dts       |  86 +++
 .../boot/dts/freescale/imx95-aquila-lotus.dts      |  24 +
 .../boot/dts/freescale/imx95-lec-ipi-smarc.dts     | 118 ++++
 arch/arm64/boot/dts/freescale/imx95-lec.dtsi       | 609 +++++++++++++++++++++
 .../boot/dts/freescale/imx95-libra-rdk-fpsc.dts    | 318 -----------
 .../imx95-phyflex-fpsc-g-som-temperature.dtso      |  23 +
 ...ore-fpsc.dtsi => imx95-phyflex-fpsc-g-som.dtsi} | 214 +++++---
 .../imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso |  17 +
 .../boot/dts/freescale/imx95-phyflex-libra-rdk.dts | 576 +++++++++++++++++++
 .../boot/dts/freescale/imx95-toradex-osm-dev.dts   |   3 +
 .../boot/dts/freescale/imx95-toradex-osm.dtsi      |   1 +
 .../boot/dts/freescale/imx95-var-common-m7.dtsi    |  72 +++
 .../dts/freescale/imx95-var-dart-sonata-m7.dtso    |  69 +++
 arch/arm64/boot/dts/freescale/imx95-var-dart.dtsi  |   4 -
 arch/arm64/boot/dts/freescale/imx952-frdm.dtsi     |  28 +-
 84 files changed, 4325 insertions(+), 559 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/hwmon/national,lm77.yaml
 create mode 100644 arch/arm64/boot/dts/freescale/fsl-ls208xa-qds-sd1-2a-sfp+.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-cbase.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-var-common-m4.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-var-dart-sonata-m4.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mm-var-som-symphony-m4.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-common-m7.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-dart-sonata-m7.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-smarc-echo-m7.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-var-som-symphony-m7.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v2.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-var-common-m33.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-var-dart-sonata-m33.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx93-var-som-symphony-m33.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx937-frdm.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx937.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec-ipi-smarc.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-lec.dtsi
 delete mode 100644 arch/arm64/boot/dts/freescale/imx95-libra-rdk-fpsc.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-phyflex-fpsc-g-som-temperature.dtso
 rename arch/arm64/boot/dts/freescale/{imx95-phycore-fpsc.dtsi => imx95-phyflex-fpsc-g-som.dtsi} (73%)
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk-bluetooth-88w8987.dtso
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-phyflex-libra-rdk.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-var-common-m7.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx95-var-dart-sonata-m7.dtso
