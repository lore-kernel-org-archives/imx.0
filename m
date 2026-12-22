Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921367;
	b=m6G7GaHgYgX2BXgFz7JfSiquVG78VrcoAzbcZ4qfcMATwnTXq96CaMJQExeEu5ashhrX
	 NDrI/UKGD/rHaXnYCB//wF8SfsVcyT8uRgS/6oJxv/X4/W5J6BWbt3RJca+PCAQkPRZFH
	 GXG1Aqwn/hImv1BnkuZVM3CbKUo8FaFmn2fjIr22t+EWKugkAzlWEnWPCksKc4JTbEq5P
	 WAOTv4BOrHW1iH6YjoqVG+2ua6Udi/9YgrPBs/yC6od8lneuSryGatmy8pvEwiJCQuX6L
	 ulX8Zv1rJymTWxCaGTg5FYA4ayVuL7p88B1u7pk9a53BQx/tKIwuwe2zDTUc7hS1Zfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921367;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=m6QSM7O9F9tVPWUGZXqeIhbEdiBE/qexlQtCdeLb6sM=;
	b=UjoNxx9tTwIS2mZkjRf99Pa+nl9Hoq1DD5YmDr6O6viDvYA+m2UVmG4rrWvq++nflQAk
	 KTL0WcXi2nRfw/38gK9pweAFiF1sD4a/SF4x0NrWMWtioBcDUT5KORGsQyDucuM+xDF1S
	 8llkXebjvIPGIcoHANiRBNvhOmEMF2nWFHtRHV9ItzShOVlC1TtturTOdvYCZpvssAzFX
	 KEmX/0KmZd2kA+7HuDsRZoaZcrMfFFHLGodCangoJLWyg1oz2wvCskq+LMbxb3gu/MwBy
	 jO6gOn99l+Ls8Pqoe/skK/oKld2qQApybGR09pFimwQfYIQzfPVyrevGkO6GbxP33IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YKmgOHc2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013059.outbound.protection.outlook.com [52.101.72.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FBC606A333
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FBC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YKmgOHc2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CCZaf1WD6JFCFJ15v+J0VOWZA0msQ77SN2iC/JHzEJB79epjcqBRIfl9qAY2ibo64JiiNR+N3i/1cfcF+8LKrmeYCtogrpsUBfHOTpE2nziPA7rJuNiUNmN1mHDgwvtvoZiBuYAORufDUitT22dyz8erzY7uiuT9wTrV0yIfewU1+rUMKoQ82fgsbBoS4bEUs7ujoSjvJcZ/EG5NCG5s4aH377sCYCc2oJtBdh3Uw7uBSrwydDWMJxn0l/7YBF2sRQXbV5u3Eoqy3h/PMBBL6Wgq4yxivduoYeP5YmLplPFi0RxapC176ZPFJyozS66vHBf2j5LlBo7eWhQCqT2PaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m6QSM7O9F9tVPWUGZXqeIhbEdiBE/qexlQtCdeLb6sM=;
 b=O2c6NyWJwvlz1mWi+BcKrcJV0g8JiXP1D2NAkR6pzuQ1IdApSIbH709HIu0Z98GGCs+wO9FeDS8SptBE7zIq8pGla6Tk20PjUl3gq7bLtA3Z2gU9mJflWS01ITli6Tg8CtlLL7JiXU//scKME7Uc9NQRAjy78XBh6brYg5XCpBptMIA3aCi1X1sA+Q34ZJ12ve1dEbDATueiVUg0zhI+q7pQFJLuF4Iwsi55JSQ8eZNqT+XV/1+Ir8n5EhUv/yxBmUTnt5jWBpezInGNKKB/YcvPo3x5nzwMI6prierCbMB1fmwjFwDk7FkNVNyVjtoOQZKghB5JrOQi4Qj4VDOJ7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m6QSM7O9F9tVPWUGZXqeIhbEdiBE/qexlQtCdeLb6sM=;
 b=YKmgOHc2uf4GBzbh3ztfXXolsuxFn3mS8+zchUrMH6DsviuoG1Gl4sDiwqSr1g5G7RFsjwUr1j6X5Q6omWlEdO+ygexov0ZGQQEYaP6yUMaI6g6XRf4gND+I5nkS+xZqWcVdjmSDlNvd5Xupo8ObR0d2dB7JH+R8vBcF7YMSRmNd011OlEuPdI4oQw04fxdNTsw+JDbawH4ZtwWjM738AuJQP0xAv96Q2SWUknMbz6j1ToNtjk11aty3aQfRyhTIv1roAvEoF6ujQw9mAu7BGQyPXDScI9Y3GEW1Ue2NmUi85zaVCod9jj17JNBbEu+sfaHOhFo0rF5C4gexF+31XQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by DU4PR04MB11315.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:36:04 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:36:04 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Tue, 22 Dec 2026 15:34:44 +0900
Subject: [PATCH v2 7/8] media: amphion: Skip work for completion IRQs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-amphion-pm-v2-7-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
In-Reply-To: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SIAPR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:289::21) To DB7PR04MB4698.eurprd04.prod.outlook.com
 (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|DU4PR04MB11315:EE_
X-MS-PublicTrafficType: Email
client-request-id: 22c377c5-7b3a-4d5a-8147-3a73850f73c3
request-id: 8f1b328c-92ef-4548-b296-08df5ff5da53
X-MS-Office365-Filtering-Correlation-Id: 8f1b328c-92ef-4548-b296-08df5ff5da53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|22082099003|18002099003|10067099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	oStFhgbDS5foTdUns8YEBqI0vm/pYhldxsmLTB/e1mPb+3zlwz2beMlbPbAjIlC+yNLVOjrJVUeuZCoSPKX5dsv/NbxaxQFcdjAhpyxFrX4YaMB+uvFpVYnG0awtJ85fglQJe9Rr9jU3OE/05kcQsXJqGXHa+CGZiMpBLuIO4ZMkXczhGOvlelS7tM6kRdBwGlkJoEi66t5OahrMSqDCfjUOVKFSsYxU1mzo5mE4ClelRTs5FzphrbgnAt7Vf8M469np7DnbSa3IGQMZ3oekqGYEoz7ArZEjvcg3Tb5j+h+gsEI/Cb0qxfDI1qiDhSuM6/kIzGSEuuO1gLxs+fUTqQPMgH5Moo/AKxhojZu9iQXMbrMTErhpeqU1E64EsnlNYl0s3crWselB5eyEP2xT0cpHk0KANNUjkslz0D0v8hzxveEsEAQW0XIzylN/Rlu3kVuKTTruDIB4+BhMQyYCB9/fYUXSKj8kvGODm4girWyek8bXNOsoqgDwk8q8FHgTVrSVmxHO+vqFehfYE3XhvL4gLR6yy8FmrLdJEbvC0xY5cr0L6kL5mkM09BnZyEUOhBKKO9Iws1KVjy1G8q7inpex32g+0t2to3ldTM7zEfiVRlbSimFItThGMJOc04rpo71YYQenfMJGk61novQEqoMgseIoH9Kxror4FMzZLD0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VUxxNUliKzJ1aUxNZHBoc2E1SU5tNFZ4cTBJRWxYbXZ5MCtSRXRkTkI0WDFL?=
 =?utf-8?B?dkhzWnRCczQ3QW05R2lPM0l2d29BWkh5T1JIMGtaR1V6U3NZNCtCQ3duR2xT?=
 =?utf-8?B?ZnhPMG5QREtFWTdsZjVQQUV5SVVkaFNDemZjUE02REl5M3RVS3llMDhrWmt6?=
 =?utf-8?B?RkRXWTNyUUhzODRWTk9wWktublZ5bjRJazlUVnBlTXA1OG9ITDhQNmt4ZDAz?=
 =?utf-8?B?cXNkcWUyQUFsYWJzNEtGSndzWTFGTWVKN3VRdTkvejIyWTlUZDNrWDVmaTNu?=
 =?utf-8?B?OUp1eU4rUzlqbFh4ejJTc3FBM3YraGF1SzlOOWFVZHVrelZ0ZTMyTWZ0WkZl?=
 =?utf-8?B?M0ZibFFvZDQrRzJyZjFuZ0Jpb2Y5c25SeEdvRUwxRmFGNkxHb1NjRzl6Vys0?=
 =?utf-8?B?UkRHdTE2UDdMYU0vWU8ycGpxWXo3cmNLT3lVeE5VY2J0clA1eXFSaXhOMm1T?=
 =?utf-8?B?T1NBbjQ2TzlqVjcvc2NjS1J3TzVveFpITHlTUFhLNktRZEZrZjZyNSs2VmM1?=
 =?utf-8?B?TWljWXY2L2QxUnBEdm1vMStGRVhlbHYwKzVuYU90eUZQRjkxd3FKV2pXZ0lY?=
 =?utf-8?B?WkwxL3Awb3B6NVpiWWsydEp3cFl1cFQrQjJhdHF4MlRpT3NpM2hSU0RMZGt3?=
 =?utf-8?B?anRXd0RIZXhBbXROckxEUjZqaHp0VnVQbUNLeDl1ZFYvcVkyZXVVeU9HVDNN?=
 =?utf-8?B?VTg1aFRJdkZuMVZRTE9TdDFmMngxL3JJanpOTXNEaEVsTW11WjJ5M2dhSGJ1?=
 =?utf-8?B?bE1ldVd2OHVlcDlrZE01SS9LWkI3aWpZMk1kY2ptK0pzR25COWpwWDNyaEE3?=
 =?utf-8?B?STBEbFdQS3I3alRkT21HbG1UZ3pacEQ5TWtrb00vSHorcnd0aTc4TDZCcVFK?=
 =?utf-8?B?d281NCtmaUh0NFgydnVQbjE0cS9zQW04Zm5BbzBGMWVWclh5ZEc1WEJkT2Rn?=
 =?utf-8?B?YU5rMTZPS0hudXN2VHJTYmlTcnBqdDR3UjN4RnkxKy9CNUMwNG5zd1oxeWxr?=
 =?utf-8?B?NURTdldydENPbnRrTlErS1plRGtxRXdXaCtpcFpYUHpUb21SVjhDUU8zL2ZI?=
 =?utf-8?B?Z1dOeS9rMEtMUXdNY3c2c1BobVFIMmpFT1RrUUZYckJSWGVnZmRzaVBQRCtm?=
 =?utf-8?B?M04rVkhHeC9UVnhha2RiZHpka1RwNGFjWGZtVnNvcWpUSERQVHZmRElWNU0y?=
 =?utf-8?B?MnB1ZmJpbGFvZnNzNmhCVjB5YjhpTG5jQWlTMGVmVithYVBXbndLSHlISFNr?=
 =?utf-8?B?Q0puUHR2VTJkblVSWDFOYkIzZDhEWUduNmNOSXkrYTVLckljWHJKUXoyQ3lC?=
 =?utf-8?B?UzFaOXRvMFN0eWFzRzJBSGgwd1BlUnMwM053UUlYazlsdFZVL3VHeFlpckV5?=
 =?utf-8?B?RTVib0VVWjVtTXhLeU5TNDN2clR6RmpWRWJJMUl5N3pOMnhNVTV4Y1VVbzZ2?=
 =?utf-8?B?Q0NYNnh4R0c1MzZ2eGxOMUlKVUtVVnd2bTRlMTNSNy9MNFRTVUhYMk9YbGtz?=
 =?utf-8?B?YlBLNVc5SHZROHNYbzJmLzFMR2E0ZHcvdzJuSlkvRUt0c2g5QlJsMURMZjM1?=
 =?utf-8?B?YjRSYnJOYUlVT0YxVmJRQWl6eEY4MHJuRjg3NDVMTHRoUTVBSFA0WUpVeXhB?=
 =?utf-8?B?TVZYd0V6TWZRcy9zYkxRR2FjTkNvSld6OGxWSjZkL04vZVBGcVBiQWVSdGJu?=
 =?utf-8?B?a0dzSWtOV3hsMThGa1pLZmtqaU9YbmwvMDlhSVJjMmRyUllrVUNiV1Bta0Vq?=
 =?utf-8?B?SXFSQW9ZbWVxeFpBcXlwNm82TnFpZFBJRmpoNktCMzRZbkNndUNPQ3NZczYx?=
 =?utf-8?B?ZVFLcnNGU01adUxtYUtGczhxUUdER0t4R3MwNUx5UThNZ0M1eUR3S01JNkVG?=
 =?utf-8?B?V1dtYXBrNVdaelV3UXA2ejRLajE3S2RkMkhYZmkwRzJaV29oSDZnVmRGMGY1?=
 =?utf-8?B?MFdWbFZhdkdWUUlNS0hTUVI2bjdTdWlCY0xuQzY2R0lUQWhxNGdaYVFXWUxh?=
 =?utf-8?B?TGJHRVZYL2J4bnlJcW5GRlhLdCtGSVo2S2N0Mmg3UEVWVDkxZks4SEhPbnli?=
 =?utf-8?B?ZExlY25UYlc2ZzNzT3FDdGZoeUttbVVpWUxIQ1A4K0pCMDlTQVlBM3B0MVBr?=
 =?utf-8?B?ZVN1WmVLdnRZei9NTURPdTQvZ2Q5Y3ZseUZyVmp5MWpPVHJvN1JxeHRJazcw?=
 =?utf-8?B?ZXUrRDZBVDA2elk1YkpLbHM0R0hic2J2cGlSWjhnNCtMVHJFOXZZTXJNZUVp?=
 =?utf-8?B?WmFYdUpjMjgzMWtmZG1RVmVjMVd6RkpLc3IwNUVhdnBIYjk0dS9qNE1nTThn?=
 =?utf-8?B?WGhQS3h6MExtMWx0aTdUUGxOUWQvWFBQQmx0MU5pNUIzRHhxWjJrT0d4RmQw?=
 =?utf-8?Q?FBYdtPN8FBjrdin8OySvC/FqGjh7cG9tpWlLT?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f1b328c-92ef-4548-b296-08df5ff5da53
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:36:04.5359
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fP7fjH6CMGSdwxt/QP8oizhdoE5k6HYyrvh29ehxUyDEOICmm/g4mB23MCK4oRmim+kPp81On0fi0LqNP5yxjBIUII/DKotvtysyVyml1UHnrpgVWwBE0d06+D3jOeQ8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11315

On SNAPSHOT_DONE, the mailbox RX callback wakes system suspend
before queuing the core's message work. The callback can therefore
queue the work again after suspend has canceled it.

If system suspend also frees the mailbox channels via runtime PM,
workers replying to a buffered decoder frame-store request can
race with TX teardown and dereference a NULL chan->cl:

  Mailbox / workqueue                   System suspend
  SNAPSHOT_DONE RX:
    complete(&core->cmp)
                                        vpu_core_cancel_work()
    queue_work(..., &core->msg_work)
  Message workers:
    handle buffered request
    mbox_send_message()
      pass chan->cl check
                                        pm_runtime_force_suspend()
                                          vpu_mbox_free()
                                            clear TX chan->cl
      dereference chan->cl

BOOT_DONE and SNAPSHOT_DONE only signal completion. Handle both in
the IRQ handler without adding them to the FIFO or queuing work.

Fixes: 61cbf1c1fa6d ("media: amphion: implement vpu core communication based on mailbox")
Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/vpu_msgs.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_msgs.c b/drivers/media/platform/amphion/vpu_msgs.c
index b74a407a19f2..22b5179c092e 100644
--- a/drivers/media/platform/amphion/vpu_msgs.c
+++ b/drivers/media/platform/amphion/vpu_msgs.c
@@ -336,10 +336,6 @@ static int vpu_isr_thread(struct vpu_core *core, u32 irq_code)
 		vpu_mbox_send_msg(core, BOOT_ADDRESS, core->fw.phys);
 		vpu_mbox_send_msg(core, INIT_DONE, 2);
 		break;
-	case VPU_IRQ_CODE_BOOT_DONE:
-		break;
-	case VPU_IRQ_CODE_SNAPSHOT_DONE:
-		break;
 	default:
 		vpu_handle_msg(core);
 		break;
@@ -401,14 +397,10 @@ void vpu_msg_delayed_work(struct work_struct *work)
 int vpu_isr(struct vpu_core *core, u32 irq)
 {
 	switch (irq) {
-	case VPU_IRQ_CODE_SYNC:
-		break;
 	case VPU_IRQ_CODE_BOOT_DONE:
-		complete(&core->cmp);
-		break;
 	case VPU_IRQ_CODE_SNAPSHOT_DONE:
 		complete(&core->cmp);
-		break;
+		return 0;
 	default:
 		break;
 	}

-- 
2.54.0

