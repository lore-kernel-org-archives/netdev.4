Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472381;
	b=AOXTTC0i03+ZGRS10CnCwY6L3qecXUv0SoEycBr3fiyzpiDv7LCLs3Re1s8u/BXAVgif
	 /i19zVocf4Mnyl5tma2jbzuTNBEh1c7Yxw4Q234p4sSAJq6foCq6HDBL4cc5MtElI8Lzm
	 m/S0FoYGGUob4Kp1QuHbhgp8VJbNxq6GgxcFuphaLgBNRRvst9wL6Xl6wDYJG1zRcX522
	 6c6K+TfZKIph6ywbIoh3rHce4iSLPRR/Iei/MMa9WZJubWWpmH5X4ALF6zpkLOWEMUvfG
	 hytL/4VCbGTIYnq5ClpgozKvVjWF5OPp8rQi1f9qdtdfnbm2cF9kQQkER2OQo+c4qCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HWPdZ9KlyiAN7OQV1junrdyCeW7fcpcK120IvBAx5xs=;
	b=QidM3oLb8+WPhRHrW+BM45R8hDQ1/1vW78XKi+qLuXkInIRitF78Lw3WfEuN1qp4gHBY
	 o4cqD4b5ZbkHCRINEcTtK/ug/gbL46oFPzRD4u4j8Ul/zMeuheewVNUbJrF2Df1SK0P7N
	 4BhvlPQK1thmLFH8ArcuZT/5MBazMTmmJ48W9xuFUTMjkgEer8ePn/9pUTEWzY3zMTGCm
	 wrSsPK0p9Wn+nHFffozVmU99HWqDIJUdCEHnBO9uAYMvvx9/gsJNWdSfpKtaV5efE4/q6
	 ORvpCQAbB2FUCtI7uLOQIHeOsPmWpZZL0JOxF4Rd4GrwSqx1W+cRkSXOwIrHM5z1iyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bWqncaTR;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0821F606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0821F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bWqncaTR
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602a8d7ca4so5547081cf.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797472380; x=1798077180; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWPdZ9KlyiAN7OQV1junrdyCeW7fcpcK120IvBAx5xs=;
        b=bWqncaTRXNvaypT3iXTJxmVqevljMV+J64oG2IZ8RIm2NWi9oSK4DMA/N8y8Np3EKY
         dbIlWFqTXLzu1YCoVYAUHaHn6TOpQvI49JzRMl4xEwaS9YnRjTFMizGcwb/yh0RlZ05c
         uP2Aqpg7gQnGhCpBu7ZIommT6UgpgiG3u81Ri4ncKJ9xlx8wYypsGAUswTIvLswjcbXA
         JpCbPcWya8zshpufeATyV8ktAUEdGFc6KpUWLbN6sXKQIMsyE/3CGm/vyB6VXOUJn6JP
         wt8HfSOFj9QjhU3AGXgeJzbhiSOkFNntBmwy7VkLcIOrXkHrQQ1iDbXXI/Lzn15UZIxX
         EOOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472380; x=1798077180;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWPdZ9KlyiAN7OQV1junrdyCeW7fcpcK120IvBAx5xs=;
        b=p5QK1S6Uh7aS3wlwr0GNjCCDxpCSTW3pvTbwUkmJkJsLaM/mjs+yPZS6MaG57hcDsl
         FWkW3BzvQNggR6li1MrWaCdoc1gtM+Ya+fa+z2SoepVp39gCgNRGmXYQUaA3t/JpBmy4
         FpM9u0q44U7ZhBncv4PLPr2LbxMkvYBO4N5/WHRnsdgmpiOGYK/F1nrwaQIKAULXLkun
         sgYEB9Xe5c3hchCXGmpg2TSJHeZr6V8bDH30cr+Q5tPcqcPxMXhMtRl2wCWx9INClvX5
         p8hyP+DALtctUgTshm2VksJMT56kpD7knp0YeOn6bVfRq57SYXMIhFHKDnVRZJHGUT9z
         /Tbg==
X-Forwarded-Encrypted: i=1; AL+hErFp2YV8dyCe5r1z6SgpydnjOTJi3wnsxiEz4fO5s4YH5aTKL4WUJ46iMVsSR3YqQlOAfzCZFq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+WIYYB4a2VI9u6CGdRYGCZxxLLug3pdGWc6dlo5vinjx5Qlzu
	Yb2ipRgWL/sprAxf2DICuvMsQTEnhqJKWrdTYdRCF1RldW0+QJhSkjZc+xFphbbO9d2mVHfgC2I
	VYWQpe7vGig==
X-Received: from qvbgh8.prod.google.com ([2002:a05:6214:29c8:b0:924:226c:c119])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:489b:b0:55f:62f7:6254
 with SMTP id d75a77b69052e-56050b13c2cmr2400071cf.41.1797472379888; Wed, 16
 Dec 2026 17:52:59 -0800 (PST)
Date: Wed, 16 Dec 2026 20:52:59 -0500
In-Reply-To: <20261216035032.1403-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216035032.1403-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217015259.643841-1-willemb@google.com>
Subject: Re: [PATCH net-next v10] net/rds: check the loopback address directly
From: Willem de Bruijn <willemb@google.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: Allison Henderson <achender@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 11:50:31 +0800, Aibing Chen wrote:
> __rds_conn_create() decides whether a connection is loopback by calling
> rds_trans_get_preferred() with the destination address.  That runs from
> the rdma_cm handler path, where cma_ib_req_handler() already holds
> handler_mutex, so the check ends up locking the probe id's own
> handler_mutex, a different instance of the lock class that is already
> held, or takes rds_trans_sem under handler_mutex.  Lockdep reports these
> as recursive and circular locking, but neither is a real deadlock since
> the probe id is private.
>
> All the decision needs is whether the destination is a local address, so
> check that directly instead of probing every transport: compare against
> the loopback network for IPv4-mapped addresses, inet_addr_type() for
> IPv4 and ipv6_chk_addr() for IPv6.
>
> This is the same answer rds_tcp_laddr_check() gives, without taking any
> transport lock in the rdma_cm handler context.
>
> Reported-by: syzbot+ccdb5058c3df2d94811c@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=ccdb5058c3df2d94811c
> Suggested-by: Allison Henderson <achender@kernel.org>
> Link: https://lore.kernel.org/all/6f68f3e15dcbe159ccb4503f27329de05c125047.camel@kernel.org/
> Fixes: ec16227e1414 ("RDS/IB: Infiniband transport")
> Reviewed-by: Allison Henderson <achender@kernel.org>
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>

This patch does not apply cleanly to the current net-next tree. As a
result, the NIPA checks could not run. Please rebase onto the latest
net-next and resend as v11.

-- 
pw-bot: cr
