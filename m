Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798280997;
	b=tnA8R0LR3LcDdyZv15Zp/nx0I04IJYxWOz71NHS01JCu/W5ZCfgHd7r/oryTkzoEG2yL
	 NElPHSn5ZSF5J2yXF0ZDo5PxHITMVCWm9mxfp3FOTxtzVp/TUUdhR0hZLjT2XsB6VMBLQ
	 aRMWCin9QA6SupiW51MNUB9CDW25vHZc1Wu4lgIj3ZPnw17+z0ZJ/DruDgi3LcEGclxHc
	 iznlm80oH6mWFdPVJmnVNsrAv7DDr3ko1lOIP5XKWFV5qHL/lP7NNYBieswqcUEFn7D6x
	 X1pRS6SQE7BsP9cSIMkOKypJfXUgBJsFBa4LhqyDs/smKf7PeKKA172jfUmjHGZZgBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280997;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uw8/iHZWLWKyEBMAecaauuXouFK2ksmRwZIVQncqsqw=;
	b=VpaSfRMljxwMnWPMXSv8CVd2O5bq7FE4Z7PNg+nynxt+Cn9zy343cSpN1H7+EJqEcdZy
	 0INKCntkmrm7EIaBDUk4K53T0mIOARHMgqlnXxbakswEvcvEYHjXTPg3DieTNRofr9r1u
	 DZknS8pUkmjcgEDsXXHDGQm+/Zt0rdy9zSzasz1rfYUnQDfNBSFBohqo0AmAHm07BXENY
	 UHGUE3jGxfobJH0KQdRXtYPb0Nn/CC7lTOW3mPDd8NautRgOywHK+WRJMZT77AOEq9Pv/
	 hTxAcJKzIe2B3NViMSJ24TDeFEuBawPAWcj04BKBEtpsy58YLZW9RwR/96LJoT2Wj+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=UOvR7Tsd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.47
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013047.outbound.protection.outlook.com [52.103.14.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A87606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 10:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=UOvR7Tsd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dcNzad6J/CRxUX0EVoJFv9PEpfLABozOZCJkz2vvg3cT6ZS9R6VmLq6RVlaSwgXoyBMMMXqcJtwvb3go+uJaH5JXUS0WFDMKjpnGWVGwDIRd0/mRqNKAiYVBlhOZ6jGnQdT0GE4RwLvKfjYdDaFTUE6UVY2e/Xjs53UaHulYnSM7s0P/JWWei6ntEKEpgWHqcw0KAbu5yJI2SmGdRt96WhBYnjgiWlfui6xBueusLGdqmGN7DNC8p1fYP3hbptxsD8vN5tQ1Z0t81Yi1jyq6vyE0WjRwyVvaqdw9llory9MdeKdiVf9j/muVQC4B4t4e4zM6a+hQnJoOanjdC9vRtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=uw8/iHZWLWKyEBMAecaauuXouFK2ksmRwZIVQncqsqw=;
 b=TTXDm1ksQi0ADk3Mf/SRqCdlPvKDtaGnIWeGffcupIOkgcitZwr4ZPiy8OZs/b8glQE7Cb3y3oacCvCMobVXsbH0tVHLQJt034+y7K5M8zqE2G+vSqyAXbGM8KDt5/JGjpWarRneqOm/eI0eIZVxSX0AxJfB4YuR5qE5d8DPkIbYcEQ5BRn9RJ7hNJm1UvwdWNUlaKC4zKADGOnCmLUJvRkvcUEhvu/4j2M3vzW2ihXVtnsGX2ON80sxIv835redI6h52thQkdL5uGpZUr1g4RJuRw4Gh6uUxq9OzkuUc8mkN/oq2esDmixJWShQ4fr9NZVB7CtTMLRzb98CRKUFWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uw8/iHZWLWKyEBMAecaauuXouFK2ksmRwZIVQncqsqw=;
 b=UOvR7TsdMehPmKsNjXkIFaAkAH9IonejH6hGX8qZDYyju9PJOMtYJdeK4yQUqEgQgZJogHnOY30lHuSqi9H4eBiS2X8Q9FPCye2SKhBL1gW9/hLTl6nl3AdMZ/37poJoB+kdVfnEejrV7EQhy4ZI07HpY5JlUMQsByWAeB5FERskLdC6KXy9LCGmGk99CH2tbayJUxSykYkkEqqbR6ZYBAd9bHZ/NYoOVVxIoT7KA0Dp1UX1lR7x8D18IC2hQtD6MUdi2Ig3iTXYQKDqDLOg+Zmj5HAdumWq/Q+9WrsTN0larKjVLYMpOTBwOXBQBH8hPEG76gBAMJDTz/Nbud9y8Q==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by CO1PR05MB8314.namprd05.prod.outlook.com
 (2603:10b6:303:fd::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 10:29:53 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 10:29:53 +0000
From: Roi Levi <roeilev321_@outlook.com>
Date: Sat, 26 Dec 2026 12:29:41 +0200
Subject: [PATCH net v2] ethernet: enc28j60: don't read/write ethernet FCS
 as skb data by default
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <LV4PPF63A47B47A503F73FA1E41627671D4DD24A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNyw7CIBBFf6WZtRgh2Dau/A/TGDqMdnyAAdpoG
 v5dWpcuz83JuTNECkwRDtUMgSaO7F0BtakAB+OuJNgWBrVTtVRKCwx4vvBbtLXVfWNrNA1CsV+
 ByryWTuAoQfcb49jfCNPSWLSBY/Lhs/5NcpX/0pMUUjQk9xaNbtHIox/Tw/v7Fv0TupzzF77FM
 9q3AAAA
X-Change-ID: 20261224-crc_fix-86d4b7d6ca7c
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Roi Levi <roeilev321_@outlook.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1922;
 i=roeilev321_@outlook.com; h=from:subject:message-id;
 bh=rf5jvsBb4/CNYrKDUs+/SDa0m2AdOa/qSghleLu+Y7g=;
 b=owEBbQKS/ZANAwAKATIXy9B/tlUpAcsmYgBrL5cfE8NPPVuaZF/msmuDhrUxOG4Qu7CxKZdbX
 fjBhprxVaOJAjMEAAEKAB0WIQSqi3nxdf5lP4zPhA0yF8vQf7ZVKQUCay+XHwAKCRAyF8vQf7ZV
 Kff3D/9Rs0FqO78jGtjlkCJN2TQYz7E3171ncMx6KUH7EmHywxwgOYRpagJVWKznINI8nHcxxWz
 rMDlZLNZUsSsoZ17yvPKYQpsdpcssIop9I1VC3q2JiaXJ+L/GW5/ODL/nSrJPpVmkkQh5DdVkJW
 nZZt7NX4ro4odJz6jKxhYwv+I5akmxFxXvxN3nPnZrW4Qwd7BHBT7BzJYNNVPpRD2lVrXD0Vcjl
 RvIwjWLoIrU4EpBIFaPbsNXpWt9a2l/ZimZwol0L6p98Im7vA8YsJ9ewDBldzr+ZBQObiJZ0Hh1
 JgzAOdzgidZ1Neo1Fp6KwJMMEsPdbtLld8mYt9ohBeeOVq/HF2KqSmtzszW98DLnmHJFsNTuxGN
 ZutboT7+/dk5xUt9taMj4AOHXGqqrA0eUBe7k9GcymTuVx2TVwkauj3cWOeuur+zsPh8d1Gnmgb
 EULKFmn6ryyzSW9AU/fs85ABUqrP+jbCTBfuHzzX1uU394t3NYu+uvyj+7fYX7tDlrplHIBtgk3
 eVM12w7TTnfagurCc+sQ1XUe5Km7n7oWOBlHS+/cYUOSj2FDfNS39VWvP1laaumSsv3qfID4rw8
 w1fcz9/qaFd3uZ7gXyWUj8uXns7dvOmg/6gQ+ARK7jeWfdrDGz7F7uNEX9KhkIMxmcvXfMy0LKb
 MNZbBRBKE+8igJw==
X-Developer-Key: i=roeilev321_@outlook.com; a=openpgp;
 fpr=99EBC610AD231A9101972BBB501BCC5F276528E9
X-ClientProxiedBy: TLZP290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::12) To LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID:
 <20261226-crc_fix-v2-1-2b945b7b2c5c@outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|CO1PR05MB8314:EE_
X-MS-Office365-Filtering-Correlation-Id: fc1382f6-86b6-4d6f-5c7a-08df633b2dec
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5062599005|5072599009|12121999013|19110799012|6090799003|261223233016899003|8060799015|24021099003|23021999003|260925184616899003|25010399006|15080799012|51005399006|10035399007|26104999009|3412199025|4302099013|440099028|1602099012|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TXlmcUJ3REg1MXh0dmpQUmZTMm01aE5UdzlscFdJUnAveE1BdXlEYzhGSU05?=
 =?utf-8?B?d0pwMVFKNG5jbENxL1RkNjhuc0huaE14b1JmSHY5emVjUWpzeUpLNzMrT3pr?=
 =?utf-8?B?KzRHMi9TK240Zm9GZHJRS2FwV3B2WkZ1VC9EbmRDZ2QzdEVzV080U1JMaXR1?=
 =?utf-8?B?SkY1V0hCVFBkYmZHa3Q5bi9UZFpxazFPYmVYaFgvSGowK1RacFFCRG1mNVNp?=
 =?utf-8?B?cVFSa2cySWloVFdpeDlwOEl2OXRWV29TUmVpb0NhQnhTd2wzTlRKU0hPR2Fq?=
 =?utf-8?B?dmlKcHZFQVM0TGFFb1phcUxXYnV5Z3BZZ0ZUd2gwbHNLd290ZFNmcW9UMWpm?=
 =?utf-8?B?b1FXeGp6OEMzT0lURzBGMWp0RU9jTVZWMGQ0Ukt5d3pkZmNhZUczKzBROXl3?=
 =?utf-8?B?bGMwRTNVL1pJZlBrVmZOTUZSQmFjL3RqUjNnam9XUVFrTmc0dHhncmlDbkp0?=
 =?utf-8?B?M0QxcUIvTjNOTWF4eGdqQm56UTBDVWFobWdvTVpoQWV5Q3dUSTlZMXFjd1hp?=
 =?utf-8?B?MUNDaHAyK2FGNVFHVlNXSWpyWVcrR3BDVitsZitRbk1GRjY1T3lnMnZpOVVw?=
 =?utf-8?B?S3dGdjRkU29Rc1BybmVHYjhOZDlPSm1PVVdSS1p0WmMrVXpnbHdDMFVaUmdE?=
 =?utf-8?B?RFV1L2VxbmJzbG9HWXRzemR5VWFYdW5KL3RselFLUmtIcDBFVW14QlB2Vkdx?=
 =?utf-8?B?ZFBGUHVCU3VXSXlKSldWRkF2ektuL1ZuZHRnd28wdU5meGk3RnNTaE80S2Vy?=
 =?utf-8?B?bC93NmhVNk1pTk1kdktyQ2laaDU5Z25YcWRTajVROGdSaFd1UGt3c2tsem9N?=
 =?utf-8?B?LzdFa0J5K2tlSFhWZHRkeUNzYnVTV1VzUEMzczAyT1d3bjgzMU9kbUpRb0tM?=
 =?utf-8?B?eEFPZDA5K2RkbEs3d1B0RFczYnlEcTg0Nkh5bGFMaW5oTERoaUdoUTBVVGZC?=
 =?utf-8?B?d1RDcEpEOEwvMHdnaHZYU0tUSkRCR0U5MEd6elZwdEZWcDVlWXRVYnBFaXJt?=
 =?utf-8?B?REVobWl0TzFBci9Uc3hXeElCclFIVkhnSXorNzZKRkdhSjAyZ25nZXN5S2pL?=
 =?utf-8?B?ZnhFbGJocFpLUEVnNEh1MFJnTG1XUUVCYkNDc1FUQkljZWpPb1NiQ0lPdVVp?=
 =?utf-8?B?aEpCR0lQRDBsQzcxUGdIQlE3TWl0Y1BNV3NER1ZRdDJIMG9LSjRYenFqQ0tX?=
 =?utf-8?B?dUl2OHlQcHJCMC9SckNMcWFYS1dRRzhxSkgrOG5sOWE3WkZJUERIbjVIdEtw?=
 =?utf-8?B?N0JGSnRzQm9vY2V5eXdRZnVnMmY5ZVd4UTUwY2RTWEV3N1MwR1hTSnhXWS8r?=
 =?utf-8?B?R05kMUU3bm1oVllxa25BN2ZLTTJCY01MWVdKWnN4bFA2eTgwSG9PMERzeUtq?=
 =?utf-8?B?NUV1M1luMFRvTnA4cys0VTRoQ1NzY080ajhxVVlkVlFzcDl5YTdOTFdWUzhL?=
 =?utf-8?B?UHZyOGRMazdkaW8va09EWjdpODNFRDZ0d25EWEdHeDBEK3NmZENoUkZCOHJm?=
 =?utf-8?Q?9FrzP0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RVJHU0t3Q3UwU0c0Q1N1R2JBcDVOVXJNYUVTZFBXTFhjL3E5RnNMNHdlS1ht?=
 =?utf-8?B?U3ByUWx1aHV2eHBOMU1waDNOdUdJQVVibmhlOTZUZXBFMTcwWjdobGw5QWxl?=
 =?utf-8?B?bHlkME1GeDhFUkYwbU80ZFFCY21ibmxJeFI2U2J3NWJTcUZzNWhna1p3em82?=
 =?utf-8?B?MlhPeEoxUk1EYTNRTGwwNWh2RG1WdE8vSUlUMDZ2eGk1elkrRm4xajJvQW44?=
 =?utf-8?B?M2VCeWxmZHNkNUwzRlM3bXlCUFV5Vk54aWxJZlJ6WU5CK0UySUVLc3FRcmdj?=
 =?utf-8?B?TjB4alZvT2pLTVovVUQvbWNVUEFzbDhQTFA0Y0FBbkEvSmk4SUxlcmFQVGQ2?=
 =?utf-8?B?YWdwWHBlTVZ3ZG85blJUZWFuRHZFUC9WS3dZTFVTMGpRb21iRTY1S1FydnlN?=
 =?utf-8?B?Mk5YdkhQR1V3Ri9qUHlWSmZTZGdkbGt1Yk9hM3BuYm9waDZGRzhWc01QMG9w?=
 =?utf-8?B?dCsyYkw4OGE5d1BVaCtKVExTWXZ0ak50R0tLMk1aYlZlaFI0MWFkRUpPUDlD?=
 =?utf-8?B?VHlrdVBTT3l4MldvOTlwdE5DdEZlQm1XMzJvd29Bcy9VSFlPV0MwKzFONW9r?=
 =?utf-8?B?VVZzdWl5R2kwak10ZEZjRDlXTngxZ1p1UEZpNWEzWXJxdFJnc2VsYlBla1Ey?=
 =?utf-8?B?ZHgwYzlvbVFHL0d3ME9xZCtTOUs3NGdDamZjTEZqK2ZSTUFxOGdwQ0dHMVdW?=
 =?utf-8?B?cGE4Mjlja0NTVFNySmtXTE5XWGxNQ1dkemR6SWdCdloxTTdpUnB5UGVLeFEz?=
 =?utf-8?B?QkFlWE40UmZobDI3dVpXY0hhWFhtRi9HMXVNTmZQUGYzKzdzMy9teC81MGww?=
 =?utf-8?B?UVkrd3BFdzVxWXlPUnEyaDVLbDZhOSsrV0Q5WnlSRGYyMXc0RHVJK3hNS3o5?=
 =?utf-8?B?SUh3R3UvUGxSOGljTDE1VVpYR09ScGtmeGRjTW1HSGNxaWVzZXJHSWMyUFF6?=
 =?utf-8?B?NGZXeERLTnQrK2ovaFl5Qm9zajhFb1hFZS9Zd29PRDIxK2phSVE1S0ZkUmZL?=
 =?utf-8?B?SWZFcmVFd2NMZkhxcFZHZTB1ZG53NU51TnNhZWV1U1RsWFhHM1cvalovQkNl?=
 =?utf-8?B?SHR4ekZwMDFubmoydnZDaThDVHM3QkJQaDdsNGNHVHBScjNRNnBnVnpQWThQ?=
 =?utf-8?B?Z0RVU3NYUmovZ2U3TmVpUmozK0k1dGx6MHFYQldtSnAvVGNNdHVnY2UrVTNJ?=
 =?utf-8?B?VmJveDVDTW93RGxzWFdUaDdNU2RrNzh6MUlvVEgrVDhiNTBVWWJidE5VN3ZS?=
 =?utf-8?B?UEFBeExXeEkwazhmRm9zSjBZTnpWT0VnUDd6SEFtZmlCb2NvdW44UG9XdTFZ?=
 =?utf-8?B?dmxiR1M4TUNRRWZpTlM5NS9WM3g1TGxBelRaS0VyekVsK1FEUEEyalBsemwy?=
 =?utf-8?B?UjJCM3FSZXpxTFVoMG1yVDl5dFFMWXFoZUlSck8rek1SNnFtS3ZTZnAyeW1O?=
 =?utf-8?B?OWZGU3Q0ZzRKNmwvajMzVzRaODNxWWpWRzY4T0cxRE1xQisyTXQyb3R6QXFD?=
 =?utf-8?B?NE9KS2tXZHlQUFhEMlJtbzdBemNiSXVFd0U3azFOc05QQ2hXRVhMME5lQldw?=
 =?utf-8?B?Mmw5MTAra21xazQ3dVhPbE5BT0hNMk9oRVQ3eG8xbW5sb1p5d3lHZUVCVEZE?=
 =?utf-8?B?aFNFL1lZV0RKUENFWC9FekN1dzN3dzFhUjRRdkp1TmhjS0s3MWNVM1ZOa0Nh?=
 =?utf-8?B?TXAxWERQWlJ2NDEzWkZQSVluUlc2a1Rxa0ZMVzl4b2pDSjNIYWRFNDVOUTJx?=
 =?utf-8?B?OWNUUlFBZ05YZUFnMTFINVJyVjUwa3orbk1tempvT0c0RE1QeExoZGg5OGlW?=
 =?utf-8?B?RmJ4dDM1ejZwMGRoUkYrdllXeEtyNm84RjZnSE12OC9hd091UjJZRDNLTHhn?=
 =?utf-8?B?MXQ4T0E3YmR1Nkk3REhNMzkvWWRCaWI3bTNKN0R2QXkzZ1Bqb3pZQzFhRlR1?=
 =?utf-8?Q?TYkidvqHjBkMgu2P5WyCH666tK1hiHus?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc1382f6-86b6-4d6f-5c7a-08df633b2dec
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 10:29:53.6395
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR05MB8314

enc28j60_hw_rx() prepares a packet for netif_rx(). To determine the length
of the packet it reads the Receive Status Vector of the packet received by
the hardware. After the packet length is read and saved in len, the path
calls netdev_alloc_skb() to allocate len(gth) size of packet.

However, according to the data sheet, the length field inside the rsv
includes the CRC/FCS fields of the packet, so I made sure to first check if
the user requested that the FCS should be appended to the packet data, and
if not, trim it off.

Note that I've put the subtraction of the len variable only after the
various validations of the packet, as MAX_FRAMELEN is set to MAMXFLL which
does include the CRC/FCS in its calculation.

Signed-off-by: Roi Levi <roeilev321_@outlook.com>
---
Changes in v2:
- Check if the user set the RXFCS flag, if not, remove it.
- Link to v1: https://lore.kernel.org/netdev/LV4PPF63A47B47AB88F09B6F905CE82DFC1DD26A@LV4PPF63A47B47A.namprd05.prod.outlook.com/
---
Compile tested only with defconfig, no hardware test was performed.
Found during code inspection.
---
 drivers/net/ethernet/microchip/enc28j60.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
index 5266912fbfa4..34b2c5311715 100644
--- a/drivers/net/ethernet/microchip/enc28j60.c
+++ b/drivers/net/ethernet/microchip/enc28j60.c
@@ -957,6 +957,8 @@ static void enc28j60_hw_rx(struct net_device *ndev)
 		if (len > MAX_FRAMELEN)
 			ndev->stats.rx_over_errors++;
 	} else {
+		if (likely(!(ndev->features & NETIF_F_RXFCS)))
+			len -= ETH_FCS_LEN;
 		skb = netdev_alloc_skb(ndev, len + NET_IP_ALIGN);
 		if (!skb) {
 			if (netif_msg_rx_err(priv))

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261224-crc_fix-86d4b7d6ca7c

Best regards,
--  
Roi Levi <roeilev321_@outlook.com>

