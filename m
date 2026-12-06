Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590852;
	b=FyrSG2YW0L+AgdMvZ64NLJUWQoe88fr0JgfQMy2WkfLTmf5W02n/mMgeSIVpSS+XcVNQ
	 sItK01ljU4/HqqYn9YC7XP1zxQYNdHRXgb2gL5gK+ajBIeucld4XwKkE41FJWBNNQF9Z1
	 5uWPQgMtGlTGi7Za1DqmGZv5UHjrHftZ3XAWcHu7HeCDY2tr0pEIU8z69lxD0KUSRQ+4b
	 dem6fLq9F9Hf1Ik1VCyANFpePLPjTcr00rBwdMGymOiVJCXgq1VwKu1IHa3voZ6d7Qzr+
	 2lwLwki9lZzM5Jt7VhNcEV5ngGjIuAL1Yf1OOHex6A2tWL46EZQmKmeMSRlvan9OsoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
	b=sTlarU8zC6wBrkZQ1yywjDjKMIKVGtp+c8+nTIoteClGE56OETKi/eSt2IzuZua0c2gD
	 a2J8xMdciN/FP5+0PSYfrMkNMk9H5eOldYO/0FvmkT35CEXCZR98CTXfh2trUcqfFm+vO
	 oX+QwSjBYTMXgRlAry/y+hCgUMzyNpkhXJ1M2kzYAIN633wSyTJFm5ylNfCZ7HwnNDqp5
	 ngqY9JEVbRZPEQXNymqxp/klcC5AUpT3hHFes69ZtprNkakeRYfZTkKmhdDZsUcTBpBJh
	 4swZyP7DDPW8dyvkRTUSvELe9QP8o95zHcpIs18zY9zsF0gVQr42zqcR76UtSGT2FAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=NSMasYQx;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E705B606A33B
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 21:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E705B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=NSMasYQx
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1644744a91.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 13:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590851; x=1797195651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
        b=NSMasYQxzYcS1l2O2uw5KyO+J6jsXJ6z2xm01NLyXZ4wY5gqHuzeS06wQzQvC+mXzd
         40jWUZbbN2YkiOYIdO+6QHmMcAju4OY+xDyfjTbGP66jPsjwl4GxhRZdjEMolWPGneVd
         9fS4Io3WKzxWAxxC1nuiS/TYnc55qEVYIxYpriVfYL2reZx4peASgZNftYGRW2m6wGwh
         2jtypNira7+DF3ChEu1cYGdDtv0eEzCBaHttAruABRYUhDWABHYUHteCXLVFjq0myDS5
         GjJ588RT5/mBZF/JI3/KM8eUev4SsyC5oxZrVRiISQbO98wZIMMRvHRfNvAOqVaf2WOv
         9PIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590851; x=1797195651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4zY9wOdnsML7IbOnZohsSPTHv2RdeSswbRHQeEM9nM=;
        b=IrQHbah5A/Ie5pxfbhu8iy7n+6DDQdUEZU22BMGnNpKHXw+klAY6t+droMoqeUPvqS
         Ae5jf/yubFNWlbDdUlX4DWUMs/1WUQVzvu4QRILIzuXT98j7hEUCr+Y3UUSn0Ol5XVcU
         k8LwUe1OdSwt2FvEyzFlqAsUXlv0jQAnNh4/YYNDsIE3EmzlUOrxGTHIbpnX8BUnxRtb
         DfYnu3Y2mlyKCPyoTpydJJLFdZ22YDUmbGR95iVY33h3wIDza4JSbeFp/VRkEUgW+0V9
         xtXECukf8/j3KYCxlNEXCBJtQZxdmvD8Jy/MFbebbRLeUdVJoijWaw9gkHBKs20XEBPr
         OTgg==
X-Forwarded-Encrypted: i=1; AL+hErEIqqBvfwUbwx0YBd/mN5iZmThXhIiZa+MttEf/2JjNhgvMCKIhPTvhFtIrCxxZAVk/GYn9+WU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELSISmhw+YOZHj4TseGkHBfi+Mpt9OqCjUcU6AYUZ1Ro/4tafq
	fvtRquzK1iVDfLbIpJCWPIbD8k+tWUcm2HmuhE4LI7CsSdydwVQEAELi75oeQe2iZnkAqT6Mp4s
	tApuweInI4qEryEJqdyVtVnhwSUhQ9lM1ewFg
X-Gm-Gg: AZFdTZd82HcuHkdZy3b6Ba/T5N8XumcCQeFrFe/+3YseHr9lD8aWZoyZWdngF0b4+V7
	ydmD4VuDgxZvb7PQHV6tzl7rRuG96M/wozY1BGzGg73nat3ECzZJmz5NLysOYsZ23CJ6o0YYQ9R
	9EM7lI1AwD0alRUntWArmjU1h/j5Rp27YEvuoANJNwSkKHxR8AKfNTkJAdDryxqwBOsuC49Bd77
	J8SYOunoCtkYbkB7Bsgxc/+S3Vk4TF3XpgtNs/p26JW48m7wvXbYsRMZhbRJ258Q/SCT6P8eddZ
	G+RRZo3Y9yzN6EGSLOND30MsJId3MQOeRijNNwMzhJdsdT3FbScOV3OYg4WVXhPmunJETN+fuRo
	25h1eslYrVA2sMXhwtwHWGDWAEIcScFiN6Zggp+8=
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr8355906a91.63.1796590851192;
        Sun, 06 Dec 2026 13:00:51 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b61662cb75sm2169404a91.1.2026.12.06.13.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:00:51 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 780DF341831;
	Sun,  6 Dec 2026 13:00:49 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] RDMA/core: Use the CM source port in IP route lookups
Date: Sun,  6 Dec 2026 21:00:49 +0000
Message-ID: <20261206210049.1022603-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643105116.3146.11951961371618442363@kernel.org>
References: <179643105116.3146.11951961371618442363@kernel.org>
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

> Can this lead the iWARP drivers to resolve the destination MAC of a
> different nexthop than the one rdma_cm picked?

This is the same problem as the Chelsio route lookup discussed on v1,
where the mismatch was measured without this patch. Leon and I agreed to
handle it separately, since none of us can test on that hardware. I've
reported it, covering irdma and qedr as well.

    https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/

v3 will mention the iWARP drivers in the commit message.

pw-bot: cr
