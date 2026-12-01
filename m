Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116772;
	b=zROidfkw1/Fp9tvghV5BlR9uoNIY3TJcO4EuMH0aj5riPRKE2F+2q7CaR875S1wwbf2o
	 BjUSOC2kZKPjOcZbAvaEg9E/uik8Lz1rU1/RDSnPDFR480lNb/Jz7AXAQWwVFxrjrXCQK
	 qVOG8GexMIUTeNjNQ4IFrY06DHhbgZnxBr/2bKYFGvm9xVlgLlHCC1xpUCUw+OsKywS+H
	 vYQR1rfjvFxTxscvvfM3ZQCT4dW9H538cGm1MSBj+XZ1GwnHQ/GMcx7WU9g/hJL8+Vu4Q
	 nfKBgRKD2HPgXnDGQ99pwSe1M/WjodfQBMwVZgeSSmFXX02HUPbAWDV6uJ3JyzgLV0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116772;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=O2tKfk5MrYbkgIK+8IQXDNZNgVU9Po5HWwjWinnNjoA=;
	b=0J1jsNvcfUwdGkm59nHWBNpAtRtaL2VSjXmtrsK3T4HVQW7CBZ+4Ba+CZep/xL/5qhta
	 pfxF2sLhwEzomOYPC3MuD1kHCrNYJk0qppOurh6qO695lsAd+/e4C9jccNS92I51C6eca
	 aZ9733msRqSrD5OmTFG42FUkMQ3yKkaCluQuJa7UvqqaYr4mvqhot3/qu8GtpAaqD9C4h
	 zuWwoDWdZWNymTvReTddV9mqjUD4/zut7VMYF9+yAbR/SIYj1gWU2wXrYVAb48k68o/WH
	 kYo8DFnQxs6QuIdnXtvupPeZodG8bg8G1WUseMo8c7AMXnucvqX2p1H/6L0DwxrsRWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kCHquWKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.33
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013033.outbound.protection.outlook.com [52.101.83.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36895606A32E
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 09:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36895606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kCHquWKv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VhXNimEegSBNZ5Q223aU+dSIkIH9VbvPZWBmtBrkE86VHAL4Y3cXJ43KqdPRjIFMizw4wZbavwB7J15u00APkupLuo9kNB3Li21koiwl+OqKPyOpeln3KkH6ynutJWaN2SreDmjON0agAsjWk8cty7mbHMJ4rb4L0VHbjJhPU12wJTt+DxCkUOP4T0SjQP/8Wl8jy+RJaGPjjRjQ2k5KznLZ1fc5ozj/0ssSOcfBxkTMNRndcAsAL6RFTapSm02kiWZvsFU3m3cVfvWaTcW8n/L59l4xc/CcQ1eERNTZodHOLF0ykpbRjoWzw75C5jO/QSYf35Gp54pJlnSC9sOgYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O2tKfk5MrYbkgIK+8IQXDNZNgVU9Po5HWwjWinnNjoA=;
 b=qJ0Q0v2WtojeNzxG5B8fxk7jGUgi1lObL5JgnR8KpBz8JMqS8QSHLAq82QZyUiiNeRnBOUHFy9ddGlxq/jctMkOfmcVtP3fXkvsCDYHcFHaHKTdoDIKor4WiFeDWKlFP+rI2Ui+iSS+Xz/leNjQADKJBF9K6KB4/6lCVa7vlaHHSqxyXKWsSJg4Jf7JAs/1NBowCs+zYhgBLsNCmBsza+NndlzZ4Kbk6aT5l3+RF7q9jESfoSkuOG2oV3WkE00RrdJOOuHvSbo/uCXjCdVGzJX2laLipqHDVxlnNugJ78s2HE1ugV5UFvRhhYFM8E1/Yds2TbU8LpIKe4Wt2WG8Neg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O2tKfk5MrYbkgIK+8IQXDNZNgVU9Po5HWwjWinnNjoA=;
 b=kCHquWKvsYQ3N0VUD5yZiTwR6kGaEfcI2fozl30qGsY6CBLfraC6m2oJv5gm7j63O7XofAaugAZksqjvq+13WFdQHaxWjPVxi9hN0W9zIO20bp4CeRegW3GPEe/NpU2E+XELyGFwEhieit/+pWU5mgJbwAb6BA1wsH11SOFQmBh1d/p8mEEon8gTwkHRn7W/0xcFwKzsvf20K0tRDW5KABW6S1hl6sFeytYCTy+BYRvuuDDXh9poiiuhkyEhUD04Uh9o/2GeYD4zGldofg4KCyJVTH/8tHPSUap+HrXt71iR3I0ihy1VswFLgEIFb78nMM5lu0qC2v1V8KWwNJ5lDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by DBAPR04MB7240.eurprd04.prod.outlook.com (2603:10a6:10:1af::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:19:27 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 09:19:27 +0000
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: peter.chen@kernel.org,
	gregkh@linuxfoundation.org
Cc: alexander.shishkin@linux.intel.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	jun.li@nxp.com,
	imx@lists.linux.dev
Subject: [PATCH v2] usb: chipidea: stop asynchronous work before destroying roles
Date: Tue,  1 Dec 2026 17:24:30 +0800
Message-Id: <20261201092430.2212461-1-xu.yang_2@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0039.apcprd02.prod.outlook.com
 (2603:1096:4:196::9) To PAXPR04MB9422.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|DBAPR04MB7240:EE_
X-MS-Office365-Filtering-Correlation-Id: 36cd9f0a-a544-431d-66d4-08df4f8c32b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|1800799024|6133799003|18002099003|10067099003|56012099006|5023799004|11063799006|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261102130727099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	o0vvGTanUiDJDmlUenyzUQeGg2b4OQ9sNGpLWtRJG5ovJmhMnXulJBtJ/gVU0Y8jt1jApo+KuwpjXYtNKkNFGLBeKFkg1jzV7GvBuMds9xg2LqDSnZUkjGiRhTC5U3t3nA4ahl8Aor4HGwjKo3GN9Ww8CShDHdyriyCerm1YXlfgWNNoSdJuc6GBzsOjv5Kum9nVDnGR6xgXxMHaz7JkSTsBKCVu2b06oTrkUScRp69b5b2RnL9tF1BQ5IDPaGypoTzga5MTOKMpO6quMY8bz+vofWfpslFWMLpNzXwqf+FgPhAe9478q/BoIYRFr+W6vqa5fDF2PX1iJHbq/s0UKELyLpBtMThGHJI0pmBR1X1h4nmNwuhMKp5rOzw36T3oB/LFFqWrmeP1I41+9r4D69AJrBPbImYoIOXBgQCHm1k9OgBI1X9n/ovuJiDeXg8tC3FzFRM8dmdXJLamZZRZVR30DM/K99cvb+rZhSqE7tCj0PgKn4bU15uP096rYSoZbpg/yRBl7ax3ut+ZZwTVhvHKqpGeuCddNKH0PmGIemWT/O+9ZCc1B4Ut4WepNIeqL/j1MLqMup2TOvyCb3GLttfDZ6lrdH2pdtXZ5ZCAq6R3WRzdhvios+SNUPVe9A0z8I46vGYW5/78nIY2y2dwYrnY3pE2YAWnGTR3Qx8Svp8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9422.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(1800799024)(6133799003)(18002099003)(10067099003)(56012099006)(5023799004)(11063799006)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261102130727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ClWC31O7F4FUjSsRWn7ESvaRnCrSgc+Ex1bR+XVYibo+4W8JylJSZCXfqDSD?=
 =?us-ascii?Q?OKdzJSZFdy1BiAvLOEbmI39GkuSWyrKrUMes3JM8BXSxKu5bN/DijTYXiL4i?=
 =?us-ascii?Q?N9xT7mI6dFRP5KYNzAi3wfwfjUUIDkICYt/0rkWbx61fyi12mQEXnahLt3c9?=
 =?us-ascii?Q?MFuzvxWU2bb4Pscsl6NcEmJWLMhBjjZXLxUdD7CkgFsXh+bTSYJojMpNnLXa?=
 =?us-ascii?Q?Iik6I3KcKezw05An/vB2foaHEUTR90AEHiIL1wgPEcutHbwQfGaOAhbM6ebo?=
 =?us-ascii?Q?1OT6eo70ahD13YYRWpDoN894rxQ4xLEXICIJvM2SxEgjHgToG6sJT4Pt0ECD?=
 =?us-ascii?Q?5k99dfHn6oFd30B3mnqsJCAYgWeifzpgfACQAC4yTRlFECaZ0IBdRBBUcQDA?=
 =?us-ascii?Q?CretXOF1qKIMcXQ+t8bGAXDpJ+opvensw9OCAvYld3DkF54sqs9V830T1Kk9?=
 =?us-ascii?Q?4NTBgFme/jDnL0v/iqArPfaTlHbEuQkBMKzaihgM4I8iDNEoxEdoRvb3PgC2?=
 =?us-ascii?Q?0GKBMITkpaYcQOTxvUj0gDB9401Fz5I6Kza8Rh/3RNWcfhVMv7Mz6ChcXEPh?=
 =?us-ascii?Q?i+FIZMiD8t/TzWJXTbpHMtKNe3LUlMR5hE0O+3xBWqM3TLiENm7CXjHRcd/U?=
 =?us-ascii?Q?p583/L2H+FSFyDM+NMsYJmfLSCNklOUUTcDz6Bf3Xv5Dci4NBEe6JZ79V/nE?=
 =?us-ascii?Q?yHS1rQYrt3cudzEU3tMKLhUYHsXfM9ixwpjURAZowIftJeHBau5z89BFTlYO?=
 =?us-ascii?Q?C7ilaDxycsnFlnlflhshM+Gk2kUhj3R35yNfL0NAofmUodk9xMhhnnkDEwyB?=
 =?us-ascii?Q?85qbVM2WzS7GOUxdL9gsbH37sxpuhEccBJP6jEIKJPW5YdRWBwM94HJS8oLD?=
 =?us-ascii?Q?tEcef4R/ypyLKGDRCQKBoqXmBWl2fyxDbEJtENvOBAsaCiumzQOjGuDSCxMt?=
 =?us-ascii?Q?kRHEwiUXU43qL8dl0WR0vRlZbWjeZXmiItqipTAjyV6rtjtEF9dyRvw73GVu?=
 =?us-ascii?Q?CYmoMCX3RSi0AlOt+pbsl3dbk9H8omBdF3YtUXAiuQKMD6uy4U6Dinb+VwFP?=
 =?us-ascii?Q?SfPkvk100EVP4CnTnRXz9PJ2XYj7r/15keQNIP1Zk0gezhsoyPMO71sf9ZB1?=
 =?us-ascii?Q?hwOFXJ60cz0rr3Iu4+afBw79moU+v1vMVceRmblBamMjmwoSj/yuxADuh3wU?=
 =?us-ascii?Q?qHVBptAv32XWdV7ZfPBjKg4CVFXEEP4u1/dKG99KmR/Un/MQM1AsXeuGesgz?=
 =?us-ascii?Q?HR3WRP71a2nVEEWP29JPlLmO64+1zcf6qUnq1dF/kh9Y/8uxHi4Ry0HHBQjL?=
 =?us-ascii?Q?931xsHruyPPibpuG/qYVuJQFbbTMBvflsZW3r5Xd1Dhwwe6OVZ3Ja3Kept3v?=
 =?us-ascii?Q?CWtUbPxP22+Ar6EYL/75Tr7d6kq+tJ9Igu6vbZxieT6sR/G7EPBAB5/NBwUJ?=
 =?us-ascii?Q?UaLvpDjqw2q0H3Ecytlmks8U7/bAtAy/aMqQWmXLz/PUAsR8595FTXV5ttZX?=
 =?us-ascii?Q?MVrXoyGLAnzE/+kctJdAB+gxzi+iQEaiE7KVfi0SgAqzlnmltsV0AaMuUv8+?=
 =?us-ascii?Q?ZdISlWN00ZPH84eH1EfOFqFrglpr7HUTh4CUQG6tFFX80roldhCZGlQkPmGl?=
 =?us-ascii?Q?zRX4ZGPCiyNaDFtfiOkKPt2u/wW2+n7cWvx1Or265v7+OzLi5UiFYlfEKkgO?=
 =?us-ascii?Q?3Lnfx05eGGuLOv4Oi0br7MRJqyyP8AGX57ymBFvjBdEMOfe79MLeWogkONNt?=
 =?us-ascii?Q?NWS8B+OK/gn8P0AUqa7gfVAOmik21rOqpjk213bFNxGjd8hpuPOq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36cd9f0a-a544-431d-66d4-08df4f8c32b3
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:19:27.8305
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CZVCjtzTSjcq82UW2v5JGsRXCncdGFSOFMc1LGpcB6PNnjx0GoNMae+6Zw5KqCBOIacXFCGC9lStyENBX40PW1xDPGAI1rmmUGB7Vqy/jA72nFQamCDMct9LoYpDcK9V
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7240

From: Xu Yang <xu.yang_2@nxp.com>

Role teardown currently removes the gadget and host roles while OTG
interrupts, FSM processing and work items may still be active. Such
asynchronous processing can queue or execute role-switch operations
against partially destroyed roles. In particular, a gadget instance
may remain registered after the controller has been removed.

Disable power_lost_work before starting role teardown. During OTG
destruction, disable the IRQ and ci->work, clear canceled ID and
B-session-valid events, and remove the OTG FSM before destroying the
workqueue.

Finally, destroy the gadget and host roles only after the OTG machinery
has been stopped. This establishes a teardown order in which event
sources are quiesced before their target resources are released.

Fixes: cbec6bd55a45 ("usb: chipidea: move otg related things to otg file")
Cc: stable@vger.kernel.org
Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

---
Changes in v2:
 - add Cc stable
---
 drivers/usb/chipidea/core.c |  5 +++--
 drivers/usb/chipidea/otg.c  | 17 +++++++++++++----
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/chipidea/core.c b/drivers/usb/chipidea/core.c
index a024e11da3b2..d0a140a2a7fe 100644
--- a/drivers/usb/chipidea/core.c
+++ b/drivers/usb/chipidea/core.c
@@ -942,10 +942,11 @@ EXPORT_SYMBOL_GPL(ci_hdrc_query_available_role);
 
 static inline void ci_role_destroy(struct ci_hdrc *ci)
 {
-	ci_hdrc_gadget_destroy(ci);
-	ci_hdrc_host_destroy(ci);
+	disable_work_sync(&ci->power_lost_work);
 	if (ci->is_otg && ci->roles[CI_ROLE_GADGET])
 		ci_hdrc_otg_destroy(ci);
+	ci_hdrc_gadget_destroy(ci);
+	ci_hdrc_host_destroy(ci);
 }
 
 static void ci_get_otg_capable(struct ci_hdrc *ci)
diff --git a/drivers/usb/chipidea/otg.c b/drivers/usb/chipidea/otg.c
index 89a6a37815f0..8ac8969a45f0 100644
--- a/drivers/usb/chipidea/otg.c
+++ b/drivers/usb/chipidea/otg.c
@@ -272,12 +272,21 @@ int ci_hdrc_otg_init(struct ci_hdrc *ci)
  */
 void ci_hdrc_otg_destroy(struct ci_hdrc *ci)
 {
-	if (ci->wq)
-		destroy_workqueue(ci->wq);
+	disable_irq(ci->irq);
+	if (disable_work_sync(&ci->work)) {
+		ci->id_event = false;
+		ci->b_sess_valid_event = false;
+		/* Balance disable_irq_nosync() performed in ci_otg_queue_work() */
+		enable_irq(ci->irq);
+	}
+
+	if (ci_otg_is_fsm_mode(ci))
+		ci_hdrc_otg_fsm_remove(ci);
 
 	/* Disable all OTG irq and clear status */
 	hw_write_otgsc(ci, OTGSC_INT_EN_BITS | OTGSC_INT_STATUS_BITS,
 						OTGSC_INT_STATUS_BITS);
-	if (ci_otg_is_fsm_mode(ci))
-		ci_hdrc_otg_fsm_remove(ci);
+	if (ci->wq)
+		destroy_workqueue(ci->wq);
+	enable_irq(ci->irq);
 }
-- 
2.34.1

