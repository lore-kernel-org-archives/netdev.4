Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798628228;
	b=dBTKKD0ODUhwuPy1+l5jC0z1oxB/xvAFG2M4I1v75KqFpnxmQjqTkNNMYJUtD+rvnp2z
	 Pxr+v4FAslatzPR8LgccBQt2HN01xU8KVtcXmpD2r93UtAgO6g+6pg8DIy5iQi8oeFwp7
	 2B4MW9vGvXzrWcvIpwc5nr0xsqSxc4cPtfXB87tDPTLwWF4q9GMjolySZO4kejxHj2Iwu
	 yoNxqN//rDCkaN3FK8xOcDlGbg4OW7Zlh3c+Iwga/NaGeRdCofj+Yhpp2keHkiUkQ85TR
	 seb29FbS1Qm2KY4azm3n87zdSfxtYF6Md2ubw4vLMVg7QSQ8n4HEx62xSpuqqP7c/rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628228;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d35mXpbz2vL4ZJJWJZDIeJrb9Ap7wCKF/iBAmRFZ0+I=;
	b=mIBH12saOUa7eEoKLx2YqgVpjjLcYY0FcpgXEeg1NcE/z+194Z1lLIscT7sHCJqEAnMl
	 prOFmr+xTlkF0+suhJsz7QuxAg5O8+1DX3RdcHNtFovIBVyRLJIPgaspAdJqrFkf+64O8
	 9zn8huV+NkfSqSg2gXz3cLDG5exW/oRS/7ACx7vMc+JVS4efv3gX+22oa5rTZbk7Br15R
	 ZCKMWv8iyZLpSmC2VpmfmCXA7a7Lzxx1mivyUBRO4MNou8h3/1v9SRREuCQiJyqqnkvmx
	 brAZyum+uovEgu5Sxc+oe4E5azym8Zcvn/FpTWAVJnWCuB19NZs+PhKBaCZvIJTpNAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=k8gMUCNL;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=gUlnkjF8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A35606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 10:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A35606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=k8gMUCNL;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=gUlnkjF8
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9m6mG953546;
	Wed, 30 Dec 2026 05:56:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=d35mXpbz2vL4ZJJWJZDIeJrb9Ap7wCKF/iBAmRFZ0+I=; b=k8gMUCN
	L9HHFV9G6STGiIJsV08ZlpU44gtSSch97j2mtN34L4BQSrCuF9w0IgHfjVycBREW
	XntLoJuCUjsCOQ+wNvQ6mGSybZv6NVt+N1ZMo3T8hXHT9fjNH2HURvyvEzCegD5v
	LByAF2ggnEAxitDGxsGmDxwffzb8yUks8gTlCy5rklJaAA30Z4iga7pgd70GBkQm
	dpa+CS9CNYWZQSGBl0UJLFf4YPeYS3LOYjW7Cuz4dtjPJXClYlSH54e0N0sQBp5V
	mGbw60ps26r3ooobogGKvtkafjIQ84A0FmX6I3/R7ztIcHNsMvwiwoIzEWDPgiX8
	kcmnvjXn+5FmByw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=d35mX
	pbz2vL4ZJJWJZDIeJrb9Ap7wCKF/iBAmRFZ0+I=; b=gUlnkjF8lLA2T1dSJ/I7D
	BtYDHMtxBTJQAxOri/Kar+olwRJdlfQmDW+Qb2m3pzFfdzq89wHO8/9w/LQysxFi
	nYDPKkFfFuJbewmZBap9aR/LW2J3HL2UyUGrN83OrZEsJqI8SSf+1tAJCBzbECDY
	oTWKUOZB7TSXh0Vfg6jDTnT3+9MGb6u3SM4H5mstKn2MT/sCbu1VqwrCKgI2KKLS
	qyXcdihL2U0ZZwCwNJiG7erXXNNVMhGQm+T2RVoSf+/WrUzdbrSFZvZJ8hRwMlGx
	NAxlQPkX4wB0aDj1qJCFPuA6WJb1JIdT/7yESTNBorhkc7BZeotTN+nCt/qRjucs
	Q==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012071.outbound.protection.outlook.com [52.101.43.71])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jv52t6f0n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 05:56:58 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XNHKSGulVNukI6o52QATwZ9RdmqrO852xbVS+M1MaJcUdHA7CKzE3VtJh6cGp7+0U0BHscR04lrVSVLNOWLB0tM4icIzRyynkKhixUkOLTebRYQJZ9gbVNMi+8VUEjqC8T4g8prTwauAxE3cyPJ+dRgR0TSRleFq/eM8dBku+gD0nzahJ9l0KNXi0Pnng7dRdA5DC8YT27hjpTScBVkvITRi3pa3gWQ7bTnI3z8LrhDdMEZkwflcjLFpZXOcJuwS54qQpXxA7bIOF3vPXIoxARcSCSKQkzGA6x2nqC8RXPyVS5/0YqQAQ4K030qYKvGQXYvHTIJmlcFx/FnbJseeTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d35mXpbz2vL4ZJJWJZDIeJrb9Ap7wCKF/iBAmRFZ0+I=;
 b=P9+7+6647OufDwx0GLaYeDER2+7wsvKDYnGh1eFQaWAhYQ7U2RFaDa1JcUN0hVtqrTbpXObh+Ai2BPxWbX/3/+Xn4pWt++lrV1KOQPk6SzVFrHAnF0XcWr5zC5hehpsXHdv7pvz8ciiozkZm3kJYwRclPPK03uNdTCznhFitHpB46R01BvNlzlVT4bMTalYHDDdLWvqUFbWeATEj09Akb5uvcc2sG0RaLOJC8Y+83leAqzJtuLwruQruYdsLpHsP+0YgEzoXCTS5sMaif0iV58XrTmofX/NbZzoVIDczqmUZbFf2d558SaVeSicE+CyvOYpxS6fwOKnVtohdlyxMug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by LV3PR03MB7683.namprd03.prod.outlook.com (2603:10b6:408:28b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 10:56:53 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%5]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 10:56:53 +0000
Date: Wed, 30 Dec 2026 11:56:50 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Vladimir Oltean <olteanv@gmail.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: Re: [PATCH net-next] net: dsa: realtek: rtl8365mb: decode jam table
 magic values
Message-ID: <azTi_lDqMhdyNyaZ@analog.com>
References: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
X-ClientProxiedBy: MAD0EPF000008F7.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::313) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|LV3PR03MB7683:EE_
X-MS-Office365-Filtering-Correlation-Id: 35107d4f-f03a-4bbe-373b-08df66639d00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022115727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Nh0iF3RMnHeAFQ44DPnVD0hBQF15Aa/mFVwXjVmx3kGawNj0r/geoaCLjTOQ6mCO56zN8uyTP1dE9tVZ2oQeketpx8O1zHUnuQEWIPsAISoWDdvnU0YA9wNNeNiJiCLWTL6cPOs9eVtbPP/ehKyZTCrpW7pfErqy+Hi1eEYkoh1woMGHSpUSwqFgzsoGE/SqJyXemzPF9azzhuf7TaeASZpA/WkpHmpUOpHHlX3E47CJVOJlrpaSrV0cLLsvOcWItnNq09iCCXyoo9IS6fiiHOrU422H6sLocJsfJUMEL3U/X4/bFTkOYIdNToQ9nQ3kMv2i7cf77yhhok8nGzc+kazgKjcyqzrjMOppZaqG0zObqoJeX7JQpH+60wPsvA12UrMkDNmOjMwmH6FDTsR3H7C7HXHTu48H1tRI0NIkyUp+JbLRtwGrUZl1qye/psVP6i2z6GHD/v92KVJB6Esv/6wBXt4ugpd8IUF0I/G37rQHFXEn3fSZKZbcgEDqts3qKkhRRj8gHOrWAphTe306533QI6CLepbRzGsrxO0pwfg28ukQ9x0kXSkbqHBgLAqk7zjcT3Rnq5FqEZ9qVH0SaLyzA+kOOq6VFqRlTWxc8J2aZxfHPMiQWFenYfHavTzkhmqq/ckbzVYQ2ztjfjENZIrmqIhdTchbweDBZhK3nwk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022115727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dUhhMUQ3eTM4UkI5Z2haQXZtK0taZzdPOE9Nd0NCZllpRjBpUlNuT3pGdG5S?=
 =?utf-8?B?aWtheUpQR29mT1RsTDVMVEdQeW1sa0wyL0N1TmNJSDVFWFI1N1lzd3poaHdS?=
 =?utf-8?B?WldNRldJbURZMHZQV09TRzNOUEE3RFY5NVNTTlk3TUZSZVVrNGpGU3RlRXBF?=
 =?utf-8?B?OGQrSzVsdEpwQjN3RFkvUXlpcytGNXpsR3NEeGxxd2NKaDZUY3FVdVpwdWNN?=
 =?utf-8?B?Q3VhZlR1WlhBSk1jakpnQ0FOTFN0elNYanNRT0RzOEJDdW9WWWg0bWRoek9o?=
 =?utf-8?B?MnUxRXg1bDd5T1U0bWw1UUc3TEJWRSthei9qMk9qeUVBajRsWUJhWVdrNFVL?=
 =?utf-8?B?RUlmajZBaGprTW4xdEZteG9wd3RzVHVXU3EwQ3MwNkgwNkJDOXl6YkxKUDlO?=
 =?utf-8?B?anBDeEZVSzhBZUp2YUhpK2RkVHVlbWhJYis4dU5FYjdpUTlQUU9pS1dxSUJ2?=
 =?utf-8?B?SXJUYjY3MlF0ODMxMnBHMi9Lakx5aENma0k1WHNNNHE2Q1lRTGJ3QktOQ1Uv?=
 =?utf-8?B?bzRKR1ViNlJxeUVwUXd0Q3Z6SGpRcGlSbWFKbURaZGtNNlVZeEVFUTNucEpQ?=
 =?utf-8?B?MVpSakxYVW9SRktwcVBwdW1PdE1tUy9odkRXNFNucmgzQ2lielNNbEhZQ1h4?=
 =?utf-8?B?ajM4RnpXL0NQanN2Q3BMRHlJbmZiMG1ONS9Fc0xUNWtBMUVpZzNSNC9oNFJM?=
 =?utf-8?B?WEFJcWkwb2oxbnFwSGk4OVB3bGlla2xyUGlYZktHa3lOYW9NRmV5NW82R3VX?=
 =?utf-8?B?NmJzTUhvcFRaK3QwaGdlTGhWK0RKd3lnM2dDM21ORlB3ZGVrTlJBdEdPMnhq?=
 =?utf-8?B?aFk1OStscVpNblZOSlpSeExSTXh5cThBYmpBVUxiQ1VVS0lRL0dLcEEzTENt?=
 =?utf-8?B?bFFnZVVreWpUSFRpOFE2Y1daalFiSE1vZmJTNE0vVHhnek1Wa1d4NEJIQ1Rz?=
 =?utf-8?B?ZWtVUG90MGFQR29YbWxjUnJSZnR3NjF3TkNHZm90YWF5SkpCSWtFVWNTRDMx?=
 =?utf-8?B?VUVBZWRpK05mcWF1TC85R25pWWxXclRFTWN3RXg1VjI3NnpZRTJxT2ZBQk1H?=
 =?utf-8?B?WXk0WDloQ3FOKzlrTlFMaExOM0hiUlRSKzl4cGRabWFrUEZoMTZtMW9PMFBD?=
 =?utf-8?B?d1RsWlNnaE5Hd1VIaklBWmxnakFIR1prSy9yMkRHUk50Z0dPWFBobjRDNmlL?=
 =?utf-8?B?UHJWVWdIUmY4REFiRkk1VFdqQ1RKZzN2UXpNZm1xUUZXZnZLRGRXVVdxMUpO?=
 =?utf-8?B?eit2cVRTSnk2YTBjOXJuVUhKMVBXNWFvV2F6OWRmSWllU0M5ZFBkeVprMEwy?=
 =?utf-8?B?S0dYRDBrYS9ITXY0SlNGSEhpTEJTNkh1UjE5NUxLY0NrKzY3U2dGQ1JzdUhH?=
 =?utf-8?B?RUx6cXpjZzJhZVphUW9KRlhDellaRTFoVTFVeGxhYVRKNVpGREZIT3dqT3BG?=
 =?utf-8?B?ZmFDKytKTEdjc3dWVDN5aUExckhEeWpMUGJqc1ZTdnNCYk82Wm1SZTVLUGVE?=
 =?utf-8?B?SUZBNldBdTcvUTFrOGZMRjNRbmJsdS90OGdkd2pMZEhVc0N2dHNJYThBWFkr?=
 =?utf-8?B?dE9DVXVRdGg5YVZKT2lWQmUrU1RVWFZ6dGxBQVllTEdrVDZVV08xWVIvcEJ2?=
 =?utf-8?B?UE9Uek0vQmFiYitkQnRpbHFleG4vMERkSVZ4eW9OQnA3cUlxb1haVExvdlI3?=
 =?utf-8?B?NmxqZHVDN0J2UmFLVEVuMUtxNTY4bVcweWZKTUxLVlQxc05jODRlaFdYajA0?=
 =?utf-8?B?Q2NnTnVkellxczhEN0QwZFN4RjA2WUdKMmhvSzRBSGpOMDk4UmtsM0podndN?=
 =?utf-8?B?d1NWRXZ6cGFMOEFMVFdrTjBVOTF5WTZ2dDdMQkRSU1o1cEEwdnY5NDdGWWJr?=
 =?utf-8?B?Tkhxc2R5T09mYTFqSjJ3ZitSTGlQenJuRFB1NzVsaTc1VjBnSnd2bTRmYlV4?=
 =?utf-8?B?UU9haVp1Q1VTcUVOazRHVTZCS1R2MG5KN0VweHRRdDRDOGhGb0ExeExxVllW?=
 =?utf-8?B?ejhYazRlRENzVGRMTVdsU3RUZ1FDWm1JQUxpK1NHblVaZDNPRWtqc2xFVDBa?=
 =?utf-8?B?ZUxLVk9DbXZ4NUlWaVFCY29VemlYWi9sOE5yWmF6WGI4aktoNktENzgrSGdS?=
 =?utf-8?B?Vko2Sm5TRG8zODRxUGY4Y3ZkZUNObk1rM3RMRkxkL2hLMUh5ZklGLy9iK2dR?=
 =?utf-8?B?R2FaUE8yczVOZEg2TG1TNlhHVzdCL3dkam5kUDRScVhWVExmOGcycDBaUnJ6?=
 =?utf-8?B?QklDcGovU0lkMUlsY1hRdjRUa3BKNEVLTmRnWkl2WC9QWlFHUzMveEVZWmxJ?=
 =?utf-8?B?YWpJNFV0WmRvUXEvK21FWW4vUXNBSmJySUhvaFd4akFqbGtWRGs5Zz09?=
X-Exchange-RoutingPolicyChecked:
	bTOZjvlN9/0mw/sfQHCZrQfmh8EIkUXcJBEAzelClhxoG4aTgD/rt+6r8N6qEmSme8Qh0Ux2Tmj3vIub2MeudR3FFqEaR3qrQZuymTYSAJmbVvkIHkZovoXciCIMCQSa3Ofy55y1/Eyrurc6p15lnb0EfOOPiRxytCAtWpisQZIclZ2zXdsziGch5YGibVZk8WF/fjTjc0mRQiDLUupRrJM0rLsCSinne+VCtINCi4VDwCA8HEtKajJSjUWMyow2lAQ9EebwaUw+gJ4qZ808mcaXz71+7hKhP955cR5CxGUtWfWfw2TYKsJL0lANWOvO0i9e+grJvGEtAZ8SzzZ0nw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35107d4f-f03a-4bbe-373b-08df66639d00
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:56:53.3613
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hhha1Cv19SzYtO4/eRWVynDzW/niCWQK6tK/qzWDdyEPemLdGEdMyo0LbV+xkwybvHL8IO6IiVW76cHgeRofWex2RS+cJk2Dz/nktoxBxBo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR03MB7683
X-Proofpoint-ORIG-GUID: 7DGB7T07C71P2NAlK0mPr5MSAvNsCNHC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0MSBTYWx0ZWRfX8O5Mm64/Vre3
 7FtZ0+a051lePer5wBpzVjpptH3i3isqU03KAYlQkVaQnQKNgixW4DBcaAKD2ui7OgoUgcg+7JT
 5Oj2072U8Iw6coey6OXX23a0itjOfj7kknDuA63MOi+THDkLauk8bXZ8LMSlWAYDfDg/npHijrU
 4sLNMqWcaKKTsjVnNQcCjUvfTRgSWJgKzF4dBOd+6mPWoaDubWqtKMjSA1OHIYKmGkdPGbafHCv
 aC1XAqNf7jSSgnk4K9z6dBjgjHTZR/XzCHK+fiFfz9cxMS3kOE1Lg8efssocq3FDrajKGjxg26U
 ih0pGoWFt1vWlO4y8JXwrip5HIe0nBXz5O146h/pmby0ueIrN94lQZkhFGiTc39nEmIEH5ZHlwR
 0TeEIf2tjTOn7W9tt+frPmLbM7pHCHfZsi8e2qJFocPK3vSZb7hlEVVMFFFNlrQk0UIW792CkEC
 c0QBorOVzoirsEjIlEw==
X-Authority-Analysis: v=2.4 cv=DaiCOftW c=1 sm=1 tr=0 ts=6b34e37a cx=c_pps
 a=Upp9xsdEppYJlq5B+Xcl6Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22
 a=pGLkceISAAAA:8 a=gAnH3GRIAAAA:8 a=QckNyhnSwCAO34rVPg8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 7DGB7T07C71P2NAlK0mPr5MSAvNsCNHC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0MSBTYWx0ZWRfXxuP8sxL0siQL
 SnSn5o3Qy/s6c/r8/ertwVdoePiR78J+P8xHGIDYR6xTxtZddFSsWwFcp7kdqWeVCar2Mh9cZKS
 mvLYesBMVYxgTrOMHZP9isdX9v3+KlLJaUL+mgGcNjsT7Otw8Qbg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300041

On Tue, Dec 29, 2026 at 10:45:53AM -0300, Luiz Angelo Daros de Luca wrote:
> The current RTL8365MB jam table is composed mostly of raw
> register/value pairs lifted from the vendor driver, using magic
> constants with no semantic description.
> 
> Replace the hardcoded values with properly named register definitions
> and bitfield masks to encode fields explicitly.
> 
> Document potential overlap in TX delay configuration between
> RTL8365MB_EXT_TXC_DLY_REG (jam table) and
> RTL8365MB_EXT_RGMXF_REG[012] (rtl8365mb_ext_config_rgmii()).
> 
> Update RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK() to use the newly
> added RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_[012]_MASK definitions
> instead of shift arithmetic. Return 0x0 for out-of-range interfaces to
> match RTL8365MB_DIGITAL_INTERFACE_SELECT_REG().
> 
> No functional change is intended. The values written to hardware remain
> identical to the previous implementation.
> 
> Signed-off-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
> ---
>  drivers/net/dsa/realtek/rtl8365mb_main.c | 329 +++++++++++++++++++++++++++++--
>  1 file changed, 317 insertions(+), 12 deletions(-)

I know net-next is closed but you can add this on resend:

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

I was also thinking it might be nice to have these jam tables in their
own file, so as not to pollute _main.c, but that'd require moving a lot
of macros to a common header too, so probably a little too much
churn... Just a thought.
