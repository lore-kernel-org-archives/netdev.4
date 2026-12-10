Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897330;
	b=v/Y1YpG84hRBKWRwUSmJB7ubQsU9xt95B5IEhoVLVCCjT7pYjPzEcNNM265ifsPogj5f
	 3HlTBofLZimwG2qWidnbS+KF/iH5//96DYt7ZVHo4F6x2pYridj4dtCdFALUsS820VeYZ
	 SUfCXb0ecRMGRzOZt64nIwfcrZN1k3PrkYAir/PExwv2hd8Xh/+ixkQ25E+Xzv5tonwHG
	 Ae/84e6MgZq8U/cP06Z66HDFF0LT27qBH22GKlhakkUd4kdZeDUz7jut7T4FiXLwk4vwt
	 PBDesbisWoclzYlvbhd+XcYxkCKDtPjexAPKjrgk63iNTLMNPq7DCODxycAwvfnzPeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HJ8jwt8tYfJY+PXCyrl+GnnUBwE30GOLiJpClXiEHP4=;
	b=WsWsvOj1eNk4dtnu9FJgdp4nMenDpC0MyP4dtaT6YnxvQPWjKbx+m2+q7qwv2JwOyUt5
	 /Bi0LmF2WSdIhfNMlMoW3nu1Nadkm6aYEpP+JN/4+og+kF64sUe5rC13yQHMkJ79Fu0fS
	 CW8p95eUdfXZebHmo5Ov4NXB1tsmNgHYjgnoFs6xWqQzGHvqAWfNpIo+gkKIlvG36gtGV
	 beIawrYm5jlWOS7kTMeruGY1DNiNWDkoBd0IUjEJiOoEe2uG4z8sr3lFd3vId1x0qYPJd
	 76aUrTcx1lKYCHOy94kdnU6D5RlX/pbdW+nf+meRy9cxru7yirlT6MOsoZ8hODi3MjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0jXICQk;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087C3606A6BA
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087C3606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0jXICQk
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b32daac9d7so6851117b3.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897329; x=1797502129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HJ8jwt8tYfJY+PXCyrl+GnnUBwE30GOLiJpClXiEHP4=;
        b=O0jXICQkFs+YMl49DQzeIv9aG/xVBni+2UxYLWfV7ZSTZX/9jIKmVMxtBMJXAZZu6v
         03boaO1CsDLwI6Zu8AjqpDv9JwSnCQYbDzzjdMmE4vJPvmIRcQ7bosjRSzKDTyulufzK
         z1tjrCsulb1ZRRxdI9MWgK/bEIzM3RYMs0TLLR4STpNbRMK9JCattx/l/YvGud2JYtil
         sI2WhIYUo4Msz4pTfYhPVXZruNQiHhjueVJQp2q+8qG1anjt9pmaNkFjja5nss6+IPtH
         2OC1sWNeRfNOiu8moCyzqDmBRt6zCTtlKs3yu3QSBJ0GoG5NlQhHq/cWRUQSNsQw6R0p
         o8rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897329; x=1797502129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HJ8jwt8tYfJY+PXCyrl+GnnUBwE30GOLiJpClXiEHP4=;
        b=ewMM4kidonI2xfQaOsFppDidt2iV81OntuAnTP6Q283k2Tv7C5C42ym2ssYWgxB/Zx
         dO0ax599+MpcLf/G/cdq6W4/6HI9GTzBJNK1NmM0vbOh2bg9LmMEuxY5OJ1kUTp7fOPm
         d5IFYmlEGyH7bW4zRTT+w0x6q5jL1VAY2K2v9pZLPJC0NZ0T5m15Rtfn4AYLwb5/QGRs
         GE5bdUHgRIfe7mAlSf1xS74lKh9jgvXEXuSN31hHcpMFSchywjTWps6OZYUZFGcOr9zT
         c01jsF/5DQoUqZU42JTLR8P0SRwTCp/l2Y2VLf9ZOuIXtFRWdhRUFbylhq48I2AjXes5
         CByQ==
X-Forwarded-Encrypted: i=1; AL+hErEOE2gQ952BWSbLsw6Gf2KgWYsuTl0G+3pIVsMr1bxkUSMHsWQrKOHCKSZoZd2XfZFCG1DCzgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AO4JQ1jj7iwF4SLc/zKw/8uHqzKNmFGmzg6wxgR5faXRo2Swn
	9stbUnhqMmQ9j4PNppqPA03nH7hmJDLopuQWcz9uw5zh0dQEkSMRZk3m
X-Gm-Gg: AZFdTZf11F/tN+8A486m6DyuqmnbF0qdqEiqOcBPXJIcqTxmTtHjarXhT593v8CX++7
	ANmu+Z+vcNTQiPgi6acxLxiehPBfGKkwkgCmnEoXqN1gynPP5u7sQF/00Pasa8b7igK3PzGZSdY
	EOEZY4CQUaQw96R3ut4/zcSjDQUkBQDrKoCcDjrToFUWBXWJoklNS5ryePCE5dl+oHdlWJYsxQ1
	bBAbQDTHaeIksvXqCh4Jg+cM+LKtzyjethVLm+Szxoyvrg6OTRuJT+G3yAFunTMSzqfPgZOoDC2
	beyB4pCcnsmlwk012UXCOrrogEM3v8YIjFaDx6Unwr9mEn3L2CNi/99FFNTDsPupGQumtXgzzB6
	dSKxXfQzsEF7tHRjGQalyrUhZf94b4MaQXDD0tdJ9hEY6rbaG0b8QLmWRfs9K3rb4vdZ6d9IBI4
	KJabF29m0hyRIOGGlKKZbipxi88Py3Sh2v60gka4BN3KGFUZdzoImbCJzYVPgXUHe8rovO9cy2b
	RGhXoD8cK/Q74D5Ee6+/g2+MnQJDsFyHy97tVZgOIMoL+neVOSDQmvC1ZfaltsDuIPRm051+ZWq
	CHUZVAn64Sy5z7OBbGQAhahgTvRiK7P4gTM9CSlitc00uokyF3E3kg==
X-Received: by 2002:a05:690c:7103:b0:8b0:d9c9:3fc2 with SMTP id 00721157ae682-8b74866f1bfmr11047867b3.10.1796897329013;
        Thu, 10 Dec 2026 02:08:49 -0800 (PST)
Received: from VPN-158-165.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736690bdfsm22316727b3.23.2026.12.10.02.08.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 02:08:47 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Yongjian Wang <echoowall@gmail.com>,
	Hyunwoo Kim <imv4bel@gmail.com>,
	netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] ipv6: ignore IPv4 routes cached in IPv6 sockets
Date: Thu, 10 Dec 2026 05:08:36 -0500
Message-ID: <20261210100836.37009-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179677487965.3148.1981771929950526847@kernel.org>
References: <179677487965.3148.1981771929950526847@kernel.org>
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

v2 moves the fix to the IPv4 ICMP handlers and no longer touches
inet6_sk_dst_check(), so this issue does not apply anymore:
https://lore.kernel.org/netdev/20261210092521.16999-1-juanagusnicco@gmail.com/

pw-bot: cr
