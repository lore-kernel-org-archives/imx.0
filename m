Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797536062;
	b=d6f2SMZSHbR4EUV4+8gOB3SqO94Cguf/0Gecr3bojRFlPsEfPbwjqLlgWZOhdRjst/40
	 SIriSY0MXE566eec90EF1/X1gH7M2rJ7PGQT7nIw2t7+3z+dr8jUAYIty8w2ttr72hCoY
	 HAGzV1FftCU9XOuIkzVl55AQ1jJWLa0KpsuMA7vDRqbsVJYd0OZs+3Xm68uvAqKcgEfA0
	 jdBYpECWct60P3xMjeFopo3EW30FPLEDob9XKFemgH6YuppzSCk8xZJGg5FMiLbuyFCeV
	 JWFEgc/VCri0VBVJMaSIsgAqF2s79x8SnK44WTMOgrSS7WKjldXohGuqH1dTWbOr6qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536062;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=ua9IVp/IR3M8ZpkRoGB4yhMaw5Ad1MMTfH2zMYrAv5o=;
	b=sf8Qo2shSU29deLExYn+4OCD+Xb0L/dSVxPnd/HpsOzVwe7UMO0cr//769OONAMqf1po
	 mUJViAMKrRDFFdCeYwIbwLrfljDCrWo4hrAUzKZ26nLgVcTS1H5WPmevg0kIolCXT+ISM
	 EZXneZRURLc0AdnOBF34/yOAW5QKYsSWo7iFui/6XL8uLPJCssIIXgGr3YoAd5q6WxnUp
	 ffx7XVbsQ1MySBengw2uMRFE50v5K1+/Gkom69YvlR+nie4XVykQrYWYlob+xo48r82nK
	 1E//2kjfufITqJmua1PBp4+JPxFQdK64sV7P9nNOqjCZvOUODS80xjI2+ExyVfW3Vhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xCkxQhQy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013063.outbound.protection.outlook.com [40.107.162.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20445606A31D
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 19:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20445606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xCkxQhQy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pFl0Ud/yy7hMX1JhcAJ/rZl2tDQaK07aVDIcMhmnLFTaG3+cOBvZsEAThzV+nv/3Y9KFG+qmbdQuVS1y9V0LZY6ydvz5fWe/D8+H7ae8YDOdoTirymfc4waBNYGa/4h3VlKVAATfUnU03vsKfmbBWhQl9xBXHZKkPMuyRSSqzyGcJyrbjaozv/X7iRpPQ6Y0+Tssc1K5VKHXYmvtBbJTRxGY8/YVg+uN0Qw9TKqwryS3EL2YKVr+wonMfGbgnmvnDE4Z59saXJfUXH92ZLrFtGoOWu7r6ThPa+Zf/cmxzWUQZ4eQaFtYOlxWQ72dKKvHrMD+KY5Ay6H17RykTtN/fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ua9IVp/IR3M8ZpkRoGB4yhMaw5Ad1MMTfH2zMYrAv5o=;
 b=XGtjQofTMoE4rCM3TEVghLpec4qsvfM58I468sqQNuQt3hGGFXdpTGgg8ADIQ9vDxdqqwVEGQCHeXGcfT7WRDffjuiat93NmnxqF1hslrn40TEgtIUiC6DSSm3DOM1eH2k0lPMo2OZXuNiK0CH6qn5LMxXxCkk0jSWfCz98GcA58eZx8QxgGyZG3xdNCbucUOgo3YtcNlnYsoSLcBnpF1rPAFsvIuYih6l7XJfCoy+yQ3av+M7SbdmrvIMwJtDdiDmIOBJqHt/uIyMcoEVDmlELnGeYm43w6U8eRskQKk0yRNXnq27X5td0zwec6PZ9BxiqI+2ltDI2EbP9/btcQhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ua9IVp/IR3M8ZpkRoGB4yhMaw5Ad1MMTfH2zMYrAv5o=;
 b=xCkxQhQywD3bDsVtGsrY6/XVeT7tQt5yyMNAj8LVCgzHTTWnv/GTBtNHfzWSo4Y6/W2MBjYr2e22HRaza88bUSG4E17YdavS4Zv69Tzv8HtBEfOsQasLgj+y+3zc0rkBWyachq98xx4au7ZOmHq8G/HZ/4fPEp4StzV7ssU4XCsFSh+P3WEqCg+BZwMxAwxvp5oWWCaYE3q6VR0tMtq9vkgyK6MVPgJutP/QrQKIJG3Hc1Pe9FNUd8qbkawwd2TK7MlZTQNPqZe7CBWAOSJ7qWeYbZ9IqNo7Sm80vAPcrq3XECD0duNlL+c0/uTKeDwyxmhkEYdeXtZPBIGPjuIorA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB12162.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 19:34:18 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 19:34:18 +0000
Date: Thu, 17 Dec 2026 13:34:14 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firmware: imx: scu: validate hdr->size in
 imx_scu_rx_callback()
Message-ID: <ayQ5NlRuOF0IBZcR@SMW015318>
References: <20261217184931.27026-1-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217184931.27026-1-hujt25@mail2.sysu.edu.cn>
X-ClientProxiedBy: CPH0EPF000005E0.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::627) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB12162:EE_
X-MS-PublicTrafficType: Email
client-request-id: 516e705e-5814-4bfe-ae85-e4c63ed3e17d
request-id: 0944b416-cb01-44bc-fa85-08df5c74bdb6
X-MS-Office365-Filtering-Correlation-Id: 0944b416-cb01-44bc-fa85-08df5c74bdb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|56012099006|11063799006|6133799003|261009223027099003|22082099003|18002099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	SZdriSxNlc8T53/9fWXqjjhOhQLJoLBK/cu5+nfM9F3PZ1SMkIO1FxrtFVrJNbofiCClhXRzZLdQeg/iGnuCjAdVVhWCXdAWzS6YkVxDlB9C5F0XDDAy6lHQN/jSh9iSxlRjZAnviAb5hbcxn81uejKLWHvvXdPTK2t/m1cYr4AsZLe91bkMR25cWq2BnGJZyg3fjZodjg4+NkiAbIWEV8kgk5jAn5newevpixCIesP5ToZNjSMDDzAetMkNtPfTVEZAOKpE24vIolglxOAYn9rWuYY+MA4H91IGTZELgtn9BiDaa4FYa0tS7yD9pio5BINOJfk+JvHxyP0cFoRpj4xyL+kb4QgxIphekHxaSsxaWLzENCVzbKA58TxmQhoGEQugOqdwYX3xs7WRbQ9yMdWN864AmqsR8TgETbzHuWcFM31WdDtojwE5SgopIBLGI3xntTEwEOccP+z0uNg2qLR5NqUBUa5bcPL8MPgCFEd0MvQeSYuGPpu2O1scAAEBOOqqZwwgWQviDP61YuC8sx40ANDBmrzVsBaNktQitTMJv2YZ0mPCv1aUYQMx0XZUjZxqHLGrmizH7Wf1STk7ChXBNIaqaWDojyHafb00ppKDej8p8t81mcM6lA9xv2k+
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dLHnD9s2jk1vGUMhdNPvI4k/AWizfz//NIPoXjjcvRYBfJkzevBN8836/VO2?=
 =?us-ascii?Q?ol8yB8aegBLdTZWsI7igy1qxXB0BvTr+PgeYxg7f43enyyxYEIx0MPSN/JVh?=
 =?us-ascii?Q?sTd9aNmbNgavraT6iIOrpAA6y6Pq0imXGyS+45MM+au8mTau+b/Zuuzl8IdK?=
 =?us-ascii?Q?Ez/J7QyEI47f+ZUsBEzDCVwhkGmRJaVKfnIKVqewUdtf/+PXLf/nrL3tJoz1?=
 =?us-ascii?Q?M4mph7GNlytpzqr7ux6bcNccsqE3SCgYeuoKq2GmzxV4LuVLu1v3DIjBz1jW?=
 =?us-ascii?Q?sjix4Rcp8nVfNKLCrJyOic57K3WNs3NCpbdbKqM/+sPT/bIciO0914d2sFVB?=
 =?us-ascii?Q?d8+yvpha2D/9EbCqNpwu3jx6WD0aIuB2/fwGVR+tcHJhFxV8kIrDd/0S0pMS?=
 =?us-ascii?Q?IcwqT2OjfE1EVP/TjeADmRYmV9SZqgwqwszRHy+bR7CaZXoIoAVJOGq/HzuB?=
 =?us-ascii?Q?oyiHohfSsZ8qsgk8m74HFOXlGLMOwoQC3Quy7alW8empprtUUC02MWMGvNKn?=
 =?us-ascii?Q?Gf+N/wJJYQYTj0bju5FBR+mm/patjO2g9CuIPWNAq0L3vXpdxFhkIgn/HCv7?=
 =?us-ascii?Q?0h7zuAFJyrF9ZslYHsP77MEGo7V89EE3IqL9UnnC2xLPHh31gs9G8LnCvCXJ?=
 =?us-ascii?Q?gG4BY6cD5xCyxl9Ib4ZUDLB2r7FFRT1P1qPx/YYsT/jEFBOMdCQ7sKLp16NE?=
 =?us-ascii?Q?lesJOoTjsoMfPMNytcPhEIDWUmzqVp5znWARFmASZ2qlUH2gM1oQ28l5ihKi?=
 =?us-ascii?Q?wKjmezez2JjNopu7+nWFPyuXQqeceVebDRr4KhZkatt/N4//KbfRV0G5U35X?=
 =?us-ascii?Q?CY+T5hKHy5qWrHfXiXHv8rVG9Alk9Ju1VtWvMZSkkFNmt+gTfzcX0iwzhy0X?=
 =?us-ascii?Q?zQ10NHmS4C3q95MeXDCFwte5Ujkan15rm7q9bIYim3M0cGjsM8xSw+6WBJ+W?=
 =?us-ascii?Q?JadY5GUJf2G0lVd/7qPRetcKsrZtyqOhU8vqwYX17lK+DxmkguAOTqOEntse?=
 =?us-ascii?Q?klgtsN5fY+d9J8mmrf8FqoB0YFEggI9LnjLdyGQkoqfxumC7mIUXRj0LiEUJ?=
 =?us-ascii?Q?2V24HxfVKUUPOfe8iUlfETkODEc4jzta5fB1X6JWjNdHKnnlyhsIE19yiDT0?=
 =?us-ascii?Q?OGuz85VxtbTPLbwxFiaWJKvrMbiDQpvvUN5joAHqngQ0gy/pjjHTLHnkBvfs?=
 =?us-ascii?Q?LUjfaOSdj/hXhwWJjAZXL/xXL8AELDzJkmIpqrAW4E7gd/qUzm2vTKfAWxRW?=
 =?us-ascii?Q?Z3da5C5SutCSsPqXyfFp3R5YUV3RFca1hW3M4Ryrc4wOaPyOkkNKyAD8C3K3?=
 =?us-ascii?Q?F8MlnM1cTyLMyu/iUJio9GnXOuTyFaKdtIXRow2cdkBlKL7L8aO9/+ejNgDT?=
 =?us-ascii?Q?huQ3iQlw0GkYKkW9HTSwAJWp2XDiNTPgPD2BRXRZeR/dKFPGaububgU7C15T?=
 =?us-ascii?Q?yHOVyPVIzixuyivM57oLSaNkJoROQPzQklUM3mO6QYEGAxF2eNs/ttuE+baH?=
 =?us-ascii?Q?xcZrZPdM6XOWzekJQk9T9TvjRduf/FTBFY6AL2sfYISrisAWubHUf+uv2RX3?=
 =?us-ascii?Q?ug8BrYFqWR2aoeFm2dFqYvvKFPSEGHwRnnh/44sVC3tW8aRNSs6j8Dd59bRh?=
 =?us-ascii?Q?9eCHQIR9wiLx20HSb7OFuroLWoMMR6g7JX6AJ2h8+l6zMvF/VvNmyohldopc?=
 =?us-ascii?Q?seRaD2rsxq0CrYpPjcDnSWrNJlLCCd8LmLR7qNPa2Oi0rzLCz9e33CEtbPq2?=
 =?us-ascii?Q?xBJHITLxE4mfV1DAZgQ/6CjYzR1L3stuu4CEtLyyNcg50TPSYj2i?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0944b416-cb01-44bc-fa85-08df5c74bdb6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:34:18.1054
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RLgS2RUNIa6tvXjh65i7A58FJpezGxtJlK689iMf/mVj5HfDBPo/hdwNOmAQReKS9OZidSRpYVQAwpL0hZRrMcklVAA+LeF8AfEMuEU6HuG3cyYqXDIqtDY2KCXzd2vo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12162

On Fri, Dec 18, 2026 at 02:49:31AM +0800, Juntao Hu wrote:
> [You don't often get email from hujt25@mail2.sysu.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> While imx_scu_ipc_write() validates that outbound hdr.size does not
> exceed IMX_SC_RPC_MAX_MSG (8 words), imx_scu_rx_callback() trusts the
> 8-bit hdr->size returned by the SCU firmware in fast_ipc mode and copies
> hdr->size 32-bit words into sc_ipc->msg[] without bounds checking.
> Because imx_mu_specific_rx() in drivers/mailbox/imx-mailbox.c permits
> messages up to sizeof(struct imx_sc_rpc_msg_max) / 4 (31 words), a
> malformed SCU response with hdr->size > IMX_SC_RPC_MAX_MSG can write up
> to 31 words (exceeding IMX_SC_RPC_MAX_MSG by up to 23 words) out of
> bounds past sc_ipc->msg[], and hdr->size == 0 still overwrites
> sc_ipc->msg[0] and signals completion.
>
> Similarly, in non-fast_ipc mode, rx_size > 4 only emits a warning and
> continues writing sc_ipc->msg[], while rx_size == 0 stalls
> imx_scu_call_rpc() until MAX_RX_TIMEOUT. Furthermore, imx_scu_call_rpc()
> returns -ETIMEDOUT without clearing sc_ipc->msg and shares sc_ipc->msg
> and RX state with imx_scu_rx_callback() without locking, allowing a
> concurrent or late RX callback to dereference a freed caller buffer.
>
> Validate hdr->size in both fast_ipc (1..IMX_SC_RPC_MAX_MSG) and
> non-fast_ipc (1..4) modes. On invalid size, record -EPROTO in
> sc_ipc->rx_err, clear sc_ipc->msg, and complete sc_ipc->done immediately
> so imx_scu_call_rpc() fails fast without stalling for 3 seconds. Protect
> sc_ipc->msg, RX state, and completion handoff with a spinlock
> (sc_ipc->rx_lock) initialized before requesting mailbox channels, and
> always clear sc_ipc->msg under rx_lock on error and timeout paths.
>
> Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
> Fixes: f25a066d1a07 ("firmware: imx-scu: Support one TX and one RX")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
> ---
> Changes in v2 (addressing Sashiko AI review feedback):
> - Record -EPROTO in sc_ipc->rx_err, clear sc_ipc->msg, and signal
>   sc_ipc->done on invalid rx_size so imx_scu_call_rpc() fails fast
>   instead of stalling for MAX_RX_TIMEOUT (3s) under sc_ipc->lock.
> - Protect sc_ipc->msg, RX state, and completion handoff with a spinlock
>   (sc_ipc->rx_lock) initialized prior to mbox_request_channel_byname(),
>   and clear sc_ipc->msg on timeout/error to prevent dangling stack
>   pointer use-after-free from late or concurrent RX callbacks.
> - Correct the fast_ipc upper bound in the commit message from 255 to
>   31 words (sizeof(struct imx_sc_rpc_msg_max) / 4 in imx_mu_specific_rx()).
> - Add Fixes tag for f25a066d1a07 ("firmware: imx-scu: Support one TX
>   and one RX").
>
> v1: https://lore.kernel.org/all/20261215155956.95861-1-hujt25@mail2.sysu.edu.cn/
>
>  drivers/firmware/imx/imx-scu.c | 80 +++++++++++++++++++++++++++++-----
>  1 file changed, 68 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-scu.c
> index d879565dc..9a3bc41ba 100644
> --- a/drivers/firmware/imx/imx-scu.c
> +++ b/drivers/firmware/imx/imx-scu.c
> @@ -19,6 +19,7 @@
>  #include <linux/of.h>
>  #include <linux/of_platform.h>
>  #include <linux/platform_device.h>
> +#include <linux/spinlock.h>
>
>  #define SCU_MU_CHAN_NUM                8
>  #define MAX_RX_TIMEOUT         (msecs_to_jiffies(3000))
> @@ -37,6 +38,8 @@ struct imx_sc_ipc {
>         struct imx_sc_chan chans[SCU_MU_CHAN_NUM];
>         struct device *dev;
>         struct mutex lock;
> +       /* protects msg, rx_size, count, rx_err, and done handoff */
> +       spinlock_t rx_lock;
>         struct completion done;
>         bool fast_ipc;
>
> @@ -44,6 +47,7 @@ struct imx_sc_ipc {
>         u32 *msg;
>         u8 rx_size;
>         u8 count;
> +       int rx_err;
>  };
>
>  /*
> @@ -129,24 +133,41 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
>         struct imx_sc_chan *sc_chan = container_of(c, struct imx_sc_chan, cl);
>         struct imx_sc_ipc *sc_ipc = sc_chan->sc_ipc;
>         struct imx_sc_rpc_msg *hdr;
> +       unsigned long flags;
>         u32 *data = msg;
>         int i;
>
> +       spin_lock_irqsave(&sc_ipc->rx_lock, flags);
> +

use guard()

Frank
