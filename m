Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797441991;
	b=QDyb/aHv+9ho8GqsoQcGY78FEpCPq8ZUuoeWlLtDEs19TZdoToUff0S7nNi9f6ubM6lu
	 j0b4AwQzyNCwcaR9oOQK2bfjjxrtyY+XiQMBKkVSMnEYPEPlicTZWub8RyDYVaEYjkIup
	 Xir824DA/4S7CDzCSQa8G5w1Wwp+6BQgi+dcyuO9f+LySPk/qBbE+aTVQCAfWnxfbEuux
	 OUKRQcVk+BIteDSfzNyIB9RLBfwFlrqR5UHlqOJD+UzwLqSU3nPqQpn9aSvKGcNrKW0Ly
	 wU7I8j2BZQSJ86uEB1fTqlotZ7ELDs8FZjrST8wXzUWsEUdgM4QWdn0akYyrNgp0zcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441991;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=b8szU8dGGc8dM6qJ4pB5Pe2AH//+JkwG4u2DsUF6DL4=;
	b=3QuTPruKXQO+vPtbNEF9CDyagm319mIDDWoQ0mME9YZmmIRdnVJzOp4HY58MdKHOaZhR
	 C2pjNG5xxxIuJYObgo9s1P4/AqBZnmw4PHOJ3CE3m82WTXMWyqsaPLti7cAmmMDwmgHY4
	 suGJBWoY96hHJ3LnB8r1Qzk4EQv6nmG1ltkdDjK/ryWNSfJf1//k7zxL613FJ2VJZLsZp
	 KqmVQPSpk9QVNwc3X6S4AmBNVvkwsF2B/kdlyjPU1X0iNlnqZlQ+eXWbvEvPFDkQ27nOG
	 9XJFyz+R6PNfEZ2iLUzF/KI1VxAMibvrDnHW+RhdyAEKGbZZd6SVJhpJxVBAOJfWiXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KkYZiARn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.29
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011029.outbound.protection.outlook.com [40.93.194.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EE1606A337
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EE1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KkYZiARn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nm4J+MLS+bgxAjK66VTBMo9qYmA64T3XCDO/1mu+I0PbQlFsnAilFXS5fBsnNG5VaIrUaWaRjrcpOW7fGi3r00z+E9u/kOFOqTxBdEn8XmXIltXDm0rAI7TvBGNjq+v4Iy6IK1Tuhj+xeyWerhwF4y+Z3sUykU+vgr6PIJDvYQd0U3LSnUgUDSo1hFFoD8Hrw4Y1AifS9uG9m9/GiTDoqBxRlWD7+wl9V21mTCn3X87fi+DJhAdHrTldr13aclnxkmHCZLnFSZp4+uJBidJcOUeenFjwPgpJfP9H83yBCLNeVic33nDuGWf2rJudBRLeYo30xdnH14fwcoEd3cV6KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b8szU8dGGc8dM6qJ4pB5Pe2AH//+JkwG4u2DsUF6DL4=;
 b=ggwrtkUrBz8gcJK5a8YL+/F2P9wYRBgkVsVbnYcT8hXEAe0EYhaY+yc5p0Klk2/k4um6M/WnT6kQiMpfQF66/LqEGzEdFqCuOjToyF1umrYejh5xWucxyJB46aB/YUD1SqwuxiN0R/Pp4QBPZw6FkgOtY0isZTXvsQmpyJwiE8dJKOO2xletcMn/8kNnQl0BPX17rK7FGI4KJJKnaPKSXjENKYZ8TOwGsj6/bl2JPEh8b8E563VTDt0jHUX7Gsunssb1y9kKZPQ9h6Q0cJCSVJkTc9PzdkyKdTFeyGNu81arfnDtJX1BOAxRTSxqnIoWNCNEuQlS6UBfFFpXvmpxMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b8szU8dGGc8dM6qJ4pB5Pe2AH//+JkwG4u2DsUF6DL4=;
 b=KkYZiARnOk6Ir7j803lqXi3CjX4jE55vGMCmHRqSthkFQFXC9Fs07G6UNQJfQVNsHZgiT60F7xV7sVKJbp+H0T4L48dB8Itx8UuLtS0LiypOjlnjbF5L5fZE1BUer0CGwmck4f/4sGfPAxf+RnshaU0dl05id6YFPtmNagsH/p8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8817.namprd12.prod.outlook.com (2603:10b6:806:347::8)
 by DS0PR12MB8479.namprd12.prod.outlook.com (2603:10b6:8:155::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 17:26:24 +0000
Received: from SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e]) by SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 17:26:24 +0000
Message-ID: <63828509-fa9c-4b3f-9043-a5e0a70d4761@amd.com>
Date: Wed, 16 Dec 2026 17:26:19 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/2] sfc: drop siena support and remove falcon
 driver
To: Andrew Lunn <andrew@lunn.ch>
Cc: Simon Horman <horms@kernel.org>, Alex Austin <alex.austin@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-net-drivers@amd.com
References: <20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com>
 <20261216142404.GF192805@horms.kernel.org>
 <7fbfe01c-d534-4b95-bd3e-f02b072a6213@lunn.ch>
 <065594ac-8c0d-4c6b-8922-fe1bd7b694a5@amd.com>
 <f1845bc9-3a0a-49cf-a3ed-601e4bbd2a28@lunn.ch>
Content-Language: en-US
From: Andy Moreton <andy.moreton@amd.com>
In-Reply-To: <f1845bc9-3a0a-49cf-a3ed-601e4bbd2a28@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR3P192CA0016.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:102:56::21) To SN7PR12MB8817.namprd12.prod.outlook.com
 (2603:10b6:806:347::8)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8817:EE_|DS0PR12MB8479:EE_
X-MS-Office365-Filtering-Correlation-Id: ce213023-c2b5-42d6-f728-08df5b99b568
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	bhyCzAa9XcK/+7sUFqWKwjjmV1wpWX2Vp7qc+1buhLkljP1jIQwPMtfIq7bN9S11OhA8q8eHD8T7O67ggywZjT/zly3mdIsW2U2guuY5Fxr00v3yky0253ZAlVDT/gXMV6JlmVegwcHmTyxu64PihFuFVmPrB0J9kSLsy3q4UXOx5V+c/95TVn/yZEkO+LZ7jlimIPz/W/zS9BaZGy8hZWPGDDn/MQyKkDfRkuT9IxnhUpqa7ZW8UFPCmjsRSFrqRfurDyfBnSBiVIlcUsH4ciOF5Fyi36Vq54Ue0L5zREQZXrjY75c9UmOwcQvXNfNd+5ZIZD31KSEg25dxBMEUJYGvyf/PZL8OmOq416Gl5Qz0Im+MZNVDwrtq9YC7RHRIiAwsKVqclBLoWU2MUgNl8Sbl96c12QvwnsA6sje1Sl42SOni7cBhpKmA/jLSt5SLNf3u/hDfOcCsCwJf9nzKgrGkBPXgIDS5cxpyBBx19O8a108Ued/avIgKCsXF84EVdYnn4CtBU4Y9ZoYvMVg3G+JuKKzAr/6PHRhSu8XPWAE7M7edZTyv9LEpDrTUXxaoV2CF/dI6mMPSIX4ll6x+QmAbOZ8jo059TZUxzXWtK7yEpNcNbN5mj5BJuqTbR931X0V9aN6Q+5jpudNmjrf1I4NlcnUJOvDIdEwTC0cGkQM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8817.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TXFNUzVWZExoL0w5aFpoWVNpZUIzRUZkZ3NacjBrbjlwd1lZN3UrSTZHc0dn?=
 =?utf-8?B?akpjNnBmU2ZOR3pIUTZYcW1VK1NxaS9Fa1pBVDNoNVBlM1dFTld5VHpTNWZp?=
 =?utf-8?B?bkF6TXl1N0dqblp2ODA0YmkwMnY4M3o1a3pWREVQcWxaQVgxV2k3ZjVZQ1J1?=
 =?utf-8?B?cUZBUllJbWt1RFB2bGVOYW5QeVl5eldSSWFRdUg1bythNWQ0a0hPV1IxeFpu?=
 =?utf-8?B?Z2dqUFZQNWZjT0dWQXVrTWZjQ0ZtSThURExONTNRKzUvRjFmL0JuaUw3eVFr?=
 =?utf-8?B?OUk0a1lyN09uQjlETnFoVXE4bmtaYUJKUjdoSE9MYm5LQ2RIWnFVOXJYNUtu?=
 =?utf-8?B?YzVHdmhrcUJCeitjZ1phZ3diUHpoM1o4VXRGVTdUbEpFWGc2R1huOVJ1S0Zp?=
 =?utf-8?B?SWZMb1FHZyt6bVVDZVh4cDZnTDluR3l1dDdiWWdKNVB3Q0QrSFlwVTh0dFAz?=
 =?utf-8?B?MnBRS3ZXeFBXdHQ4OEJhaFkrcTRpOEtJV0hOeUczNnh1dk91bTBISGt6THdH?=
 =?utf-8?B?SnJaMmJ3ZDhUbklFRU44OXdVdTg2WlYwTjVBRUtNbUhXZkNva3dGOW5rc2xR?=
 =?utf-8?B?d2RGNjlmQWtOajBucTkzYkZlc0RIbUE2S1J4am9PdDlsczZDa3JxSTc5RENl?=
 =?utf-8?B?L25JKzUzRVFVRmdZbDBqZGQ0cjhrdW9KcFFSbzM3RVByUlB0SW9ub1piTXRt?=
 =?utf-8?B?bHVtZG5idmwwb0lCdyt4UVA0UTMzVm9kYVY4N2VzTEVBZzVqWi9kbXg4TXZ3?=
 =?utf-8?B?Skd1UmJDQ3hVZU5pSVNSM2N2eDNNdXRHTWYwd3UrMTR0NzlzOU43WXJRUTJ0?=
 =?utf-8?B?WVo0Kzl3K2NmTGgyYmhmZ091cFBaQkpqaVZQN3oyWnM0TXRpdksyWGdPUlJq?=
 =?utf-8?B?UnVKdVJ4bXZOQ0lUTW5xYmpIU2ZKUWF0TGFGb2twaTJ0NFI2Q2JwdHN5ZHEz?=
 =?utf-8?B?c2dOd1N1cHhOMitGLzVtSWxyWmpldVVNY21IWEhheW9LaXRqR2x2bDR0VWdZ?=
 =?utf-8?B?Zno3M0FwOVUvTGMycHNCZ0NFQk0vS3NxOGtrVjhYN2Jkams2T2phODRPWHNn?=
 =?utf-8?B?V045L0lJdmViZFZXeE4zNndEWUNwaXorM1FGb1o2TUhUNTJMMGFxbVRSRHZj?=
 =?utf-8?B?RHBOSkJiTGkzT3VrSjhkemcwZXpFeEE0NlVyZVBmQ3UvV3RDZ281TWVOaHdI?=
 =?utf-8?B?Zk1NQ0RJN3I0Mm1ZR0F3Y2FPemhiWkp3S2Y5OXVwakdBQW9TUkh0R09ZdlBy?=
 =?utf-8?B?NDZPSlVNVzlRTzNvQXBOYmtZaHJBUjA1T05kQ0NpVjBKQnFOSTRJeXBVTlN6?=
 =?utf-8?B?d293bkhJVElLRzN6ZlFsQnYxUVFaQkdEaU5lUG5vMTVVZjR4dm96QVlIWE1n?=
 =?utf-8?B?bnRTcHMxQlB3VnVDTUJnWEwzRWRZZHhqZEdNWElRc0loNlg1cVZicDJOUGpO?=
 =?utf-8?B?QmNQazVMUkt6WWI4TUJ1NlQydGZlV2V6NjYyZXlyaXBJeHVVd2tiZmlBT1J3?=
 =?utf-8?B?YXVkWmZKaTZJejFud1Z4UE9CUUtDR1JNSERZRUNqUUZiRDFRUlplNllpdS82?=
 =?utf-8?B?RWZCZTd4dkNyVW0vczZROU5uVW00aDJvdTdIVW1KOVovZjZ5QUtxNXlvUmFy?=
 =?utf-8?B?bFFMWTYwSHJFQkpjZEZOdXZGaEk3RzNFaFNRakV1T2pPeVpLTmJjSTJ0dzhZ?=
 =?utf-8?B?YWJOVVhaL25KbEJnR0FxM0I1VFZuUjJWUXBDRk5IaWhvV3B2TUMxbEYyZWRw?=
 =?utf-8?B?Mkg3NEFhWHNrVzBXNy8vYnJxNGVTa1FQNGVJTHNUSVBGU0Y1Z3YwWm1MM3Iv?=
 =?utf-8?B?MlFJRmJpOWZCT0Frbk1CNkdRUjgrd2pCbXY2Qy96VmJQclM4SExWMDQ4U01n?=
 =?utf-8?B?MU5tMU9Rc1pPZzcrTFR0VXBUVjlYMDlWdkJ3RlNISmR5WVFacEZEZmZ6YzI0?=
 =?utf-8?B?bHFlcEp1OVN2c3lndVRRa3hCMzBGcTIzYXZJMHh6WXVUNGN1NlcwMm44aG5N?=
 =?utf-8?B?UEkwKy95MEdkYy9QczBuYi82Z1VCWVRsRWtpSi9iRGVncnVnS1pqVXAzZGtG?=
 =?utf-8?B?V3dlckhIbWN4VGtHS1VTRlB1eXJaUXNoSk93aDRBeWFieVFKYUp4L2llYytq?=
 =?utf-8?B?eFdnY3JVaWsxclV3amdpdVVVdTMrMFVHM3VTSko2NXZ4c0pKekZ4QVNHbGtJ?=
 =?utf-8?B?SXR4VDFkb1c3Mi9ITkxVZzVXaTRNaS90Z2phNjJvYW0rQTNZaUE5KzYxK3k3?=
 =?utf-8?B?d2gxN1h5KzFlWmw1WFJsRys5YlJxSXhQdEcxcnkydVVkQ3pGZUdxN2hRMDRN?=
 =?utf-8?B?MlZEWUFQNzJiWE1ucjMza2QxZHFhVXdPbm9YZGF0djdiRFJrdk1mdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce213023-c2b5-42d6-f728-08df5b99b568
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8817.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:26:24.5195
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pu60cPS5+J/y8Si3k5ZMrv5iHHtNlocL+/WW4UpKC812jYjeb17ZIZF8KZBkBe5I1T1QbRv7NPJ9CC83TQIQrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8479

On 12/16/26 16:16, Andrew Lunn wrote:
> On Wed, Dec 16, 2026 at 03:56:12PM +0000, Andy Moreton wrote:
>> On 12/16/26 15:16, Andrew Lunn wrote:
>>> On Wed, Dec 16, 2026 at 02:24:04PM +0000, Simon Horman wrote:
>>>> On Wed, Dec 09, 2026 at 11:05:04AM +0000, Andy Moreton wrote:
>>>>> Vendor support for SFN4000 series adapters ended in 2014, and for
>>>>> SFN5000/SFN6000 series adapters in 2021.
>>>>>
>>>>> We do not have these boards in our lab, and do not build or test
>>>>> these drivers. Drop support for them.
>>>>>
>>>>> The second patch removes the sfc/falcon driver. It appears that
>>>>> there are few or no users.
>>>>>
>>>>> Signed-off-by: Andy Moreton <andy.moreton@amd.com>
>>>>> ---
>>>>> Andy Moreton (2):
>>>>>       MAINTAINERS: drop support for sfc/falcon and sfc/siena
>>>>>       sfc: delete sfc/falcon driver
>>>>
>>>> Always sad to see old hardware get to this point.
>>>> But time marches on. And the maintenance burden is non-trivial.
>>>
>>> These devices do seem to be available on ebay. It is a cheap way to
>>> add a 10G port to a computer, cheaper than a new card. So i would not
>>> be too surprised if they are still used in the secondary market.
>>
>> 5000 series (sfc/siena) boards, yes, but have you found 4000 series
>> (sfc/falcon) cards anywhere ? We only have them as museum pieces.
> 
> I don't know these cards. Is this one:
> 
> https://www.ebay.com/itm/153031137550
> 
> SFN4112F SinglePort 10GB PCIe Server Adapter SF329-4000-R02
Yes, that looks like a 4000 series board.

I would rather work on the main sfc driver than waste time on drivers
that we do not build for boards that we cannot test.

    AndyM








