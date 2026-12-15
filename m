Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332720;
	b=M0yNnKdujU10eNAP2Z1QHYSH/Ku4/UQompCpl3Q4JISDu78BfJe9tk0ih9qZTAukn/XP
	 U4rBlLgrGiSydaQFehVMBuYiNk1QUzwOQoN5NVzvy3aOXMtSwd5zLbtZKctm6GZ8ineKJ
	 /2rEUU6vGeTErYciunMDgAEicLBsqKJt/v1jkd5kTfesSEtK2H7Pz59tc5uF0pc/gKsiO
	 cWLQQ1iKB2gqMDLRD1wntlij9zSx7XBeQ+q2eAS0Vw096OKMsXw6gAF/+sy5g+bU+3JTF
	 lO2ChCbBTxKRCw34UpP8iJNN7gz+9R3pi+WttG36kNOLGC5JwhAYgtWvlFNi7JnSGjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332720;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wtVsDvxwg46hggEx5MHdYrR4XxC2emzJhkk7U5G/QEQ=;
	b=LuYNTCxWLc+pMMoYQIi8gWBYcUiShyH+DfDNYtHmzYf5RMSsfpQfR362taenZBNXbH1A
	 /+qBzVmr7EtNJsjs7xOh/JXHvipLJOjYwTE1RXdwD8OM67ZunxHdkKd9mOSP9s/lPYxPR
	 LzPXc4yaMRUvU/M+riu6OD0KExCnK8IPeihXMvOtDoJtP63iLXsRThFEdTAvbolQ8xGb8
	 FgeG3jg0FqGNxjjdWlS4mHKDoElMfm58sjAKigXf3Zi6p6AoIQpNTcImmIGWmwG7Q1APx
	 DmCOAbCvynHCZIkAetYRwh2+lUZjJ8dZLYj+iAuuGsPXc0Esb44SQUNP1qrqOsvJ7Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qRVdwkXg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.1
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013001.outbound.protection.outlook.com [40.107.162.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B27F606A329
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 11:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B27F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qRVdwkXg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hc8VkWNed5EaX4UA3dw5XZ2LuNMIlaIdIrTmXc6VzglQ4pgp+2Js1e2+OqwIak1rSVYTCJpwTst8IkMULPp/NkhPXupjLqv14/Ef9SMtBEy+Nq+QWARraXdl6IjCZ4Plv4nXCv5HAn/dcjKYfERbbXZ/RC65BN+skRZ3oO2dUdTCf4YZ/63fuQ2q//NT+UN8MSVlbK03C/hF76pJ3xWLsE7f5Jcd4v0UJ2GLhiLN34ERLr0EkcqUOE5t+JziUm2inE0kGZiGgLff+qU2UznMzrl6zPFhEvdPTVPS2MUH/4oR5QkLPwMQGZcn8BxYDIiulwvje+J5QrcXQQPY+tDA4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wtVsDvxwg46hggEx5MHdYrR4XxC2emzJhkk7U5G/QEQ=;
 b=IJI9kaM84rKy9HeO9YG0NhoEFl1EcLTcJ5A/KWQbAxlkBubhJh37kmAuKAumNMIFibV6d96zLAhXWPLDNSDSq2eq7WX7EADGcztg68dGEkIulDj6r8GicTfN2l0qOSEymMmEEDuQmkVz5CgYqphxFb6PLtOrBPF9ca3P0fFTAai8RQaH2FoPwNXFSCeFzEMRmQj10lb2H1hWCoFuomsPavsiQ7dpx18oisv1G6GP543MvmitApB/ypYvsuf7v7IWRmi+ri1E8GKsd4a28+tXaweccjySrkAIu/7ApeERK7DOU228lmh6J/IbkjVD2qB1iWnr04CyDyQaXZdceMheig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wtVsDvxwg46hggEx5MHdYrR4XxC2emzJhkk7U5G/QEQ=;
 b=qRVdwkXgcZZEj/fn5ZEACN5ZPzHxvhh7ej8EFRSn+fy3hfytfd19drobQNk5n9AY7SWD/KZ4xoR+IkGo0CZH8vHIZ9ilPw6cTfR/MAcsuqYHE+jbj2xDF84SXLh9XToFQbjjwQh/WqRVgzNZEhuVXPhJosVc/rTgagAi8wjbi8VAx+2R7ddKluj9iO9ZJ2Eqh76zZnd+CMBhSiLKPUDJn5cbHfxaLp1IxTvNOE6+GPcu6rGT/P8c1sS3zn/x9FNEEaHbSqehQ1xxJb4nvLkdD1M880EgAiaqC6Dq5NKIzPcs1Ogc2+uGehUavUhRmEVvnJOVtNr9+B2u6gEeHRN/pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by AM0PR04MB7009.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 11:05:14 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:05:14 +0000
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-usb@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jun.li@nxp.com
Subject: [PATCH v2 2/2] usb: dwc3: imx8mp: set needs_full_reinit as true
Date: Tue, 15 Dec 2026 19:10:09 +0800
Message-Id: <20261215111009.3748103-3-xu.yang_2@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
References: <20261215111009.3748103-1-xu.yang_2@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0038.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::20) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|AM0PR04MB7009:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7ec40c63-175c-4d80-a395-8452f1607ebe
request-id: fb33815b-e66f-4e6b-9b5b-08df5a9b4bae
X-MS-Office365-Filtering-Correlation-Id: fb33815b-e66f-4e6b-9b5b-08df5a9b4bae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	9Z6TDvBTKJw7ZwK++XTqLjGFGlr4h3BDX4pCm5V1712b7UHPrME7b6uzw+qiH1DR1QOq8Fjc+DCXkVp3Amrj9pEgtJ1312nS9mXZWXXRASNDkok306wBOtM0mC/cQqBu8TYQNfQOFv87p4akObvvvKHeCXCs9ETulsndhW8f37PiN9neuCvqAOQkhtavOnkeiU0WjSwpGNfonZYGKWxHoK8YBiqtRJv7TlDCRAePcjGc0/Z8lKL/S6+FPcn3xnDvLn4urPNwHiRwC3Blv1I5UAiMdTAlhTXvJwPeXQjpICc35HvEPANyWz4dDtwtfGV2ejuszCKXhErx/3u+a6SgfWgQ8KeXn8h+YlvZBWBAJ5T3ucpI+cJPjaljRnkB8dz84W8TEf7tJo0slrydU2jY8bULecCb/UXIFb3730LwkzSLopDGQSyq7UJGo5RjvYSuhcDQlkqErvCxLKwgNKUyGooILQyzf7ZBsT8GnprGIJmF1p+4fiFm79bNwAHRwGKz2C7AHj6Apa+IsLQorB4KE+EQb6xPyVzD+rItDbu3QeDC54rbdbYkXmQI2QWyDdTeTlEnGJ0MrwPg4Zso2ZckM90a0NntDO5C3IzRRo6TiS2zkMPf/N9/chse1ZWYuP29nkQwA74Llx0lPb60XXzejRSSkEeNd2vZNnn42wbs8fA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sB9eH7TtFcaTQA9s3enJdPsvKssvVZPgt+uV8ALdTZ93hqgJpX+FuJc4LBmN?=
 =?us-ascii?Q?AEOgxoyWQhIXPmC88LTF1rDwmeUW6DXgFSmfGrSb4RjgYAM+UCXWYX30gFfX?=
 =?us-ascii?Q?IW0fyFhCGoduvr/ooswYNGbLxSGhZhyGr4Ta+C9y3yUpAFVlxj11rjqqyGfa?=
 =?us-ascii?Q?VOvJXcL3sL2XLShaVGxrzwziZZasBrLNoiwV2T360zOuBUQZKiHTLlwvVyfl?=
 =?us-ascii?Q?Hu+oBdiE1C/0ddpjoaDu5gubSantf8gY7zhanx+Q2nwWjKtnIOU2R2M1dZ44?=
 =?us-ascii?Q?GG14T9cUxJEfuDTYHcIA7p3kyRZF+XtRxGowS1lw6UYipPbzjNWwImCCvgaR?=
 =?us-ascii?Q?zbL8lofUw5Z+Fd6OojQ4VgRm6cXDhvMtkub6DhHagU1203kVLGsihA8xdnOt?=
 =?us-ascii?Q?s02hJaHA0fkQf/06+/Dpu213mumkR669cVdDZ1nkuSbSOEGoTqV8kN8i3Yd7?=
 =?us-ascii?Q?Bxcg4QsbZBNjO/RQdoQ5pqHgLdR2nbzZ7lvC3cNj0D1/OYG66q/seiz9qcsi?=
 =?us-ascii?Q?+tLtgXZd+QKdAdNSkQ7+DHx/dPUZGVxvvrS0jBmNLtVlBWfHoqinlPAZdOXl?=
 =?us-ascii?Q?SPTMSOviIt+xlsNfLlq/9Nf/VwZGagI2kiW+owzv3AlrhNTLW/HPFP9JQBoY?=
 =?us-ascii?Q?V+aKmAB4mZTCKaXgXl3qIK/pydtwP5caH+D47kUz5zmywOWRVPP7cH6M+BUc?=
 =?us-ascii?Q?p8iMedterdUmsoH25FjzXP/OP2jc6kbgtaKt8xcch+jOs8myeeU5k6X3yUKk?=
 =?us-ascii?Q?k7LslMkfPswh07JjkoS329eZ6VHLLDaehLP4IpFd1b4rz2nmK9wYsTagY9nY?=
 =?us-ascii?Q?TBpxymAbHEzv8bDxENP8QnAsAiWxBS4t+FiGGt/01vyvkMB8n+TmDzToBoR0?=
 =?us-ascii?Q?mDvVpbfC/zZ4t4MDFXfwdRioA/TjOxq26ezVwPSf416HdaTi1KH79s8Csoa8?=
 =?us-ascii?Q?2jvc/BDL87RAp6RhUdRIejzi9UCWoB+KB2uTMrw4RrRq+Pvvju84VgZriQ3L?=
 =?us-ascii?Q?HMxDemwoMJOhASr9jMNslhBNiehiWxwMulCN/a2W0Ige1IKaPWKlbohUd7VZ?=
 =?us-ascii?Q?+NG+oZXSK3Q2w+p9hQjobwYxF7URsr3DwcSGNJ0fbQ5PE0sTh46UFD8m0Gna?=
 =?us-ascii?Q?pW1aTgaC+PLPuCkP/I2HSVYEpqmNdNgh8KcyA+CXv2xLa/P5qKdW5x8JH//N?=
 =?us-ascii?Q?WPea6mlqIRDLBIFP+fsCz75dUnNJ/CUYDiOYdoBNUMDT6AcUm8xW1/ScTsjp?=
 =?us-ascii?Q?FbUkz3EvMZsTtZVGMiLlV0D/zOp94VeFSxo32se3bWanpiRiu+pvWC2BxdaT?=
 =?us-ascii?Q?yquosg88lIb0dKM+P3yVbZ24CX94JxYFJyZpjHcVua926qyXr7b8p9n91co0?=
 =?us-ascii?Q?i8qHfq+cqiXZCTNChz+xL5TVo19Z7Xu+wa80V44OD+XvC/aZsYq84MTCROjv?=
 =?us-ascii?Q?yiJ2Dz6DLm55gVTtRO6O63L3c6qP2GfP2Grvmhw/2W1cSHHSCmOhZBIvoXob?=
 =?us-ascii?Q?O/u3+EPEXG9YKbCVhH8/uuV1mt++J+wXqdsUM4cXqIXlDvazoS2yArDbpk2v?=
 =?us-ascii?Q?8kgg2tx2qkCb7oGq0AI7FWWEfuRyPQGHXfWReg8ty74CnNcCkXN/DV7odAcX?=
 =?us-ascii?Q?TIAYTFOnQVrMUykmzCyDgp3eMFDLO+RDBEKmHv07lVp2upLQhCL9A3yY6AhT?=
 =?us-ascii?Q?JGIidRknuGzb4Zm5M7vnJysLH2CI2X1dikFukco6Z77hSzgtRk2u1vqZ1qLU?=
 =?us-ascii?Q?vmFFUMauCo3XnPbrmhdzL7UfLX/BUzijcU8hk2TjQSiW9Y3X1OdR?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb33815b-e66f-4e6b-9b5b-08df5a9b4bae
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:05:14.7405
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K0oqYnVhyeQT22S3hZF6YZZySFNG+7lz+dY7vnMj70jRVMBLeQkx89DIHO/4BXGn4Upc209GcjkCrgSPr52udhwOf+86QdjILiE+X8wneZIKF9TgsBpCC+QByhLmtUPn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7009

From: Xu Yang <xu.yang_2@nxp.com>

On i.MX8MP Soc, the USB3 Controller power will not be maintained in system
suspened state. Setting dwc3->needs_full_reinit as true to indicate the
controller should be re-initialized after system PM operations.

Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

---
Changes in v2:
 - rebase to latest usb-testing branch
---
 drivers/usb/dwc3/dwc3-imx8mp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/dwc3/dwc3-imx8mp.c b/drivers/usb/dwc3/dwc3-imx8mp.c
index ad1d6442bbf9..2eb919935759 100644
--- a/drivers/usb/dwc3/dwc3-imx8mp.c
+++ b/drivers/usb/dwc3/dwc3-imx8mp.c
@@ -267,6 +267,7 @@ static int dwc3_imx8mp_probe(struct platform_device *pdev)
 	}
 
 	dwc3->glue_ops = &dwc3_imx_glue_ops;
+	dwc3->needs_full_reinit = true;
 
 	if (dwc3->dr_mode == USB_DR_MODE_HOST)
 		pm_runtime_dont_use_autosuspend(dwc3->dev);
-- 
2.34.1

