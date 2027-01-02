Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902162;
	b=H+EnGg1pmNmKvp9XS5QqlS3bySDnl7RNwFUKRQA06kfhkIW8CSWMyY/Hf3OeLGpqR2Ql
	 izL+PNGENkXEhLLHCT6ZRl6ljZQNVQzgFP3FW9/jAtPJgHyn7HrRUVkRIyg962OtBCr7q
	 PVC3QGXownwfVAyCVRBH8RwB2bBGXHZCDRIscmifHiM6Ygd8KqZHlr06AcKACU0roSz54
	 ewpbPeK8FfpuG0gGXb+eg/FNLbzYpQkDkROCgqx1GmcS+ULO5hu4NV+cvUn8akECkrRHo
	 DTz9v8wWpEAe2oBEskj05IUAKcox8oNgO49M1DS7qENTT6iWnbDRx5jm9sH/eWlDB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5tSnTgobcwlU9AL+PrNYvy4C7OamEzGoLwltzQqMd8U=;
	b=KMVut3Moqlm2SjApStuqcnkxexPLdkeDf85GgFiZK+QbVqSEy4RezL9H0Bm/e2cVVku/
	 jNkJBDtz/gIanRIMCiUJhzTs7p2cEylxAq1FU5KREc2fwFDIp0M0lpQwC7Pf5/Ri4Ym5l
	 ounu1XNKWmemZCgxKfb9DcxlmWlBBGPbN+606+fipSDzNuvIrfdemtZyhKWI1BPCXgcfU
	 SVNmVeeL9ETSYuaTymVYeDv0KdIxNplL0jqUb+/ql6m1r+ls9JnkBX6KSawGEqNCWoZbw
	 Xx6+tYHWvA/ad7ENWqQeBid/zDZMhFi36RNwWqqO5w8MilFrpx6B8CzRqKGs+6UIntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hzHFaktg;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C441C606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 15:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C441C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hzHFaktg
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5ad7d95f90so22468666b.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 07:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798902160; x=1799506960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5tSnTgobcwlU9AL+PrNYvy4C7OamEzGoLwltzQqMd8U=;
        b=hzHFaktg7NUXXl6vlsDBiAIlWqUyvI/cIi9A8hR4uBcdE3XMUBo6Y7FAI3ZVc/+OJw
         6/iJ533Uxlu7YPlWwxQ7chC7ulEk5HM9fpCyViab0FKIy92a9Qpr1XWPM63ylRGe9eiE
         MWYVxyTPP4lGzNVNEeaTYDx504/NYYSHN5fiK57OYl5xKc9prdr/y6hBfaaYAGzD1qEi
         h7Ve7ur5FY8yRt6A0uqYsp+bN3tPthTGqKvnr5wpgsHROBCGXzU9LRz+xJSMC4lgRs9U
         ProOrkwD2o+HPZe+JVQteGhbQufg+ojNO2KgfFAhy33rHwefGRzhiqHhO4eKDsgO1Hf+
         FyOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798902160; x=1799506960;
        h=content-transfer-encoding:mime-version:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5tSnTgobcwlU9AL+PrNYvy4C7OamEzGoLwltzQqMd8U=;
        b=eMCoOsIBvbnbK5OH9SDeeWslXGg6KY37c2omSWS45+8IUWOU4KS7h85K8biX4ggc1h
         p3wpUanrRYPL8xstezha/Pg5CWUxXVdDE+tnWOljcoI3oN41g65X01MRR/a192bIWVfQ
         UnI7IhrtZzivHgqGIPstkVMq0mZ2JJ1tAdY3AADe0544ne/FqSkZg84aPOmRDo2GK6S/
         ELDGWZI2fO54ND8XxieKCJvtWXwwqOhfj2Lo1Ek63fTN7DmXVevNQZ0FmM9hW1uX42pj
         +gxDf6l+WN4kCCaUXOW/cCIT+kapWrdE1P7zL9IPXoRp0Bvls6hfdLBXhAv2cqn/cB1X
         8j+Q==
X-Forwarded-Encrypted: i=1; AL+hErGtWX1wZn3n6170tr88ZOGJ4gSozwml2DAMl+m0n1T10fvjZiI19mZJXC4HwWhaxk6nyeNvjq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzL8tcWg0Bcg6AYQgz8xDJWKg8ad9/FtMfTDmapBgTykfQ5aY0
	4UwfJBzEIU80luW2ZDV2iC7/Q8lSgP1B6Dhe22aV76EfXQkcRgcI9TsdcP6rqhdSuA==
X-Gm-Gg: AZFdTZfNiVX4lGrypdOTuok1CxYvbaTh15llKmBHEU/vWt2lzPmIDlE7mpf8K1YCu05
	/meWfPSrxl5zhmKtmPBQhv08ge57shimKdRlyaYch0Fb0Zpas30Xim8P9LkWt3PgpGDW7heTpdY
	GudUvdk5KbsT4Io8/za2seugE/P1F5P709by0cA7T9R1wF5e4++dcYxGgM6Mh/7XMs14ffJZc4i
	PnE7n9fe8SlXIwZ/RGqCyxTjSXHjtNiZyGn1Dhht937xqsZ1AVGRobIpwexHWFsiWEDas3SkY0f
	hgoj3Ogxk/w27AOmPmRhS88gbF/u+DxYlJPc/+y3INOSi/oGYnbdO00cY6MDolmrwqwetaU4/Bs
	oVv8ZlEVBpiS5EBP+782qc63A3YsQcn1C4p6UM45whedtiLK7X9qzzxzRlvGEXsO5bSpGqGj0Em
	Cflg22fzV56OMV17Qxl+8a1J05laCd2H8s6pW0zjUeNOsXorZHhUq/Wamb3UNpsghJb6Xd7DwXP
	etRvBx2vYUMvbH5+3Y5tglhw/lDvM/ZlfwLvdlmCWJqCT5IFyXxyKecIYLB1V7kgWcW1tKWXgxF
	4Vfvp7j5oh2jT4kYQZJuyXJlEbwA8bLBcHTZa7Z/BuZmYScoR6QkcRp9bzReJIbX+Gwue+EkAuP
	IElJz9h9KWvHztL6EfepA19F2hZ2Kzj8BSPotcermKX1m6JfeL/4ukPOvs8NDprdBCAYS+0la76
	HLHJPmK2s8gsi8hTZP6NNkLfik1u8lH9sx1ji0DQ6wO7WMcthGPTQaEqjmYFH8UM9Pxf9w/UKeg
	wc45O79MD108unWYAL9BwHLif2zKqdMkSYg1UHvEL+tp2iTUFRuu5m1NLfvDYctww+BWRU3wwhY
	/klnLmCosMfimvn+wwzhfnUeQAmULuxn9upjJ4GvJg5vRQMkQei/UY8Pv6b0jWYacmyYxdnvhVi
	O5CrGzhaj
X-Received: by 2002:a17:907:c448:b0:c5a:928d:3c1d with SMTP id a640c23a62f3a-c5a928d68b7mr622189866b.2.1798902159916;
        Sat, 02 Jan 2027 07:02:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513856.dip0.t-ipconnect.de. [217.81.56.86])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm1284965666b.30.2027.01.02.07.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:02:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	kuniyu@google.com,
	idosch@nvidia.com,
	kuba@kernel.org,
	netdev@vger.kernel.org
Subject: Please apply commit 20dff14006b1 to 7.3.y
Date: Sat,  2 Jan 2027 16:02:35 +0100
Message-ID: <20270102150235.2048339-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

please apply to 7.3.y:

  20dff14006b189baf05011b44e785d100458cc95
  net: Order blackhole_netdev_init(), inet_init(), and inet6_init().

It is the first patch of a series of which 7.3.7 took two later ones as
dependencies:

  580ada1992c6 ipv4: Batch rt_flush_dev() in netdev_run_todo().
  483f40f8da5c ipv6: Batch rt6_uncached_list_flush_dev() in
               netdev_run_todo().

With these, netdev_run_todo() needs inet6_init() to have run, but in
7.3.y it is still a device_initcall() and runs after the built-in
drivers. A driver that unregisters a netdev in its first probe then
crashes the boot. On 7.3.11, arm64, with an out-of-tree Ethernet driver
whose first probe is deferred:

  Unable to handle kernel read from unreadable memory at virtual address 0000000000000000
  pc : rt6_uncached_list_flush_dev.part.0+0xc4/0x470
  Call trace:
   rt6_uncached_list_flush_dev.part.0+0xc4/0x470 (P)
   rt6_uncached_list_flush_dev+0x2c/0x40
   netdev_run_todo+0xf8/0x748
   rtnl_unlock+0x14/0x28
   unregister_netdev+0x30/0x50
   ppe_tc_exit+0x3c/0x60
   ppe_probe+0xf8/0x140
   platform_probe+0x60/0xa8
   really_probe+0xc0/0x2c0

With 20dff14006b1 on top, the same kernel boots. It applies to 7.3.11
with an offset and no fuzz. 6.18.y and older do not have the two
commits.

Julius
