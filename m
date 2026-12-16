Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391185;
	b=MEEuj1YgzI76S5LQHSBaIR6i/1BO7Kso2WAlAHP+ONISiGQOvGFEJE+3bnOICc9BfsVz
	 wbMdiZjsl5q+hIbKyq9LRzCoRlyAa8hY4jaNWohrabagHnkxNLdCx4YrzkqjcD0WoXpXd
	 51Xpb/Q7n9Z+ljNkXgg300e2pCs/ugaOkoWPt8W33HyBm5rc9V5WP9wA1a/PiIe09druU
	 f4hz3W6VTEjv4jkg4VIrxb5Vwi8KH/hu/y8TnBTEKry1+Zx5Oblf2DEvr44xg01ijsqy8
	 B+fuFki6Qn5dJMFrIDzcwq3rQBTid3CC2czyWoBg6Xvknxv+j/V0AQDxZLV8SPlWEHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aB8OOcl5gxxdGtdykKfCbVCbeZKSUoc+4xVqG6nM8yc=;
	b=pOlhjUUJWtfVct3w8Apospr/+vztfG1saWoJDmyLNVBQNSdyz3ARqa7qSiclH0jxM7+d
	 Ns6wHOXFRnRt95jjD/AnsOqW1MMdo76Hd984CKj6x6xAliI0uUEY3wEPXqyS49l3/A6ua
	 BKFTssR8HH923ScpwJznkrxhU7fZUkdu9dhdV+OOdFGKuJG+valabvVOxVWCix4tD8fDw
	 j28Bdt4G4yGwd5bsdCzGxuqVZMcbBrJa4YZFhkYiZIB4yrK5AdOBGaM+S8q/scvXmiYXz
	 LjHL2N24xM1RNhnNw8zsuLx83hjZYv+HNrbh8rZoGdc2q3xPHepoi/FO4yW0W2P3X4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bW4MYN05;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE733606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE733606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bW4MYN05
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so166927085a.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797391184; x=1797995984; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aB8OOcl5gxxdGtdykKfCbVCbeZKSUoc+4xVqG6nM8yc=;
        b=bW4MYN05iNqYls8usI96bg85qPBv5TkyQ1pabScOH79fPUoZc+O5qQDaK2/aHKLXgs
         RCbYtR+7dhHQHrOB8447z1SzsnYfdFfqdx8xJUkGsg55+LxEYScckI47r3Mll0toTPbv
         CDFNiRBaD6/zQijl+eixDMgIJo9rORwAeqz+COk5FBGQwZhXv7Fesj5nFfC6VvAJJRIS
         lcl8j+uMOoJDx9z9x2S/aTrtXgrbcaJ2Deu5GUduApb959FH+nYfC7IMeW2fUMUfr+Ld
         dZBuolq8vKv70J4dIiKg93AdhuhSklXaEtaibCMLSYViXNztuMHca6NuFsAbKcTObdix
         RU+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391184; x=1797995984;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aB8OOcl5gxxdGtdykKfCbVCbeZKSUoc+4xVqG6nM8yc=;
        b=YkHV1pH2VYFQP28SLQNMmSE0w95DDIndQe8+xLF3KFRNpWtTr2+mGwlGJf7RAQrCKV
         3DBCFJvTV6PzU6DhzWriWXXSiUNVKem1uQsPcnxqYYNavhulY1Sc+YonD6B7hg8nl+o7
         sj53JWV28MgBRO5o3HXheoC+mHWv+awiLVWdJG/wf8VD/q53X4t1EcfL+ZWuBsuKjm87
         KO2jOiH2ddbr2z5Q2dWkkHBGjGHmJha1Cpsl/RDQLXKSQ045Z3theHl6sHAZSf+CTpWV
         6lIQw+/gKKNNrQo+jRk4O/Fo9XoRFKsmgFyXjRfKuz3nB8z6A4hPqLq0dYfgSVtSXnfy
         4tew==
X-Gm-Message-State: AB4q+uFy7x3wf3k4VXi7BYWfU5kOXZ1K6np2TsnLx84BHa/3uKDx1GYd
	ffrB+iupCNVwlr56QRQOSt3J//gqPxdLXsu2FXKAOwQ8APpScUs/awxrGo8m6UCxzMNF5H5q7wY
	S0VHkx5XvuA==
X-Received: from qkbg7.prod.google.com ([2002:a05:620a:a347:b0:94b:d007:5eb8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1995:b0:949:7893:397d
 with SMTP id af79cd13be357-94d7fb64673mr142556085a.23.1797391183462; Tue, 15
 Dec 2026 19:19:43 -0800 (PST)
Date: Tue, 15 Dec 2026 22:19:42 -0500
In-Reply-To: <20261209090759.1214-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209090759.1214-1-chenaibing@cmss.chinamobile.com>
Message-ID: <willemb.373cf8fe91856@google.com>
Subject: Re: [PATCH net v9] net/rds: check the loopback address directly
From: Willem de Bruijn <willemb@google.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>, 
	Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Aibing Chen wrote:
> __rds_conn_create() decides whether a connection is loopback by calling
> rds_trans_get_preferred() with the destination address.  That runs from
> the rdma_cm handler path, where cma_ib_req_handler() already holds
> handler_mutex, so the check ends up locking the probe id's own
> handler_mutex, a different instance of the lock class that is already
> held, or takes rds_trans_sem under handler_mutex.  Lockdep reports these
> as recursive and circular locking, but neither is a real deadlock since
> the probe id is private.

Since this is a false positive lockdep warning only and given the stable
backport warning below the --- this is more suitable for net-next esp.
this late in the cycle. Applying it there.
 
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
> Cc: stable@vger.kernel.org
> Reviewed-by: Allison Henderson <achender@kernel.org>
> Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
> ---
> v9:
> - describe the handler mutex accurately (the probe id has its own
>   instance of the same lock class; neither report is a real deadlock).
> - update the helper comment and the loopback check comment.
> - move the helper above the comment that documents __rds_conn_create().
> - use ipv4_is_loopback() instead of casting the address.
> ---
> Note for stable: this uses ipv6_chk_addr(), so stable trees where IPv6
> can be built as a module need "depends on IPV6 || !IPV6" on CONFIG_RDS.
