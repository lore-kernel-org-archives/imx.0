Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796268351;
	b=JOJP6Z7Yy8GJ1VTKYE2lxVGoCf7KvEX+ZLHAW2kwfowQtLdOwCrjJaENy95SGsnU3nWE
	 TPT8gkbuKw+m1Dz8iuso8wYpUuxxEf8NLAmO7op/dQmqNtnqGk0bzdNpocPEutjgd/0Ap
	 fwr8qviZVaHa/fjZI+1Y2pdPf8MlKQH5TIILs/v/uPClnxm8HqFCyg3NLXEZLPRp0N9kI
	 Gvpw4OybN0wWLX/mxs6xX4v6upmJJLbexJ5znOG5sGPRyXT6Q7pGnhnQi64FIdRN8NDzw
	 3JhXYGJUXEd1Muz/dclKJoeM2O9dRQSzpEJJUKj8X3IR5o87GfXWp01yUu3xOliakqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268351;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=xwfK25uCFTwaATeu4w0744TBEet0EW7BD1Y1Buib028=;
	b=XbUQ1/aAmUCMG+/DO2XrhEgETANCAjqYsyNXu8G3qeUMhYuj8XmrbyONr/E0ZiH3giZ6
	 RDw+Lx2Vice5a6r6GbFtyGeY8LV+Q9L0i7fvoUjSZ/IK7m+wQ2jki2pyKqe30EqYLkVZu
	 aF9OZswiXGM4/XbIBmr9g2a07KMaHW1Rk0V+SVLnxbNr0hO/q1oV+PcvnRLZR0tW5mdOF
	 diBJ8C6uOdWedc/BB/J27Np81WgaImar1iZKfDtcBm5XCYlMbZA5JfAiSIcTXq2K6Ud/m
	 L3oxbYs8ne2LrrceGc24SE4gDm6TN7R0yyP2o43BMIk/VjkQT2Py1sK52p8YVBDvlow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="Oo+/0s9S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.67
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013067.outbound.protection.outlook.com [40.107.162.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AF8606A32F
	for <imx@lists.linux.dev>; Thu,  3 Dec 2026 03:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9AF8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Oo+/0s9S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e5enQKkqI85HHiz0GYALnAB+G3bUfI82lSuDFfc50mT62Xho2hZw/nGFmpxMxCGhn06wHoiYcjKoeQGurvpMYDAIkW+ekDyR/W0DoHyhsGt6r5ksN1d8+Dcc+yNfASWF2pP4iWoCrgkC/LoDj7EFPOuV5zdIMsxty2MFrITTTR1Q8uLmu4Hw2sxWW4A1Zuk7QBam4VsfCbLR/OhnB6f8jbdw/zw8EKzcYSGQAjfO4RLoU9KzLS4x643VnxEEl/16/sGx7DMUGJ3A0tW3kDLCtNOyb7DNITsh9ec0QQ0rWIU+Lk0CFQz/oEEmE5uYLlZ7uiQRQCEMIQMoikRVOUTnbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xwfK25uCFTwaATeu4w0744TBEet0EW7BD1Y1Buib028=;
 b=yzaP7mCnxYbQO2ZcrUf4VJ7HEk81O/9b5rDi0dGJmcq9aOu6OojhQ/1ciuBorci+0WyfdgK6bOU3DRu7Dj0sSAk0dwbqZexmJJL0rBIDB3TkLXFTdqMb4c/5m4mYTpoa1/I0Zl6O2rA0wFOdIT95bWrcCyxtRCvE+vTwUoJADZwF2m8+Z4mKnzWULwO84Aw1NQEQLEkMceM9quW1Wbu3AcE+bMynFuilXGdGQ8/wY/2xepFk5+8gCKl6JMKOtH8wDtdAlWQeLr8+gYyk1qiu0yvDE6lVLQWMpIfUgQZJ8HIbo7969iNRn9tupig7wJvzYWRB0ANYBqS2P5uqjwVDHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xwfK25uCFTwaATeu4w0744TBEet0EW7BD1Y1Buib028=;
 b=Oo+/0s9SyNzdWNpIKNfdgxqmyl6uPfzROFebQ96CoQeLIHI7SsOLSeuxLXs8LhDFUfX/0Fmvvrpo302fQACHfM/hexPjZx8WR/Fq+YvORfHuainIV/nmwo3qwBougWdXIik6+us1Ka+j8DmHX/mFKynvn8c2UlpWLGEjYGxcTjGPkjO3hV+BnUCrbDaDZX0YrELzFO+NBpHeN0injpt8R5P2Qb0HZpLUCPPYS8n2pPIgsBigYPOZaMXjCDXVTG6ZsgsSd+KzXFOXsXmAhtPBiuk6E41uAJQR7h9DMM1BK7oxsSShrY3KS8ijTwlWWFTPj18iwtG7WhQK5pICwnFEFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by ZR6PR04MB096883.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 03:25:47 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:25:47 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Thu, 03 Dec 2026 11:29:56 +0800
Subject: [PATCH v6 3/5] media: imx8-isi: Select MSB-aligned RAW input from
 pixel link on i.MX95
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-isi_imx952_v6-v6-3-ec7be34825aa@oss.nxp.com>
References: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
In-Reply-To: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268633; l=2468;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=gG19Qiwe7sGit0rvq49+KF4GzltfZv2hNmhsSkcG+ko=;
 b=ubf6g1QAwhEXAyLP6SO2ATyTX0H6FUANyH7rl8nWb0PypQ0gXbDqn5g4dVk9mW3/gN283WMqb
 jFDSZGoTVSLBenQpChoiZZPKPwOsSCZb6CfUoJG9btmaK8pBZqmsoz7
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SI3PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:297::11) To DB8PR04MB6667.eurprd04.prod.outlook.com
 (2603:10a6:10:10e::22)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|ZR6PR04MB096883:EE_
X-MS-PublicTrafficType: Email
client-request-id: 53e35c75-6127-4af7-82fa-c190b997ce0f
request-id: 02de8ea2-6922-4bec-a794-08df50ed1f5d
X-MS-Office365-Filtering-Correlation-Id: 02de8ea2-6922-4bec-a794-08df50ed1f5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|19092799006|7416014|376014|22082099003|18002099003|921020|56012099006|10067099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	rrhLJ5bf7BZmpxfA3aaEHHdoH381Q11B2THPxGs54RMpiEJI5fIVQV9h8IV53OELwxKdHatHca4kkxh4ZSIKv0N/xdY4ybCjHE4HcCZmtN7fIrjzubd2BvP1BGMKWiSR7UMF/uvqVYtXXlaBUeaX7okD+gjGzSanNSx4QhY4QruPZWw69yfwZ2VLEOBrJv7P56C8+QqsQe4QRnsjauEMYAwPayvBBpVPnQCL+4IDUb28EEEwlzLnnU5h/1tyCOtSqg3CJyMu5Oc4KVBtVqjUd27oXfdcFJW1OKP74yoSnKg+1kH/U/eYDyoKSTbIW1qSdnpMWOU/Mq1yq9fPcuDuHB1xU9k2QpRxdiATV0hkuTBORF0mL9hdJNUC5GDGwCpQBKK961k1qKIlMG6TfK+O5RN9Na4RqtXotg//ucZLLFBplnpXvumddrTqM3WYeCLN9vhSZx6rLx+JFgiH3oOglxb02/GeRvDBjs7arOOHQqcc9ErIT72ho4JZypx4v4OYk2pFtax5x54TQEYP5OwU4AF+UTnljMLfx83W8elZb4j4NkZBw+DMLkwCQwjfFq8TDmMAl6pE/nHWXcnBn05/+uSKt9lNgjey4ywoTsYFMoykhpSdEt2itvrM09sQOwTa21IBXC5JGMVb+LdT5Owmxwrd7f9IVk/zjtM+8FiL8qnq+nmtVWzM606FudP1Sb+kvh8PxI4Z+CnZjgwhnhZRPQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(19092799006)(7416014)(376014)(22082099003)(18002099003)(921020)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OXllVWdQMzFVMm5jNUpBcEdzdEN6N0dGZmJlV3Q4b3lnZlloaUFHZDM2dzZN?=
 =?utf-8?B?YUZwSUhqS3orMXFKSU0zRXN1d2x1TDJXNzFxM2ZDVjFRWHpaMFA5SGxqaEh2?=
 =?utf-8?B?bmhlc2lkSTVFUWpYSzN2eHRxYWJ6eHBaTnYzazJyYVJQeWdEaHJyUFp6RlJ6?=
 =?utf-8?B?TWN4dytWaUZWVU5kQWVHbmxVeTA0QTNrcXpMV2R5a0Q3MEpYdHQwN2NhYmtD?=
 =?utf-8?B?ODV4dVlJRzlxeUFaRUd6bU1HL1BRTXBCSXl4NGtlOGpwakY3S0k2U2YvZlVZ?=
 =?utf-8?B?V25pNG9mdjdPb0NGZG9UUU1DUHpaUGlJL01FQi9XNFVQTjhCUlpsS0ZDUHV4?=
 =?utf-8?B?ak9YVnhybWNScEhrLzZTRitXVkdZZFZRS3RBTzJlQUx2NWhBeEI0UU1ScURH?=
 =?utf-8?B?RzYvaGhvNFFkdWJWK2lKdk9vSTNFTndBSDRzYVNwLzBKQjJHVDBaSlhxMG85?=
 =?utf-8?B?VE9raGtyV3oyOTBNalZKUmxOcG1hbGxualBwclYwSWJjSWdNUUZUcHV6VjNr?=
 =?utf-8?B?aDhTK2p3L2R1cW02Rkd3ZkN6Tm9iWVhyTWVLVjFKZlBUNHZ6am16LzdiNXN6?=
 =?utf-8?B?RnpxSHUrZlJGdG9WNjhaT2Z3b2c4d2FEZjI3QUl2RWJrWEkzNWNXSzR0NUJK?=
 =?utf-8?B?MlZMU213ai9kQzNRaXpXckw3QUVpNTI3ajVZeUYxSVpQWk9FUEVZQTZCWkRw?=
 =?utf-8?B?Skg0QnNueVJybXdIMzNMaDkzYmxFeURpVnFkVmVCc1pGZUpVTDVoK0lBQVJM?=
 =?utf-8?B?T0hlNlA5SkxPd1dSbFRsQ3N2VlZvd0VoSmNPZ2lQMzJOeStkam9tVTEzbVl0?=
 =?utf-8?B?TXpoWkJzeHNLTkNhMHdvSGJSVGlJSmx1akpEditJTkdMa1p0QVgydWZFYmhF?=
 =?utf-8?B?dWFWbkZBVjZWbUJYV1doZDVHRG93NTEveUE0OWNJNk81dGJCcmRVWmdHRUl6?=
 =?utf-8?B?dEVGWFNTZExmalV0QmNxR0Nvb1FYU25seE1ZUGhRUUQ1aUc0cHd3VHQzWS81?=
 =?utf-8?B?SEhkNTR4MFhIUVZZRXhtU1hiZmN6OCtmd3NrS0hHYkNYcUUvN0pIRHRrYjRh?=
 =?utf-8?B?Q0dnZ0RvTTBZTUNZMFFFNVJUaUtTUm5GMlJvV0xGSklqdFRzUWtmSkZ1dWcy?=
 =?utf-8?B?b2x2SHJJcTdtUjU1YXNRdkFtWndzRkRPam16TGJ2Q1VTcTRFWlg1UWJxNmRz?=
 =?utf-8?B?OFM4ZFRJeStXSk9za3lFYlVHc0pBdDU3YnlKenlVSGV6Z3YxUVpzd1EwYUYy?=
 =?utf-8?B?bjlzQ1N4QWZsekE1QlRPZ3gzbEZTUkIvSDdsRjBoSThlNmVkSlZ4NFU5N0I0?=
 =?utf-8?B?YWt3MXYraUdhQUp1aFRVMndNMGtiWHRlaHh4cGs5SGJjLzRqYVgyOU52Vzhy?=
 =?utf-8?B?SngvUytSVURJUkR5TnVOcU05NXhCUEhJN1V2Zml1SnFmdEF4QVpScDV6TXZj?=
 =?utf-8?B?STJuaDRlYU1mM0pOc3lyZkFwOXUybDEzV1NyWVBBaHQvZnliMGM0MEk2RzQ1?=
 =?utf-8?B?eFk0TWFXQUNXK2FUK1BYemY3ZXdxNG8vWFlNdEtOSVgyNTJ3cGNWKzY2VmNj?=
 =?utf-8?B?bjVQeEIxK3VlbGIzb1R4NGVhZk9leUYvd1NpcmxiWDhNeWtNSXZIbFZVM0tR?=
 =?utf-8?B?RkFsMXhZdG12WUswOStmelBPcXQ4R2ZHRTQxd0RKd0lYb2VoQ3oyMmxaVE4y?=
 =?utf-8?B?clpKcndNVURVelNkcVlIelQvUWZUc2dJUjlUQnZrZGw5VEdpL2Z0bjFuN0px?=
 =?utf-8?B?Y0d0eWl2NUo2Y2lWVXk2dFdraHdRa09wSStwdGI4cEFPN3pIV0ltcDJ5K3k1?=
 =?utf-8?B?VnZieWVUK2QySGNlTUp6RTYxa0ZSV3pRVjlsOWhFcmowSkZDU3ZwUTUzR0hU?=
 =?utf-8?B?bzdrSzVCcVphQ05qK0t4cTJtWkJPWTJhQ0JGQ1JRZGdXUStJQ3k4TEJibkg0?=
 =?utf-8?B?dm9DTW9KWXJTdmdpbVYwQ1VkQzR5Z21GeVdwVTNQRFh5YldPdWtxSGJNZDNJ?=
 =?utf-8?B?dm1lRFF4TTBQZElXb1JDQWF4UTlDRUlkRHgrNDhZd2g5eDJuTWZWOHFVRTJH?=
 =?utf-8?B?TzNUclBvcm5hTHdIcUFYdzNZVVF5UDdKbm5jNXRXZ094VHFlaVBjUXhScDFs?=
 =?utf-8?B?TDhXSlZvdzFmU3dCK2RQbGNabWdma0Ztd0ZTQWR5YndkWkcxWHROWEFkV3RW?=
 =?utf-8?B?dTB2Y0JESEUyejlXYjI4NlNrZ1puMWtxQzZhK21zMU1nMU80ZGd6Tm9jSTZ0?=
 =?utf-8?B?QkpPM3dkU01mekFqdjVERlBQaUtXcE9LOEE1d2d2eWY2amlYeXE4dW14V2VW?=
 =?utf-8?B?YWkzQXRxVEhSa3AzWFhkT05hMmVvbXpieHN6MVpWL09RKzlPaTh4azZpQklI?=
 =?utf-8?Q?nNm2tRL1YEoZOYhhYtbWxjDo8ZDuQm0Ts0f49?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02de8ea2-6922-4bec-a794-08df50ed1f5d
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:25:47.5112
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M9WjL/PgsIerN+VOKglc+8/1vWU6DmukgW7OjxZPHCCe438bJPi+7iWq2JJQGOpl6b8lyFKOCRGtEVmjufnvlqidK2V6tDRCFloGZTtB1JL4Kiy8izMA5Cfg9CEx0w5R
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB096883

The ISI receives RAW data from the Pixel Link, whose alignment is
determined by the SoC integration. Before i.MX93, the Pixel Link
provides LSB-aligned RAW data to the ISI. Starting with i.MX93, both
LSB and MSB alignment are supported and can be selected via
CHNL_CTRL_RAW_IN_MSB_ALIGN, with the default keeping LSB alignment
for backward compatibility. From i.MX95 onwards, the CSI formatter
replaces the gasket and only provides MSB-aligned RAW data.

Set CHNL_CTRL_RAW_IN_MSB_ALIGN on i.MX95 so the ISI selects RAW
samples from the high bits of the Pixel Link bus.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v6:
- Move this patch after the i.MX95 RAW format exclusion patch (Laurent).
- Drop the isi_raw_in_msb() helper and inline the platform check (Laurent).
- Shorten the code comment (Laurent).

Changes in v4:
- New patch
---
 drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c   | 8 ++++++++
 drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
index cc52a90c2477..9f5bc437f1f8 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
@@ -357,6 +357,14 @@ static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
 			val |= CHNL_CTRL_VC_ID_1(vc >> 2);
 	}
 
+	/*
+	 * Starting on i.MX95, the ISI gasket is replaced by a Pixel Formatter
+	 * that unconditionally aligns data to the MSB. Configure the ISI to
+	 * select MSB-aligned data.
+	 */
+	if (pipe->isi->pdata->model == MXC_ISI_IMX95)
+		val |= CHNL_CTRL_RAW_IN_MSB_ALIGN;
+
 	mxc_isi_write(pipe, CHNL_CTRL, val);
 
 	mutex_unlock(&pipe->lock);
diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
index bd46997f889d..b83a25a58ebe 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
@@ -20,6 +20,7 @@
 #define CHNL_CTRL_CHAIN_BUF_NO_CHAIN				0
 #define CHNL_CTRL_CHAIN_BUF_2_CHAIN				1
 #define CHNL_CTRL_SW_RST					BIT(24)
+#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95} */
 /*
  * CHNL_CTRL_BLANK_PXL: i.MX8{QM,QXP} only
  * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX95 only

-- 
2.34.1

