Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118511;
	b=ACdmv7UWekyD4l1RYJpxj9lCAouSCVu+RFEOR+IYWGH7DFvUuZr+uh8/leMmX5aSvmaW
	 gsXwMO/Vfz/z8PGjVDZOgQRDYaqSFRQb8/iFELfPWZUct6vtcZ9DZ0JUpZVlLao8g9yID
	 qlGxBKLq3u16PjrHLUqHJOsFYC1RLS62XvKCWZDFES58BExDke/I7BfoJGcTEmEwWVPQr
	 YXot7jyjzN2/Ri1Oti2Km6f9rLNdOINUETycoFcoOXEpxhci4uEU7LSCgJ+GVP+FoTgS9
	 lMGNJpabi/Dayk2S5Rhr8ZOOj3hVNRSxNOy1cSFc8BKVxG3WFp62eD77mQHimQxtoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118511;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:Received:To:Subject:Message-Id:
	 In-Reply-To:Mime-Version:References:Content-Type:From:
	 X-Lms-Return-Path:X-Original-From:Content-Transfer-Encoding:
	 User-Agent;
	bh=VQPO9JbtSdqQFRDze6kIDMudqrZsk7EllJc5IiI/cZ4=;
	b=GZPDE+GRB3N8Dd5L8M2NrDpir22219w+LO5zU0b6U2Tz2lvQx5f3mq0igTiA88VhyYgg
	 4DMB680wdiMhJ4T6i0iLCugAG4f0snxYtoWtdJ7WeYP2O/0AXtP2+TJtMGVlOuHHj6dmV
	 oAjwoYKjMvDCNL/j7yywS9oxyYmm5gLVFi0WPUgFrc5reCakwAEXSX8ILOT2/hi3GIuwb
	 DQ8yUpF4LC/KcHzbbtU5fR9ALugRWHSNniF0/wsFU8FQjWLLPo0x6kovw1hsSbis1KEk8
	 CUP1jTv0oRd+tf7uloaQdjIdpRLr4jjstcF2Q1J7UmqtZvrOPvb4/Jm3VPYOERFU0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yunsilicon.com;
	spf=pass smtp.mailfrom=yunsilicon.com;
	dkim=pass header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=EnplZbWH;
	arc=none smtp.remote-ip=209.127.231.39
Received: from va-2-39.ptr.blmpb.com (va-2-39.ptr.blmpb.com [209.127.231.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C720A606A33A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 09:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C720A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yunsilicon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yunsilicon.com header.i=@yunsilicon.com header.a=rsa-sha256 header.s=feishu2403070942 header.b=EnplZbWH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2403070942; d=yunsilicon.com; t=1796118504; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VQPO9JbtSdqQFRDze6kIDMudqrZsk7EllJc5IiI/cZ4=;
 b=EnplZbWHmFxJT8UxzPnG/Fob678qBBihGZceRosLCRD+PQcpnlbJ028MxHGj4K2t8RTryx
 uuAqTFihgBeQRrvgvPo6Vyzzp4vDff2Bw6t+biQmAXuiOCBFttjbG7WqJRYj2Nn/UrJxrr
 oZRjohAG32tLPM2T0Y+442rrhyIzmCoIiwolDJ2fsjEh7lWk2kYKYPhSTjhsJNq9uPbSdD
 lOxS+j2lMbtQJZfqpx5MpZpOzh3+WXfI6ezFyUzP5YGH1vSv1fXP91jg9c10AeheR2ouAP
 i00XWul0+yuf134yDovUuzxZyvc+r/SpP7ex82Oar4OTckyk7hIcCn4/LNnU+A==
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@google.com>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, 
	"Leon Romanovsky" <leon@kernel.org>, 
	"Junxian Huang" <huangjunxian6@hisilicon.com>, <weihg@yunsilicon.com>, 
	<linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, 
	<linux-rdma@vger.kernel.org>, <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 17:48:12 +0800
Received: from [127.0.0.1] ([183.193.56.176]) by smtp.feishu.cn with ESMTPS; Tue, 01 Dec 2026 17:48:21 +0800
To: "Andrew Lunn" <andrew@lunn.ch>
Subject: Re: [PATCH v2 01/11] net/xsc: add Yunsilicon XSC ethernet PCI driver
Message-Id: <93241e3d-01c2-4472-a17b-f20cf4a185a6@yunsilicon.com>
In-Reply-To: <d16e0b39-2f00-48ae-8012-95461ce94ce5@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145711.70868-2-tianx@yunsilicon.com> <d16e0b39-2f00-48ae-8012-95461ce94ce5@lunn.ch>
Content-Type: text/plain; charset=UTF-8
From: "Xin Tian" <tianx@yunsilicon.com>
X-Lms-Return-Path: <lba+26b0e97e6+ffd10e+vger.kernel.org+tianx@yunsilicon.com>
X-Original-From: Xin Tian <tianx@yunsilicon.com>
Content-Transfer-Encoding: 7bit
User-Agent: Mozilla Thunderbird

On 11/29/2026 1:32 AM, Andrew Lunn wrote:
>> +static int __init xsc_init(void)
>> +{
>> +	int err;
>> +
>> +	err = pci_register_driver(&xsc_pci_driver);
>> +	if (err) {
>> +		pr_err("failed to register pci driver\n");
>> +		return err;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static void __exit xsc_fini(void)
>> +{
>> +	pci_unregister_driver(&xsc_pci_driver);
>> +}
> module_pci_driver()
>
> 	Andrew

Will replace the hand-written init/exit with module_pci_driver().


Thanks,

Xin
